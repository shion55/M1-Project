"""Stable-size two-camera monitor + focus assistant.

Replacement for core/monitor.py in MultiViewTracking_Stage1_DeviceName.
No new dependencies.

Always renders a 1280x720 BGR canvas so switching views cannot change the
imshow input size. Press 1/2 for a single-camera enlarged view, 0 for both,
+/- to zoom, R reset, F fullscreen, Q/Esc quit.
"""
from __future__ import annotations

import time

import cv2
import numpy as np

from .camera_manager import CameraManager, CameraStatus, FramePacket

WINDOW = 'MultiViewTracking | Camera Monitor'
WIDTH, HEIGHT = 1280, 720
ZOOMS = (1.0, 1.5, 2.0, 3.0, 4.0, 6.0)
BACKGROUND = (20, 20, 20)
TEXT = (235, 235, 235)
MUTED = (180, 180, 180)
GREEN = (85, 220, 125)
YELLOW = (65, 190, 245)
RED = (90, 90, 255)


def _text(img: np.ndarray, msg: str, x: int, y: int, scale: float = 0.65,
          color: tuple[int, int, int] = TEXT, thick: int = 1) -> None:
    cv2.putText(img, msg, (x, y), cv2.FONT_HERSHEY_SIMPLEX,
                scale, color, thick, cv2.LINE_AA)


def _put_contain(canvas: np.ndarray, frame: np.ndarray,
                 x: int, y: int, w: int, h: int, zoom: float = 1.0) -> None:
    """Draw an unmodified source frame (optionally center-cropped) within a box."""
    if frame is None or frame.size == 0 or w <= 0 or h <= 0:
        return
    fh, fw = frame.shape[:2]
    crop_w = max(1, round(fw / zoom))
    crop_h = max(1, round(fh / zoom))
    cx, cy = (fw - crop_w) // 2, (fh - crop_h) // 2
    image = frame[cy:cy + crop_h, cx:cx + crop_w]
    new_scale = min(w / crop_w, h / crop_h)
    tw = max(1, min(w, round(crop_w * new_scale)))
    th = max(1, min(h, round(crop_h * new_scale)))
    interpolation = cv2.INTER_AREA if new_scale < 1 else cv2.INTER_LINEAR
    resized = cv2.resize(image, (tw, th), interpolation=interpolation)
    ox, oy = x + (w - tw) // 2, y + (h - th) // 2
    canvas[oy:oy + th, ox:ox + tw] = resized


def _sharpness(img: np.ndarray) -> float:
    """Relative focus metric, computed on the SAME central patch of source."""
    h, w = img.shape[:2]
    rw, rh = max(20, w // 4), max(20, h // 4)
    roi = img[(h-rh)//2:(h-rh)//2+rh, (w-rw)//2:(w-rw)//2+rw]
    gray = cv2.cvtColor(roi, cv2.COLOR_BGR2GRAY) if roi.ndim == 3 else roi
    return float(cv2.Laplacian(gray, cv2.CV_64F).var())


def _ui_state(status: CameraStatus) -> tuple[str, tuple[int, int, int]]:
    age = status.last_frame_age_ms
    if status.state == 'ONLINE' and age is not None and age > 300:
        return ('LAGGING', YELLOW)
    if status.state == 'ONLINE':
        return ('ONLINE', GREEN)
    return (status.state, RED)


def _render_both(snapshots: list[tuple[FramePacket | None, CameraStatus]]) -> np.ndarray:
    canvas = np.full((HEIGHT, WIDTH, 3), BACKGROUND, np.uint8)
    _text(canvas, 'CAMERA MONITOR   |   1/2: focus   0: both   +/-: zoom   F: fullscreen   Q: quit',
          16, 29, 0.56, MUTED)
    n = len(snapshots)
    cell_w = WIDTH // max(n, 1)
    for i, (pkt, st) in enumerate(snapshots):
        x0 = i * cell_w
        if i:
            cv2.line(canvas, (x0, 42), (x0, HEIGHT), (75, 75, 75), 2)
        label, color = _ui_state(st)
        _text(canvas, f'{st.camera}   index {st.index}   {label}', x0 + 15, 74, 0.7, color, 2)
        _text(canvas, f'{st.width}x{st.height}   {st.fps_measured:.1f} FPS   frames {st.frame_count}',
              x0 + 15, 105, 0.57, TEXT)
        if pkt is not None:
            _put_contain(canvas, pkt.image, x0 + 8, 119, cell_w - 16, 510)
        else:
            _text(canvas, 'NO FRAME', x0 + 30, 360, 1.0, RED)
        age = 'N/A' if st.last_frame_age_ms is None else f'{st.last_frame_age_ms:.0f}ms'
        _text(canvas, f'age {age}   reconnects {st.reopen_count}   seq {pkt.sequence if pkt else "-"}',
              x0 + 15, 657, 0.54, MUTED)
        if st.error:
            _text(canvas, st.error[:70], x0 + 15, 684, 0.43, YELLOW)
    return canvas


def _render_focus(snapshot: tuple[FramePacket | None, CameraStatus], zoom: float) -> np.ndarray:
    pkt, st = snapshot
    canvas = np.full((HEIGHT, WIDTH, 3), BACKGROUND, np.uint8)
    label, color = _ui_state(st)
    _text(canvas, f'{st.camera}   index {st.index}   {label}   ZOOM {zoom:g}x',
          20, 36, 0.88, color, 2)
    if pkt is not None:
        # Image area is identical for every frame; avoid HighGUI resize glitches.
        _put_contain(canvas, pkt.image, 12, 52, WIDTH - 24, 566, zoom)
    else:
        _text(canvas, 'NO FRAME', 35, 310, 1.2, RED)
    cv2.rectangle(canvas, (0, 627), (WIDTH, HEIGHT - 1), (31, 31, 31), -1)
    sharp = f'{_sharpness(pkt.image):.1f}' if pkt is not None else 'N/A'
    age = 'N/A' if st.last_frame_age_ms is None else f'{st.last_frame_age_ms:.0f}ms'
    _text(canvas, f'SHARPNESS {sharp}     FPS {st.fps_measured:.1f}     AGE {age}',
          20, 664, 0.88, TEXT, 2)
    _text(canvas, '1/2: camera   0: both   +/-: zoom   R: reset   F: fullscreen   Q: quit',
          20, 700, 0.57, MUTED)
    return canvas


def run_monitor(manager: CameraManager) -> None:
    print('Keys: 1/2 single camera, 0 both, + and - zoom, R reset, F fullscreen, Q/Esc exit')
    print('Fullscreen: press F (single-camera view no longer resizes the window automatically).')
    cv2.namedWindow(WINDOW, cv2.WINDOW_NORMAL)
    cv2.resizeWindow(WINDOW, WIDTH, HEIGHT)
    selected: int | None = None
    zoom_idx = 0
    fullscreen = False
    last_report = 0.0
    try:
        while True:
            snapshots = manager.snapshots()
            if not snapshots:
                raise RuntimeError('No configured cameras')
            if selected is not None and selected >= len(snapshots):
                selected = None
            output = (_render_both(snapshots) if selected is None
                      else _render_focus(snapshots[selected], ZOOMS[zoom_idx]))
            # FIXED dimensions in every display mode (both and focus).
            assert output.shape == (HEIGHT, WIDTH, 3)
            cv2.imshow(WINDOW, output)
            now = time.monotonic()
            if now - last_report >= 5:
                print(' | '.join(f'{s.camera} index={s.index} {s.state} '
                                 f'{s.fps_measured:.1f}fps age={s.last_frame_age_ms}'
                                 for _, s in snapshots))
                last_report = now
            key = cv2.waitKey(15) & 0xFF
            if key in (27, ord('q'), ord('Q')):
                break
            if key in (ord('1'), ord('2')):
                idx = key - ord('1')
                if idx < len(snapshots):
                    selected = idx
                    zoom_idx = 2
            elif key == ord('0'):
                selected = None
                zoom_idx = 0
            elif key in (ord('+'), ord('=')):
                zoom_idx = min(len(ZOOMS) - 1, zoom_idx + 1)
            elif key in (ord('-'), ord('_')):
                zoom_idx = max(0, zoom_idx - 1)
            elif key in (ord('r'), ord('R')):
                zoom_idx = 0
            elif key in (ord('f'), ord('F')):
                fullscreen = not fullscreen
                cv2.setWindowProperty(WINDOW, cv2.WND_PROP_FULLSCREEN,
                    cv2.WINDOW_FULLSCREEN if fullscreen else cv2.WINDOW_NORMAL)
                if not fullscreen:
                    cv2.resizeWindow(WINDOW, WIDTH, HEIGHT)
    finally:
        cv2.destroyWindow(WINDOW)