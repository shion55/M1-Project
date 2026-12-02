"""Two-camera skeleton monitor. Uses pose results on their EXACT source frames.

No 3D/coordinate fusion in Stage 2. UI never performs camera I/O or AI calls.
"""
from __future__ import annotations

import time
import cv2
import numpy as np

from core.pose_pipeline import PoseResult

W, H = 1280, 720
BG = (22, 22, 22)
WHITE = (234, 234, 234)
MUTED = (173, 173, 173)
GREEN = (90, 220, 115)
AMBER = (80, 185, 250)
RED = (90, 90, 240)
WINDOW = "MultiViewTracking | Stage 2 - RTMPose"
# COCO joint indices: 5 left shoulder,7 left elbow,9 left wrist;
#                     6 right shoulder,8 right elbow,10 right wrist.
BONES = [(5, 6), (5, 7), (7, 9), (6, 8), (8, 10),
         (5, 11), (6, 12), (11, 12), (11, 13), (13, 15),
         (12, 14), (14, 16)]


def text(img: np.ndarray, msg: str, x: int, y: int, size=0.58, color=WHITE, thickness=1) -> None:
    cv2.putText(img, str(msg), (x, y), cv2.FONT_HERSHEY_SIMPLEX,
                size, color, thickness, cv2.LINE_AA)


def draw_pose(frame: np.ndarray, pose: PoseResult, threshold: float) -> np.ndarray:
    img = frame.copy()
    ih, iw = img.shape[:2]
    for person_id, (pts, scores) in enumerate(zip(pose.keypoints, pose.scores)):
        for a, b in BONES:
            if (scores[a] >= threshold and scores[b] >= threshold
                    and np.isfinite(pts[[a, b]]).all()):
                col = GREEN if a in (5, 7) else (238, 163, 70) if a in (6, 8) else (200, 200, 200)
                cv2.line(img, tuple(np.rint(pts[a]).astype(int)),
                         tuple(np.rint(pts[b]).astype(int)), col, 3, cv2.LINE_AA)
        for idx in (5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16):
            p = pts[idx]
            if scores[idx] >= threshold and np.isfinite(p).all():
                x, y = np.rint(p).astype(int)
                if -20 < x < iw + 20 and -20 < y < ih + 20:
                    color = GREEN if idx in (5, 7, 9) else AMBER if idx in (6, 8, 10) else WHITE
                    cv2.circle(img, (int(x), int(y)), 5, color, -1, cv2.LINE_AA)
                    if idx in (9, 10):
                        text(img, f'{scores[idx]:.2f}', int(x) + 7, int(y) - 5,
                             0.48, color, 1)
        if len(pose.keypoints) > 1:
            text(img, f'PERSON {person_id + 1}', 15, 28 + 23 * person_id, 0.62, AMBER, 2)
    return img


def place(canvas: np.ndarray, frame: np.ndarray, x: int, y: int,
          w: int, h: int, zoom: float) -> None:
    fh, fw = frame.shape[:2]
    cw, ch = max(1, round(fw / zoom)), max(1, round(fh / zoom))
    crop = frame[(fh-ch)//2:(fh-ch)//2+ch, (fw-cw)//2:(fw-cw)//2+cw]
    scale = min(w / cw, h / ch)
    nw, nh = max(1, round(cw*scale)), max(1, round(ch*scale))
    image = cv2.resize(crop, (nw, nh), interpolation=cv2.INTER_AREA if scale < 1 else cv2.INTER_LINEAR)
    dx, dy = x + (w - nw)//2, y + (h-nh)//2
    canvas[dy:dy+nh, dx:dx+nw] = image


def confidence_label(result: PoseResult | None) -> str:
    if result is None:
        return 'S/E/W: no pose'
    if len(result.keypoints) == 0:
        return 'S/E/W: no person'
    if len(result.keypoints) > 1:
        return f'MULTI PERSON ({len(result.keypoints)}) - no target selected'
    scores = result.scores[0]
    return ('L: ' + '/'.join(f'{scores[i]:.2f}' for i in (5, 7, 9))
            + '   R: ' + '/'.join(f'{scores[i]:.2f}' for i in (6, 8, 10)))


def make_canvas(manager, pose_worker, threshold: float, selected: int | None, zoom: float):
    snaps = manager.snapshots()
    results, rates, state, error = pose_worker.snapshot()
    canvas = np.full((H, W, 3), BG, np.uint8)
    text(canvas, f'STAGE 2  |  RTMPose  |  {state}  |  1/2 focus  0 both  +/- zoom  F fullscreen  Q quit',
         18, 28, 0.60, WHITE)
    if error:
        text(canvas, error[:110], 18, H-14, 0.5, RED)
    positions = ([(i, i*(W // len(snaps)), W // len(snaps)) for i in range(len(snaps))]
                 if selected is None else [(selected, 0, W)])
    for i, x, cw in positions:
        packet, status = snaps[i]
        pose = results.get(status.camera)
        age = ((time.perf_counter_ns() - pose.packet.received_ns) / 1e6 if pose else None)
        fresh = age is not None and age < 700
        if status.state != 'ONLINE' or (status.last_frame_age_ms is not None and status.last_frame_age_ms > 400):
            state_color = RED
        else:
            state_color = GREEN
        text(canvas, f'{status.camera}   CAP {status.fps_measured:.1f}fps   POSE {rates.get(status.camera, 0):.1f}fps',
             x+15, 63, 0.63, state_color, 2)
        # Video preview is ALWAYS the latest capture, even if AI takes longer.
        # Never display the older inference source frame as the camera preview.
        overlay = False
        frame_skew_ms = None
        if packet is not None and status.state == 'ONLINE':
            shown = packet.image
            if pose is not None and fresh:
                frame_skew_ms = abs(packet.received_ns - pose.packet.received_ns) / 1e6
                # A skeleton projected onto a different frame becomes inaccurate
                # during fast arm motion. Use it only when both frames are close.
                if frame_skew_ms <= 140:
                    shown = draw_pose(shown, pose, threshold)
                    overlay = True
            place(canvas, shown, x+8, 85, cw-16, 500, zoom if selected is not None else 1.)
            if not overlay:
                text(canvas, 'LIVE VIDEO  |  POSE WAITING / DELAYED',
                     x+15, 111, 0.53, AMBER, 2)
        else:
            text(canvas, 'NO LIVE CAMERA', x+40, 350, 0.85, RED, 2)
        text(canvas, confidence_label(pose if fresh else None)[:70], x+15, 613, 0.55, WHITE)
        age_label = f'{age:.0f}ms' if age is not None else 'N/A'
        skew_label = f'{frame_skew_ms:.0f}ms' if frame_skew_ms is not None else 'N/A'
        text(canvas, f'pose age {age_label}   infer {pose.inference_ms:.0f}ms   image skew {skew_label}' if pose else 'pose frame age N/A',
             x+15, 644, 0.52, MUTED)
        capture_age = (f'{status.last_frame_age_ms:.0f}ms' if status.last_frame_age_ms is not None else 'N/A')
        text(canvas, f'capture age {capture_age}   cam index {status.index}   people {len(pose.keypoints) if fresh and pose is not None else 0}',
             x+15, 675, 0.52, MUTED)
    return canvas


def run_pose_monitor(manager, pose_worker, threshold: float) -> None:
    cv2.namedWindow(WINDOW, cv2.WINDOW_NORMAL)
    cv2.resizeWindow(WINDOW, W, H)
    selected: int | None = None
    zooms = [1., 1.5, 2., 3., 4., 6.]
    zoom_index = 0
    fullscreen = False
    try:
        while True:
            display = make_canvas(manager, pose_worker, threshold, selected, zooms[zoom_index])
            cv2.imshow(WINDOW, display)
            key = cv2.waitKey(15) & 0xff
            if key in (27, ord('q'), ord('Q')):
                break
            if key in (ord('1'), ord('2')):
                idx = key - ord('1')
                if idx < len(manager.configs):
                    selected, zoom_index = idx, 0
            elif key == ord('0'):
                selected, zoom_index = None, 0
            elif key in (ord('+'), ord('=')):
                zoom_index = min(zoom_index + 1, len(zooms)-1)
            elif key in (ord('-'), ord('_')):
                zoom_index = max(zoom_index - 1, 0)
            elif key in (ord('r'), ord('R')):
                zoom_index = 0
            elif key in (ord('f'), ord('F')):
                fullscreen = not fullscreen
                cv2.setWindowProperty(WINDOW, cv2.WND_PROP_FULLSCREEN,
                    cv2.WINDOW_FULLSCREEN if fullscreen else cv2.WINDOW_NORMAL)
                if not fullscreen:
                    cv2.resizeWindow(WINDOW, W, H)
    finally:
        cv2.destroyWindow(WINDOW)