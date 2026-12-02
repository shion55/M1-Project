r"""MultiViewTracking Stage 4 v12 — resilient 2D identity + 3D position continuity + v11 circle/ROOM/OSC.

Place alongside stage2.py. All v9 camera settings, persistent ROOM AZ and
multi-target OSC addresses remain unchanged. Requires scipy + existing Stage2.
Camera watchdog: restarts CameraManager + PoseWorker on repeated black/stalled
source frames. Because CameraManager is external, this restarts BOTH cameras;
individual VideoCapture reopen needs a change to core/camera_manager.py.
Use --disable-camera-auto-recovery to turn it off, or
--camera-disable-blackout-check in a completely dark installation.

Run: .\.venv\Scripts\python.exe stage4_3d_v12_resilient.py --circle-radius-m YOUR_MEASURED_RADIUS
Controls:
  P  START / cancel a 10-second countdown, then stand at the experience location.
     When a stereo-matched person stands still for ~1 second, save their 3D position.
  N  Select the next matched person by persistent track ID (manual override).
  R  Release current operator; reacquire after a few observations.
  Z  Clear saved zone and use temporary both-camera image-centre fallback.
  C  Recalculate persistent room axes (does NOT change operator zone).
  S  Save screenshot + JSON diagnostics.
  O  Register CIRCLE ORIGIN: start/cancel hands-free countdown (independent of P zone).
  X  Clear saved circle origin (retains chosen radius).
  Q  Quit.

Existing OSC addresses, e.g. /tracking/left/room_az and /tracking/right/az_valid,
are unchanged. New addresses: /tracking/person/{present,id,count}.
Circular OSC (selected operator): /tracking/person/{x,y,r,theta,inside,pos_valid,theta_valid}
V12 OSC (additive): /tracking/person/{position_state,position_age_ms,
    position_uncertainty_m,camera_count,stereo_matched,track_count}
position_state: 3 STEREO / 2 MONO / 1 PREDICTED / 0 LOST.
A short prediction can carry pos_valid=1 while present=0; consume the state
when deciding whether to keep moving sound/graphics. No actual measurement
is claimed during PREDICTED. IDs remain stable during temporary occlusions.
Use --position-predict-s to change the maximum prediction horizon (default .65s).

Circular coordinates are in the saved fixed-room reference, not speaker aligned:
+X = saved room right; +Y = saved room forward; theta=0 points +Y, 90 points +X.
The circle is a horizontal projection of the stereo torso point, NOT a surveyed floor plane.
The circle centre (O) is NOT the operator acquisition zone (P). No origin or measured
radius means pos_valid=0. The user must supply a physical radius in metres.
People are stereo-associated then retained using independent 2D tracklets; only selected operator gets full 8-joint
optimization (ready for future per-person full tracker instances).

IMPORTANT: A new global person ID requires an initial stereo match; existing
IDs persist with either camera's 2D tracklets. Single-camera position updates
have depth ambiguity and are marked MONO, not STEREO. A short Kalman prediction
is marked PREDICTED even when OSC pos_valid=1. Close person crossings can still
cause identity ambiguity; check S diagnostics before exhibition use.
"""
from __future__ import annotations

import argparse
import hashlib
import os
import json
import logging
import math
import socket
import struct
import threading
from collections import deque
import time
from dataclasses import dataclass
from pathlib import Path

import cv2
import numpy as np

from stage2 import init_model
from core.camera_manager import CameraManager, load_settings
from core.pose_pipeline import PoseProcessor, PoseWorker, PoseResult, normalize_predictions
from core.pose_view import draw_pose

WINDOW = 'MultiViewTracking | Stage 4 v12 - resilient people'
W, H = 1280, 1090
BG = (24, 25, 29)
FG = (228, 232, 236)
GOOD = (95, 215, 120)
WARN = (65, 192, 245)
BAD = (85, 95, 240)
LEFT = (100, 226, 140)
RIGHT = (240, 169, 85)
JOINTS = {5: 'left_shoulder', 6: 'right_shoulder',
          7: 'left_elbow', 8: 'right_elbow',
          9: 'left_wrist', 10: 'right_wrist',
          11: 'left_hip', 12: 'right_hip'}
ARMS = {'LEFT': (5, 7, 9), 'RIGHT': (6, 8, 10)}


def put(image, txt, x, y, scale=.58, color=FG, thickness=1):
    cv2.putText(image, str(txt), (int(x), int(y)), cv2.FONT_HERSHEY_SIMPLEX,
                scale, color, thickness, cv2.LINE_AA)


@dataclass
class StereoCalibration:
    names: tuple[str, str]
    K: tuple[np.ndarray, np.ndarray]
    D: tuple[np.ndarray, np.ndarray]
    sizes: tuple[tuple[int, int], tuple[int, int]]
    R: np.ndarray
    T: np.ndarray
    P1: np.ndarray
    P2: np.ndarray
    baseline_m: float


def load_calibration(path: Path) -> StereoCalibration:
    doc = json.loads(path.read_text(encoding='utf-8'))
    stereo = doc.get('stereo')
    if not stereo:
        raise ValueError(f'No stereo extrinsics in {path}. Run Stage 3 solve first.')
    if not str(doc.get('status', '')).startswith('PROVISIONAL'):
        logging.warning('Unexpected calibration status: %s', doc.get('status'))
    if not bool(stereo.get('optimizer_success', False)):
        logging.warning('Stereo optimizer did not report success. Interpret results with care.')
    names = tuple(doc['board']['cameras'])
    if len(names) != 2 or names[0] == names[1]:
        raise ValueError('Calibration must identify two distinct cameras')
    intrinsic = doc['intrinsics']
    K, D, sizes = [], [], []
    for name in names:
        part = intrinsic[name]
        model = part.get('model', '')
        if model not in ('pinhole_free', 'pinhole_center'):
            raise ValueError(f'{name}: unsupported model for cv2.undistortPoints: {model!r}')
        k = np.asarray(part['K'], dtype=np.float64)
        d = np.asarray(part['D'], dtype=np.float64).reshape(-1, 1)
        size = tuple(map(int, part['image_size']))
        if k.shape != (3, 3) or d.size not in (4, 5, 8, 12, 14) or len(size) != 2:
            raise ValueError(f'{name}: invalid intrinsic format')
        if not np.isfinite(k).all() or not np.isfinite(d).all():
            raise ValueError(f'{name}: invalid intrinsic values')
        K.append(k)
        D.append(d)
        sizes.append(size)
    r = np.asarray(stereo['R'], np.float64).reshape(3, 3)
    t = np.asarray(stereo['T_m'], np.float64).reshape(3)
    if not np.isfinite(r).all() or not np.isfinite(t).all():
        raise ValueError('Invalid stereo R/T')
    if np.linalg.norm(r.T @ r - np.eye(3)) > 1e-2 or abs(np.linalg.det(r)-1.) > 1e-2:
        raise ValueError('Stereo R is not a valid rotation')
    baseline = float(np.linalg.norm(t))
    if not 0.05 < baseline < 100:
        raise ValueError(f'Suspicious baseline {baseline:.3f}m')
    p1 = np.concatenate([np.eye(3), np.zeros((3, 1))], axis=1)
    p2 = np.concatenate([r, t.reshape(3, 1)], axis=1)
    return StereoCalibration((str(names[0]), str(names[1])),
                             (K[0], K[1]), (D[0], D[1]),
                             (sizes[0], sizes[1]), r, t, p1, p2, baseline)


def _unit(x):
    norm = float(np.linalg.norm(x))
    if norm < 1e-8 or not math.isfinite(norm):
        return None
    return x / norm


def triangulate_joint(cal: StereoCalibration, uvA, uvB, max_error_px=12., min_parallax_deg=1.5):
    """Triangulate one matched 2D joint and validate parallax/depth/reprojection."""
    a = np.asarray(uvA, np.float64).reshape(1, 1, 2)
    b = np.asarray(uvB, np.float64).reshape(1, 1, 2)
    if not np.isfinite(a).all() or not np.isfinite(b).all():
        return None, None, 'nonfinite'
    try:
        an = cv2.undistortPoints(a, cal.K[0], cal.D[0]).reshape(2)
        bn = cv2.undistortPoints(b, cal.K[1], cal.D[1]).reshape(2)
        da = _unit(np.array([an[0], an[1], 1.], np.float64))
        db = _unit(cal.R.T @ np.array([bn[0], bn[1], 1.], np.float64))
        if da is None or db is None:
            return None, None, 'ray'
        # Angle between the camera rays (ignoring signs).
        parallax = math.degrees(math.acos(float(np.clip(abs(np.dot(da, db)), -1, 1))))
        if parallax < min_parallax_deg:
            return None, None, 'low_parallax'
        h = cv2.triangulatePoints(cal.P1, cal.P2, an.reshape(2, 1), bn.reshape(2, 1)).reshape(4)
        if abs(float(h[3])) < 1e-12 or not np.isfinite(h).all():
            return None, None, 'homogeneous'
        xyz = h[:3] / h[3]  # Camera A coordinates, metres (board calibration scale).
        xyzB = cal.R @ xyz + cal.T
        if xyz[2] <= 0.05 or xyzB[2] <= 0.05:
            return None, None, 'behind_camera'
        # Reject physically unreasonable distances to either camera; diagnostic cap only.
        if max(np.linalg.norm(xyz), np.linalg.norm(xyzB)) > 20:
            return None, None, 'too_far'
        predA, _ = cv2.projectPoints(xyz.reshape(1, 3), np.zeros(3), np.zeros(3), cal.K[0], cal.D[0])
        predB, _ = cv2.projectPoints(xyzB.reshape(1, 3), np.zeros(3), np.zeros(3), cal.K[1], cal.D[1])
        ea = float(np.linalg.norm(predA.reshape(2) - a.reshape(2)))
        eb = float(np.linalg.norm(predB.reshape(2) - b.reshape(2)))
        error = max(ea, eb)
        if not math.isfinite(error) or error > max_error_px:
            return None, error, 'reprojection'
        return xyz, error, 'ok'
    except cv2.error:
        return None, None, 'opencv'




class FastPoseProcessor(PoseProcessor):
    """Resize input for RTMPose, return keypoints in the ORIGINAL 1080p coordinate system.

    Camera acquisition mode and calibration are not changed.
    """
    def __init__(self, estimator, inference_width=1280):
        super().__init__(estimator)
        self.inference_width = int(inference_width)

    def process(self, packet):
        original = packet.image
        h, w = original.shape[:2]
        target_w = min(w, self.inference_width)
        target_h = max(1, int(round(h * target_w / w)))
        small = cv2.resize(original, (target_w, target_h), interpolation=cv2.INTER_AREA) if target_w < w else original.copy()
        t0 = time.perf_counter_ns()
        k, conf = self.estimator(small)
        end = time.perf_counter_ns()
        keypoints, scores = normalize_predictions(k, conf)
        keypoints = keypoints.copy()
        keypoints[:, :, 0] *= w / target_w
        keypoints[:, :, 1] *= h / target_h
        return PoseResult(packet, keypoints, scores, (end-t0)/1e6, end)


class HistoryPoseWorker(PoseWorker):
    """Retain recent pose observations and pair frames closest in acquisition time."""
    def __init__(self, manager, processor):
        super().__init__(manager, processor)
        self._histories = {c.name: deque(maxlen=16) for c in manager.configs}

    def history_snapshot(self):
        with self._lock:
            return {name: tuple(hist) for name, hist in self._histories.items()}

    def _run(self):
        self._state = 'RUNNING'
        try:
            while not self._stop.is_set():
                did_work = False
                for packet, status in self.manager.snapshots():
                    if self._stop.is_set():
                        break
                    if packet is None or status.state not in ('ONLINE', 'STALE'):
                        continue
                    if packet.sequence == self._last_sequences.get(packet.camera):
                        continue
                    if time.perf_counter_ns() - packet.received_ns > 600_000_000:
                        continue
                    self._last_sequences[packet.camera] = packet.sequence
                    result = self.processor.process(packet)
                    did_work = True
                    with self._lock:
                        self._results[packet.camera] = result
                        self._histories[packet.camera].append(result)
                        self._infer_times.setdefault(packet.camera, deque(maxlen=30)).append(result.finished_ns)
                if not did_work:
                    self._stop.wait(.008)
        except Exception as exc:
            logging.exception('Stage 4 inference error')
            with self._lock:
                self._error = f'{type(exc).__name__}: {exc}'
                self._state = 'ERROR'
        else:
            with self._lock:
                self._state = 'STOPPED'


def choose_temporal_pair(history, cal, max_age_ms, max_skew_ms):
    """Closest available receive-time pair; NOT hardware camera synchronization."""
    aa = history.get(cal.names[0], ())
    bb = history.get(cal.names[1], ())
    if not aa or not bb:
        return None, 'WAITING FOR POSES'
    now = time.perf_counter_ns()
    valid_a = [p for p in aa if (now-p.packet.received_ns)/1e6 < max_age_ms and len(p.keypoints)==1]
    valid_b = [p for p in bb if (now-p.packet.received_ns)/1e6 < max_age_ms and len(p.keypoints)==1]
    if not valid_a or not valid_b:
        return None, f'NO FRESH SINGLE-PERSON PAIR (A={len(valid_a)} B={len(valid_b)})'
    pairs = [(abs(a.packet.received_ns-b.packet.received_ns)/1e6, a, b)
             for a in valid_a for b in valid_b]
    eligible = [p for p in pairs if p[0] <= max_skew_ms]
    if not eligible:
        min_skew = min(p[0] for p in pairs)
        return None, f'UNSYNCED min {min_skew:.0f}ms > {max_skew_ms:.0f}ms'
    # Prefer the freshest acceptable pair; secondary sort by smaller skew.
    skew, a, b = max(eligible, key=lambda t: (max(t[1].packet.received_ns,t[2].packet.received_ns), -t[0]))
    for p, size in ((a,cal.sizes[0]),(b,cal.sizes[1])):
        h,w = p.packet.image.shape[:2]
        if (w,h)!=size:
            return None, f'RESOLUTION MISMATCH {p.packet.camera}: {(w,h)} != {size}'
    return (a,b), f'PAIR {skew:.0f}ms (software timestamps)'


def reconstruct_detailed(pair, cal, conf_threshold, error_threshold):
    a,b = pair
    points, errors, details = {}, {}, {}
    for idx, name in JOINTS.items():
        ca,cb = float(a.scores[0,idx]), float(b.scores[0,idx])
        if ca < conf_threshold or cb < conf_threshold:
            reason='A LOW' if ca<conf_threshold else 'B LOW'
            if ca < conf_threshold and cb < conf_threshold: reason='A+B LOW'
            details[idx]=(ca,cb,reason)
            continue
        xyz,err,reason=triangulate_joint(cal,a.keypoints[0,idx],b.keypoints[0,idx],max_error_px=error_threshold)
        if xyz is not None:
            points[idx],errors[idx]=xyz,err
            details[idx]=(ca,cb,f'OK err {err:.1f}px')
        else:
            details[idx]=(ca,cb,reason+(' %.1fpx'%err if err is not None else ''))
    return points,errors,details


def arm_missing_reason(side, points, axis_status='NOT READY', room_ready=False):
    """Only same-side shoulder + wrist are mandatory for arm elevation.

    The elbow is optional (needed only for the extension metric).
    Torso orientation can be held briefly from recent good frames.
    """
    sh, _, wr = ARMS[side]
    missing = [JOINTS[k] for k in (sh, wr) if k not in points]
    if missing:
        return 'missing: ' + ', '.join(missing)
    if not room_ready and (axis_status == 'NOT READY' or axis_status == 'EXPIRED'):
        return 'missing: recent torso axis (stand with shoulders and hips visible)'
    return 'shoulder+wrist OK; elbow optional'


def pair_poses(results, cal, max_age_ms, max_skew_ms):
    a = results.get(cal.names[0])
    b = results.get(cal.names[1])
    if a is None or b is None:
        return None, 'WAITING FOR POSES'
    now = time.perf_counter_ns()
    for p in (a, b):
        if (now - p.packet.received_ns) / 1e6 > max_age_ms:
            return None, 'STALE POSE'
        if len(p.keypoints) != 1:
            return None, f'NEED ONE PERSON PER CAMERA ({len(a.keypoints)}/{len(b.keypoints)})'
    skew_ms = abs(a.packet.received_ns-b.packet.received_ns)/1e6
    if skew_ms > max_skew_ms:
        return None, f'UNSYNCED {skew_ms:.0f}ms'
    for p, size in ((a, cal.sizes[0]), (b, cal.sizes[1])):
        h, w = p.packet.image.shape[:2]
        if (w, h) != size:
            return None, f'RESOLUTION MISMATCH {p.packet.camera}: {(w,h)} != {size}'
    return (a, b), f'SYNC {skew_ms:.0f}ms'


def reconstruct(pair, cal, conf_threshold, error_threshold):
    a, b = pair
    points, errors = {}, {}
    stats = {'low_confidence': 0, 'geometry_rejected': 0}
    for index in JOINTS:
        if min(float(a.scores[0, index]), float(b.scores[0, index])) < conf_threshold:
            stats['low_confidence'] += 1
            continue
        xyz, error, reason = triangulate_joint(cal, a.keypoints[0, index], b.keypoints[0, index],
                                               max_error_px=error_threshold)
        if xyz is None:
            stats['geometry_rejected'] += 1
        else:
            points[index] = xyz
            errors[index] = error
    return points, errors, stats


def body_axes(points):
    """Body-relative right/up/forward axes; NOT room/world axes."""
    if any(i not in points for i in (5, 6, 11, 12)):
        return None
    mid_sh = .5*(points[5]+points[6])
    mid_hip = .5*(points[11]+points[12])
    up = _unit(mid_sh-mid_hip)
    right_vec = points[6]-points[5]
    if up is None:
        return None
    right = _unit(right_vec - np.dot(right_vec, up)*up)
    if right is None:
        return None
    forward = _unit(np.cross(right, up))
    if forward is None:
        return None
    return right, up, forward


class FixedRoomFrame:
    """One-time, camera-A-fixed frame, NOT continually rotating with the user.

    The reference up/right vectors are averaged from stable torso observations.
    Both shoulders and hips must be reconstructed, with >=3 binocular joints.
    After locking, the frame is kept unchanged across body rotations, torso
    occlusion, and arm motion. Press C to reset and calibrate again.

    IMPORTANT: upright human posture is only an *approximate* room vertical.
    """
    def __init__(self, required=14):
        self.required=max(5, int(required))
        self.reset()

    def reset(self):
        self.samples=[]
        self.axes=None
        self.status='WAITING FOR STANDING PERSON'

    def update(self, points, meta):
        if self.axes is not None:
            return self.axes, self.status
        torso=(5,6,11,12)
        if any(k not in points for k in torso):
            self.status=f'CALIBRATING {len(self.samples)}/{self.required} | need both shoulders + hips'
            return None,self.status
        # Avoid anchoring the whole room to an unstable, model-only pelvis.
        stereo=sum(meta.get(k,{}).get('state')=='STEREO' for k in torso)
        if stereo<3 or any(meta.get(k,{}).get('state')=='PRED' for k in torso):
            self.status=f'CALIBRATING {len(self.samples)}/{self.required} | need 3+ stereo torso points'
            return None,self.status
        axes=body_axes(points)
        if axes is None:
            return None,self.status
        right,up,_=axes
        shoulder_width=float(np.linalg.norm(points[6]-points[5]))
        torso_len=float(np.linalg.norm((points[5]+points[6]-points[11]-points[12])*.5))
        if not (.20<shoulder_width<.66 and .25<torso_len<.85):
            self.status=f'CALIBRATING {len(self.samples)}/{self.required} | uncertain torso geometry'
            return None,self.status
        if self.samples:
            r0=_unit(np.mean([v[0] for v in self.samples],axis=0))
            u0=_unit(np.mean([v[1] for v in self.samples],axis=0))
            if (r0 is None or u0 is None or
                    np.dot(right,r0)<math.cos(math.radians(22)) or
                    np.dot(up,u0)<math.cos(math.radians(14))):
                # Keep only the new candidate, rather than averaging rotations
                # of the body into a false, constantly drifting room frame.
                self.samples.clear()
        self.samples.append((right.copy(),up.copy()))
        self.status=f'CALIBRATING {len(self.samples)}/{self.required} | stand upright and hold still'
        if len(self.samples)<self.required:
            return None,self.status
        up=_unit(np.mean([v[1] for v in self.samples],axis=0))
        right_mean=np.mean([v[0] for v in self.samples],axis=0)
        right=_unit(right_mean-(right_mean@up)*up)
        forward=_unit(np.cross(right,up)) if right is not None else None
        if any(v is None for v in (up,right,forward)):
            self.reset()
            return None,self.status
        self.axes=(right,up,forward)
        self.status='LOCKED | fixed after initial upright pose (C: recalibrate)'
        return self.axes,self.status


class PersistentRoomFrame(FixedRoomFrame):
    """Store the *same* room axes across restarts, in camera-A coordinates.

    Fingerprint exact stereo calibration bytes to avoid applying stale axes to
    a different calibration. Press C to replace the file only *after* another
    successful reference capture. An interrupted recalibration leaves the last
    known-good file intact.
    """
    def __init__(self, required, calibration_file, reference_file=None, force_new=False):
        self.calibration_path = Path(calibration_file)
        self.reference_path = (Path(reference_file) if reference_file else
                               self.calibration_path.with_name('room_reference.json'))
        self.fingerprint = hashlib.sha256(self.calibration_path.read_bytes()).hexdigest()
        super().__init__(required=required)
        if not force_new:
            self._restore()
        else:
            print('ROOM: --reset-room-reference; ignoring saved reference for this session.', flush=True)

    def _restore(self):
        if not self.reference_path.exists():
            print(f'ROOM: no saved reference at {self.reference_path}; calibrating once.', flush=True)
            return
        try:
            doc = json.loads(self.reference_path.read_text(encoding='utf-8'))
            if doc.get('schema_version') != 1:
                raise ValueError('unsupported schema version')
            if doc.get('calibration_sha256') != self.fingerprint:
                raise ValueError('Stage 3 calibration changed: saved axes cannot be reused safely')
            raw = doc['axes_camera_A']
            r0 = np.asarray(raw['right'], dtype=np.float64).reshape(3)
            u0 = np.asarray(raw['up'], dtype=np.float64).reshape(3)
            f0 = np.asarray(raw['forward'], dtype=np.float64).reshape(3)
            if not (np.all(np.isfinite(r0)) and np.all(np.isfinite(u0)) and
                    np.all(np.isfinite(f0))):
                raise ValueError('nonfinite room axes')
            if not all(0.98 < float(np.linalg.norm(v)) < 1.02 for v in (r0,u0,f0)):
                raise ValueError('unit length of saved room axes is invalid')
            if max(abs(float(r0 @ u0)), abs(float(r0 @ f0)), abs(float(u0 @ f0))) > 0.04:
                raise ValueError('saved axes are not perpendicular')
            r = _unit(r0)
            u = _unit(u0 - float(u0 @ r)*r)
            f = _unit(np.cross(r, u))
            if r is None or u is None or f is None or float(f @ f0) < 0.995:
                raise ValueError('saved frame is not right handed')
            self.axes = (r,u,f)
            self.status = 'LOCKED | RESTORED SAVED ROOM FRAME (C: overwrite)'
            print(f'ROOM: restored unchanged room axes from {self.reference_path}', flush=True)
        except (OSError, ValueError, KeyError, TypeError, json.JSONDecodeError) as e:
            print(f'ROOM: saved reference rejected ({e}); calibrating a NEW one.', flush=True)

    def _save(self):
        ref = self.axes
        assert ref is not None
        doc = {
            'schema_version': 1,
            'calibration_sha256': self.fingerprint,
            'axes_coordinate_system': 'camera_A_3d_metres',
            'explanation': 'Do not reuse after physical camera movement or Stage 3 recalibration.',
            'axes_camera_A': {key: [float(x) for x in vec]
                              for key, vec in zip(('right','up','forward'), ref)},
        }
        temp = self.reference_path.with_name(self.reference_path.name + '.tmp')
        try:
            self.reference_path.parent.mkdir(parents=True, exist_ok=True)
            temp.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
            os.replace(temp, self.reference_path)
            self.status = 'LOCKED | SAVED ROOM FRAME (C: overwrite)'
            print(f'ROOM: saved persistent room axes to {self.reference_path}', flush=True)
        except OSError as e:
            self.status = 'LOCKED | SAVE FAILED (check console)'
            print(f'WARNING ROOM: reference works this session, but could not save it: {e}', flush=True)

    def update(self, points, meta):
        previous = self.axes is not None
        axes, status = super().update(points, meta)
        if not previous and axes is not None:
            self._save()
        return self.axes, self.status



class TemporalBodyAxes:
    """Use observed torso axes, retaining them briefly across pose dropouts.

    Holding axes does NOT estimate the room's vertical. During fast torso rotation
    a held axis is less trustworthy, so the status is shown explicitly.
    """
    def __init__(self, hold_s=2.5, smooth=0.30):
        self.hold_ns = int(float(hold_s) * 1e9)
        self.smooth = float(smooth)
        self.up = None
        self.right = None
        self.up_time_ns = None
        self.right_time_ns = None

    def _blend(self, previous, observed):
        if previous is None:
            return observed.copy()
        if float(np.dot(previous, observed)) < 0:
            # A 180-degree instantaneous flip is likely a mismatched left/right joint.
            # Keep the prior direction for this frame instead of poisoning the cache.
            return previous.copy()
        out = _unit((1.-self.smooth)*previous + self.smooth*observed)
        return out if out is not None else previous.copy()

    def update(self, points, at_ns):
        # Torso up requires both shoulder and both hip landmarks. A single hip
        # is a biased estimate of the center of the pelvis, so don't update from it.
        full = body_axes(points)
        if full is not None:
            right, up, _ = full
            self.up = self._blend(self.up, up)
            self.up_time_ns = at_ns
        # Shoulder-to-shoulder axis is independently observable, even if hips drop.
        if all(k in points for k in (5, 6)) and self.up is not None:
            observed = points[6]-points[5]
            observed = _unit(observed - np.dot(observed, self.up)*self.up)
            if observed is not None:
                self.right = self._blend(self.right, observed)
                self.right_time_ns = at_ns
        if self.up is None or self.right is None:
            return None, 'NOT READY', None
        oldest = min(self.up_time_ns, self.right_time_ns)
        age_ns = max(0, at_ns-oldest)
        if age_ns > self.hold_ns:
            return None, 'EXPIRED', age_ns/1e9
        # Keep axes orthogonal after smoothing.
        right = _unit(self.right - np.dot(self.right, self.up)*self.up)
        forward = _unit(np.cross(right, self.up)) if right is not None else None
        if right is None or forward is None:
            return None, 'NOT READY', None
        if age_ns < 200_000_000:
            status = 'LIVE'
        else:
            status = 'HELD'
        return (right, self.up.copy(), forward), status, age_ns/1e9


def arm_metrics_flexible(points, axes, room_axes=None):
    """Calculate body-relative and camera-fixed arm orientations independently.

    ROOM AZ uses the one-time room_axes (right, up, forward) and remains stable
    as the participant turns. BODY AZ intentionally rotates WITH the torso.
    If the arm is almost vertical its projected horizontal direction has no
    robust azimuth; the angle is explicitly None rather than being invented.
    """
    if axes is None and room_axes is None:
        return {}
    result={}
    for side,(sh,el,wr) in ARMS.items():
        if sh not in points or wr not in points:
            continue
        v=np.asarray(points[wr]-points[sh],np.float64)
        distance=float(np.linalg.norm(v))
        if not 0.20<=distance<=1.10:
            continue
        u=v/distance
        az_body=elevation_body=None
        if axes is not None:
            right,up,forward=axes
            elevation_body=math.degrees(math.asin(float(np.clip(u@up,-1.,1.))))
            h=u-(u@up)*up
            if np.linalg.norm(h)>=.15:
                az_body=(math.degrees(math.atan2(float(u@forward),float(u@right)))+360.)%360.
        az_room=elevation_room=None
        if room_axes is not None:
            right0,up0,forward0=room_axes
            elevation_room=math.degrees(math.asin(float(np.clip(u@up0,-1.,1.))))
            horizontal=u-(u@up0)*up0
            if np.linalg.norm(horizontal)>=.15:
                # 0 is the initial forward direction, +90 initial right.
                az_room=(math.degrees(math.atan2(float(u@right0),float(u@forward0)))+360.)%360.
        extension=None
        if el in points:
            upper=float(np.linalg.norm(points[el]-points[sh]))
            lower=float(np.linalg.norm(points[wr]-points[el]))
            if upper>.04 and lower>.04:
                extension=float(np.clip(distance/(upper+lower),0.,1.))
        result[side]={
            'azimuth_body_deg':az_body,
            'elevation_body_deg':elevation_body,
            'azimuth_room_deg':az_room,
            'elevation_room_deg':elevation_room,
            'extension':extension,
            'wrist_xyz_A_m':points[wr].tolist(),
            'shoulder_wrist_m':distance,
        }
    return result



class RecentJointMemory:
    """Briefly bridge independent joint dropouts in camera-A 3D coordinates.

    Only validated triangulated points enter the cache. Reused joints are not
    classified as *new* reliable 3D detections.
    """
    def __init__(self, hold_s=0.20):
        self.hold_ns = round(float(hold_s)*1e9)
        self.samples = {}  # joint index -> (3D XYZ, observation timestamp)

    def update(self, points, at_ns):
        # Reject data going backward in time (candidate frame-pair selection can
        # sometimes jump to an older frame when a faster camera runs ahead).
        for idx, xyz in points.items():
            old = self.samples.get(idx)
            if old is None or at_ns >= old[1]:
                self.samples[idx] = (np.asarray(xyz, dtype=np.float64).copy(), at_ns)
        merged = dict(points)
        reused = set()
        for idx,(xyz,observed_ns) in list(self.samples.items()):
            age = at_ns - observed_ns
            if age > self.hold_ns:
                del self.samples[idx]
            elif idx not in merged and age >= 0:
                merged[idx] = xyz.copy()
                reused.add(idx)
        return merged, reused


class StableArmOutputs:
    """Smooth genuine 3D angles and explicitly label temporary holds.

    LIVE: fresh binocular shoulder + wrist, fresh torso orientation.
    ESTIMATED: an individual joint or torso axis was briefly reused.
    HELD: no new arm angle; the last result is displayed unchanged for a
          bounded period, never presented as newly tracked.
    LOST:  no current angle after hold timeout.
    """
    def __init__(self, hold_s=0.65, smooth_s=0.12, live_window_s=0.30):
        self.hold_ns = round(float(hold_s)*1e9)
        self.live_ns = round(float(live_window_s)*1e9)
        self.smooth_s = float(smooth_s)
        self.prev = {}

    @staticmethod
    def _circular_lerp(a, b, frac):
        if a is None or b is None:
            return b
        change = ((float(b)-float(a)+180.)%360.)-180.
        return (float(a)+frac*change)%360.

    def update(self, fresh, labels, observation_ns):
        for side, new in fresh.items():
            last = self.prev.get(side)
            if last is not None and observation_ns < last['sample_ns']:
                continue  # Do not replace a fresh result with an older camera-pair sample.
            if last is None or observation_ns-last['sample_ns'] > self.hold_ns:
                filtered = dict(new)
            else:
                dt = max(0., (observation_ns-last['sample_ns'])/1e9)
                a = 1.-math.exp(-dt/max(self.smooth_s, 1e-5))
                a = max(0.06, min(1., a))
                previous = last['value']
                filtered = dict(new)
                for name in ('elevation_body_deg','elevation_room_deg','shoulder_wrist_m'):
                    if new.get(name) is not None and previous.get(name) is not None:
                        filtered[name] = (1.-a)*float(previous[name]) + a*float(new[name])
                for name in ('azimuth_body_deg','azimuth_room_deg'):
                    filtered[name] = self._circular_lerp(previous.get(name), new.get(name), a)
                if new.get('extension') is not None and previous.get('extension') is not None:
                    filtered['extension'] = (1.-a)*float(previous['extension'])+a*float(new['extension'])
            self.prev[side] = {'value':filtered, 'sample_ns':observation_ns, 'source':labels.get(side,'ESTIMATED')}

    def snapshot(self, now_ns):
        out={}
        for side in ARMS:
            rec = self.prev.get(side)
            if rec is None:
                continue
            age_ns = max(0, now_ns-rec['sample_ns'])
            if age_ns > self.hold_ns:
                # Never display an outdated arm as genuinely tracked.
                continue
            metric = dict(rec['value'])
            metric['tracking_state'] = rec['source'] if age_ns <= self.live_ns else 'HELD'
            metric['measurement_age_s'] = round(age_ns/1e9, 3)
            out[side]=metric
        return out


# -------------------- Stage 4 v7: structural 3D estimation --------------------
# Each frame solves a *joint* robust optimization rather than treating every
# point as an independent two-camera DLT measurement.  This requires scipy.
try:
    from scipy.optimize import least_squares
except ImportError as exc:
    raise RuntimeError('Stage 4 v6 needs scipy: .\\.venv\\Scripts\\python.exe -m pip install scipy') from exc

from collections import defaultdict

# COCO skeleton edges: index pairs, initial anatomical length in metres,
# broad *plausible* interval for calibration sanity checks.
BONES = {
    (5, 7):  (.29, .16, .48),  # left upper arm
    (7, 9):  (.27, .15, .45),  # left forearm
    (6, 8):  (.29, .16, .48),
    (8, 10): (.27, .15, .45),
    (5, 6):  (.37, .20, .66),  # shoulders
    (11, 12):(.30, .16, .62), # pelvis
    (5, 11): (.48, .24, .85), # torso side
    (6, 12): (.48, .24, .85),
}


def align_pose_pair(pair, histories, max_extrap_ms=55.0):
    """Align 2D detections to the pair's middle capture *receive* timestamp.

    Uses a short motion estimate from consecutive observations of each camera.
    No claim of camera-shutter synchronization is made.  When 2D history is
    inadequate it leaves the observation untouched and marks it as such.
    """
    from types import SimpleNamespace
    at_ns = (pair[0].packet.received_ns + pair[1].packet.received_ns) // 2
    aligned, used = [], []
    for pose in pair:
        cur_ns = pose.packet.received_ns
        delta_s = (at_ns-cur_ns)/1e9
        past = [p for p in histories.get(pose.packet.camera, ())
                if len(p.keypoints) == 1 and p.packet.received_ns < cur_ns
                and p.packet.sequence != pose.packet.sequence]
        if not past or abs(delta_s) > max_extrap_ms / 1000.:
            aligned.append(pose)
            used.append(False)
            continue
        prev = max(past, key=lambda p: p.packet.received_ns)
        step_s = (cur_ns-prev.packet.received_ns)/1e9
        if not .018 <= step_s <= .250:
            aligned.append(pose)
            used.append(False)
            continue
        xy = np.asarray(pose.keypoints, np.float64).copy()
        shift = ((xy - np.asarray(prev.keypoints, np.float64)) / step_s) * delta_s
        # Bound extrapolation under violent 2D detector jumps.
        sizes = np.linalg.norm(shift, axis=2, keepdims=True)
        shift *= np.minimum(1., 85./np.maximum(sizes, 1.e-9))
        good = np.minimum(pose.scores, prev.scores) >= .30
        xy[good] += shift[good]
        # Aligned coordinates keep current RTMPose scores, but never raise them.
        aligned.append(SimpleNamespace(packet=pose.packet, keypoints=xy,
                                       scores=pose.scores, finished_ns=pose.finished_ns))
        used.append(True)
    return (aligned[0], aligned[1]), at_ns, used


class StructuralStereoTracker:
    """Constrained multi-view fitting, confidence-based outlier rejection, and
    bounded 3D velocity prediction.  All 3D points are camera-A metres.

    Source labels:
      STEREO   two views agree with the fitted joint and geometry
      MONO     one valid camera observation anchored by prior 3D geometry
      PRED     prediction only (strictly time-limited, never 'reliable')
    """
    def __init__(self, cal, confidence=.40, max_reprojection=14.,
                 prediction_horizon_s=.24, max_nfev=18):
        self.cal=cal
        self.confidence=float(confidence)
        self.max_reprojection=float(max_reprojection)
        self.horizon=float(prediction_horizon_s)
        self.max_nfev=int(max_nfev)
        self.last={}  # joint -> (xyz, velocity, capture_ns)
        self.bone_samples=defaultdict(lambda: deque(maxlen=35))
        self.last_time_ns=-1
        self.last_meta={}
        self._focal=np.array([[cal.K[0][0,0],cal.K[0][1,1]],
                              [cal.K[1][0,0],cal.K[1][1,1]]],np.float64)

    def _measurements(self, pair):
        """Distortion-corrected normalized rays; scaled to pseudo pixels for
        model-based fitting.  Distortion handled only at input/output.
        """
        uv,score=[],[]
        for c,pose in enumerate(pair):
            raw=np.asarray(pose.keypoints[0],np.float64)
            norm=cv2.undistortPoints(raw.reshape(-1,1,2),self.cal.K[c],self.cal.D[c]).reshape(-1,2)
            uv.append(norm*self._focal[c])
            score.append(np.asarray(pose.scores[0],np.float64))
        return np.stack(uv),np.stack(score)

    def _project(self, xyz, cam):
        q=xyz if cam==0 else xyz@self.cal.R.T+self.cal.T
        z=np.maximum(q[:,2:3],.001)
        return (q[:,:2]/z)*self._focal[cam]

    def _prediction(self, idx, time_ns):
        last=self.last.get(idx)
        if last is None:
            return None
        pos,vel,ts=last
        dt=(time_ns-ts)/1e9
        if dt < -0.01 or dt > self.horizon:
            return None
        dt=max(0.,dt)
        return pos+vel*dt

    def _bone_length(self, edge):
        default,lo,hi=BONES[edge]
        buf=self.bone_samples[edge]
        if len(buf)>=5:
            value=float(np.median(np.asarray(buf)))
            return float(np.clip(value,lo,hi)), .045
        return default, .13

    def _seed(self, ids, pair, uv, score, timestamp_ns):
        candidate={}
        fresh_seed={}
        for j in ids:
            prior=self._prediction(j,timestamp_ns)
            if prior is not None:
                candidate[j]=prior
            if min(score[:,j]) < self.confidence:
                continue
            xyz,err,_=triangulate_joint(self.cal,pair[0].keypoints[0,j],
                                        pair[1].keypoints[0,j],max_error_px=32.)
            if xyz is not None and np.linalg.norm(xyz)<20. and np.isfinite(xyz).all():
                fresh_seed[j]=(xyz,float(err))
                # If both cameras fit very well, allow a new large arm motion.
                if prior is None or err<7. or np.linalg.norm(xyz-prior)<.25:
                    candidate[j]=xyz
        return candidate,fresh_seed

    def update(self, pair, at_ns):
        if at_ns <= self.last_time_ns:
            return {}, {}, {}, {}, 'OUT-OF-ORDER PAIR'
        self.last_time_ns=at_ns
        uv,scores=self._measurements(pair)
        ids=list(JOINTS)
        candidate,seed=self._seed(ids,pair,uv,scores,at_ns)
        missing_details={}
        for j in ids:
            ca,cb=float(scores[0,j]),float(scores[1,j])
            if j not in candidate:
                missing_details[j]=(ca,cb,'NO 3D SEED; need 2-view match')
        # A previous valid 3D location is essential for single-view tracking.
        # Never invent depth from an uninitialized, single-camera observation.
        if not candidate:
            return {},{},missing_details,{},'WAITING FOR CONSISTENT STEREO SEED'
        active=sorted(candidate)
        index={j:i for i,j in enumerate(active)}
        start=np.stack([candidate[j] for j in active]).astype(np.float64)
        priors={j:self._prediction(j,at_ns) for j in active}
        measured={(c,j): (uv[c,j],float(scores[c,j]))
                  for c in (0,1) for j in active
                  if scores[c,j]>=self.confidence and np.isfinite(uv[c,j]).all()}

        # Reject a grossly inconsistent observation if the *other* camera and
        # the historical 3D skeleton agree.  This catches swaps and occlusions
        # even when RTMPose erroneously gives them high confidence.
        rejected=set()
        for j in active:
            p=priors[j]
            if p is None or (0,j) not in measured or (1,j) not in measured:
                continue
            discrepancy=[np.linalg.norm(measured[c,j][0]-self._project(p.reshape(1,3),c)[0])
                         for c in (0,1)]
            good,bad=(0,1) if discrepancy[0]<discrepancy[1] else (1,0)
            if discrepancy[bad] > 65. and discrepancy[bad] > max(2.0*discrepancy[good],
                                                                  discrepancy[good]+45.):
                rejected.add((bad,j))
                del measured[(bad,j)]
        edges=[e for e in BONES if e[0] in index and e[1] in index]
        data=[(c,index[j],np.asarray(p,dtype=np.float64),
               3.0/max(.52,min(1.,sc)),j) for (c,j),(p,sc) in measured.items()]
        predicted_items=[]
        for j in active:
            if priors[j] is None:
                continue
            prev=self.last[j]
            dt=max(0.,(at_ns-prev[2])/1e9)
            vel=np.linalg.norm(prev[1])
            # Motion prior softens when we have excellent, but fast-moving,
            # *independent* two-view measurements.
            seed_dist=np.linalg.norm(seed[j][0]-priors[j]) if j in seed else 0.
            sigma=.055+min(.24,dt*(.45+.65*vel))
            if j in seed and seed[j][1]<7. and seed_dist>.18:
                sigma=max(sigma,.20)
            predicted_items.append((index[j],priors[j],sigma))

        def residual(flat):
            X=flat.reshape(-1,3)
            proj0=self._project(X,0)
            proj1=self._project(X,1)
            res=[]
            for c,i,target,sigma,_ in data:
                delta=(proj0[i] if c==0 else proj1[i])-target
                res.extend(delta/sigma)
            for i,p,sigma in predicted_items:
                res.extend((X[i]-p)/sigma)
            for e in edges:
                expected,sigma=self._bone_length(e)
                d=np.linalg.norm(X[index[e[0]]]-X[index[e[1]]])
                res.append((d-expected)/sigma)
            # Smooth barrier for physical front-of-camera depth; prevents the
            # optimizer from using a negative-depth solution.
            za=X[:,2]
            zb=(X@self.cal.R.T+self.cal.T)[:,2]
            res.extend(10.*np.minimum(za-.1,0.))
            res.extend(10.*np.minimum(zb-.1,0.))
            return np.asarray(res,np.float64)

        if len(data)<2:
            return {},{},missing_details,{},'INSUFFICIENT 2D OBSERVATIONS'
        try:
            sol=least_squares(residual,start.ravel(),loss='soft_l1',f_scale=2.0,
                              max_nfev=self.max_nfev,ftol=2e-3,xtol=2e-3,gtol=2e-3)
            fitted=sol.x.reshape(-1,3)
            if not np.isfinite(fitted).all():
                raise ValueError('Nonfinite optimization output')
        except (ValueError,RuntimeError,np.linalg.LinAlgError) as exc:
            return {},{},missing_details,{},f'OPTIMIZATION FAILED: {type(exc).__name__}'
        if not np.isfinite(fitted).all():
            return {},{},missing_details,{},'OPTIMIZATION NONFINITE'

        # Report true *distorted image-space* reprojection errors, not the
        # pseudo-pixel coordinates used in the distortion-corrected solver.
        raw0=np.asarray(pair[0].keypoints[0],np.float64)
        raw1=np.asarray(pair[1].keypoints[0],np.float64)
        xyz_b=fitted @ self.cal.R.T + self.cal.T
        proj0=cv2.projectPoints(fitted,np.zeros(3),np.zeros(3),
                                self.cal.K[0],self.cal.D[0])[0].reshape(-1,2)
        proj1=cv2.projectPoints(xyz_b,np.zeros(3),np.zeros(3),
                                self.cal.K[1],self.cal.D[1])[0].reshape(-1,2)
        points,errors,meta,details={},{},{},dict(missing_details)
        for j in active:
            i=index[j]
            X=fitted[i]
            xb=self.cal.R@X+self.cal.T
            ca,cb=[float(scores[c,j]) for c in (0,1)]
            if min(X[2],xb[2])<.15 or max(np.linalg.norm(X),np.linalg.norm(xb))>20.:
                details[j]=(ca,cb,'BAD DEPTH')
                continue
            errs={}
            usable=[]
            for c in (0,1):
                if (c,j) not in measured:
                    continue
                err=float(np.linalg.norm((proj0 if c==0 else proj1)[i]-(raw0 if c==0 else raw1)[j]))
                errs[c]=err
                if err<self.max_reprojection:
                    usable.append(c)
            prior=priors[j]
            if len(usable)==2:
                state='STEREO'
            elif len(usable)==1 and prior is not None:
                state='MONO'
            elif len(usable)==0 and prior is not None:
                state='PRED'
            else:
                details[j]=(ca,cb,'BAD FIT '+str({c:round(v) for c,v in errs.items()}))
                continue
            # A monocular point only comes from a bounded recent 3D history.
            # Avoid drifting through occlusion for arbitrary time.
            if state=='PRED':
                last_ns=self.last[j][2]
                if (at_ns-last_ns)/1e9 > .16:
                    details[j]=(ca,cb,'PRED EXPIRED')
                    continue
            worst=max((errs[c] for c in usable),default=float('nan'))
            points[j]=X.copy()
            if usable:
                errors[j]=worst
            meta[j]={
                'state':state,
                'reprojection_A_px':round(errs[0],1) if 0 in errs else None,
                'reprojection_B_px':round(errs[1],1) if 1 in errs else None,
                'camera_A_used':bool(0 in usable),
                'camera_B_used':bool(1 in usable),
                'rejected_views':['A' if c==0 else 'B' for c,k in rejected if k==j],
            }
            detail=f'{state} '+('A+B' if len(usable)==2 else
                    ('A' if usable==[0] else 'B' if usable==[1] else 'motion'))
            if usable:
                detail+=f' err {worst:.0f}px'
            details[j]=(ca,cb,detail)

        # Guard edge lengths prior to updating learned anatomical dimensions.
        # 3D samples enter adaptive anthropometry only when *both* end points
        # have independent validated observations in both cameras.
        for edge,(initial,low,high) in BONES.items():
            a,b=edge
            if a in points and b in points and meta[a]['state']=='STEREO' and meta[b]['state']=='STEREO':
                length=float(np.linalg.norm(points[a]-points[b]))
                if low<=length<=high and errors[a]<8. and errors[b]<8.:
                    self.bone_samples[edge].append(length)

        # Temporal state update: prediction-only joints must NOT refresh the
        # observation timestamp, otherwise an occluded joint persists forever.
        for j,X in points.items():
            state=meta[j]['state']
            if state=='PRED':
                continue
            old=self.last.get(j)
            vel=np.zeros(3,np.float64)
            if old is not None:
                dt=(at_ns-old[2])/1e9
                if 0.005<dt<.4:
                    raw=(X-old[0])/dt
                    speed=float(np.linalg.norm(raw))
                    if speed>3.5: raw*=3.5/speed
                    vel=.50*raw+.50*old[1]
            # MONO is explicitly model-anchored, so update its velocity much
            # less aggressively to avoid amplifying single-view depth drift.
            if state=='MONO' and old is not None:
                vel=.30*vel+.70*old[1]
            self.last[j]=(X.copy(),vel,at_ns)
        self.last_meta=meta
        return points,errors,details,meta, f'OPT {sol.nfev} evals  {len(rejected)} outlier view(s)'


def fit_frame(frame, width, height):
    fh, fw = frame.shape[:2]
    s = min(width / fw, height / fh)
    iw, ih = max(1, round(fw*s)), max(1, round(fh*s))
    return cv2.resize(frame, (iw, ih), interpolation=cv2.INTER_AREA if s<1 else cv2.INTER_LINEAR)


def draw_screen(snaps, poses, rates, points, errors, arms, state, cal, threshold, details, infer_width, axis_status, axis_age_s, reused_joints, room_status='WAITING'):

    canvas = np.full((H, W, 3), BG, np.uint8)
    put(canvas, f'STAGE 4 v12 MULTI OSC |  baseline {cal.baseline_m:.3f}m | infer width {infer_width}px | Q quit  S save', 18, 28, .65)
    put(canvas, state, 18, 58, .58, GOOD if state.startswith(('PAIR','SYNC')) else WARN, 2)
    for i, (packet, st) in enumerate(snaps):
        x = 12 + i*640
        put(canvas, f'{st.camera}: CAP {st.fps_measured:.1f}fps  POSE {rates.get(st.camera,0.):.1f}fps', x, 90, .57,
            GOOD if st.state == 'ONLINE' and st.fps_measured>=10 else WARN)
        if packet is None:
            put(canvas, 'NO VIDEO', x+30, 260, .7, WARN)
            continue
        img = fit_frame(packet.image, 610, 350)
        pose = poses.get(st.camera)
        if (pose is not None and len(pose.keypoints) >= 1 and
                abs(packet.received_ns-pose.packet.received_ns)/1e6 < 120):
            # Draw skeleton at preview resolution; avoid copying/drawing 1080p frames.
            scale_x = img.shape[1]/packet.image.shape[1]
            scale_y = img.shape[0]/packet.image.shape[0]
            pts = pose.keypoints.copy()
            pts[:,:,0] *= scale_x
            pts[:,:,1] *= scale_y
            from types import SimpleNamespace
            img = draw_pose(img, SimpleNamespace(keypoints=pts, scores=pose.scores), threshold)
        h, w = img.shape[:2]
        canvas[110:110+h, x+(610-w)//2:x+(610-w)//2+w] = img
    put(canvas, f'3D FIT {len(points)}/{len(JOINTS)} joints  |  mean reprojection '
                f'{np.mean(list(errors.values())):.1f}px' if errors else
                f'3D FIT {len(points)}/{len(JOINTS)} joints', 20, 504, .65,
        GOOD if len(points)>=6 else WARN)
    put(canvas, 'ROOM FRAME: ' + room_status, 20, 536, .54,
        GOOD if room_status.startswith('LOCKED') else WARN)
    put(canvas, f'BODY AXES: {axis_status}' + (f'  age {axis_age_s:.2f}s' if axis_age_s is not None else '') +
        ' | ROOM AZ is fixed; BODY AZ rotates with the person', 20, 563, .51, FG)
    for j,side in enumerate(('LEFT','RIGHT')):
        y=608+j*87
        m=arms.get(side)
        color=LEFT if side=='LEFT' else RIGHT
        if m is None:
            put(canvas, f'{side:5} ARM: LOST (no new valid 3D angle)',22,y,.66,WARN,2)
            continue
        room_az='--' if m.get('azimuth_room_deg') is None else f"{m['azimuth_room_deg']:6.1f}deg"
        room_up='--' if m.get('elevation_room_deg') is None else f"{m['elevation_room_deg']:+6.1f}deg"
        body_az='--' if m.get('azimuth_body_deg') is None else f"{m['azimuth_body_deg']:6.1f}deg"
        body_up='--' if m.get('elevation_body_deg') is None else f"{m['elevation_body_deg']:+6.1f}deg"
        ext='--' if m.get('extension') is None else f"{m['extension']:.2f}"
        tracking=m.get('tracking_state','FUSED')
        age=m.get('measurement_age_s',0.)
        put(canvas,f'{side:5} [{tracking:9}] ROOM AZ {room_az}  ROOM UP {room_up}',
            22,y,.64,color if tracking=='FUSED' else WARN,2)
        put(canvas,f'        BODY AZ {body_az}  BODY UP {body_up}   EXT {ext}  LEN {m["shoulder_wrist_m"]:.2f}m  age {age:.2f}s',
            22,y+30,.51,FG)
    # Simple eight-speaker reference compass for ROOM AZ, independent of torso.
    # Zero is the initially recorded forward direction; clockwise is positive.
    compass_x,compass_y,compass_r=1129,680,66
    cv2.circle(canvas,(compass_x,compass_y),compass_r,(95,105,115),1,cv2.LINE_AA)
    for n in range(8):
        bearing=math.radians(45*n)
        x=int(compass_x+compass_r*math.sin(bearing))
        y=int(compass_y-compass_r*math.cos(bearing))
        cv2.circle(canvas,(x,y),3,(115,128,144),-1,cv2.LINE_AA)
    put(canvas,'ROOM AZ 0-360',1042,583,.46,FG)
    put(canvas,'0',compass_x-5,compass_y-compass_r-9,.4,FG)
    put(canvas,'90',compass_x+compass_r+6,compass_y+4,.36,FG)
    for side,clr in (('LEFT',LEFT),('RIGHT',RIGHT)):
        am=arms.get(side)
        bearing=None if am is None else am.get('azimuth_room_deg')
        if bearing is None:
            continue
        rad=math.radians(bearing)
        tip=(int(compass_x+compass_r*.87*math.sin(rad)),
             int(compass_y-compass_r*.87*math.cos(rad)))
        cv2.line(canvas,(compass_x,compass_y),tip,clr,2,cv2.LINE_AA)
        cv2.circle(canvas,tip,5,clr,-1,cv2.LINE_AA)
    put(canvas, f'Joint diagnostics: A/B score, STEREO or MONO or PRED. Model-dependent joints: {len(reused_joints)}', 22, 800, .53, FG)
    for j, (idx, name) in enumerate(JOINTS.items()):
        col = 0 if j<4 else 1
        row = j if j<4 else j-4
        vals = details.get(idx)
        msg = (f'{name:17s}  {vals[0]:.2f}/{vals[1]:.2f}  {vals[2]}' if vals else f'{name:17s}  waiting')
        color = GOOD if vals is not None and vals[2].startswith('STEREO') else WARN
        put(canvas, msg, 20+col*635, 836+row*37, .51, color)
    put(canvas, 'LEFT: '+arm_missing_reason('LEFT', points, axis_status, room_status.startswith('LOCKED'))[:116], 22, 1009, .54, WARN)
    put(canvas, 'RIGHT: '+arm_missing_reason('RIGHT', points, axis_status, room_status.startswith('LOCKED'))[:116], 22, 1040, .54, WARN)
    put(canvas, 'FUSED: stereo | MONO: one camera+model | ESTIMATED: predicted joint | HELD: old angle | LOST: unavailable.', 22, 1070, .43, FG)
    return canvas


def save_diagnostic(canvas, points, errors, arms, state, details, axis_status, axis_age_s, joint_meta=None, room_frame=None, multi_context=None):
    out = Path('data/stage4_diagnostics')
    out.mkdir(parents=True, exist_ok=True)
    ts = time.strftime('%Y%m%d_%H%M%S')
    cv2.imwrite(str(out / f'{ts}.png'), canvas)
    (out / f'{ts}.json').write_text(json.dumps({
        'timestamp': ts, 'state': state, 'torso_axis_status': axis_status, 'torso_axis_age_s': axis_age_s, 'camera_A_xyz_m': {JOINTS[k]:v.tolist() for k,v in points.items()},
        'reprojection_errors_px': {JOINTS[k]:err for k,err in errors.items()},
        'arm_metrics_room_and_body': arms,
        'fixed_room_frame': {'status':room_frame.status, 'right_up_forward_A': [v.tolist() for v in room_frame.axes] if room_frame.axes else None} if room_frame else None,
        'joint_status': {JOINTS[k]: {'score_A':v[0], 'score_B':v[1], 'status':v[2]} for k,v in details.items()},
        'joint_geometry': {JOINTS[k]:v for k,v in (joint_meta or {}).items()},
        'multi_person': multi_context,
        'note': 'Fixed room frame is estimated from upright torso, not a measured gravity direction. No hardware synchronization.'
    }, indent=2), encoding='utf-8')
    print('Diagnostic saved:', out / f'{ts}.json', flush=True)



# ------------------ Stage 4 v8: raw OSC telemetry to multiple receivers -------------------
# Standard OSC 1.0 messages, no third-party Python OSC package required.
# Format: /tracking/{left|right}/room_az  (float degrees [0,360))
#         /tracking/{left|right}/room_up  (float degrees [-90,90])
#         /tracking/{left|right}/body_az  (float degrees [0,360))
#         /tracking/{left|right}/body_up  (float degrees [-90,90])
#         /tracking/{left|right}/extension (float [0,1])
#         /tracking/{left|right}/az_valid (int 0/1)
#         /tracking/{left|right}/up_valid (int 0/1)
#         /tracking/{left|right}/state    (int, codes below)
#         /tracking/{left|right}/age_ms   (float)
#         /tracking/room/locked           (int 0/1)
#         /tracking/frame                (int increasing sequence)
# Every message uses one OSC numeric argument. Invalid numeric values are
# *omitted*, not replaced with a fictitious zero. Validity and status are
# always emitted, including when an arm is lost.
OSC_STATE = {'LOST': 0, 'HELD': 1, 'ESTIMATED': 2, 'MONO': 3, 'FUSED': 4}
OSC_FRESH = {'ESTIMATED', 'MONO', 'FUSED'}


def osc_message(address: str, value: int | float) -> bytes:
    """Encode a one-argument OSC 1.0 message (int32 or float32)."""
    if not address.startswith('/') or not address.isascii() or '\x00' in address:
        raise ValueError(f'Invalid OSC address: {address!r}')

    def padded(raw: bytes) -> bytes:
        raw += b'\0'
        return raw + b'\0' * ((-len(raw)) % 4)

    if isinstance(value, (int, np.integer, bool)):
        tag, data = ',i', struct.pack('>i', int(value))
    else:
        v = float(value)
        if not math.isfinite(v):
            raise ValueError('Cannot send non-finite OSC value')
        tag, data = ',f', struct.pack('>f', v)
    return padded(address.encode('ascii')) + padded(tag.encode('ascii')) + data


def parse_osc_target(raw: str) -> tuple[str, int]:
    """Accept an IPv4 address or hostname with a UDP port, e.g. 192.168.1.20:9010."""
    if not isinstance(raw, str):
        raise argparse.ArgumentTypeError('OSC target must be HOST:PORT')
    host, sep, port_text = raw.strip().rpartition(':')
    if not sep or not host or not port_text.isdigit() or ':' in host:
        raise argparse.ArgumentTypeError(f'Invalid OSC target {raw!r}; use HOST:PORT (IPv4 or hostname)')
    port = int(port_text)
    if not (1 <= port <= 65535):
        raise argparse.ArgumentTypeError(f'Invalid UDP port in {raw!r}: use 1..65535')
    if host == '0.0.0.0':
        raise argparse.ArgumentTypeError('0.0.0.0 is a receiver bind address, not a send destination')
    return host, port


class MaxOSCSender:
    """Rate-limited OSC/UDP fan-out; never maps raw room angles to speakers."""

    def __init__(self, host='127.0.0.1', port=9010, rate_hz=25, additional_targets=None):
        if not (1 <= int(port) <= 65535):
            raise ValueError('OSC port must be in the range 1..65535')
        if not (1. <= float(rate_hz) <= 120.):
            raise ValueError('OSC rate must be between 1 and 120 Hz')
        # Keep the working v7 default receiver, and add repeatable extra targets.
        requested = [(host, int(port))] + list(additional_targets or [])
        self.destinations = list(dict.fromkeys((str(h), int(p)) for h, p in requested))
        self.destination = self.destinations[0]  # backward compatibility
        self.interval_ns = round(1e9 / float(rate_hz))
        self.last_send_ns = 0
        self.frame = 0
        self.sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        self._last_warning = {}

    def _send(self, addr, val):
        # Encode only once and forward the same OSC message to every receiver.
        packet = osc_message(addr, val)
        for destination in self.destinations:
            try:
                self.sock.sendto(packet, destination)
            except OSError as exc:
                now = time.monotonic()
                if now - self._last_warning.get(destination, -1e10) >= 5.:
                    logging.warning('OSC send to %s:%s failed: %s', *destination, exc)
                    self._last_warning[destination] = now

    def send_frame(self, arms: dict, room_locked: bool):
        """Push one telemetry sample to Max; can be used directly by tests."""
        self.frame += 1
        # The receiver can use locked/valid/state to gate sound control.
        self._send('/tracking/room/locked', int(room_locked))
        self._send('/tracking/frame', self.frame)
        for side in ('LEFT', 'RIGHT'):
            addr = '/tracking/' + side.lower()
            metric = arms.get(side)
            state = (metric or {}).get('tracking_state', 'LOST')
            if state not in OSC_STATE:
                state = 'LOST'
            fresh = state in OSC_FRESH
            az = metric.get('azimuth_room_deg') if metric is not None else None
            up = metric.get('elevation_room_deg') if metric is not None else None
            az_valid = bool(room_locked and fresh and az is not None and math.isfinite(float(az)))
            up_valid = bool(room_locked and fresh and up is not None and math.isfinite(float(up)))
            self._send(addr + '/state', OSC_STATE[state])
            self._send(addr + '/az_valid', int(az_valid))
            self._send(addr + '/up_valid', int(up_valid))
            if az_valid:
                self._send(addr + '/room_az', float(az) % 360.)
            if up_valid:
                self._send(addr + '/room_up', float(up))
            if metric is not None and fresh:
                for name, metric_key in (('body_az','azimuth_body_deg'),
                                         ('body_up','elevation_body_deg'),
                                         ('extension','extension')):
                    v = metric.get(metric_key)
                    if v is not None and math.isfinite(float(v)):
                        self._send(addr + '/' + name, float(v))
                age = metric.get('measurement_age_s')
                if age is not None and math.isfinite(float(age)):
                    self._send(addr + '/age_ms', float(age)*1000.)

    def send_if_due(self, arms: dict, room_locked: bool, now_ns=None):
        now_ns = time.perf_counter_ns() if now_ns is None else int(now_ns)
        if now_ns - self.last_send_ns >= self.interval_ns:
            self.last_send_ns = now_ns
            self.send_frame(arms, room_locked)

    def close(self):
        # Send an explicit invalidation, so Max can fade or freeze controls.
        try:
            self.send_frame({}, False)
        finally:
            self.sock.close()


def osc_demo(args):
    """Test Max's UDP input with moving angles; does NOT start the cameras."""
    sender = MaxOSCSender(args.osc_host, args.osc_port, args.osc_hz, args.osc_target)
    duration = max(0.1, float(args.osc_test_seconds))
    print(f'OSC TEST: sending artificial arm angles to {sender.destinations} for {duration:.1f}s.', flush=True)
    print(f'Example Max: [udpreceive {args.osc_port}] -> [route /tracking/left/room_az /tracking/right/room_az]', flush=True)
    start = time.perf_counter()
    try:
        while time.perf_counter()-start < duration:
            t = time.perf_counter()-start
            left = (t*36.) % 360.
            right = (left+180.) % 360.
            sample = {
                'LEFT': {'tracking_state':'FUSED', 'azimuth_room_deg':left,
                         'elevation_room_deg':30.*math.sin(t), 'measurement_age_s':0.0},
                'RIGHT': {'tracking_state':'FUSED', 'azimuth_room_deg':right,
                          'elevation_room_deg':-30.*math.sin(t), 'measurement_age_s':0.0}
            }
            sender.send_if_due(sample, True)
            time.sleep(.005)
    except KeyboardInterrupt:
        pass
    finally:
        sender.close()
    print('OSC test ended (tracking valid flags reset to 0).', flush=True)



# ---------------- Stage 4 v10: multiple people, one active operator ----------------
# This layer is deliberately independent of the 8-joint StructuralStereoTracker.
# Every detected person is first matched across cameras and assigned a track ID;
# only the active ID enters the existing expensive full-skeleton optimizer.
from scipy.optimize import linear_sum_assignment
from types import SimpleNamespace

ANCHOR_JOINTS = (5, 6, 11, 12)  # shoulders and hips, COCO indices


@dataclass
class PersonPair:
    camera_a_index: int
    camera_b_index: int
    center_a_m: np.ndarray
    joint_xyz: dict
    mean_error_px: float
    match_cost: float
    image_centrality: float
    image_a_uv: np.ndarray
    image_b_uv: np.ndarray
    track_id: int = -1


@dataclass
class PersonTrack:
    track_id: int
    center_a_m: np.ndarray
    velocity_mps: np.ndarray
    last_seen_ns: int
    observations: int = 1
    image_a_uv: np.ndarray | None = None
    image_b_uv: np.ndarray | None = None


def _pose_torso_uv(pose, index, confidence):
    ids = [j for j in ANCHOR_JOINTS if pose.scores[index,j] >= confidence
           and np.isfinite(pose.keypoints[index,j]).all()]
    return (np.mean(pose.keypoints[index,ids],axis=0) if len(ids)>=2
            else None)


def _person_centrality(cal, pose_a, idx_a, pose_b, idx_b, confidence):
    """Only a fallback selection heuristic; NOT an assumed 3D stage centre."""
    values = []
    for pose, idx, size in ((pose_a, idx_a, cal.sizes[0]),
                            (pose_b, idx_b, cal.sizes[1])):
        center = _pose_torso_uv(pose,idx,confidence)
        if center is None:
            return 2.
        dx = (float(center[0]) / size[0] - .5) * 2.
        dy = (float(center[1]) / size[1] - .5) * 2.
        values.append(math.hypot(dx, dy))
    return float(np.mean(values))


def pair_people_in_3d(cal, pose_a, idx_a, pose_b, idx_b, confidence=.40,
                      reprojection_limit=17.):
    """Try one cross-view identity hypothesis using independent torso landmarks.

    Invalid cross-person pairs are rejected using both epipolar/reprojection
    consistency and plausible 3D anthropometry. No reliance on detection order.
    """
    found, residuals = {}, []
    for j in ANCHOR_JOINTS:
        ca = float(pose_a.scores[idx_a, j])
        cb = float(pose_b.scores[idx_b, j])
        if min(ca, cb) < confidence:
            continue
        uv_a = pose_a.keypoints[idx_a, j]
        uv_b = pose_b.keypoints[idx_b, j]
        xyz, e, why = triangulate_joint(cal, uv_a, uv_b,
                                         max_error_px=reprojection_limit)
        if xyz is not None and np.isfinite(xyz).all():
            found[j] = xyz
            residuals.append(e)
    if len(found) < 2:
        return None
    # Torso bone dimensions are broad, and only constrain jointly visible pairs.
    limits = {(5,6):(.17,.78), (11,12):(.14,.78),
              (5,11):(.20,.97), (6,12):(.20,.97),
              (5,12):(.23,1.08), (6,11):(.23,1.08)}
    checked = 0
    for (i,j),(minimum,maximum) in limits.items():
        if i in found and j in found:
            checked += 1
            span = float(np.linalg.norm(found[i] - found[j]))
            if not minimum <= span <= maximum:
                return None
    # Two valid shoulders alone can anchor a person, but are less trustworthy.
    # Prefer shoulder+hip across-camera evidence when available.
    shoulder = [found[j] for j in (5,6) if j in found]
    hips = [found[j] for j in (11,12) if j in found]
    if shoulder and hips:
        center = .5*(np.mean(shoulder,axis=0) + np.mean(hips,axis=0))
    else:
        center = np.mean(list(found.values()),axis=0)
    if not np.isfinite(center).all():
        return None
    # Require self-consistent *geometry* before accepting a new 3D identity.
    # Penalize sparse triangulations, but do not force both shoulders/hips to be visible.
    mean_error = float(np.mean(residuals))
    cost = 1.25*mean_error + 2.6*(4-len(found)) + (2.5 if not (shoulder and hips) else 0)
    # Independent one-view model scores can be high on occluded wrong joints;
    # confidence is used as a penalty, never as a sole identity check.
    scores = [min(float(pose_a.scores[idx_a,j]),float(pose_b.scores[idx_b,j])) for j in found]
    cost += 3.*max(0., .75 - float(np.mean(scores)))
    if cost > 29.:
        return None
    return PersonPair(idx_a,idx_b,center,found,mean_error,cost,
                      _person_centrality(cal,pose_a,idx_a,pose_b,idx_b,confidence),
                      _pose_torso_uv(pose_a,idx_a,confidence),
                      _pose_torso_uv(pose_b,idx_b,confidence))


class MultiPersonMatcher:
    """Cross-view person matching + persistent scene-wide track IDs.

    All track positions are rough camera-A-frame torso anchors, not optimized
    full skeletons. The expensive 8-joint fit remains operator-only.
    """
    def __init__(self, cal, confidence=.40, max_people=6, ttl_s=2.0):
        self.cal=cal
        self.confidence=float(confidence)
        self.max_people=int(max_people)
        self.ttl_ns=int(float(ttl_s)*1e9)
        self.tracks={}
        self.next_track_id=1
        self.last_candidates=[]
        self.last_stats={}

    def _associate_views(self, a, b, now_ns):
        na=min(len(a.keypoints),self.max_people)
        nb=min(len(b.keypoints),self.max_people)
        if not na or not nb:
            return []
        matrix=np.full((na,nb),1.e5,np.float64)
        possibilities={}
        for ia in range(na):
            for ib in range(nb):
                candidate=pair_people_in_3d(self.cal,a,ia,b,ib,self.confidence)
                if candidate is None:
                    continue
                # A person's position in *both* camera images changes gradually.
                # These separate 2D priors disambiguate geometrically plausible
                # cross-person matches (e.g. people on similar epipolar rows).
                temporal_bonus=0.
                for track in self.tracks.values():
                    if (now_ns-track.last_seen_ns)/1e9>.45:
                        continue
                    if track.image_a_uv is None or track.image_b_uv is None:
                        continue
                    da=float(np.linalg.norm(candidate.image_a_uv-track.image_a_uv))
                    db=float(np.linalg.norm(candidate.image_b_uv-track.image_b_uv))
                    xyz_dist=float(np.linalg.norm(candidate.center_a_m-                                 self._track_centroid(track,now_ns)))
                    if da<175. and db<175. and xyz_dist<.9:
                        bonus=8.*max(0.,1.-(da+db)/350.)*max(0.,1.-xyz_dist/.9)
                        temporal_bonus=max(temporal_bonus,bonus)
                matrix[ia,ib]=candidate.match_cost-temporal_bonus
                possibilities[ia,ib]=candidate
        # Hungarian assignment imposes unique per-camera identities; never
        # assume detection list order. Filter all bad hypotheses afterward.
        rows,cols=linear_sum_assignment(matrix)
        matches=[]
        for ia,ib in zip(rows,cols):
            if matrix[ia,ib]<29.:
                matches.append(possibilities[ia,ib])
        return matches

    def _track_centroid(self, track, when_ns):
        dt = max(0.,min(.4,(when_ns-track.last_seen_ns)/1e9))
        return track.center_a_m + track.velocity_mps * dt

    def update(self, pair, time_ns):
        a,b=pair
        candidates=self._associate_views(a,b,time_ns)
        # Retire old tracks but never recycle track IDs within one process.
        self.tracks={k:t for k,t in self.tracks.items()
                     if 0<=time_ns-t.last_seen_ns<self.ttl_ns}
        live=list(self.tracks.values())
        if candidates and live:
            dists=np.full((len(live),len(candidates)),1.e5,np.float64)
            for i,track in enumerate(live):
                dt=max(0.,(time_ns-track.last_seen_ns)/1e9)
                gate=.70+min(.6,dt*1.0)
                pred=self._track_centroid(track,time_ns)
                for j,cand in enumerate(candidates):
                    dist=float(np.linalg.norm(pred-cand.center_a_m))
                    if dist<=gate:
                        dists[i,j]=dist
            rows,cols=linear_sum_assignment(dists)
            for i,j in zip(rows,cols):
                if dists[i,j]>=1.e4:
                    continue
                t=live[i]; c=candidates[j]
                old=t.center_a_m.copy()
                dt=(time_ns-t.last_seen_ns)/1e9
                if .02<dt<.5:
                    measured=(c.center_a_m-old)/dt
                    speed=float(np.linalg.norm(measured))
                    if speed>2.5: measured*=2.5/speed
                    t.velocity_mps=.65*t.velocity_mps+.35*measured
                t.center_a_m=.40*old+.60*c.center_a_m
                t.last_seen_ns=time_ns
                t.observations+=1
                t.image_a_uv=c.image_a_uv.copy()
                t.image_b_uv=c.image_b_uv.copy()
                c.track_id=t.track_id
        for c in candidates:
            if c.track_id>=0:
                continue
            track=PersonTrack(self.next_track_id,c.center_a_m.copy(),
                              np.zeros(3),time_ns,image_a_uv=c.image_a_uv.copy(),
                              image_b_uv=c.image_b_uv.copy())
            self.tracks[track.track_id]=track
            c.track_id=track.track_id
            self.next_track_id+=1
        self.last_candidates=candidates
        self.last_stats={'A':len(a.keypoints),'B':len(b.keypoints),
                         'matched':len(candidates),'track_count':len(self.tracks)}
        return candidates


class OperatorSelector:
    """Sticky operator selection in a *3D* participation zone.

    P saves the currently selected operator's centre as the fixed stage zone.
    Without a zone, combined 2D image centrality gives a temporary fallback.
    No automatic handover while the previous operator is briefly occluded.
    """
    def __init__(self, calibration_path, zone_path=None, radius_m=1.25,
                 acquire_frames=4, lost_s=1.15, reset_zone=False):
        self.calibration_path=Path(calibration_path)
        self.zone_path=(Path(zone_path) if zone_path else
                        self.calibration_path.with_name('participant_zone.json'))
        self.fingerprint=hashlib.sha256(self.calibration_path.read_bytes()).hexdigest()
        self.radius=float(radius_m)
        self.acquire_frames=max(1,int(acquire_frames))
        self.lost_ns=int(float(lost_s)*1e9)
        self.zone=None
        self.active_id=None
        self.pending_id=None
        self.pending_count=0
        self.last_active_ns=-1
        self.state='NO OPERATOR'
        if not reset_zone:
            self._restore()
        else:
            print('ZONE: ignoring saved zone for this session; P will overwrite it.',flush=True)

    def _restore(self):
        if not self.zone_path.is_file():
            return
        try:
            doc=json.loads(self.zone_path.read_text(encoding='utf-8'))
            if doc.get('version')!=1 or doc.get('calibration_sha256')!=self.fingerprint:
                raise ValueError('zone calibration fingerprint changed')
            position=np.asarray(doc['center_camera_A_m'],np.float64).reshape(3)
            if not np.isfinite(position).all() or np.linalg.norm(position)>20:
                raise ValueError('invalid zone center')
            self.zone=position
            self.radius=float(doc.get('radius_m',self.radius))
            if not .20<=self.radius<=5.:
                raise ValueError('invalid radius')
            print(f'ZONE: restored from {self.zone_path}; radius={self.radius:.2f}m',flush=True)
        except (OSError,TypeError,KeyError,ValueError):
            self.zone=None
            print('ZONE: saved zone is invalid/incompatible; use P to save a new one.',flush=True)

    def save_from_candidate(self, candidate, position=None):
        """Register a known 3D-matched candidate, without relying on keyboard proximity.

        The optional position is the median of a short stationary observation
        window, which is more robust than saving a single stereo estimate.
        """
        if candidate is None:
            print('ZONE: no stereoscopically matched person; not saving.',flush=True)
            return False
        location=np.asarray(candidate.center_a_m if position is None else position,
                            np.float64).reshape(3)
        if not np.isfinite(location).all() or float(np.linalg.norm(location))>20.:
            print('ZONE: invalid 3D centre; not saving.',flush=True)
            return False
        doc={'version':1,'calibration_sha256':self.fingerprint,
             'center_camera_A_m':location.tolist(), 'radius_m':self.radius,
             'description':'Approximate operator torso zone. Keep cameras and stereo calibration fixed.'}
        temp=self.zone_path.with_name(self.zone_path.name+'.tmp')
        try:
            self.zone_path.parent.mkdir(parents=True,exist_ok=True)
            temp.write_text(json.dumps(doc,indent=2)+'\n',encoding='utf-8')
            os.replace(temp,self.zone_path)
            self.zone=location.copy()
            print(f'ZONE: saved operator #{candidate.track_id} position to {self.zone_path}',flush=True)
            return True
        except OSError as e:
            print(f'ZONE: save failed: {e}',flush=True)
            return False

    def save_from_active(self, candidates):
        candidate=next((c for c in candidates if c.track_id==self.active_id),None)
        return self.save_from_candidate(candidate)

    def clear_zone(self):
        self.zone=None
        try:
            self.zone_path.unlink(missing_ok=True)
        except OSError as e:
            print(f'ZONE: cannot remove file: {e}',flush=True)
        print('ZONE: cleared; temporarily selecting closest to both image centres.',flush=True)

    def reset_selection(self):
        self.active_id=None
        self.pending_id=None
        self.pending_count=0
        self.last_active_ns=-1
        self.state='RESELECTING'

    def _candidate_distance(self,c):
        return (float(np.linalg.norm(c.center_a_m-self.zone)) if self.zone is not None
                else c.image_centrality)

    def update(self,candidates,now_ns):
        current={c.track_id:c for c in candidates}
        if self.active_id is not None:
            active=current.get(self.active_id)
            if active is not None:
                self.last_active_ns=now_ns
                self.state=f'ACTIVE #{self.active_id} (TRACK LOCKED)'
                return active
            if self.last_active_ns>=0 and now_ns-self.last_active_ns<=self.lost_ns:
                self.state=f'OCCLUDED #{self.active_id} (HOLD ID, no new 3D)'
                return None
            self.active_id=None
            self.pending_id=None
            self.pending_count=0
        eligible=[c for c in candidates if (self.zone is None or
                                            self._candidate_distance(c)<=self.radius)]
        if not eligible:
            self.pending_id=None
            self.pending_count=0
            self.state='NO MATCHED PERSON IN ZONE' if self.zone is not None else 'NO MATCHED PERSON'
            return None
        proposed=min(eligible,key=lambda c:(self._candidate_distance(c),c.match_cost))
        if proposed.track_id==self.pending_id:
            self.pending_count+=1
        else:
            self.pending_id=proposed.track_id
            self.pending_count=1
        self.state=f'ACQUIRE #{proposed.track_id} {self.pending_count}/{self.acquire_frames}'
        if self.pending_count<self.acquire_frames:
            return None
        self.active_id=proposed.track_id
        self.last_active_ns=now_ns
        self.state=f'ACTIVE #{self.active_id} (TRACK LOCKED)'
        self.pending_id=None
        self.pending_count=0
        return proposed


def _zone_sound(alias='SystemAsterisk'):
    """Non-blocking Windows system notification; silent on other platforms."""
    if os.name!='nt':
        return
    try:
        import winsound
        winsound.PlaySound(alias, winsound.SND_ALIAS | winsound.SND_ASYNC | winsound.SND_NODEFAULT)
    except (ImportError, RuntimeError, OSError):
        pass


class DelayedZoneCapture:
    """Hands-free single-operation zone calibration.

    Press P at the desk, walk to the active area, then remain standing for
    approximately one second after the countdown. The selected person at the
    capture instant is the *most central matched person in both camera views*;
    we do not blindly use the ID that was active at the keyboard.

    This works only with stereo-matched persons. It deliberately never guesses
    3D position from a single 2D camera observation.
    """
    def __init__(self, countdown_s=10., still_s=1., spread_m=.22):
        self.countdown_ns=int(float(countdown_s)*1e9)
        self.still_ns=int(float(still_s)*1e9)
        self.spread_m=float(spread_m)
        self.deadline_ns=None
        self.target_id=None
        self.samples=deque(maxlen=100)
        self.message='P: start delayed zone registration'
        self.ready_notified=False

    @property
    def active(self):
        return self.deadline_ns is not None

    def start(self, now_ns):
        self.deadline_ns=now_ns+self.countdown_ns
        self.target_id=None
        self.samples.clear()
        self.message='COUNTDOWN: move to the experience location'
        self.ready_notified=False
        print(f'ZONE CAPTURE: started {self.countdown_ns/1e9:.0f}s countdown. Walk to the experience position.',flush=True)

    def cancel(self):
        self.deadline_ns=None
        self.target_id=None
        self.samples.clear()
        self.message='ZONE CAPTURE CANCELLED'
        print('ZONE CAPTURE: cancelled.',flush=True)

    def display(self, now_ns):
        if not self.active:
            return self.message
        remaining=max(0.,(self.deadline_ns-now_ns)/1e9)
        if remaining>0:
            return f'ZONE REGISTRATION in {math.ceil(remaining)}s: walk to the centre, then stand still (P: cancel)'
        return self.message+'  (P: cancel)'

    def update(self, candidates, now_ns):
        """Run only on a *new* paired pose observation. Return (candidate, median_xyz) when ready."""
        if not self.active or now_ns<self.deadline_ns:
            return None
        if not self.ready_notified:
            self.ready_notified=True
            _zone_sound('SystemExclamation')
            print('ZONE CAPTURE: countdown completed. Stand still in the capture area.',flush=True)
        if not candidates:
            self.target_id=None
            self.samples.clear()
            self.message='ZONE: WAITING for a person recognised by BOTH cameras'
            return None
        # With no saved zone yet, the intended operator is expected closest to
        # the image centre *across both views*. All candidates are valid 3D pairs.
        selected=min(candidates,key=lambda c:(c.image_centrality,c.match_cost))
        if self.target_id!=selected.track_id:
            self.target_id=selected.track_id
            self.samples.clear()
        self.samples.append((now_ns,np.asarray(selected.center_a_m,np.float64).copy()))
        while self.samples and now_ns-self.samples[0][0]>self.still_ns+100_000_000:
            self.samples.popleft()
        held_s=(now_ns-self.samples[0][0])/1e9
        self.message=f'ZONE: hold still, ID {selected.track_id}, {held_s:.1f}/{self.still_ns/1e9:.1f}s'
        if now_ns-self.samples[0][0]<self.still_ns:
            return None
        positions=np.stack([xyz for _,xyz in self.samples],axis=0)
        median=np.median(positions,axis=0)
        # A reasonable amount of camera-calibration jitter is normal; large
        # movement during the capture window should restart the hold timer.
        deviations=np.linalg.norm(positions-median,axis=1)
        if np.percentile(deviations,90)>self.spread_m:
            self.samples.clear()
            self.samples.append((now_ns,np.asarray(selected.center_a_m,np.float64).copy()))
            self.message='ZONE: you are moving; stand still to save the position'
            return None
        self.deadline_ns=None
        self.target_id=None
        self.samples.clear()
        self.message=f'ZONE: captured stable 3D position for person #{selected.track_id}'
        _zone_sound('SystemAsterisk')
        print(self.message,flush=True)
        return selected, median


class MultiPersonOSCSender(MaxOSCSender):
    """All v9 OSC addresses preserved. These four are additive metadata."""
    def __init__(self,*args,**kwargs):
        super().__init__(*args,**kwargs)
        self.person_id=-1
        self.person_present=False
        self.person_count=0

    def set_person(self,person_id,present,count):
        self.person_id=int(person_id) if person_id is not None else -1
        self.person_present=bool(present)
        self.person_count=int(count)

    def send_frame(self,arms,room_locked):
        super().send_frame(arms,room_locked)
        self._send('/tracking/person/present',int(self.person_present))
        self._send('/tracking/person/id',self.person_id if self.person_present else -1)
        self._send('/tracking/person/count',self.person_count)

    def close(self):
        self.set_person(None,False,0)
        super().close()



# ---------------- Stage 4 v11: circular coordinate system, separate from speaker mapping ----------------

@dataclass
class TrackedPosition:
    person_id: int
    xyz_camera_a_m: np.ndarray
    last_observed_ns: int
    quality: int
    history: deque


def torso_anchor(candidate):
    """A stable stereo-matched torso landmark, independent of either arm position.

    Require >=3 reconstructed torso points, with both shoulder and hip evidence.
    Missing ONE joint is reconstructed from the other side's lateral direction
    instead of changing the reference height from hips to shoulders abruptly.
    Return None when a reliable 3D horizontal position is not available.
    """
    pts=candidate.joint_xyz
    good={j:np.asarray(pts[j],dtype=np.float64).reshape(3) for j in (5,6,11,12)
          if j in pts and np.isfinite(pts[j]).all()}
    shoulders=[j for j in (5,6) if j in good]
    hips=[j for j in (11,12) if j in good]
    if len(good)<3 or not shoulders or not hips:
        return None
    if len(shoulders)==2:
        sh_mid=.5*(good[5]+good[6])
        lateral=good[6]-good[5]  # person's right direction
    elif len(hips)==2:
        lateral=(good[12]-good[11]) * 1.35
        sh_mid=good[5]+.5*lateral if 5 in good else good[6]-.5*lateral
    else:
        return None
    if len(hips)==2:
        hip_mid=.5*(good[11]+good[12])
    else:
        # Estimated half hip breadth = ~0.40 of full shoulder width.
        hip_mid=good[11]+.40*lateral if 11 in good else good[12]-.40*lateral
    xyz=.5*(sh_mid+hip_mid)
    return xyz if np.isfinite(xyz).all() else None


class MultiPersonPositionTracker:
    """Lightweight camera-A 3D anchor for EVERY matched ID (future all-person OSC).

    This is independent of the selected operator's expensive articulated fit.
    It performs a 3-sample median + causal EMA, with a speed-based outlier gate.
    A missing observation does not count as a fresh measurement.
    """
    def __init__(self, smoothing_s=.075, validity_s=.35, keep_s=2.5):
        self.smoothing_s=float(smoothing_s)
        self.validity_ns=int(float(validity_s)*1e9)
        self.keep_ns=int(float(keep_s)*1e9)
        self.people={}

    def update(self, candidates, at_ns):
        at_ns=int(at_ns)
        for c in candidates:
            xyz=torso_anchor(c)
            if xyz is None:
                continue
            old=self.people.get(c.track_id)
            if old is None or at_ns-old.last_observed_ns>self.keep_ns:
                self.people[c.track_id]=TrackedPosition(c.track_id,xyz.copy(),at_ns,
                                                        len(c.joint_xyz),deque([xyz.copy()],maxlen=3))
                continue
            dt=(at_ns-old.last_observed_ns)/1e9
            if dt<=0:
                continue
            # Reject a single spurious stereo match, not the entire track.
            # Allow >3 m/s only when the person has been lost long enough to reacquire.
            delta=float(np.linalg.norm(xyz-old.xyz_camera_a_m))
            if dt<.45 and delta>max(.20,3.5*dt+.07):
                continue
            old.history.append(xyz.copy())
            median=np.median(np.stack(tuple(old.history)),axis=0)
            alpha=1.-math.exp(-dt/max(.001,self.smoothing_s))
            old.xyz_camera_a_m=(1.-alpha)*old.xyz_camera_a_m+alpha*median
            old.last_observed_ns=at_ns
            old.quality=len(c.joint_xyz)
        self.people={k:v for k,v in self.people.items()
                     if 0<=at_ns-v.last_observed_ns<=self.keep_ns}

    def recent(self, person_id, now_ns):
        if person_id is None:
            return None
        p=self.people.get(person_id)
        if p is None or not 0<=int(now_ns)-p.last_observed_ns<=self.validity_ns:
            return None
        return p


class CircularSpace:
    """Persist a circle ORIGIN in camera-A 3D metres and normalize relative to
    the independently saved room axes. The 3D experience zone is left untouched.
    """
    def __init__(self, calibration_file, room_reference_file, circle_file=None,
                 radius_m=None, reset=False):
        self.calibration_path=Path(calibration_file)
        self.room_reference_path=Path(room_reference_file)
        self.file=(Path(circle_file) if circle_file else
                   self.calibration_path.with_name('circle_space.json'))
        self.calibration_hash=hashlib.sha256(self.calibration_path.read_bytes()).hexdigest()
        self.origin=None
        self.room_hash=None
        self.radius=None
        self.message='CIRCLE ORIGIN NOT REGISTERED (O)'
        if not reset:
            self._restore()
        if radius_m is not None:
            self.set_radius(float(radius_m))

    def _current_room_hash(self, room_axes):
        if room_axes is None or not self.room_reference_path.is_file():
            return None
        try:
            return hashlib.sha256(self.room_reference_path.read_bytes()).hexdigest()
        except OSError:
            return None

    def _restore(self):
        if not self.file.exists():
            return
        try:
            doc=json.loads(self.file.read_text(encoding='utf-8'))
            if doc.get('schema_version')!=1 or doc.get('calibration_sha256')!=self.calibration_hash:
                raise ValueError('stereo calibration changed')
            xyz=np.asarray(doc['origin_camera_A_m'],dtype=np.float64).reshape(3)
            r=doc.get('radius_m',None)
            if not np.isfinite(xyz).all() or np.linalg.norm(xyz)>20:
                raise ValueError('invalid origin coordinates')
            if r is not None and (not math.isfinite(float(r)) or not .2<=float(r)<=20.):
                raise ValueError('invalid physical radius')
            h=doc['room_reference_sha256']
            if not isinstance(h,str) or len(h)!=64:
                raise ValueError('room reference fingerprint missing')
            self.origin=xyz
            self.radius=None if r is None else float(r)
            self.room_hash=h
            self.message='CIRCLE ORIGIN RESTORED'
            print(f'CIRCLE: restored centre {xyz.round(3).tolist()} m and radius {self.radius} m from {self.file}',flush=True)
        except (OSError,ValueError,KeyError,TypeError,OverflowError,json.JSONDecodeError) as e:
            self.message=f'CIRCLE: saved origin invalid ({e}); O to register'
            print(self.message,flush=True)

    def _write(self):
        if self.origin is None or self.room_hash is None:
            return False
        doc={
            'schema_version':1,
            'calibration_sha256':self.calibration_hash,
            'room_reference_sha256':self.room_hash,
            'coordinate_system':'camera_A_3d_metres; +X=room_right; +Y=room_forward',
            'definition':'torso midpoint horizontally projected into circular plane (approximate upright-based room vertical)',
            'origin_camera_A_m':[float(v) for v in self.origin],
            'radius_m':self.radius,
        }
        try:
            self.file.parent.mkdir(parents=True,exist_ok=True)
            tmp=self.file.with_name(self.file.name+'.tmp')
            tmp.write_text(json.dumps(doc,indent=2)+'\n',encoding='utf-8')
            os.replace(tmp,self.file)
            return True
        except OSError as e:
            self.message=f'CIRCLE SAVE FAILED: {e}'
            print(self.message,flush=True)
            return False

    def set_radius(self, radius_m):
        if not math.isfinite(radius_m) or not .2<=radius_m<=20.:
            raise ValueError('Circle radius must be 0.2..20 metres')
        self.radius=float(radius_m)
        if self.origin is not None:
            self._write()
        print(f'CIRCLE: physical radius set to {self.radius:.3f} m',flush=True)

    def save_origin(self, xyz, room_axes):
        h=self._current_room_hash(room_axes)
        if h is None:
            print('CIRCLE: cannot save origin until ROOM FRAME is LOCKED and saved.',flush=True)
            return False
        xyz=np.asarray(xyz,dtype=np.float64).reshape(3)
        if not np.isfinite(xyz).all() or float(np.linalg.norm(xyz))>20.:
            print('CIRCLE: invalid origin, not saving.',flush=True)
            return False
        old_origin,old_hash=self.origin,self.room_hash
        self.origin=xyz.copy()
        self.room_hash=h
        if not self._write():
            self.origin,self.room_hash=old_origin,old_hash
            return False
        self.message='CIRCLE ORIGIN SAVED'
        print(f'CIRCLE: centre registered at {xyz.round(3).tolist()}m; radius={self.radius}',flush=True)
        return True

    def clear_origin(self):
        self.origin=None
        self.room_hash=None
        self.message='CIRCLE ORIGIN CLEARED (O: register again)'
        try:
            self.file.unlink(missing_ok=True)
        except OSError as e:
            print(f'CIRCLE: failed to delete file: {e}',flush=True)
        print('CIRCLE: origin cleared; operator acquisition zone unchanged.',flush=True)

    def ready(self, room_axes):
        return (self.origin is not None and self.radius is not None and
                room_axes is not None and self._current_room_hash(room_axes)==self.room_hash)

    def status(self, room_axes):
        if room_axes is None:
            return 'CIRCLE: WAIT ROOM FRAME LOCK'
        if self.origin is None:
            return 'CIRCLE: PRESS O TO CAPTURE ORIGIN'
        if self._current_room_hash(room_axes)!=self.room_hash:
            return 'CIRCLE: ROOM REFERENCE CHANGED; PRESS O AGAIN'
        if self.radius is None:
            return 'CIRCLE: SET RADIUS VIA --circle-radius-m'
        return f'CIRCLE READY | radius={self.radius:.2f}m | independent of speakers'

    def project(self, xyz, room_axes):
        """Returns normalized XY / polar coordinates. Never clamps outside positions."""
        if not self.ready(room_axes):
            return None
        xyz=np.asarray(xyz,dtype=np.float64).reshape(3)
        if not np.isfinite(xyz).all():
            return None
        right,up,forward=room_axes
        d=xyz-self.origin
        xm=float(np.dot(d,right)); ym=float(np.dot(d,forward))
        x=xm/self.radius; y=ym/self.radius
        r=math.hypot(x,y)
        theta=(math.degrees(math.atan2(x,y))+360.)%360.
        # Near the centre theta is physically ill-defined; give Max a valid flag.
        theta_valid=(r>=.02)
        return {'x':x,'y':y,'r':r,'theta':theta,
                'inside':int(r<=1.), 'theta_valid':int(theta_valid),
                'x_m':xm,'y_m':ym}


class DelayedCircleCapture(DelayedZoneCapture):
    """O triggers a hands-free countdown then a one-second stationary stereo capture.

    Reuses v10b's detection/clock logic, but deliberately accepts only a torso
    location with 3+ valid stereo landmarks, including shoulder + hip evidence.
    """
    def start(self, now_ns):
        super().start(now_ns)
        self.message='CIRCLE: walk to the geometrical centre, then stand still'
        print('CIRCLE: O started, walk to the centre; this does not alter P/operator zone.',flush=True)

    def display(self, now_ns):
        return (super().display(now_ns).replace('ZONE','CIRCLE')
                .replace('experience location','circular centre').replace('P: cancel','O: cancel'))

    def update(self, candidates, now_ns):
        reliable=[]
        for c in candidates:
            anchor=torso_anchor(c)
            if anchor is not None:
                reliable.append(SimpleNamespace(track_id=c.track_id,
                                               center_a_m=anchor,
                                               image_centrality=c.image_centrality,
                                               match_cost=c.match_cost))
        result=super().update(reliable,now_ns)
        self.message=self.message.replace('ZONE','CIRCLE')
        return result


class CircleOSCSender(MultiPersonOSCSender):
    """Existing OSC is unchanged; circular position adds only new addresses."""
    def __init__(self,*args,**kwargs):
        super().__init__(*args,**kwargs)
        self.position=None
        self.circle_ready=False

    def set_circle_position(self,position,circle_ready):
        self.position=position
        self.circle_ready=bool(circle_ready)

    def send_frame(self,arms,room_locked):
        super().send_frame(arms,room_locked)
        self._send('/tracking/person/circle_ready',int(self.circle_ready))
        valid=bool(self.person_present and self.circle_ready and self.position is not None)
        self._send('/tracking/person/pos_valid',int(valid))
        self._send('/tracking/person/theta_valid',int(valid and self.position['theta_valid']))
        if not valid:
            return
        for key in ('x','y','r','x_m','y_m'):
            self._send('/tracking/person/'+key,float(self.position[key]))
        self._send('/tracking/person/inside',int(self.position['inside']))
        if self.position['theta_valid']:
            self._send('/tracking/person/theta',float(self.position['theta']))

    def close(self):
        self.set_circle_position(None,False)
        super().close()


def circle_osc_demo(args):
    """Camera-free OSC test: two moving arms and one orbiting circular position."""
    sender=CircleOSCSender(args.osc_host,args.osc_port,args.osc_hz,args.osc_target)
    duration=max(.1,float(args.osc_test_seconds))
    print(f'CIRCLE OSC TEST: synthetic person/arms -> {sender.destinations}, {duration:.1f}s',flush=True)
    start=time.perf_counter()
    try:
        while time.perf_counter()-start<duration:
            t=time.perf_counter()-start
            ang=math.radians(t*30.)
            x=.65*math.sin(ang)
            y=.65*math.cos(ang)
            sender.set_person(1,True,1)
            sender.set_circle_position({'x':x,'y':y,'r':.65,
                                        'theta':(math.degrees(math.atan2(x,y))+360.)%360.,
                                        'inside':1,'theta_valid':1,
                                        'x_m':x*2.,'y_m':y*2.},True)
            arms={'LEFT':{'tracking_state':'FUSED','azimuth_room_deg':(t*36.)%360.,
                          'elevation_room_deg':0.,'measurement_age_s':0.}}
            sender.send_if_due(arms,True)
            time.sleep(.005)
    except KeyboardInterrupt:
        pass
    finally:
        sender.close()
    print('Circle OSC test stopped; position invalidation sent.',flush=True)


def _circle_overlay(canvas, circle, room_axes, position, capture, now_ns):
    """Small circular top-view map next to the existing room-az compass."""
    label='CIRCLE | X right  Y forward'
    put(canvas,label,881,607,.44,FG)
    cx,cy,rr=974,685,46
    cv2.circle(canvas,(cx,cy),rr,(104,114,132),1,cv2.LINE_AA)
    cv2.line(canvas,(cx-rr,cy),(cx+rr,cy),(75,84,98),1,cv2.LINE_AA)
    cv2.line(canvas,(cx,cy-rr),(cx,cy+rr),(75,84,98),1,cv2.LINE_AA)
    if position is not None:
        fx=float(position['x']); fy=float(position['y'])
        # Map border shows the physical circle; positions outside continue to
        # be sent unclipped, while the preview marker is clipped to visible view.
        px=int(round(cx+np.clip(fx,-1.3,1.3)*rr))
        py=int(round(cy-np.clip(fy,-1.3,1.3)*rr))
        cv2.circle(canvas,(px,py),5,GOOD if position['inside'] else WARN,-1,cv2.LINE_AA)
        put(canvas,f"X {fx:+.2f}  Y {fy:+.2f}  R {position['r']:.2f}  theta {position['theta']:.0f}",
            806,775,.47,GOOD if position['inside'] else WARN)
    else:
        put(canvas,'POSITION INVALID',806,775,.46,WARN)
    info=circle.status(room_axes)
    put(canvas,info[:75],20,776,.46,GOOD if circle.ready(room_axes) else WARN)
    if capture.active:
        cv2.rectangle(canvas,(16,458),(1260,492),(55,65,80),-1)
        put(canvas,capture.display(now_ns)[:125],24,484,.54,GOOD,2)

def choose_temporal_pair_multi(history,cal,max_age_ms,max_skew_ms):
    """Like v9 pair selection, but allow ANY number of people per camera."""
    aa=history.get(cal.names[0],())
    bb=history.get(cal.names[1],())
    if not aa or not bb:
        return None,'WAITING FOR POSES'
    now=time.perf_counter_ns()
    va=[p for p in aa if len(p.keypoints)>0 and 0<=(now-p.packet.received_ns)/1e6<max_age_ms]
    vb=[p for p in bb if len(p.keypoints)>0 and 0<=(now-p.packet.received_ns)/1e6<max_age_ms]
    if not va or not vb:
        return None,f'NO PERSON BOTH VIEWS (A={len(va)} B={len(vb)})'
    choices=[(abs(a.packet.received_ns-b.packet.received_ns)/1e6,a,b) for a in va for b in vb]
    valid=[v for v in choices if v[0]<=max_skew_ms]
    if not valid:
        return None,f'CAMERA SKEW min {min(v[0] for v in choices):.0f}ms'
    skew,a,b=max(valid,key=lambda v:(min(v[1].packet.received_ns,v[2].packet.received_ns),-v[0]))
    for p,size in ((a,cal.sizes[0]),(b,cal.sizes[1])):
        h,w=p.packet.image.shape[:2]
        if (w,h)!=size:
            return None,f'RESOLUTION MISMATCH {p.packet.camera}: {(w,h)} != {size}'
    return (a,b),f'PAIR {skew:.0f}ms | detected {len(a.keypoints)}A {len(b.keypoints)}B'


def select_pose_person(pose,index):
    """Produce one-person PoseResult-compatible view; original multi pose untouched."""
    return SimpleNamespace(packet=pose.packet,
                           keypoints=np.asarray(pose.keypoints[index:index+1]).copy(),
                           scores=np.asarray(pose.scores[index:index+1]).copy(),
                           finished_ns=pose.finished_ns)


def _draw_operator_overlay(canvas, pair, candidates, selected_id):
    """Small numeric index/key on preview images, including bystanders."""
    if pair is None:
        return
    for cam,(pose,x) in enumerate(((pair[0],12),(pair[1],652))):
        frame_h,frame_w=pose.packet.image.shape[:2]
        scale=min(610/frame_w,350/frame_h)
        preview_w=round(frame_w*scale)
        preview_h=round(frame_h*scale)
        origin_x=x+(610-preview_w)//2
        origin_y=110
        for c in candidates:
            idx=c.camera_a_index if cam==0 else c.camera_b_index
            p=pose.keypoints[idx]
            score=pose.scores[idx]
            valid=(score>=.35)&np.isfinite(p).all(axis=1)
            if sum(valid)<2:
                continue
            xy=p[valid]
            mn=np.min(xy,axis=0)*scale
            mx=np.max(xy,axis=0)*scale
            a=(int(origin_x+np.clip(mn[0]-12,0,preview_w)),int(origin_y+np.clip(mn[1]-12,0,preview_h)))
            b=(int(origin_x+np.clip(mx[0]+12,0,preview_w)),int(origin_y+np.clip(mx[1]+12,0,preview_h)))
            active=(c.track_id==selected_id)
            color=GOOD if active else WARN
            cv2.rectangle(canvas,a,b,color,3 if active else 1)
            put(canvas,f'ID {c.track_id}'+(' *' if active else ''),a[0],max(120,a[1]-6),.52,color,2 if active else 1)


def draw_multi_screen(snaps,poses,rates,points,errors,arms,state,cal,threshold,details,
                      infer_width,axis_status,axis_age_s,reused_joints,room_status,
                      pair,candidates,selector,matcher,zone_capture=None):
    if pair is not None:
        # Exactly the images used for association, otherwise selected boxes may
        # highlight the wrong person after detections are reordered.
        screen_snaps=[(pair[i].packet,status) for i,(_packet,status) in enumerate(snaps)]
        screen_poses={pair[i].packet.camera:pair[i] for i in range(2)}
    else:
        screen_snaps,screen_poses=snaps,poses
    canvas=draw_screen(screen_snaps,screen_poses,rates,points,errors,arms,state,cal,threshold,details,
                       infer_width,axis_status,axis_age_s,reused_joints,room_status)
    put(canvas,f'V12 MULTI-PERSON | A:{matcher.last_stats.get("A",0)}'
               f' B:{matcher.last_stats.get("B",0)} matched:{len(candidates)}'
               f' | {selector.state[:56]}',17,79,.48,GOOD if selector.active_id is not None else WARN,2)
    # Mark person identities from the exact pair used for association, not a
    # different newer/older pose frame (which can reorder detections).
    _draw_operator_overlay(canvas,pair,candidates,selector.active_id)
    put(canvas,'P: delayed zone registration | Z: clear zone | R: release operator | C: room reference',
        25,483,.47,FG)
    if zone_capture is not None and zone_capture.active:
        # Dedicated visible banner without obscuring either camera image.
        cv2.rectangle(canvas,(10,462),(1270,493),(55,65,80),-1)
        put(canvas,zone_capture.display(time.perf_counter_ns()),24,485,.57,GOOD,2)
    zone_text=('ZONE 3D SAVED radius '+f'{selector.radius:.2f}m'
               if selector.zone is not None else 'NO 3D ZONE: choosing closest to both image centres')
    put(canvas,zone_text,20,580,.48,GOOD if selector.zone is not None else WARN)
    return canvas




# ---------------- Stage 4 v12: resilient per-view identities and decoupled position ----------------

POSITION_STATE = {'LOST': 0, 'PREDICTED': 1, 'MONO': 2, 'STEREO': 3}


@dataclass
class V12ViewTrack:
    local_id: int
    uv: np.ndarray
    velocity_uv_s: np.ndarray
    seen_ns: int
    confidence: float
    index: int
    pose: object


class V12SingleViewTracker:
    """Independent 2D tracklets. Never assumes detector ordering is stable."""
    def __init__(self, size, confidence=.40, ttl_s=2.5):
        self.size=np.asarray(size,dtype=np.float64)
        self.confidence=float(confidence)
        self.ttl_ns=int(ttl_s*1.e9)
        self.tracks={}
        self.next_id=1
        self.last_sequence=None
        self.observed={}

    def _center(self,pose,index):
        good=[j for j in ANCHOR_JOINTS if pose.scores[index,j]>=self.confidence*.8
              and np.isfinite(pose.keypoints[index,j]).all()]
        if len(good)<2:
            return None
        p=np.mean(pose.keypoints[index,good],axis=0)
        return p if np.isfinite(p).all() else None

    def update(self,pose,now_ns):
        if pose is None:
            # Camera temporarily absent: do not erase the local identity, but
            # never treat an observation older than 400ms as currently visible.
            self.observed={k:t for k,t in self.observed.items()
                           if 0<=now_ns-t.seen_ns<400_000_000}
            return self.observed
        seq=pose.packet.sequence
        if seq==self.last_sequence:
            # Keep last associations only while the image remains fresh.
            self.observed={k:t for k,t in self.observed.items()
                           if 0<=now_ns-t.seen_ns<400_000_000}
            return self.observed
        self.last_sequence=seq
        ts=int(pose.packet.received_ns)
        self.tracks={k:t for k,t in self.tracks.items()
                     if 0<=ts-t.seen_ns<self.ttl_ns}
        detections=[]
        for index in range(len(pose.keypoints)):
            c=self._center(pose,index)
            if c is not None:
                conf=float(np.mean([pose.scores[index,j] for j in ANCHOR_JOINTS
                                    if pose.scores[index,j]>=self.confidence*.8]))
                detections.append((index,c,conf))
        result={}
        tracks=list(self.tracks.values())
        assigned=set()
        if tracks and detections:
            cost=np.full((len(tracks),len(detections)),1.e6,dtype=np.float64)
            for i,t in enumerate(tracks):
                dt=max(0.,min(.5,(ts-t.seen_ns)/1.e9))
                pred=t.uv + t.velocity_uv_s*dt
                for j,(_idx,uv,_score) in enumerate(detections):
                    dist=float(np.linalg.norm((uv-pred)/self.size))
                    # 0.19 screen diagonal at normal frame rate, growing with occlusion.
                    if dist <= min(.33,.14+.12*dt):
                        cost[i,j]=dist
            rows,cols=linear_sum_assignment(cost)
            for i,j in zip(rows,cols):
                if cost[i,j]>=1.e5:
                    continue
                t=tracks[i]
                idx,uv,conf=detections[j]
                dt=(ts-t.seen_ns)/1.e9
                if .025<dt<.8:
                    rate=(uv-t.uv)/dt
                    # Protect velocity against detector jumps.
                    speed=float(np.linalg.norm(rate/self.size))
                    if speed>1.8:
                        rate*=1.8/speed
                    t.velocity_uv_s=.55*t.velocity_uv_s+.45*rate
                t.uv=uv.copy();t.seen_ns=ts;t.confidence=conf
                t.index=idx;t.pose=pose
                result[t.local_id]=t
                assigned.add(j)
        for j,(idx,uv,conf) in enumerate(detections):
            if j in assigned:
                continue
            lid=self.next_id;self.next_id+=1
            t=V12ViewTrack(lid,uv.copy(),np.zeros(2),ts,conf,idx,pose)
            self.tracks[lid]=t;result[lid]=t
        self.observed=result
        return result


@dataclass
class V12GlobalTrack:
    track_id: int
    center_a_m: np.ndarray
    velocity_mps: np.ndarray
    last_stereo_ns: int
    last_2d_ns: int
    view_ids: dict
    stereo_observations: int = 1


class V12MultiPersonMatcher:
    """Cross-view stereo association plus independent per-camera 2D continuity.

    Only stereo-verified people create a new global identity. Once created, a
    person may continue to be *observed* through either camera alone.
    """
    def __init__(self,cal,confidence=.40,max_people=6,ttl_s=3.0):
        self.cal=cal
        self.confidence=float(confidence)
        self.max_people=int(max_people)
        self.ttl_ns=int(ttl_s*1.e9)
        self.views=[V12SingleViewTracker(cal.sizes[k],confidence) for k in range(2)]
        self.tracks={}
        self.next_track_id=1
        self.last_candidates=[]
        self.last_stats={}
        self.active_observations={}
        self.pair_stereo_ok=False
        self.reject_stats={}

    def get_observations(self,global_id,now_ns,max_age_ms=400.):
        t=self.tracks.get(global_id)
        if t is None:
            return {}
        result={}
        for cam,local_id in t.view_ids.items():
            obs=self.views[cam].observed.get(local_id)
            if obs is not None and 0<=now_ns-obs.seen_ns<=max_age_ms*1.e6:
                result[cam]=obs
        return result

    def observed_ids(self,now_ns,max_age_ms=400.):
        return {gid for gid in self.tracks
                if self.get_observations(gid,now_ns,max_age_ms)}

    def _near_stereo(self,c,t,ts):
        dt=max(0.,min(.7,(ts-t.last_stereo_ns)/1.e9))
        pred=t.center_a_m+t.velocity_mps*dt
        dist=float(np.linalg.norm(pred-c.center_a_m))
        return dist<(.65+min(.55,dt))

    def update(self,views,now_ns,stereo_ok=False):
        """views=(pose_A|None,pose_B|None), any observation may be monocular."""
        self.reject_stats={'cross_id_conflict':0,'geometry':0,'jump':0}
        self.pair_stereo_ok=bool(stereo_ok and views[0] is not None and views[1] is not None)
        observed=[self.views[k].update(views[k],now_ns) for k in range(2)]
        self.tracks={gid:t for gid,t in self.tracks.items()
                     if 0<=now_ns-t.last_2d_ns<self.ttl_ns}
        pairs=[]
        if self.pair_stereo_ok and observed[0] and observed[1]:
            aid=list(observed[0]);bid=list(observed[1])
            candidates={}
            cost=np.full((len(aid),len(bid)),1.e6,np.float64)
            for i,la in enumerate(aid):
                for j,lb in enumerate(bid):
                    a=observed[0][la];b=observed[1][lb]
                    c=pair_people_in_3d(self.cal,a.pose,a.index,b.pose,b.index,self.confidence)
                    if c is None:
                        self.reject_stats['geometry']+=1
                        continue
                    a_owner=next((t for t in self.tracks.values() if t.view_ids.get(0)==la),None)
                    b_owner=next((t for t in self.tracks.values() if t.view_ids.get(1)==lb),None)
                    if a_owner is not None and b_owner is not None and a_owner.track_id!=b_owner.track_id:
                        self.reject_stats['cross_id_conflict']+=1
                        continue
                    owner=a_owner if a_owner is not None else b_owner
                    if owner is not None and not self._near_stereo(c,owner,now_ns):
                        self.reject_stats['jump']+=1
                        continue
                    bonus=0.0
                    if a_owner is not None:bonus+=8.
                    if b_owner is not None:bonus+=8.
                    # Stereo model matching is combined with persistent per-view IDs.
                    cost[i,j]=c.match_cost-bonus
                    candidates[i,j]=(c,la,lb,owner)
            if candidates:
                rows,cols=linear_sum_assignment(cost)
                used_global_ids=set()
                for i,j in zip(rows,cols):
                    if (i,j) not in candidates or cost[i,j]>=29.:
                        continue
                    c,la,lb,owner=candidates[i,j]
                    if owner is None:
                        # A new track may reuse a previous stereo identity after
                        # both per-view tracklets are recreated, if spatially close.
                        compatible=[t for t in self.tracks.values()
                                    if t.track_id not in used_global_ids and
                                    self._near_stereo(c,t,now_ns)]
                        owner=min(compatible,key=lambda t:np.linalg.norm(t.center_a_m-c.center_a_m)) if compatible else None
                    if owner is not None and owner.track_id in used_global_ids:
                        continue
                    if owner is None:
                        gid=self.next_track_id;self.next_track_id+=1
                        owner=V12GlobalTrack(gid,c.center_a_m.copy(),np.zeros(3),now_ns,now_ns,{0:la,1:lb})
                        self.tracks[gid]=owner
                    else:
                        dt=(now_ns-owner.last_stereo_ns)/1.e9
                        if .025<dt<.9:
                            v=(c.center_a_m-owner.center_a_m)/dt
                            speed=float(np.linalg.norm(v))
                            if speed>3.:
                                v*=3./speed
                            owner.velocity_mps=.65*owner.velocity_mps+.35*v
                        owner.center_a_m=.45*owner.center_a_m+.55*c.center_a_m
                        owner.last_stereo_ns=now_ns
                        owner.last_2d_ns=now_ns
                        owner.stereo_observations+=1
                        owner.view_ids={0:la,1:lb}
                    c.track_id=owner.track_id
                    pairs.append(c)
                    used_global_ids.add(owner.track_id)
        # Existing global identities survive even when there is NO stereo match.
        # The associated 2D local ID is independent of the other camera.
        for t in self.tracks.values():
            if self.get_observations(t.track_id,now_ns):
                t.last_2d_ns=now_ns
        self.last_candidates=pairs
        self.active_observations={gid:self.get_observations(gid,now_ns)
                                  for gid in self.tracks}
        self.last_stats={'A':len(observed[0]),'B':len(observed[1]),
                         'matched':len(pairs),'track_count':len(self.tracks),
                         'mono_or_partial':sum(bool(v) for v in self.active_observations.values())-len(pairs),
                         'rejected':self.reject_stats.copy()}
        return pairs


class V12OperatorSelector(OperatorSelector):
    """New operators require stereo; an active operator can persist via one view."""
    def update(self,candidates,now_ns,observed_ids=None):
        observed_ids=observed_ids or set()
        if self.active_id is not None and self.active_id in observed_ids:
            current=next((c for c in candidates if c.track_id==self.active_id),None)
            self.last_active_ns=now_ns
            self.state=(f'ACTIVE #{self.active_id} STEREO' if current is not None
                        else f'ACTIVE #{self.active_id} MONO (2D ID HELD)')
            return current
        return super().update(candidates,now_ns)


class V12PositionFilter:
    """Six-dimensional constant velocity Kalman filter for a single person."""
    def __init__(self,xyz,t_ns):
        self.state=np.zeros(6,dtype=np.float64)
        self.state[:3]=np.asarray(xyz,dtype=np.float64).reshape(3)
        self.P=np.diag([.06,.06,.06,.35,.35,.35]).astype(np.float64)
        self.time_ns=int(t_ns)
        self.last_measure_ns=int(t_ns)
        self.last_mode='STEREO'
        self.stereo_count=1
        self.mono_count=0
        self.reject_count=0
        # Each camera frame can be assimilated at most once. Otherwise a stale
        # image repeatedly increases confidence and masquerades as live 3D.
        self.consumed_view_ns={0:-1,1:-1}

    def predict(self,t_ns,mutate=True):
        dt=max(0.,min(1.0,(int(t_ns)-self.time_ns)/1.e9))
        f=np.eye(6)
        f[:3,3:]=np.eye(3)*dt
        g=np.zeros((6,3))
        g[:3,:]=np.eye(3)*(.5*dt*dt)
        g[3:,:]=np.eye(3)*dt
        Q=(g@g.T)*2.0 + np.eye(6)*1.e-8
        x=f@self.state
        P=f@self.P@f.T+Q
        if mutate:
            self.state=x;self.P=P;self.time_ns=int(t_ns)
        return x,P

    def assimilate(self,xyz,t_ns,mode='STEREO',sigma=.10,ray_dir=None):
        xyz=np.asarray(xyz,np.float64).reshape(3)
        if not np.isfinite(xyz).all():
            return False
        if int(t_ns)<self.time_ns:
            return False
        self.predict(t_ns)
        y=xyz-self.state[:3]
        distance=float(np.linalg.norm(y))
        # A jump of several metres in one frame is almost always an ID error.
        dt=max(.03,(int(t_ns)-self.last_measure_ns)/1.e9)
        if distance>max(.55,2.6*dt+.30):
            self.reject_count+=1
            return False
        H=np.zeros((3,6));H[:3,:3]=np.eye(3)
        R=np.eye(3)*(sigma*sigma)
        if mode=='MONO' and ray_dir is not None:
            # A monocular view constrains image-plane position, but NOT range
            # along the optical ray. Never collapse its depth covariance as
            # if a second camera had observed the same torso.
            d=_unit(np.asarray(ray_dir,np.float64).reshape(3))
            if d is not None:
                outer=np.outer(d,d)
                R=(sigma*sigma)*(np.eye(3)-outer)+(0.85**2)*outer
        S=H@self.P@H.T+R
        K=np.linalg.solve(S,(self.P@H.T).T).T
        self.state+=K@y
        self.P=(np.eye(6)-K@H)@self.P@(np.eye(6)-K@H).T+K@R@K.T
        speed=float(np.linalg.norm(self.state[3:]))
        if speed>2.8:self.state[3:]*=2.8/speed
        self.last_measure_ns=int(t_ns)
        self.last_mode=mode
        if mode=='STEREO':self.stereo_count+=1
        else:self.mono_count+=1
        return True


@dataclass
class V12PositionEstimate:
    person_id: int
    xyz_camera_a_m: np.ndarray | None
    state: str
    age_s: float
    uncertainty_m: float
    cameras: int
    last_mode: str


class V12MultiPersonPositionTracker:
    """Every matched identity has its own 3D state. View loss != identity loss.

    Stereo observations anchor metric depth. Mono observations only correct a
    previously stereo-initialized track, with temporal and reprojection gates.
    When every camera loses the person, only a short prediction is exposed.
    """
    def __init__(self,cal,projection_gate_px=135.,predict_s=.65,keep_s=3.0):
        self.cal=cal
        self.max_reproj=float(projection_gate_px)
        self.predict_ns=int(predict_s*1.e9)
        self.keep_ns=int(keep_s*1.e9)
        self.filters={}
        self.last_mode_by_id={}
        self.last_rejects={}

    def _project(self,xyz,cam):
        xyz=np.asarray(xyz,np.float64).reshape(3,1)
        if cam==0:
            R=np.zeros((3,1));T=np.zeros((3,1))
        else:
            R=cv2.Rodrigues(self.cal.R)[0];T=self.cal.T.reshape(3,1)
        uv,_=cv2.projectPoints(xyz,R,T,self.cal.K[cam],self.cal.D[cam])
        return uv.reshape(2)

    def _ray(self,uv,cam):
        norm=cv2.undistortPoints(np.asarray(uv,dtype=np.float64).reshape(1,1,2),
                                 self.cal.K[cam],self.cal.D[cam]).reshape(2)
        direction=_unit(np.asarray([norm[0],norm[1],1.],np.float64))
        if cam==0:
            return np.zeros(3),direction
        C=-self.cal.R.T@self.cal.T.reshape(3)
        direction=_unit(self.cal.R.T@direction)
        return C,direction

    def _torso_uv(self,obs):
        pose=obs.pose;index=obs.index
        sh=[j for j in (5,6) if pose.scores[index,j]>=.33
            and np.isfinite(pose.keypoints[index,j]).all()]
        hip=[j for j in (11,12) if pose.scores[index,j]>=.33
             and np.isfinite(pose.keypoints[index,j]).all()]
        if not sh or not hip:
            return None
        uv=.5*(np.mean(pose.keypoints[index,sh],axis=0)+
               np.mean(pose.keypoints[index,hip],axis=0))
        return uv if np.isfinite(uv).all() else None

    def _mono_measurement(self,f,obs,cam,axes,ts):
        uv=self._torso_uv(obs)
        if uv is None:return None,'NO_TORSO_2D'
        predicted,_P=f.predict(ts,mutate=False)
        anchor=predicted[:3]
        reproj=float(np.linalg.norm(self._project(anchor,cam)-uv))
        if not np.isfinite(reproj) or reproj>self.max_reproj:
            return None,f'2D_GATE {reproj:.0f}px'
        C,d=self._ray(uv,cam)
        if C is None or d is None:return None,'BAD_RAY'
        # A single ray has no independent depth. Preserve prior depth and
        # optionally use a fixed estimated torso-height plane to stabilize X/Y.
        t=max(.1,float(d@(anchor-C)))
        closest=C+d*t
        target=closest
        if axes is not None:
            up=axes[1]
            denom=float(up@d)
            if abs(denom)>.08:
                depth=float(up@(anchor-C))/denom
                if .10<depth<18.:
                    planar=C+d*depth
                    if np.linalg.norm(planar-anchor)<1.0:
                        target=.65*planar+.35*closest
        if not np.isfinite(target).all() or np.linalg.norm(target-anchor)>1.0:
            return None,'3D_GATE'
        return target,'OK'

    def update(self,matcher,candidates,now_ns,axes=None):
        by_id={c.track_id:c for c in candidates}
        self.last_rejects={}
        for gid,t in matcher.tracks.items():
            f=self.filters.get(gid)
            if gid in by_id:
                xyz=torso_anchor(by_id[gid])
                if xyz is not None:
                    if f is None:
                        f=V12PositionFilter(xyz,now_ns)
                        self.filters[gid]=f
                        self.last_mode_by_id[gid]='STEREO'
                        for cam,obs in matcher.get_observations(gid,now_ns).items():
                            f.consumed_view_ns[cam]=obs.seen_ns
                        continue
                    if f.assimilate(xyz,now_ns,'STEREO',sigma=.085):
                        self.last_mode_by_id[gid]='STEREO'
                        for cam,obs in matcher.get_observations(gid,now_ns).items():
                            f.consumed_view_ns[cam]=obs.seen_ns
                        continue
                    self.last_rejects[gid]='STEREO_OUTLIER'
            if f is None:
                continue
            observations=matcher.get_observations(gid,now_ns)
            if not observations:
                continue
            # From multiple monocular hypotheses, select only the geometrically
            # most consistent; do not average two contradictory view estimates.
            hypotheses=[]
            for cam,obs in observations.items():
                if obs.seen_ns<=f.consumed_view_ns[cam]:
                    continue
                # New frame is consumed even if rejected. A bad detection must
                # not be recycled as a fresh monocular observation next tick.
                f.consumed_view_ns[cam]=obs.seen_ns
                xyz,reason=self._mono_measurement(f,obs,cam,axes,now_ns)
                if xyz is not None:
                    score=float(np.linalg.norm(xyz-f.predict(now_ns,False)[0][:3]))
                    hypotheses.append((score,cam,xyz))
                else:
                    self.last_rejects[gid]=reason
            if hypotheses:
                _score,cam,xyz=min(hypotheses,key=lambda v:v[0])
                uv=self._torso_uv(observations[cam])
                ray_dir=self._ray(uv,cam)[1] if uv is not None else None
                if f.assimilate(xyz,now_ns,'MONO',sigma=.14,ray_dir=ray_dir):
                    self.last_mode_by_id[gid]=f'MONO_CAM_{cam}'
                else:self.last_rejects[gid]='MONO_OUTLIER'
        self.filters={gid:f for gid,f in self.filters.items()
                      if gid in matcher.tracks or (now_ns-f.last_measure_ns)<self.keep_ns}

    def estimate(self,gid,now_ns,camera_count=0):
        f=self.filters.get(gid)
        if f is None:
            return V12PositionEstimate(gid,None,'LOST',float('inf'),float('inf'),camera_count,'NONE')
        age=max(0.,(now_ns-f.last_measure_ns)/1.e9)
        if age>self.predict_ns/1e9:
            return V12PositionEstimate(gid,None,'LOST',age,float('inf'),camera_count,f.last_mode)
        x,P=f.predict(now_ns,False)
        uncertainty=float(np.sqrt(max(0.,np.trace(P[:3,:3])/3.)))
        # A state label is fresh only when a new observation has arrived recently.
        recent=age<.15
        mode=f.last_mode if recent else 'PREDICTED'
        if mode=='MONO' and camera_count==0:mode='PREDICTED'
        if mode=='STEREO' and camera_count<2:mode='PREDICTED'
        return V12PositionEstimate(gid,x[:3].copy(),mode,age,uncertainty,camera_count,f.last_mode)


class V12OSCSender(MaxOSCSender):
    """v11 OSC addresses preserved; state + age + track metadata are additive."""
    def __init__(self,*args,**kwargs):
        super().__init__(*args,**kwargs)
        self.person_id=-1
        self.person_present=False
        self.person_count=0
        self.track_count=0
        self.cameras=0
        self.circle_ready=False
        self.position=None
        self.position_state='LOST'
        self.position_age_ms=0.
        self.position_uncertainty_m=0.
        self.stereo_matched=False

    def set_person(self,person_id,present,count,track_count=0,cameras=0,matched=False):
        self.person_id=int(person_id) if person_id is not None else -1
        self.person_present=bool(present)
        self.person_count=int(count)
        self.track_count=int(track_count)
        self.cameras=int(cameras)
        self.stereo_matched=bool(matched)

    def set_circle_position(self,position,circle_ready,state='LOST',age_s=0.,uncertainty_m=0.):
        self.position=position
        self.circle_ready=bool(circle_ready)
        self.position_state=state
        self.position_age_ms=min(60000.,max(0.,float(age_s)*1000.)) if math.isfinite(age_s) else 60000.
        self.position_uncertainty_m=min(99.,max(0.,float(uncertainty_m))) if math.isfinite(uncertainty_m) else 99.

    def send_frame(self,arms,room_locked):
        super().send_frame(arms,room_locked)
        self._send('/tracking/person/present',int(self.person_present))
        # Keep the selected ID stable during brief PREDICTED/LOST intervals.
        self._send('/tracking/person/id',self.person_id)
        self._send('/tracking/person/count',self.person_count)
        self._send('/tracking/person/track_count',self.track_count)
        self._send('/tracking/person/camera_count',self.cameras)
        self._send('/tracking/person/stereo_matched',int(self.stereo_matched))
        self._send('/tracking/person/circle_ready',int(self.circle_ready))
        valid=bool(self.circle_ready and self.position is not None and self.position_state!='LOST')
        self._send('/tracking/person/pos_valid',int(valid))
        self._send('/tracking/person/position_state',POSITION_STATE.get(self.position_state,0) if valid else 0)
        self._send('/tracking/person/position_age_ms',float(self.position_age_ms))
        self._send('/tracking/person/position_uncertainty_m',float(self.position_uncertainty_m))
        self._send('/tracking/person/theta_valid',int(valid and self.position['theta_valid']))
        if valid:
            for key in ('x','y','r','x_m','y_m'):
                self._send('/tracking/person/'+key,float(self.position[key]))
            self._send('/tracking/person/inside',int(self.position['inside']))
            if self.position['theta_valid']:
                self._send('/tracking/person/theta',float(self.position['theta']))

    def close(self):
        self.set_person(None,False,0)
        self.set_circle_position(None,False)
        super().close()


def choose_views_v12(history,cal,max_age_ms,max_skew_ms):
    """Best-effort independent camera observations, even when one sees nobody."""
    now=time.perf_counter_ns()
    latest=[]
    for i,name in enumerate(cal.names):
        valid=[p for p in history.get(name,())
               if 0<=now-p.packet.received_ns<=max_age_ms*1.e6]
        p=max(valid,key=lambda v:v.packet.received_ns) if valid else None
        if p is not None:
            h,w=p.packet.image.shape[:2]
            if (w,h)!=cal.sizes[i]:
                return (None,None),False,f'RESOLUTION MISMATCH {name} {(w,h)}'
        latest.append(p)
    a,b=latest
    if a is not None and b is not None:
        skew=abs(a.packet.received_ns-b.packet.received_ns)/1.e6
        # Use the freshest pose from EACH camera for local 2D ID tracking.
        # Replaying an older stereo-aligned pair could rewind a local tracker
        # and cause an unnecessary identity switch. When skew is high, the
        # current observations are still useful for MONO position updates.
        stereo_ok=(skew<=max_skew_ms and len(a.keypoints)>0 and len(b.keypoints)>0
                   and max(now-a.packet.received_ns,now-b.packet.received_ns)<300_000_000)
        return (a,b),stereo_ok,f'VIEW A:{len(a.keypoints)} B:{len(b.keypoints)} | skew {skew:.0f}ms'
    return (a,b),False,('MONO A' if a is not None else 'MONO B' if b is not None else 'NO POSE DATA')


def draw_v12_tracking_overlay(canvas,matcher,selector,estimate,cameras,position,now_ns):
    """Independent diagnostics: 2D IDs, stereo match, selected ID, position mode."""
    cv2.rectangle(canvas,(10,588),(790,732),(35,39,46),-1)
    observed=matcher.observed_ids(now_ns)
    put(canvas,f'V12 | 2D A:{matcher.last_stats.get("A",0)} B:{matcher.last_stats.get("B",0)}'
               f' | STEREO:{len(matcher.last_candidates)} | IDs:{len(matcher.tracks)}',20,608,.48,FG)
    put(canvas,f'SELECTED ID:{selector.active_id if selector.active_id is not None else "NONE"}'
               f' | visible cameras:{cameras} | matched:{int(any(c.track_id==selector.active_id for c in matcher.last_candidates))}',
        20,633,.48,GOOD if cameras else WARN)
    if estimate is not None:
        state=estimate.state
        age=(f'{estimate.age_s*1000.:.0f}ms' if math.isfinite(estimate.age_s) else 'N/A')
        put(canvas,f'POSITION: {state} | measurement age {age} | model sigma {estimate.uncertainty_m:.2f}m',
            20,658,.52,GOOD if state=='STEREO' else WARN if state in ('MONO','PREDICTED') else BAD,2)
    else:
        put(canvas,'POSITION: LOST / NO SELECTED PERSON',20,658,.52,BAD,2)
    rejected=matcher.last_stats.get('rejected',{})
    put(canvas,f'REJECTIONS: geometry {rejected.get("geometry",0)} | id conflict {rejected.get("cross_id_conflict",0)}'
               f' | jump {rejected.get("jump",0)}',20,686,.47,FG)
    put(canvas,'POSITION: STEREO > MONO > PREDICTED > LOST | P zone | O circle | S diagnostic',
        20,712,.43,FG)


def draw_v12_view_ids(canvas,matcher,selected_id,now_ns):
    """Show independently tracked person IDs on A and B, even without stereo."""
    for cam,tracker in enumerate(matcher.views):
        x_offset=12+640*cam
        for local_id,obs in tracker.observed.items():
            if not 0<=now_ns-obs.seen_ns<400_000_000:
                continue
            src=obs.pose.packet.image
            h,w=src.shape[:2]
            scale=min(610./w,350./h)
            image_w=round(w*scale)
            origin_x=x_offset+(610-image_w)//2
            cx=int(origin_x+float(obs.uv[0])*scale)
            cy=int(110+float(obs.uv[1])*scale)
            global_id=next((t.track_id for t in matcher.tracks.values()
                            if t.view_ids.get(cam)==local_id),None)
            active=(global_id is not None and global_id==selected_id)
            if not (x_offset<=cx<x_offset+610 and 110<=cy<=460):
                continue
            color=GOOD if active else WARN if global_id is not None else (170,170,170)
            cv2.circle(canvas,(cx,cy),5,color,-1,cv2.LINE_AA)
            label=(f'ID {global_id}' if global_id is not None
                   else f'2D {local_id} (unmatched)')
            put(canvas,label,cx+8,min(453,max(122,cy-6)),.41,color,2 if active else 1)


@dataclass
class CameraStreamHealth:
    # Source-frame identity (not the pose-detection result).
    frame_key: int | None = None
    last_new_ns: int | None = None
    black_since_ns: int | None = None
    last_sample_ns: int = 0


class CameraWatchdog:
    """Watch the RAW frames delivered by CameraManager, independently for A/B.

    Detects acquisition stalls and sustained nearly-all-black source frames.
    Does not mistake an empty scene (no detected person) for camera failure.
    A dark exhibition scene may look black: disable the black-pixel test if
    necessary with --camera-disable-blackout-check.

    This file does not own VideoCapture. On failure, main() recreates the
    CameraManager + PoseWorker pair. Single-camera reconnects require changes
    to core/camera_manager.py and cannot safely be assumed here.
    """

    def __init__(self, camera_names, black_s=3.0, stall_s=5.0,
                 startup_grace_s=12.0, detect_black=True):
        self.names = tuple(camera_names)
        self.black_ns = int(black_s * 1e9)
        self.stall_ns = int(stall_s * 1e9)
        self.startup_ns = int(startup_grace_s * 1e9)
        self.detect_black = bool(detect_black)
        self.sample_interval_ns = 250_000_000  # Avoid per-frame statistics on 1080p.
        self.reset()

    def reset(self):
        self.started_ns = time.perf_counter_ns()
        self.streams = {name: CameraStreamHealth() for name in self.names}

    @staticmethod
    def _looks_black(frame):
        # Check a sparse sample from CameraManager's unmodified source image.
        # Real black/corrupt capture frames are usually near 0 across all pixels.
        if frame is None or not isinstance(frame, np.ndarray) or not frame.size:
            return True
        pixels = frame[::32, ::32]
        return float(np.mean(pixels)) <= 3.0 and float(np.percentile(pixels, 99)) <= 10.0

    def check(self, snapshots, now_ns=None):
        """Return a recovery reason or None. Read-only; never touches cameras."""
        now_ns = time.perf_counter_ns() if now_ns is None else int(now_ns)
        packets = {status.camera: packet for packet, status in snapshots}
        reasons = []
        for name in self.names:
            health = self.streams[name]
            packet = packets.get(name)
            if packet is not None:
                frame_key = packet.sequence  # A refreshed timestamp must not mask a frozen sequence.
                if frame_key != health.frame_key:
                    health.frame_key = frame_key
                    # Do not treat an already-expired buffered packet as live.
                    if 0 <= now_ns - packet.received_ns < self.stall_ns:
                        health.last_new_ns = now_ns
                    if (self.detect_black and
                            now_ns - health.last_sample_ns >= self.sample_interval_ns):
                        health.last_sample_ns = now_ns
                        if self._looks_black(packet.image):
                            if health.black_since_ns is None:
                                health.black_since_ns = now_ns
                        else:
                            health.black_since_ns = None
            if now_ns - self.started_ns < self.startup_ns:
                continue  # Let devices and exposure settle at initial open.
            base_ns = health.last_new_ns if health.last_new_ns is not None else self.started_ns
            if now_ns - base_ns >= self.stall_ns:
                reasons.append(f'{name}: no fresh captured frame for {(now_ns-base_ns)/1e9:.1f}s')
            elif (self.detect_black and health.black_since_ns is not None and
                  now_ns - health.black_since_ns >= self.black_ns):
                reasons.append(f'{name}: source frames almost entirely black for '
                               f'{(now_ns-health.black_since_ns)/1e9:.1f}s')
        return '; '.join(reasons) if reasons else None


def main():
    p=argparse.ArgumentParser(description=__doc__,formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('--calibration',default='data/calibration_stage3_fresh/calibration_result.json')
    p.add_argument('--config',default='config/cameras_stage3.json')
    p.add_argument('--device',choices=('cuda','cpu'),default='cuda')
    p.add_argument('--mode',choices=('lightweight','balanced','performance'),default='lightweight')
    p.add_argument('--threshold',type=float,default=.40)
    p.add_argument('--max-age-ms',type=float,default=850.)
    p.add_argument('--max-skew-ms',type=float,default=90.)
    p.add_argument('--max-reprojection-px',type=float,default=14.)
    p.add_argument('--pose-width',type=int,default=1280)
    p.add_argument('--room-calibration-frames',type=int,default=14)
    p.add_argument('--room-reference-file',default=None)
    p.add_argument('--reset-room-reference',action='store_true')
    p.add_argument('--axis-hold-s',type=float,default=1.0)
    p.add_argument('--arm-hold-s',type=float,default=.45)
    p.add_argument('--prediction-horizon-s',type=float,default=.24)
    p.add_argument('--max-nfev',type=int,default=18)
    p.add_argument('--disable-motion-alignment',action='store_true')
    p.add_argument('--arm-smooth-s',type=float,default=.12)
    p.add_argument('--osc-host',default='127.0.0.1')
    p.add_argument('--osc-port',type=int,default=9010)
    p.add_argument('--osc-hz',type=float,default=25.)
    p.add_argument('--osc-target',action='append',type=parse_osc_target,default=[],metavar='HOST:PORT')
    p.add_argument('--no-osc',action='store_true')
    p.add_argument('--osc-test',action='store_true')
    p.add_argument('--osc-test-seconds',type=float,default=8.)
    p.add_argument('--zone-file',default=None)
    p.add_argument('--zone-countdown-s',type=float,default=10.)
    p.add_argument('--zone-still-s',type=float,default=1.)
    p.add_argument('--reset-zone',action='store_true')
    p.add_argument('--zone-radius-m',type=float,default=1.25)
    p.add_argument('--circle-file',default=None)
    p.add_argument('--circle-radius-m',type=float,default=None)
    p.add_argument('--circle-countdown-s',type=float,default=10.)
    p.add_argument('--circle-still-s',type=float,default=1.)
    p.add_argument('--reset-circle',action='store_true')
    p.add_argument('--person-acquire-frames',type=int,default=4)
    p.add_argument('--person-lost-s',type=float,default=1.4)
    p.add_argument('--max-people',type=int,default=6)
    p.add_argument('--position-predict-s',type=float,default=.65,
                   help='Maximum seconds of position prediction after last valid observation')
    p.add_argument('--mono-reprojection-gate-px',type=float,default=135.,
                   help='Max distance between expected 2D torso and monocular torso detection')
    p.add_argument('--disable-camera-auto-recovery',action='store_true',
                   help='Disable video watchdog and camera-subsystem auto-restart')
    p.add_argument('--camera-disable-blackout-check',action='store_true',
                   help='Only detect stalled frames; for intentionally near-black camera scenes')
    p.add_argument('--camera-blackout-seconds',type=float,default=3.0)
    p.add_argument('--camera-stall-seconds',type=float,default=5.0)
    p.add_argument('--camera-startup-grace-seconds',type=float,default=12.0)
    p.add_argument('--camera-recovery-cooldown-seconds',type=float,default=10.0)
    args=p.parse_args()
    if args.osc_test:
        v12_osc_demo(args)
        return
    if not .2<=args.zone_radius_m<=5.:
        p.error('--zone-radius-m must be in [0.2,5] metres')
    if args.circle_radius_m is not None and not (.2<=args.circle_radius_m<=20.):
        p.error('--circle-radius-m must be in [0.2,20] metres')
    if not 1.<=args.zone_countdown_s<=120. or not .3<=args.zone_still_s<=5.:
        p.error('Zone countdown must be 1..120s and still time .3..5s')
    if not 1.<=args.circle_countdown_s<=120. or not .3<=args.circle_still_s<=5.:
        p.error('Circle countdown must be 1..120s and still time .3..5s')
    if not 1<=args.max_people<=16:
        p.error('--max-people must be 1..16')
    if not .15<=args.position_predict_s<=2.0:
        p.error('--position-predict-s must be .15..2.0')
    if (args.camera_blackout_seconds<=0 or args.camera_stall_seconds<=0 or
            args.camera_startup_grace_seconds<0 or args.camera_recovery_cooldown_seconds<0):
        p.error('Camera watchdog seconds must be positive (grace/cooldown may be zero)')
    logging.basicConfig(level=logging.INFO,format='%(asctime)s %(levelname)s %(message)s')
    cal=load_calibration(Path(args.calibration))
    backend,configs=load_settings(Path(args.config))
    configured_names=tuple(c.name for c in configs)
    if configured_names!=cal.names:
        raise ValueError(f'Camera order {configured_names} does not match calibration {cal.names}')
    for i,c in enumerate(configs):
        if (c.width,c.height)!=cal.sizes[i]:
            raise ValueError(f'{c.name}: requested {(c.width,c.height)}, calibrated {cal.sizes[i]}')
    print('V12: independent 2D IDs / cross-camera stereo / mono position correction / Kalman prediction',flush=True)
    print('Previous ROOM reference, operator zone, circular origin and OSC targets are retained.',flush=True)
    print('OSC position_state: 3=STEREO, 2=MONO, 1=PREDICTED, 0=LOST.',flush=True)
    estimator=init_model(args.device,args.mode)
    def create_camera_subsystem():
        # Keep the original camera names/order/settings. Stage3 3D calibration
        # is not modified, and we reuse the existing pose model on the GPU.
        mgr=CameraManager(configs,backend)
        pose_worker=HistoryPoseWorker(mgr,FastPoseProcessor(estimator,args.pose_width))
        return mgr,pose_worker
    manager,worker=create_camera_subsystem()
    watchdog=(None if args.disable_camera_auto_recovery else CameraWatchdog(
        cal.names,args.camera_blackout_seconds,args.camera_stall_seconds,
        args.camera_startup_grace_seconds,not args.camera_disable_blackout_check))
    recovery_count=0
    last_recovery_ns=-10**30
    if watchdog is not None:
        print('CAMERA WATCHDOG: ENABLED (stalled/black source frames -> restart both camera inputs).',
              flush=True)
        try:
            log_path=Path('data/stage4_diagnostics/camera_recovery.log')
            log_path.parent.mkdir(parents=True,exist_ok=True)
            file_handler=logging.FileHandler(log_path,encoding='utf-8')
            file_handler.setFormatter(logging.Formatter('%(asctime)s %(levelname)s %(message)s'))
            logging.getLogger().addHandler(file_handler)
            print(f'CAMERA WATCHDOG: recovery log at {log_path}',flush=True)
        except OSError as exc:
            logging.warning('Camera watchdog file logging unavailable: %s',exc)
    room_frame=PersistentRoomFrame(required=args.room_calibration_frames,
                                   calibration_file=args.calibration,
                                   reference_file=args.room_reference_file,
                                   force_new=args.reset_room_reference)
    matcher=V12MultiPersonMatcher(cal,args.threshold,args.max_people)
    selector=V12OperatorSelector(args.calibration,args.zone_file,args.zone_radius_m,
                                 args.person_acquire_frames,args.person_lost_s,args.reset_zone)
    zone_capture=DelayedZoneCapture(args.zone_countdown_s,args.zone_still_s)
    circle=CircularSpace(args.calibration,room_frame.reference_path,args.circle_file,
                         args.circle_radius_m,args.reset_circle)
    circle_capture=DelayedCircleCapture(args.circle_countdown_s,args.circle_still_s)
    position_tracker=V12MultiPersonPositionTracker(cal,args.mono_reprojection_gate_px,args.position_predict_s)
    print('CIRCLE: '+circle.status(room_frame.axes),flush=True)
    if circle.radius is None:
        print('CIRCLE: supply --circle-radius-m with measured radius.',flush=True)

    def fresh_filters():
        return (StructuralStereoTracker(cal,args.threshold,args.max_reprojection_px,
                                        args.prediction_horizon_s,args.max_nfev),
                TemporalBodyAxes(hold_s=args.axis_hold_s),
                StableArmOutputs(hold_s=args.arm_hold_s,smooth_s=args.arm_smooth_s))
    tracker,torso_tracker,arm_filter=fresh_filters()
    last_track_id=None
    osc_sender=(None if args.no_osc else V12OSCSender(args.osc_host,args.osc_port,
                                                       args.osc_hz,args.osc_target))
    if osc_sender:
        print(f'OSC TARGETS: {osc_sender.destinations}',flush=True)
    last_sequences=(None,None)
    latest_pair=None
    latest_stereo_ns=-1
    current_candidates=[]
    points,errors,details,meta={},{},{},{}
    reused_joints=set()
    axis_status,axis_age_s='NOT READY',None
    state='WAITING FOR MULTI-PERSON 2D DETECTION'
    fit_status='NOT FITTING'
    manager.start()
    try:
        worker.start()
        cv2.namedWindow(WINDOW,cv2.WINDOW_NORMAL)
        cv2.resizeWindow(WINDOW,W,H)
        while True:
            snaps=manager.snapshots()
            # IMPORTANT: inspect raw CameraManager frames, not pose results.
            # A blank scene with no person is NOT a camera blackout.
            failure=watchdog.check(snaps) if watchdog is not None else None
            now_for_recovery=time.perf_counter_ns()
            if (failure is not None and
                    now_for_recovery-last_recovery_ns >= int(args.camera_recovery_cooldown_seconds*1e9)):
                recovery_count+=1
                last_recovery_ns=now_for_recovery
                logging.warning('CAMERA AUTO-RECOVERY #%d: %s',recovery_count,failure)
                # Inform Max/TD immediately: do not hold stale, valid positions.
                if osc_sender is not None:
                    osc_sender.set_person(None,False,0,0,0,False)
                    osc_sender.set_circle_position(None,False,'LOST')
                    osc_sender.send_frame({},False)
                # CameraManager owns capture threads. Its public interface here
                # exposes start/stop, not a per-device reopen. Recreate BOTH
                # capture streams plus their pose worker in a controlled order.
                worker.stop()
                manager.stop()
                manager,worker=create_camera_subsystem()
                manager.start()
                worker.start()
                watchdog.reset()
                # Camera exposure, indexes and captures were reopened. Keep
                # persistent ROOM axes, P-zone, O-circle, and OSC destinations.
                # In-memory person IDs must reacquire after discontinuity.
                next_person_id=matcher.next_track_id
                matcher=V12MultiPersonMatcher(cal,args.threshold,args.max_people)
                matcher.next_track_id=next_person_id  # No ID reuse this session.
                position_tracker=V12MultiPersonPositionTracker(
                    cal,args.mono_reprojection_gate_px,args.position_predict_s)
                selector.reset_selection()
                tracker,torso_tracker,arm_filter=fresh_filters()
                last_track_id=None
                last_sequences=(None,None)
                latest_pair=None
                latest_stereo_ns=-1
                current_candidates=[]
                points,errors,details,meta={},{},{},{}
                reused_joints=set()
                axis_status,axis_age_s='NOT READY',None
                fit_status='REACQUIRING AFTER CAMERA RESTART'
                logging.info('CAMERA AUTO-RECOVERY #%d: capture + pose worker restarted; '
                             'saved calibration/zone/circle and OSC targets retained',recovery_count)
                continue
            results,rates,_worker_state,worker_error=worker.snapshot()
            history=worker.history_snapshot()
            views,stereo_ok,status=choose_views_v12(history,cal,args.max_age_ms,args.max_skew_ms)
            now_ns=time.perf_counter_ns()
            sequences=tuple(pose.packet.sequence if pose is not None else None for pose in views)
            if sequences!=last_sequences:
                current_candidates=matcher.update(views,now_ns,stereo_ok)
                # EVERY existing ID gets independent 3D position state, regardless
                # of which person is selected to control the art installation.
                position_tracker.update(matcher,current_candidates,now_ns,room_frame.axes)
                ids_seen=matcher.observed_ids(now_ns)
                selected=selector.update(current_candidates,now_ns,ids_seen)
                registration=zone_capture.update(current_candidates,now_ns)
                circle_registration=circle_capture.update(current_candidates,now_ns)
                if circle_registration is not None:
                    _person,median_origin=circle_registration
                    circle.save_origin(median_origin,room_frame.axes)
                if registration is not None:
                    person,median_pos=registration
                    if selector.save_from_candidate(person,median_pos):
                        selector.active_id=person.track_id
                        selector.last_active_ns=now_ns
                        selector.pending_id=None
                        selector.pending_count=0
                        selector.state=f'ACTIVE #{person.track_id} (ZONE REGISTERED)'
                        selected=person
                if selector.active_id!=last_track_id:
                    tracker,torso_tracker,arm_filter=fresh_filters()
                    last_track_id=selector.active_id
                    points,errors,details,meta={},{},{},{}
                    print(f'PERSON SWITCH: #{last_track_id}; arm filter reset, position track IDs retained.',flush=True)
                if selected is not None and stereo_ok and all(v is not None for v in views):
                    single=(select_pose_person(views[0],selected.camera_a_index),
                            select_pose_person(views[1],selected.camera_b_index))
                    points,errors,details,meta,fit_status=tracker.update(single,now_ns)
                    observed={j:x for j,x in points.items()
                              if meta.get(j,{}).get('state') in ('STEREO','MONO')}
                    axes,axis_status,axis_age_s=torso_tracker.update(observed,now_ns)
                    room_axes,room_status=room_frame.update(observed,meta)
                    reused_joints={j for j,m in meta.items() if m['state']!='STEREO'}
                    fresh=arm_metrics_flexible(points,axes,room_axes)
                    labels={}
                    for side,(sh,_el,wr) in ARMS.items():
                        if side not in fresh:
                            continue
                        source=(meta[sh]['state'],meta[wr]['state'])
                        if source==('STEREO','STEREO') and (room_axes is not None or axis_status=='LIVE'):
                            labels[side]='FUSED'
                        elif 'PRED' in source or (room_axes is None and axis_status=='HELD'):
                            labels[side]='ESTIMATED'
                        else:
                            labels[side]='MONO'
                    arm_filter.update(fresh,labels,now_ns)
                    latest_pair=views
                    latest_stereo_ns=now_ns
                else:
                    # Do not run a 3D arm fit against different people or a
                    # potentially invalid single-view pairing.
                    fit_status='MONO / PREDICTED POSITION; arm fit awaits stereo'
                    latest_pair=None
                last_sequences=sequences
            else:
                # Observation age and operator ID selection are separate state
                # machines; expire the former without destroying the latter.
                if selector.active_id is not None:
                    selector.update([],now_ns,matcher.observed_ids(now_ns))
            if selector.active_id!=last_track_id:
                tracker,torso_tracker,arm_filter=fresh_filters()
                last_track_id=selector.active_id
                points,errors,details,meta={},{},{},{}
                latest_pair=None
            active_obs=matcher.get_observations(selector.active_id,now_ns)
            active_cameras=len(active_obs)
            active_present=active_cameras>=1
            active_stereo=any(c.track_id==selector.active_id for c in current_candidates)
            if active_stereo and latest_pair is not None:
                freshest=min(p.packet.received_ns for p in latest_pair)
                active_stereo=(0<=now_ns-freshest<260_000_000)
            else:
                active_stereo=False
            arms=arm_filter.snapshot(now_ns) if active_stereo else {}
            estimation=position_tracker.estimate(selector.active_id,now_ns,active_cameras)
            circle_position=None
            circle_ready=circle.ready(room_frame.axes)
            if estimation.xyz_camera_a_m is not None and circle_ready:
                circle_position=circle.project(estimation.xyz_camera_a_m,room_frame.axes)
            if osc_sender is not None:
                osc_sender.set_person(selector.active_id,active_present,len(current_candidates),
                                      len(matcher.tracks),active_cameras,active_stereo)
                osc_sender.set_circle_position(circle_position,circle_ready,
                                               estimation.state,estimation.age_s,
                                               estimation.uncertainty_m)
                osc_sender.send_if_due(arms,room_frame.axes is not None,now_ns)
            state=(f'{status} | matched:{len(current_candidates)} | '
                   f'{selector.state} | {fit_status}')
            if worker_error:
                state='POSE ERROR: '+worker_error[:110]
            draw_pair=views if all(p is not None for p in views) else None
            view=draw_multi_screen(snaps,results,rates,points,errors,arms,state,cal,
                                   args.threshold,details,args.pose_width,axis_status,
                                   axis_age_s,reused_joints,room_frame.status,
                                   draw_pair,current_candidates,selector,matcher,zone_capture)
            _circle_overlay(view,circle,room_frame.axes,circle_position,circle_capture,now_ns)
            draw_v12_tracking_overlay(view,matcher,selector,estimation,active_cameras,circle_position,now_ns)
            draw_v12_view_ids(view,matcher,selector.active_id,now_ns)
            cv2.imshow(WINDOW,view)
            key=cv2.waitKey(14)&0xff
            if key in (27,ord('q'),ord('Q')):
                break
            if key in (ord('p'),ord('P')):
                if circle_capture.active:circle_capture.cancel()
                if zone_capture.active:zone_capture.cancel()
                else:zone_capture.start(time.perf_counter_ns())
            if key in (ord('o'),ord('O')):
                if zone_capture.active:zone_capture.cancel()
                if circle_capture.active:circle_capture.cancel()
                else:circle_capture.start(time.perf_counter_ns())
            if key in (ord('x'),ord('X')):
                if circle_capture.active:circle_capture.cancel()
                circle.clear_origin()
            if key in (ord('z'),ord('Z')):
                if zone_capture.active:zone_capture.cancel()
                selector.clear_zone()
            if key in (ord('r'),ord('R')):
                selector.reset_selection()
                tracker,torso_tracker,arm_filter=fresh_filters()
                last_track_id=None
                current_candidates=[]
                latest_pair=None
                # Keep scene-wide per-person tracklets, but reset current arm
                # output so a new operator never inherits previous joint data.
            if key in (ord('n'),ord('N')):
                ids=sorted(matcher.observed_ids(now_ns))
                if ids:
                    current=selector.active_id
                    idx=(ids.index(current)+1)%len(ids) if current in ids else 0
                    selector.active_id=ids[idx]
                    selector.last_active_ns=now_ns
                    selector.pending_id=None
                    selector.pending_count=0
                    selector.state=f'MANUALLY SELECTED #{selector.active_id}'
                    last_track_id=None
                    latest_pair=None
                    print(f'MANUAL SELECT: person #{selector.active_id}',flush=True)
            if key in (ord('c'),ord('C')):
                room_frame.reset()
                arm_filter=StableArmOutputs(hold_s=args.arm_hold_s,smooth_s=args.arm_smooth_s)
                print('ROOM FRAME RESET: C changes stored room axes.',flush=True)
            if key in (ord('s'),ord('S')):
                all_estimations={}
                for pid in matcher.tracks:
                    cams=len(matcher.get_observations(pid,now_ns))
                    est=position_tracker.estimate(pid,now_ns,cams)
                    all_estimations[str(pid)]={
                        'state':est.state,'age_s':est.age_s if math.isfinite(est.age_s) else None,
                        'uncertainty_m':est.uncertainty_m if math.isfinite(est.uncertainty_m) else None,
                        'camera_count':cams,
                        'xyz_camera_A_m':est.xyz_camera_a_m.tolist() if est.xyz_camera_a_m is not None else None,
                        'circle':circle.project(est.xyz_camera_a_m,room_frame.axes)
                        if est.xyz_camera_a_m is not None and circle_ready else None,
                        'view_tracklet_ids':matcher.tracks[pid].view_ids.copy(),
                        'position_reject':position_tracker.last_rejects.get(pid),
                    }
                save_diagnostic(view,points,errors,arms,state,details,axis_status,
                                axis_age_s,meta,room_frame,{
                    'version':12,
                    'detected':matcher.last_stats,
                    'selected_id':selector.active_id,
                    'selected_camera_count':active_cameras,
                    'selected_position_state':estimation.state,
                    'selected_position_age_s':estimation.age_s if math.isfinite(estimation.age_s) else None,
                    'selected_position_uncertainty_m':estimation.uncertainty_m if math.isfinite(estimation.uncertainty_m) else None,
                    'selected_position':circle_position,
                    'zone_center_camera_A_m':selector.zone.tolist() if selector.zone is not None else None,
                    'zone_capture':zone_capture.display(now_ns),
                    'circle':{'status':circle.status(room_frame.axes),
                              'radius_m':circle.radius,
                              'origin_camera_A_m':circle.origin.tolist() if circle.origin is not None else None,
                              'capture_status':circle_capture.display(now_ns)},
                    'person_track_states':all_estimations,
                    'stereo_matched_tracks':[{'id':c.track_id,
                         'camera_A_index':c.camera_a_index,'camera_B_index':c.camera_b_index,
                         'center_camera_A_m':c.center_a_m.tolist(),
                         'torso_points':len(c.joint_xyz),
                         'reprojection_mean_px':c.mean_error_px,'match_cost':c.match_cost}
                         for c in current_candidates],
                })
    except KeyboardInterrupt:
        pass
    finally:
        if osc_sender is not None:osc_sender.close()
        worker.stop()
        manager.stop()
        cv2.destroyAllWindows()
    print('Stage 4 v12 stopped.',flush=True)


def v12_osc_demo(args):
    """Camera-free Max/TD compatibility test, including position modes."""
    sender=V12OSCSender(args.osc_host,args.osc_port,args.osc_hz,args.osc_target)
    start=time.perf_counter()
    try:
        while time.perf_counter()-start<max(.1,args.osc_test_seconds):
            t=time.perf_counter()-start
            angle=math.radians(t*40.)
            x=.65*math.sin(angle);y=.65*math.cos(angle)
            status=['STEREO','MONO','PREDICTED'][int(t)%3]
            sender.set_person(1,status!='PREDICTED',1,1,2 if status=='STEREO' else 1,status=='STEREO')
            sender.set_circle_position({'x':x,'y':y,'r':.65,'theta':(math.degrees(math.atan2(x,y))+360)%360,
                                        'inside':1,'theta_valid':1,'x_m':2*x,'y_m':2*y},
                                       True,status,.03 if status!='PREDICTED' else .3,.12)
            arms={'LEFT':{'tracking_state':'FUSED','azimuth_room_deg':(t*36.)%360.,
                          'elevation_room_deg':0.,'measurement_age_s':0.}}
            sender.send_if_due(arms,True)
            time.sleep(.006)
    except KeyboardInterrupt:
        pass
    finally:sender.close()
    print('V12 OSC test stopped.',flush=True)


if __name__=='__main__':
    main()
