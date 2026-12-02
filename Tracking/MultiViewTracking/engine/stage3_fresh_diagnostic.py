r"""MultiViewTracking Stage 3 FRESH calibration (two USB webcams).

Capture NEW Camera A, Camera B and paired observations AFTER focus adjustment.
Leaves previous data completely untouched. Designed for Windows Python 3.13.

Install only if SciPy is missing:
  .\.venv\Scripts\python.exe -m pip install scipy

Run:
  .\.venv\Scripts\python.exe stage3_fresh.py --test-sound
  .\.venv\Scripts\python.exe stage3_fresh.py
  .\.venv\Scripts\python.exe stage3_fresh.py --stereo-focus
  .\.venv\Scripts\python.exe stage3_fresh.py --solve-only

Requirements: existing core/camera_manager.py, OpenCV contrib, NumPy, SciPy.
DO NOT move cameras, rotate zoom/focus rings, or change capture mode between
capture and using the computed intrinsics/extrinsics.
"""
from __future__ import annotations

import argparse
import json
import logging
import math
import os
import queue
import threading
import time
import wave
import struct
from dataclasses import dataclass
from datetime import datetime
from pathlib import Path

import cv2
import numpy as np

from core.camera_manager import CameraManager, load_settings


WINDOW = "MultiViewTracking | Stage 3 Calibration"
DEFAULT_OUT = "data/calibration_stage3_fresh"


def make_board(args):
    if not hasattr(cv2, "aruco") or not hasattr(cv2.aruco, "CharucoDetector"):
        raise RuntimeError("OpenCV aruco is missing. Install opencv-contrib-python.")
    if not hasattr(cv2.aruco, args.dictionary):
        raise ValueError(f"Unknown dictionary: {args.dictionary}")
    dictionary = cv2.aruco.getPredefinedDictionary(getattr(cv2.aruco, args.dictionary))
    board = cv2.aruco.CharucoBoard(
        (args.columns, args.rows),
        args.square_mm / 1000.0,
        args.marker_mm / 1000.0,
        dictionary,
    )
    # Keep the ordinary detector as the primary path. Only retry weak detections.
    params = cv2.aruco.DetectorParameters()
    params.adaptiveThreshWinSizeMax = 53
    params.minMarkerPerimeterRate = .012
    params.perspectiveRemovePixelPerCell = 8
    charuco = cv2.aruco.CharucoParameters()
    charuco.tryRefineMarkers = True
    return board, (cv2.aruco.CharucoDetector(board),
                   cv2.aruco.CharucoDetector(board, charuco, params),
                   cv2.createCLAHE(clipLimit=2.0, tileGridSize=(8, 8)))


@dataclass
class Observation:
    name: str
    packet: object
    status: object
    points: dict[int, tuple[float, float]]
    corners: object
    ids: object
    marker_corners: object
    marker_ids: object
    detection_mode: str = "RAW"

    @property
    def count(self):
        return len(self.points)

    @property
    def size(self):
        h, w = self.packet.image.shape[:2]
        return w, h

    def normalized(self):
        w, h = self.size
        return {i: (xy[0] / w, xy[1] / h) for i, xy in self.points.items()}


def detect(name, packet, status, detector):
    gray = cv2.cvtColor(packet.image, cv2.COLOR_BGR2GRAY)
    primary, retry, clahe = detector
    result = primary.detectBoard(gray)
    mode = "RAW"
    def n(result):
        return len(result[1]) if result[1] is not None else 0
    # Compare complete detections, never merge corners from different passes.
    if n(result) < 6:
        for label, image in (("WIDE", gray), ("CLAHE", None)):
            try:
                alt = retry.detectBoard(clahe.apply(gray) if image is None else image)
            except cv2.error:
                continue
            if n(alt) > n(result):
                result, mode = alt, label
            if n(result) >= 6:
                break
    corners, ids, marker_corners, marker_ids = result
    pts = {}
    if ids is not None and corners is not None:
        for ident, xy in zip(ids.reshape(-1), corners.reshape(-1, 2)):
            pts[int(ident)] = (float(xy[0]), float(xy[1]))
    return Observation(name, packet, status, pts, corners, ids, marker_corners, marker_ids, mode)


def movement(a: Observation, b: Observation):
    """Median point displacement in full-image normalized coordinates."""
    aa, bb = a.normalized(), b.normalized()
    common = set(aa) & set(bb)
    if len(common) < 3:
        return None
    return float(np.median([
        np.linalg.norm(np.subtract(aa[k], bb[k])) for k in common
    ]))


class Steady:
    def __init__(self, threshold, seconds):
        self.threshold = threshold
        self.seconds = seconds
        self.previous = None
        self.since = None

    def update(self, obs, now):
        if obs is None or obs.count < 4:
            self.previous = None
            self.since = None
            return False
        dist = movement(self.previous, obs) if self.previous is not None else None
        if dist is None or dist > self.threshold:
            self.since = now
        self.previous = obs
        return self.since is not None and now - self.since >= self.seconds


def distinct(obs, last, threshold):
    if last is None:
        return True
    d = movement(obs, last)
    return d is None or d >= threshold


def noncollinear(ids, board_xyz):
    """Avoid degenerate observations with corner IDs all on one board row."""
    if len(ids) < 4:
        return False
    xy = board_xyz[sorted(ids), :2].astype(np.float64)
    # Float32 board coordinates can contain tiny rounding deviations from a line.
    # Use a geometric tolerance rather than float64 machine epsilon.
    return np.linalg.matrix_rank(xy - xy.mean(axis=0), tol=1e-5) >= 2


class Sounds:
    """Play actual WAV audio through Windows' default playback device.

    winsound.Beep() may produce no sound on modern systems, so we synthesize
    short WAVs and use PlaySound in an independent worker thread instead.
    """

    def __init__(self, folder, enabled=True):
        self.enabled = bool(enabled)
        self.tasks = queue.Queue(maxsize=40)
        self.files = {}
        self.worker = None
        if not self.enabled:
            return
        if os.name != "nt":
            print("Sound cues require Windows; visual/log feedback remains available.")
            self.enabled = False
            return
        folder = Path(folder)
        folder.mkdir(parents=True, exist_ok=True)
        patterns = {
            "START": [(540, 0.14), (730, 0.20)],
            "A": [(590, 0.19)],
            "B": [(990, 0.19)],
            "STEREO": [(780, 0.15), (1120, 0.24)],
            "BOTH": [(590, 0.15), (990, 0.22)],
            "BOTH_VISIBLE": [(860, 0.10), (860, 0.10), (860, 0.10)],
        }
        for kind, notes in patterns.items():
            path = folder / f"cue_{kind.lower()}.wav"
            if not path.exists():
                self._write_wave(path, notes)
            self.files[kind] = path
        self.worker = threading.Thread(target=self._run, daemon=True)
        self.worker.start()

    @staticmethod
    def _write_wave(path, notes):
        sample_rate = 24000
        frames = bytearray()
        for j, (frequency, seconds) in enumerate(notes):
            count = int(sample_rate * seconds)
            fade = max(1, int(sample_rate * 0.013))
            for i in range(count):
                envelope = min(1.0, i / fade, (count - i - 1) / fade)
                value = int(0.55 * max(0, envelope) * 32767 *
                            math.sin(2 * math.pi * frequency * i / sample_rate))
                frames.extend(struct.pack("<hh", value, value))
            if j < len(notes) - 1:
                frames.extend(b"\x00\x00\x00\x00" * int(sample_rate * 0.055))
        with wave.open(str(path), "wb") as wf:
            wf.setnchannels(2)
            wf.setsampwidth(2)
            wf.setframerate(sample_rate)
            wf.writeframes(frames)

    def play(self, kind):
        if self.enabled and kind in self.files:
            try:
                self.tasks.put_nowait(kind)
            except queue.Full:
                print("WARNING: sound notification queue full", flush=True)

    def test(self):
        if not self.enabled:
            print("Sound is disabled. Check --silent and Windows audio output.")
            return
        print("Playing test sound on the WINDOWS DEFAULT output device...", flush=True)
        # For a standalone test, do not return before audio has played.
        self._play("START")
        self._play("A")
        self._play("B")
        self._play("STEREO")
        self._play("BOTH_VISIBLE")
        print("If you heard nothing, check Windows output device/volume.", flush=True)

    def _play(self, kind):
        import winsound
        try:
            winsound.PlaySound(
                str(self.files[kind]),
                winsound.SND_FILENAME | winsound.SND_NODEFAULT,
            )
        except Exception as exc:
            print(f"AUDIO ERROR ({kind}): {exc}", flush=True)
            try:
                winsound.MessageBeep()
            except Exception:
                pass

    def _run(self):
        while True:
            kind = self.tasks.get()
            self._play(kind)
            self.tasks.task_done()


def save_observation(root, kind, observations, args):
    """Persist independently recognized images and the detected corner coordinates."""
    base = root / kind
    base.mkdir(parents=True, exist_ok=True)
    stamp = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
    item = base / stamp
    item.mkdir(parents=True, exist_ok=False)
    data = {
        "kind": kind,
        "board": {
            "columns": args.columns,
            "rows": args.rows,
            "square_mm": args.square_mm,
            "marker_mm": args.marker_mm,
            "dictionary": args.dictionary,
        },
        "note": "Camera timestamps are read-return times, not synchronized exposures.",
        "cameras": [],
    }
    for obs in observations:
        filename = f"{obs.name}.jpg"
        if not cv2.imwrite(str(item / filename), obs.packet.image,
                           [cv2.IMWRITE_JPEG_QUALITY, 94]):
            raise IOError(f"Unable to write: {item / filename}")
        data["cameras"].append({
            "name": obs.name,
            "file": filename,
            "image_size": list(obs.size),
            "detection_mode": obs.detection_mode,
            "frame_sequence": obs.packet.sequence,
            "read_return_ns": obs.packet.received_ns,
            "points": {str(k): [round(v[0], 5), round(v[1], 5)]
                       for k, v in sorted(obs.points.items())},
        })
    if len(observations) == 2:
        one, two = observations
        data["read_return_skew_ms"] = (
            abs(one.packet.received_ns - two.packet.received_ns) / 1e6
        )
        data["common_corner_ids"] = sorted(set(one.points) & set(two.points))
    (item / "sample.json").write_text(
        json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    return item


def write_label(img, text, xy, color=(245, 245, 245), scale=0.60):
    cv2.putText(img, text, xy, cv2.FONT_HERSHEY_SIMPLEX,
                scale, color, 1, cv2.LINE_AA)


def panel(obs, name, status, size=(635, 460), steady=False):
    width, height = size
    canvas = np.full((height, width, 3), (28, 28, 28), dtype=np.uint8)
    if obs is None:
        write_label(canvas, f"{name}: WAITING / OFFLINE", (16, 32), (0, 190, 255))
        return canvas
    src = obs.packet.image.copy()
    if obs.marker_ids is not None:
        cv2.aruco.drawDetectedMarkers(src, obs.marker_corners, obs.marker_ids)
    if obs.ids is not None:
        cv2.aruco.drawDetectedCornersCharuco(src, obs.corners, obs.ids)
    h, w = src.shape[:2]
    ratio = min(width / w, (height - 105) / h)
    new_size = (max(1, int(w * ratio)), max(1, int(h * ratio)))
    small = cv2.resize(src, new_size, interpolation=cv2.INTER_AREA)
    x = (width - small.shape[1]) // 2
    y = 48 + (height - 110 - small.shape[0]) // 2
    canvas[y:y + small.shape[0], x:x + small.shape[1]] = small
    write_label(canvas, f"{name}: {status.state} | CAP {status.fps_measured:.1f} FPS",
                (12, 27), (130, 240, 160), 0.64)
    markers = len(obs.marker_ids) if obs.marker_ids is not None else 0
    write_label(canvas, f"MARKERS {markers}  CHARUCO {obs.count}/12  {w}x{h}",
                (12, height - 21), (160, 220, 240), 0.60)
    write_label(canvas, f"{obs.detection_mode} | {'STEADY' if steady else 'NOT STEADY'}",
                (12, height-45), (150,245,170) if steady else (0,190,255), .55)
    return canvas


def stereo_reject(a, b, stable_a, stable_b, board_xyz, args, count, last_at, now, last_stereo):
    """The same predicate drives both the UI and actual saving."""
    if a is None or b is None:
        return "waiting for both views"
    if min(a.count, b.count) < args.min_stereo_corners:
        return f"need >= {args.min_stereo_corners} corners each ({a.count}/{b.count})"
    if not noncollinear(set(a.points), board_xyz):
        return "A: degenerate corner geometry"
    if not noncollinear(set(b.points), board_xyz):
        return "B: degenerate corner geometry"
    skew = abs(a.packet.received_ns - b.packet.received_ns) / 1e6
    if skew > args.max_skew_ms:
        return f"frame skew {skew:.0f}ms > {args.max_skew_ms:.0f}ms"
    if not (stable_a and stable_b):
        return f"not steady A={int(stable_a)} B={int(stable_b)}"
    if count >= args.max_stereo:
        return "capture limit reached"
    if now - last_at < args.cooldown:
        return "cooldown"
    if last_stereo is not None and not (distinct(a,last_stereo[0],args.different_motion)
                                       or distinct(b,last_stereo[1],args.different_motion)):
        return "same pose: move board"
    return None


def run_capture(args, board, detector):
    from core.camera_manager import CameraManager, load_settings
    backend, configs = load_settings(Path(args.config))
    if len(configs) != 2:
        raise RuntimeError("Expected exactly two cameras in config file")
    names = [c.name for c in configs]
    root = Path(args.out)
    root.mkdir(parents=True, exist_ok=True)
    board_cfg = {
        "columns": args.columns,
        "rows": args.rows,
        "square_mm": args.square_mm,
        "marker_mm": args.marker_mm,
        "dictionary": args.dictionary,
        "cameras": names,
    }
    board_file = root / "board.json"
    if board_file.exists():
        previous_cfg = json.loads(board_file.read_text(encoding="utf-8"))
        if previous_cfg != board_cfg:
            raise RuntimeError(
                "Saved capture configuration differs from current settings. "
                "Use a different --out folder; never mix board sizes/cameras."
            )
    else:
        board_file.write_text(json.dumps(board_cfg, indent=2), encoding="utf-8")

    manager = CameraManager(configs, backend)
    notifier = Sounds(root / "_sounds", enabled=not args.silent)
    states = {name: Steady(args.max_motion, args.steady_seconds) for name in names}
    last_saved = {name: None for name in names}
    last_stereo = None
    last_save_at = {name: -100.0 for name in [*names, "STEREO"]}
    # Continue from existing samples rather than displaying zero on every restart.
    counts = {name: len(list((root / name).glob("*/sample.json"))) for name in names}
    counts["STEREO"] = len(list((root / "stereo").glob("*/sample.json")))
    last_seen_seq = {name: -1 for name in names}
    current = {}
    stable = {name: False for name in names}
    last_detect_at = 0.0
    last_display_at = 0.0
    last_report_at = 0.0
    previous_guidance = "NONE"
    guidance_last_played = -100.0
    board_xyz = np.asarray(board.getChessboardCorners(), np.float32)
    window_full = False
    max_single = args.max_single
    limits = {names[0]: max_single, names[1]: max_single, "STEREO": args.max_stereo}

    print("Board: %d columns x %d rows | %.3f/%.3f mm | %s" % (
        args.columns, args.rows, args.square_mm, args.marker_mm, args.dictionary))
    print("Single-camera saves: >=%d corners; stereo saves: >=%d in EACH camera" % (
        args.min_single, args.min_stereo_corners))
    print("A/B save independently; STEREO does not need shared corner IDs.")
    print("Save sounds: WAV playback on Windows default output; Q=finish + solve, F=fullscreen, D=save raw diagnostic images.")
    if args.stereo_focus:
        print("STEREO FOCUS: only paired frames are saved. Guidance: low=A only, high=B only, triple=both visible; stereo-save=two-tone.")
        print("If you hear triple tones, HOLD the board still for a moment. If not, shift or turn it toward the two cameras.")
    print("Output:", root.resolve(), flush=True)

    cv2.namedWindow(WINDOW, cv2.WINDOW_NORMAL)
    cv2.resizeWindow(WINDOW, 1270, 530)
    manager.start()
    notifier.play("START")
    print("START cue queued. If silent, run: python stage3_calibrate_v4.py --test-sound")
    try:
        while True:
            now = time.monotonic()
            if now - last_detect_at >= 1.0 / args.detect_hz:
                snapshots = manager.snapshots()
                snapshot_ns = time.perf_counter_ns()
                last_detect_at = now
                for packet, status in snapshots:
                    name = status.camera
                    if packet is None or ((snapshot_ns - packet.received_ns) / 1e6
                                          > args.max_age_ms):
                        current.pop(name, None)
                        stable[name] = states[name].update(None, now)
                        continue
                    if packet.sequence == last_seen_seq[name]:
                        continue
                    last_seen_seq[name] = packet.sequence
                    obs = detect(name, packet, status, detector)
                    current[name] = obs
                    stable[name] = states[name].update(obs, now)

                # Audible guidance needs no keyboard: in --stereo-focus mode
                # tell the operator when A, B, or BOTH cameras see enough corners.
                # This is NOT itself a save or a calibration-quality guarantee.
                if args.sound_guidance:
                    seen = []
                    for name in names:
                        obs = current.get(name)
                        if (obs is not None and obs.count >= args.min_stereo_corners
                                and noncollinear(set(obs.points), board_xyz)):
                            seen.append(name)
                    guide = ("BOTH" if len(seen) == 2 else
                             "A" if names[0] in seen else
                             "B" if names[1] in seen else "NONE")
                    if (guide != previous_guidance and guide != "NONE"
                            and now - guidance_last_played >= args.guide_cooldown):
                        cue = "BOTH_VISIBLE" if guide == "BOTH" else guide
                        notifier.play(cue)
                        guidance_last_played = now
                        print(f"GUIDE {guide}: A={current.get(names[0]).count if names[0] in current else 0} "
                              f"B={current.get(names[1]).count if names[1] in current else 0}", flush=True)
                    previous_guidance = guide

                recorded = []
                # Each lens can collect useful samples even when the other camera
                # does not see the board at all.
                for name in names:
                    obs = current.get(name)
                    if (not args.stereo_focus and obs is not None and obs.count >= args.min_single
                            and stable[name] and noncollinear(set(obs.points), board_xyz)
                            and counts[name] < limits[name]
                            and now - last_save_at[name] >= args.cooldown
                            and distinct(obs, last_saved[name], args.different_motion)):
                        save_observation(root, name, [obs], args)
                        counts[name] += 1
                        last_saved[name] = obs
                        last_save_at[name] = now
                        recorded.append(name)
                        print(f"SAVED {name} ({counts[name]}) corners={obs.count}", flush=True)

                a, b = (current.get(names[0]), current.get(names[1]))
                if a is not None and b is not None:
                    common = set(a.points) & set(b.points)
                    skew = abs(a.packet.received_ns - b.packet.received_ns) / 1e6
                    reject = stereo_reject(a,b,stable[names[0]],stable[names[1]],
                                           board_xyz,args,counts["STEREO"],
                                           last_save_at["STEREO"],now,last_stereo)
                    if reject is None:
                        save_observation(root, "stereo", [a, b], args)
                        counts["STEREO"] += 1
                        last_stereo = (a, b)
                        last_save_at["STEREO"] = now
                        recorded.append("STEREO")
                        print(f"SAVED STEREO ({counts['STEREO']}) "
                              f"A={a.count} B={b.count} common={len(common)} "
                              f"skew={skew:.0f}ms", flush=True)

                if recorded:
                    # Saved categories are camera device names (e.g. camera_A),
                    # but the sound player expects A, B, BOTH or STEREO.
                    if "STEREO" in recorded:
                        cue = "STEREO"
                    elif names[0] in recorded and names[1] in recorded:
                        cue = "BOTH"
                    elif names[0] in recorded:
                        cue = "A"
                    elif names[1] in recorded:
                        cue = "B"
                    else:
                        cue = None
                    if cue:
                        notifier.play(cue)
                        print(f"SOUND queued: {cue}", flush=True)

            if now - last_display_at >= 0.15:
                views = [panel(current.get(name), name,
                               manager.snapshots()[i][1], steady=stable[name]) for i, name in enumerate(names)]
                preview = cv2.hconcat(views)
                footer = np.full((65, preview.shape[1], 3), (22, 22, 22), np.uint8)
                shared = len(set(current[names[0]].points) & set(current[names[1]].points)) \
                    if all(n in current for n in names) else 0
                write_label(footer,
                            f"SAVED  {names[0]}: {counts[names[0]]}   "
                            f"{names[1]}: {counts[names[1]]}   STEREO: {counts['STEREO']}   "
                            f"COMMON: {shared}", (14, 27), (150, 245, 170), 0.68)
                a = current.get(names[0]); b = current.get(names[1])
                reject = stereo_reject(a,b,stable[names[0]],stable[names[1]],
                                       board_xyz,args,counts["STEREO"],
                                       last_save_at["STEREO"],now,last_stereo)
                reason = "STEREO: " + (reject or "READY")
                if a is not None and b is not None:
                    reason += f" | skew={abs(a.packet.received_ns-b.packet.received_ns)/1e6:.0f}ms"
                if now-last_report_at >= 2.0:
                    info = []
                    for name in names:
                        o = current.get(name)
                        info.append(f"{name}: corners={o.count if o else 0} "
                                    f"mode={o.detection_mode if o else '-'} steady={int(stable[name])}")
                    print(" | ".join(info)+" | "+reason, flush=True)
                    last_report_at = now
                write_label(footer, reason + "  |  Q=solve  F=fullscreen",
                            (14, 53), (210, 210, 210), 0.51)
                cv2.imshow(WINDOW, cv2.vconcat([preview, footer]))
                last_display_at = now

            key = cv2.waitKey(20) & 0xFF
            if key in (ord("q"), ord("Q"), 27):
                break
            if key in (ord("d"), ord("D")):
                dst = root / "diagnostic" / datetime.now().strftime("%Y%m%d_%H%M%S_%f")
                dst.mkdir(parents=True, exist_ok=True)
                for name, obs in current.items():
                    cv2.imwrite(str(dst / (name + ".png")), obs.packet.image)
                print("Raw diagnostic images (not calibration samples):", dst, flush=True)
            if key in (ord("f"), ord("F")):
                window_full = not window_full
                cv2.setWindowProperty(WINDOW, cv2.WND_PROP_FULLSCREEN,
                                      cv2.WINDOW_FULLSCREEN if window_full else cv2.WINDOW_NORMAL)
    finally:
        manager.stop()
        cv2.destroyAllWindows()
    print("Finished capturing:", counts, flush=True)
    return names


def load_samples(root, board):
    """Read saved observations. Observations are never recalculated from JPG."""
    images = {"single": {}, "stereo": []}
    config = json.loads((root / "board.json").read_text(encoding="utf-8"))
    names = config["cameras"]
    expected = {"columns": board.getChessboardSize()[0],
                "rows": board.getChessboardSize()[1]}
    for k, v in expected.items():
        if int(config[k]) != v:
            raise ValueError(f"Saved board {k}={config[k]}, now requested {v}.")
    for name in names:
        images["single"][name] = []
        for path in sorted((root / name).glob("*/sample.json")):
            info = json.loads(path.read_text(encoding="utf-8"))
            images["single"][name].append(info["cameras"][0])
    for path in sorted((root / "stereo").glob("*/sample.json")):
        info = json.loads(path.read_text(encoding="utf-8"))
        if len(info["cameras"]) == 2:
            images["stereo"].append(info["cameras"])
            for rec in info["cameras"]:
                if rec["name"] in images["single"]:
                    images["single"][rec["name"]].append(rec)
    # Do not double-count the same camera frame saved in both categories.
    for name in names:
        seen = set()
        unique = []
        for rec in images["single"][name]:
            key = (rec.get("frame_sequence"), rec.get("read_return_ns"))
            if key in seen:
                continue
            seen.add(key)
            unique.append(rec)
        images["single"][name] = unique
    return names, images


def get_points(record, board_xyz, all_ids=None):
    source = {int(k): v for k, v in record["points"].items()}
    ids = sorted(source) if all_ids is None else sorted(set(source) & set(all_ids))
    return (board_xyz[ids].reshape(-1, 1, 3).astype(np.float32),
            np.asarray([source[i] for i in ids], np.float32).reshape(-1, 1, 2))


def jsonable(value):
    if isinstance(value, np.ndarray):
        return value.tolist()
    if isinstance(value, dict):
        return {str(k): jsonable(v) for k, v in value.items()}
    if isinstance(value, (tuple, list)):
        return [jsonable(v) for v in value]
    if isinstance(value, (np.integer, np.floating)):
        return value.item()
    return value



def fit_intrinsics(records, board_xyz, args, camera_name, center_fixed):
    """Calibrate from varied board poses; reject worst frames; report coverage.
    Camera A: ordinary pinhole. Camera B: pinhole with center fixed.
    """
    if not records:
        return None, 'no camera observations'
    counts = {}
    for rec in records:
        key = tuple(rec['image_size'])
        counts[key] = counts.get(key, 0) + 1
    size = max(counts, key=counts.get)
    recs = [rec for rec in records if tuple(rec['image_size']) == size
            and len(rec['points']) >= args.min_single
            and noncollinear(set(map(int, rec['points'])), board_xyz)]
    if len(recs) < args.min_intrinsic_views:
        return None, f'only {len(recs)}/{args.min_intrinsic_views} usable {camera_name} views'

    def fit(viewset):
        obj, img = zip(*(get_points(rec, board_xyz) for rec in viewset))
        w, h = size
        if center_fixed:
            f0 = .65 * w
            K0 = np.array([[f0, 0, (w-1)/2], [0, f0, (h-1)/2], [0, 0, 1]], np.float64)
            D0 = np.zeros((5,1), np.float64)
            flags = (cv2.CALIB_USE_INTRINSIC_GUESS | cv2.CALIB_FIX_PRINCIPAL_POINT |
                     cv2.CALIB_ZERO_TANGENT_DIST | cv2.CALIB_FIX_K3)
        else:
            K0, D0 = None, None
            flags = cv2.CALIB_FIX_K3
        rms, K, D, rv, tv = cv2.calibrateCamera(
            list(obj), list(img), size, K0, D0, flags=flags,
            criteria=(cv2.TERM_CRITERIA_EPS | cv2.TERM_CRITERIA_MAX_ITER, 180, 1e-9))
        errors=[]
        for o,p,r,t in zip(obj,img,rv,tv):
            q,_=cv2.projectPoints(o,r,t,K,D)
            errors.append(float(np.sqrt(np.mean(np.sum((q.reshape(-1,2)-p.reshape(-1,2))**2, axis=1)))))
        return float(rms), K, D, errors

    try:
        rms,K,D,err=fit(recs)
        med=float(np.median(err))
        cutoff=max(2.5,2.7*med)
        keep=[rec for rec,e in zip(recs,err) if e <= cutoff]
        dropped=0
        if len(keep)>=args.min_intrinsic_views and len(keep)<len(recs):
            dropped=len(recs)-len(keep)
            recs=keep
            rms,K,D,err=fit(recs)
    except (ValueError, cv2.error) as exc:
        return None, f'{camera_name} calibration failed: {str(exc)[:250]}'
    if not (np.isfinite(K).all() and np.isfinite(D).all() and np.isfinite(rms)):
        return None, f'{camera_name} returned nonfinite calibration'
    w,h=size
    if not (.30*w < K[0,0] < 3*w and .30*w < K[1,1] < 3*w):
        return None, f'{camera_name} implausible focal fx={K[0,0]:.1f}, fy={K[1,1]:.1f}'
    pts=np.vstack([np.array(list(rec['points'].values()),np.float64) for rec in recs])
    # Corner coverage: low coverage can give nice RMS but poor physical calibration.
    coverage={'x_min':float(np.min(pts[:,0])),'x_max':float(np.max(pts[:,0])),
              'y_min':float(np.min(pts[:,1])),'y_max':float(np.max(pts[:,1]))}
    cov_x=(coverage['x_max']-coverage['x_min'])/w
    cov_y=(coverage['y_max']-coverage['y_min'])/h
    notes=[]
    if min(cov_x,cov_y) < .4:
        notes.append('Low image coverage. Try more corners near image edges.')
    if rms>2.0:notes.append('High RMS. Check focus, board flatness and print seams.')
    model='pinhole_center' if center_fixed else 'pinhole_free'
    return {'K':K,'D':D,'rms_px':rms,'views':len(recs),
            'image_size':size,'view_errors_px':err,'discarded_views':dropped,
            'model':model,'point_extent_px':coverage,
            'coverage_ratio':[float(cov_x),float(cov_y)],'warnings':notes}, None

@dataclass
class Pose:
    R: np.ndarray
    t: np.ndarray
    rms: float


def poses_for_observation(rec, xyz, intr):
    """Two IPPE hypotheses prevent silent ambiguity from a planar target."""
    ids = {int(k) for k in rec['points']}
    if len(ids) < 4 or not legacy.noncollinear(ids, xyz):
        return []
    obj, pixel = legacy.get_points(rec, xyz)
    try:
        res = cv2.solvePnPGeneric(obj, pixel, intr['K'], intr['D'], flags=cv2.SOLVEPNP_IPPE)
    except cv2.error:
        return []
    if not res[0]:
        return []
    result = []
    for rv, tv in zip(res[1], res[2]):
        # OpenCV commonly returns a translation vector shaped (3, 1).
        # Flatten before indexing; float(tv[2]) fails with NumPy 2.x.
        tv3 = np.asarray(tv, dtype=np.float64).reshape(3)
        if not np.isfinite(tv3).all() or tv3[2] <= 0:
            continue
        q, _ = cv2.projectPoints(obj, rv, tv3, intr['K'], intr['D'])
        rms = float(np.sqrt(np.mean(np.sum((q.reshape(-1,2)-pixel.reshape(-1,2))**2, axis=1))))
        if np.isfinite(rms) and rms <= 4.0:
            result.append(Pose(cv2.Rodrigues(rv)[0], tv3, rms))
    return result


def rotation_distance(a, b):
    x = (np.trace(a@b.T)-1.0)*0.5
    return float(np.degrees(np.arccos(np.clip(x,-1,1))))


def cluster_stereo(pairs, names, xyz, intrinsics, args):
    group = []
    for j, pair in enumerate(pairs):
        by = {r['name']:r for r in pair}
        if any(name not in by for name in names):
            continue
        a, b = by[names[0]], by[names[1]]
        if any(tuple(by[n]['image_size']) != tuple(intrinsics[n]['image_size']) for n in names):
            continue
        if min(len(a['points']), len(b['points'])) < args.min_stereo_corners:
            continue
        p_a = poses_for_observation(a, xyz, intrinsics[names[0]])
        p_b = poses_for_observation(b, xyz, intrinsics[names[1]])
        options = []
        for aa in p_a:
            for bb in p_b:
                R = bb.R @ aa.R.T
                T = bb.t - R @ aa.t
                options.append((R,T,aa,bb))
        if options:
            group.append((j, options, a, b))
    if len(group) < args.min_stereo_views:
        return None, f'only {len(group)}/{args.min_stereo_views} usable stereo pairs'

    # RANSAC over all PnP plane hypotheses. Each saved stereo pair contributes at most once.
    best = []
    best_cost = float('inf')
    for _, opts_seed, *_ in group:
        for anchor in opts_seed:
            center_R, center_T = anchor[:2]
            baseline = float(np.linalg.norm(center_T))
            t_gate = max(.15, .06*baseline)
            chosen = []
            total_cost = 0.0
            for item in group:
                candidates = []
                for opt in item[1]:
                    rd = rotation_distance(opt[0], center_R)
                    td = float(np.linalg.norm(opt[1] - center_T))
                    if rd <= 12.0 and td <= t_gate:
                        candidates.append((rd/12 + td/t_gate, opt))
                if candidates:
                    score, opt = min(candidates, key=lambda x:x[0])
                    chosen.append((item, opt))
                    total_cost += score
            if len(chosen) > len(best) or (len(chosen)==len(best) and total_cost < best_cost):
                best, best_cost = chosen, total_cost
    if len(best) < args.min_stereo_views:
        return None, f'only {len(best)}/{args.min_stereo_views} consistent paired poses (of {len(group)})'
    RR = legacy._rotation_average([o[0] for _,o in best])
    TT = np.median([o[1] for _,o in best], axis=0)
    rot_scatter = [rotation_distance(o[0], RR) for _,o in best]
    t_scatter = [np.linalg.norm(o[1]-TT) for _,o in best]
    return {'R':RR, 'T':TT, 'chosen':best, 'candidates':len(group),
            'used':len(best), 'med_rot_deg':float(np.median(rot_scatter)),
            'med_trans_m':float(np.median(t_scatter))}, None


def refine_bundle(st, intrinsics, xyz, names):
    """Robust joint refinement with fixed A/B intrinsics and per-pair board poses."""
    try:
        from scipy.optimize import least_squares
    except ImportError as exc:
        return None, 'SciPy missing: run .\\.venv\\Scripts\\python.exe -m pip install scipy'
    pairs = st['chosen']
    def vecR(R):
        return cv2.Rodrigues(R)[0].reshape(3)
    initial = [*vecR(st['R']), *st['T']]
    views = []
    for item, option in pairs:
        pa = option[2]
        initial.extend([*vecR(pa.R), *pa.t])
        a, b = item[2], item[3]
        oa, ia = legacy.get_points(a, xyz)
        ob, ib = legacy.get_points(b, xyz)
        views.append((oa,ia.reshape(-1,2),ob,ib.reshape(-1,2),item[0]))
    initial = np.asarray(initial, np.float64)
    KA, KB = intrinsics[names[0]], intrinsics[names[1]]
    def residual(x):
        Rab = cv2.Rodrigues(x[:3])[0]
        Tab = x[3:6].reshape(3,1)
        result = []
        for i,(oa,ia,ob,ib,_) in enumerate(views):
            ka = 6+6*i
            Rba = cv2.Rodrigues(x[ka:ka+3])[0]
            tba = x[ka+3:ka+6].reshape(3,1)
            qA,_ = cv2.projectPoints(oa, x[ka:ka+3],tba,KA['K'],KA['D'])
            Rbb = Rab @ Rba
            tbb = Rab @ tba + Tab
            qB,_ = cv2.projectPoints(ob,cv2.Rodrigues(Rbb)[0],tbb,KB['K'],KB['D'])
            result.extend((qA.reshape(-1,2)-ia).ravel())
            result.extend((qB.reshape(-1,2)-ib).ravel())
        return np.asarray(result)
    try:
        opt = least_squares(residual, initial, method='trf', loss='soft_l1', f_scale=2.0,
                            max_nfev=200, xtol=1e-9, ftol=1e-9)
        r = residual(opt.x)
        rms = float(np.sqrt(np.mean(r*r))) # per-coordinate RMS
        R = cv2.Rodrigues(opt.x[:3])[0]
        T = opt.x[3:6]
        return {'R':R, 'T':T, 'reprojection_rms_component_px':rms,
                'optimizer_success':bool(opt.success), 'optimizer_message':str(opt.message),
                'nfev':int(opt.nfev), 'cost':float(opt.cost),
                'used_pairs':[v[-1] for v in views]}, None
    except (ValueError, cv2.error) as exc:
        return None, f'joint refinement error: {exc}'



def _rotation_average(rotations):
    """Closest proper rotation to the arithmetic mean of rotation matrices."""
    mean = np.mean(rotations, axis=0)
    u, _, vt = np.linalg.svd(mean)
    diag = np.diag([1., 1., float(np.linalg.det(u @ vt))])
    return u @ diag @ vt


def _angular_distance_deg(a, b):
    cosine = (np.trace(a @ b.T) - 1.0) / 2.0
    return math.degrees(math.acos(float(np.clip(cosine, -1.0, 1.0))))



import sys
legacy = sys.modules[__name__]  # shared calibration helpers within this file



def run_solve_fresh(args, board):
    root=Path(args.out)
    config_path=root/'board.json'
    if not config_path.exists():
        print('No NEW samples yet:', root.resolve(), flush=True)
        return False
    cfg=json.loads(config_path.read_text(encoding='utf-8'))
    for key in ('columns','rows','square_mm','marker_mm','dictionary'):
        if cfg.get(key) != getattr(args,key):
            raise ValueError(f'Existing data {key}={cfg.get(key)!r} != requested {getattr(args,key)!r}')
    names,data=load_samples(root,board)
    xyz=np.asarray(board.getChessboardCorners(),np.float32)
    print('\n=== FRESH CALIBRATION ===',flush=True)
    intrinsics, failures={},{}
    for i,name in enumerate(names):
        intr,error=fit_intrinsics(data['single'][name],xyz,args,name,center_fixed=(i==1))
        if intr is None:
            failures[name]=error
            print(f'{name}: NOT READY: {error}',flush=True)
        else:
            intrinsics[name]=intr
            print(f'{name}: model={intr["model"]} RMS={intr["rms_px"]:.3f}px '
                  f'views={intr["views"]} fx={intr["K"][0,0]:.1f} fy={intr["K"][1,1]:.1f} '
                  f'coverage={intr["coverage_ratio"]}',flush=True)
    st_out=None
    if len(intrinsics)==2:
        st,error=cluster_stereo(data['stereo'],names,xyz,intrinsics,args)
        if st is None:
            failures['stereo']=error
            print('STEREO NOT READY:',error,flush=True)
        else:
            print(f'STEREO consensus {st["used"]}/{st["candidates"]}; baseline candidate '
                  f'{float(np.linalg.norm(st["T"])):.3f}m; position spread {st["med_trans_m"]:.3f}m',flush=True)
            refined,error=refine_bundle(st,intrinsics,xyz,names)
            if refined is None:
                failures['stereo']=error
                print('STEREO REFINE FAILED:',error,flush=True)
            else:
                st_out={'method':'two-view PnP consensus + robust joint bundle refinement',
                        'coordinate_system':'X_B = R @ X_A + T_m; world UP not calibrated',
                        'R':refined['R'],'T_m':refined['T'].reshape(3,1),
                        'baseline_m':float(np.linalg.norm(refined['T'])),
                        'consensus_count':st['used'],'candidate_count':st['candidates'],
                        'median_rotation_scatter_deg':st['med_rot_deg'],
                        'median_translation_scatter_m':st['med_trans_m'],
                        **{k:v for k,v in refined.items() if k not in ('R','T')}}
                print(f'STEREO PROVISIONAL: baseline={st_out["baseline_m"]:.3f}m, '
                      f'reprojection={st_out["reprojection_rms_component_px"]:.2f}px/component',flush=True)
    else:
        failures['stereo']='Both camera intrinsic calibrations are required.'
        print('STEREO NOT READY: both intrinsic calibrations required.',flush=True)
    report={'date':datetime.now().isoformat(),'status':'PROVISIONAL_STEREO' if st_out else 'NOT_READY',
            'board':cfg,'intrinsics':intrinsics,'stereo':st_out,
            'counts':{'single_camera_A':len(data['single'][names[0]]),
                      'single_camera_B':len(data['single'][names[1]]),
                      'stereo_pairs':len(data['stereo'])},
            'failures':failures,
            'warnings':[
              'ALL captures are fresh. This script does not read old calibration_stage3 samples.',
              'Stereo camera acquisition times are not exposure-synchronized; board must be held still.',
              'Camera B uses center-fixed pinhole as a working model, not independently established ground truth.',
              'This calibration is provisional until independent known-distance/arm-angle validation.',
              'Reference vertical and speaker azimuth are not yet calibrated.',
              'Calibration must be redone after changing camera focus, zoom, lens, image crop, or resolution.',
              'Board print/flatness affects physical scale; confirm square size with a ruler.',
            ]}
    if st_out:
        if st_out['median_translation_scatter_m']>.07:
            report['warnings'].append('Stereo translation scatter exceeds 7 cm.')
        if st_out['median_rotation_scatter_deg']>3:
            report['warnings'].append('Stereo rotation scatter exceeds 3 degrees.')
        if st_out['reprojection_rms_component_px']>1.5:
            report['warnings'].append('Stereo reprojection error exceeds 1.5 px/component.')
    dst=root/'calibration_result.json'
    dst.write_text(json.dumps(jsonable(report),ensure_ascii=False,indent=2),encoding='utf-8')
    print('Saved:',dst.resolve(),flush=True)
    if not st_out: print('Keep saved observations and capture MORE DIVERSE poses, then use --solve-only.',flush=True)
    else: print('Before stage 4, independently verify baseline distance and 3D angle accuracy.',flush=True)
    return bool(st_out)


def main():
    ap=argparse.ArgumentParser(description=__doc__,formatter_class=argparse.RawDescriptionHelpFormatter)
    default_config='config/cameras_stage3.json' if Path('config/cameras_stage3.json').exists() else 'config/cameras.json'
    ap.add_argument('--config',default=default_config)
    ap.add_argument('--out',default=DEFAULT_OUT,help='NEW data location; old Stage 3 untouched')
    ap.add_argument('--test-sound',action='store_true')
    ap.add_argument('--solve-only',action='store_true')
    ap.add_argument('--silent',action='store_true')
    ap.add_argument('--stereo-focus',action='store_true',help='Capture paired views only; optional after single views')
    ap.add_argument('--no-guidance',action='store_true',help='Disable informational A/B/both sound (saved-data sounds still play)')
    ap.add_argument('--columns',type=int,default=4)
    ap.add_argument('--rows',type=int,default=5)
    ap.add_argument('--square-mm',type=float,default=130.0)
    ap.add_argument('--marker-mm',type=float,default=91.0)
    ap.add_argument('--dictionary',default='DICT_4X4_50')
    ap.add_argument('--min-single',type=int,default=5)
    ap.add_argument('--min-stereo-corners',type=int,default=4)
    ap.add_argument('--min-intrinsic-views',type=int,default=12)
    ap.add_argument('--min-stereo-views',type=int,default=8)
    ap.add_argument('--steady-seconds',type=float,default=.25)
    ap.add_argument('--max-motion',type=float,default=.012)
    ap.add_argument('--different-motion',type=float,default=.004)
    ap.add_argument('--cooldown',type=float,default=1.0)
    ap.add_argument('--guide-cooldown',type=float,default=2.0)
    ap.add_argument('--detect-hz',type=float,default=6.0)
    ap.add_argument('--max-skew-ms',type=float,default=250.0)
    ap.add_argument('--max-age-ms',type=float,default=550.0)
    ap.add_argument('--max-single',type=int,default=45)
    ap.add_argument('--max-stereo',type=int,default=45)
    args=ap.parse_args()
    args.sound_guidance=not args.no_guidance
    if args.columns<3 or args.rows<3 or not(0<args.marker_mm<args.square_mm):
        ap.error('Invalid board geometry')
    if args.min_single<4 or args.min_stereo_corners<4:
        ap.error('Corner minima must be at least 4')
    if args.steady_seconds<=0 or args.cooldown<=0 or args.detect_hz<=0:
        ap.error('Timing parameters must be positive')
    logging.basicConfig(level=logging.INFO,format='%(asctime)s %(levelname)s %(message)s')
    if args.test_sound:
        Sounds(Path(args.out)/'_sounds',enabled=not args.silent).test()
        return
    if args.solve_only:
        saved_cfg=Path(args.out)/'board.json'
        if saved_cfg.exists():
            saved=json.loads(saved_cfg.read_text(encoding='utf-8'))
            for k in ('columns','rows','square_mm','marker_mm','dictionary'):
                setattr(args,k,saved[k])
    board,detector=make_board(args)
    if not args.solve_only:
        print('Capturing into --out. Existing samples in this folder are reused.',flush=True)
        run_capture(args,board,detector)
    run_solve_fresh(args,board)


if __name__=='__main__':
    main()
