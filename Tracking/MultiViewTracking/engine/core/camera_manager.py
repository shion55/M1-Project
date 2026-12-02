"""Thread-per-camera acquisition with latest-frame buffers.

This stage intentionally does NOT synchronize the camera shutters.
Timestamps mark when OpenCV read() returned, not exposure times.
Frames are treated as immutable after capture.
"""
from __future__ import annotations

import json
import logging
import threading
import time
from collections import deque
from dataclasses import dataclass
from pathlib import Path
from typing import Any

import cv2
import numpy as np

from .device_discovery import list_dshow_devices, resolve_device_name

LOGGER = logging.getLogger(__name__)
BACKENDS = {"DSHOW": cv2.CAP_DSHOW, "MSMF": cv2.CAP_MSMF, "AUTO": cv2.CAP_ANY}

# DirectShow capture graphs should not be configured concurrently.
_DSHOW_CONFIG_LOCK = threading.Lock()


@dataclass(frozen=True)
class CameraConfig:
    name: str
    index: int | None = None
    device_name: str | None = None
    width: int = 640
    height: int = 480
    fps: int = 30
    fourcc: str = "MJPG"


@dataclass(frozen=True)
class FramePacket:
    camera: str
    sequence: int
    received_ns: int
    image: np.ndarray  # Consumer must treat the array as read-only.


@dataclass(frozen=True)
class CameraStatus:
    camera: str
    index: int | None
    state: str
    fps_measured: float
    last_frame_age_ms: float | None
    frame_count: int
    width: int
    height: int
    fps_reported: float
    reopen_count: int
    error: str


def load_settings(path: str | Path) -> tuple[str, list[CameraConfig]]:
    with Path(path).open("r", encoding="utf-8") as fh:
        raw: dict[str, Any] = json.load(fh)
    backend = str(raw.get("backend", "DSHOW")).upper()
    if backend not in BACKENDS:
        raise ValueError(f"Unsupported backend {backend!r}. Use DSHOW, MSMF or AUTO.")
    cameras = [CameraConfig(**spec) for spec in raw["cameras"]]
    if not cameras:
        raise ValueError("At least one camera is required.")
    if len({c.name for c in cameras}) != len(cameras):
        raise ValueError("Logical camera names must be unique.")
    index_selectors = [c.index for c in cameras if c.index is not None]
    name_selectors = [c.device_name for c in cameras if c.device_name is not None]
    if len(set(index_selectors)) != len(index_selectors):
        raise ValueError("Camera indices must be unique.")
    if len(set(name_selectors)) != len(name_selectors):
        raise ValueError("Selected device names must be unique. Duplicate model names need index selection.")
    for c in cameras:
        if (c.index is None) == (c.device_name is None):
            raise ValueError(f"{c.name}: specify exactly one of 'device_name' or 'index'.")
        if c.device_name is not None and (not isinstance(c.device_name, str) or not c.device_name.strip()):
            raise ValueError(f"{c.name}: device_name must be a nonempty string.")
        if c.index is not None and (not isinstance(c.index, int) or c.index < 0):
            raise ValueError(f"{c.name}: index must be a nonnegative integer.")
        if min(c.width, c.height, c.fps) <= 0 or len(c.fourcc) != 4:
            raise ValueError(f"Invalid camera settings: {c}")
    if name_selectors and backend != "DSHOW":
        raise ValueError("device_name selection requires 'backend': 'DSHOW'.")
    return backend, cameras


class CameraWorker:
    """Owns one OpenCV capture device; acquisition only occurs in its thread."""

    def __init__(self, config: CameraConfig, backend: str):
        self.config = config
        self.backend = backend
        self._lock = threading.Lock()
        self._stop = threading.Event()
        self._thread: threading.Thread | None = None
        self._latest: FramePacket | None = None
        self._capture_times: deque[int] = deque(maxlen=60)
        self._state = "STARTING"
        self._error = ""
        self._reopen_count = 0
        self._width = 0
        self._height = 0
        self._fps_reported = 0.0
        self._sequence = 0
        self._resolved_index = config.index
        self._startup_frame = threading.Event()
        # Resolved once by CameraManager before opening capture devices.
        self._prepared_index: int | None = None

    def start(self) -> None:
        if self._thread is not None:
            raise RuntimeError(f"Worker {self.config.name} has already started")
        self._thread = threading.Thread(
            target=self._run,
            name=f"camera-{self.config.name}",
            daemon=True,
        )
        self._thread.start()

    def stop(self, timeout: float = 3.0) -> None:
        self._stop.set()
        if self._thread is not None:
            self._thread.join(timeout=timeout)
            if self._thread.is_alive():
                LOGGER.warning(
                    "%s: capture backend is blocking; thread did not exit within %.1fs",
                    self.config.name, timeout,
                )

    def prepare_index(self, index: int) -> None:
        """Cache the name->index mapping before device startup (no re-enumeration)."""
        if self._thread is not None:
            raise RuntimeError('Cannot prepare camera index after starting worker')
        self._prepared_index = int(index)

    def wait_for_first_frame(self, timeout: float = 18.0) -> bool:
        """True after a frame has actually arrived, not just camera opened."""
        return self._startup_frame.wait(timeout)

    def latest(self) -> FramePacket | None:
        with self._lock:
            return self._latest

    def status(self) -> CameraStatus:
        with self._lock:
            ts = self._latest.received_ns if self._latest else None
            times = tuple(self._capture_times)
            measured = (len(times) - 1) * 1e9 / (times[-1] - times[0]) if (
                len(times) >= 2 and times[-1] > times[0]
            ) else 0.0
            age_ms = (time.perf_counter_ns() - ts) / 1e6 if ts is not None else None
            state = self._state
            if state == "ONLINE" and (age_ms is None or age_ms > 1000.0):
                state = "STALE"
            return CameraStatus(
                camera=self.config.name,
                index=self._resolved_index,
                state=state,
                fps_measured=measured,
                last_frame_age_ms=age_ms,
                frame_count=self._sequence,
                width=self._width,
                height=self._height,
                fps_reported=self._fps_reported,
                reopen_count=self._reopen_count,
                error=self._error,
            )

    def _set_state(self, state: str, error: str = "") -> None:
        with self._lock:
            self._state = state
            self._error = error

    def _open(self) -> cv2.VideoCapture | None:
        c = self.config
        index = c.index
        if self._prepared_index is not None:
            index = self._prepared_index
        elif c.device_name is not None:
            # Only resolve again after an unsuccessful open or on reconnect.
            try:
                index = resolve_device_name(c.device_name, list_dshow_devices())
            except (ValueError, RuntimeError) as exc:
                self._set_state('RECONNECTING', str(exc))
                LOGGER.warning('%s: %s', c.name, exc)
                return None
        assert index is not None
        with self._lock:
            self._resolved_index = index

        # A DirectShow set(FOURCC) call may rebuild its capture graph. Keep
        # opens and configuration serialized even during reconnects.
        with _DSHOW_CONFIG_LOCK:
            cap = cv2.VideoCapture(index, BACKENDS[self.backend])
            if not cap.isOpened():
                cap.release()
                self._prepared_index = None   # Re-enumerate on next retry.
                self._set_state('RECONNECTING', 'VideoCapture.open failed')
                return None
            try:
                # Tested with both webcams: FOURCC must be set LAST.
                flags = [
                    cap.set(cv2.CAP_PROP_FRAME_WIDTH, c.width),
                    cap.set(cv2.CAP_PROP_FRAME_HEIGHT, c.height),
                    cap.set(cv2.CAP_PROP_FPS, c.fps),
                    cap.set(cv2.CAP_PROP_FOURCC, cv2.VideoWriter_fourcc(*c.fourcc)),
                ]
                # Some backends report success on set(), but the graph is
                # no longer open after renegotiation. Never return that cap.
                if not cap.isOpened():
                    LOGGER.warning('%s: capture closed after format negotiation (flags=%s)',
                                   c.name, flags)
                    self._set_state('RECONNECTING', 'Capture closed during format negotiation')
                    self._prepared_index = None
                    cap.release()
                    return None
                width = int(cap.get(cv2.CAP_PROP_FRAME_WIDTH))
                height = int(cap.get(cv2.CAP_PROP_FRAME_HEIGHT))
                fps = float(cap.get(cv2.CAP_PROP_FPS))
                fourcc_value = int(cap.get(cv2.CAP_PROP_FOURCC))
                actual_fourcc = ''.join(chr((fourcc_value >> (8 * i)) & 255) for i in range(4)).strip('\x00')
                # Test that a real frame arrives before allowing the next
                # camera to start. A blank FOURCC is NOT evidence of MJPG.
                ok, frame = cap.read()
                ts = time.perf_counter_ns()
                if not ok or frame is None:
                    self._set_state('RECONNECTING', 'First frame read failed')
                    self._prepared_index = None
                    LOGGER.warning('%s: first read failed (index=%s, FOURCC=%r)',
                                   c.name, index, actual_fourcc)
                    cap.release()
                    return None
                if actual_fourcc != c.fourcc:
                    LOGGER.warning('%s: FOURCC requested=%s, reported=%r; FPS must be measured',
                                   c.name, c.fourcc, actual_fourcc)
                with self._lock:
                    self._width = frame.shape[1]
                    self._height = frame.shape[0]
                    self._fps_reported = fps
                    self._capture_times.clear()
                    self._sequence += 1
                    self._latest = FramePacket(c.name, self._sequence, ts, frame)
                    self._capture_times.append(ts)
                    self._state = 'ONLINE'
                    self._error = ''
                self._startup_frame.set()
                LOGGER.info('%s: streaming index=%d backend=%s size=%dx%d '
                            'reported_fps=%.1f FOURCC=%r',
                            c.name, index, self.backend, frame.shape[1], frame.shape[0],
                            fps, actual_fourcc)
                return cap
            except Exception:
                cap.release()
                raise

    def _run(self) -> None:
        try:
            while not self._stop.is_set():
                self._set_state("CONNECTING")
                cap = self._open()
                if cap is None:
                    # Preserve discovery error when name is missing/ambiguous.
                    if not self.status().error:
                        self._set_state("RECONNECTING", "Open failed")
                    LOGGER.warning("%s: cannot open device (index=%s, name=%r)",
                                   self.config.name, self._resolved_index, self.config.device_name)
                    if self._stop.wait(1.5):
                        break
                    with self._lock:
                        self._reopen_count += 1
                    continue
                failures = 0
                try:
                    while not self._stop.is_set():
                        ok, frame = cap.read()
                        timestamp_ns = time.perf_counter_ns()  # NOT a sensor exposure time.
                        if not ok or frame is None:
                            failures += 1
                            self._set_state("READ_ERROR", f"Read failure {failures}/8")
                            if failures >= 8:
                                break
                            if self._stop.wait(0.04):
                                break
                            continue
                        failures = 0
                        with self._lock:
                            self._sequence += 1
                            self._latest = FramePacket(
                                camera=self.config.name,
                                sequence=self._sequence,
                                received_ns=timestamp_ns,
                                image=frame,
                            )
                            self._capture_times.append(timestamp_ns)
                            self._state = "ONLINE"
                            self._error = ""
                finally:
                    cap.release()
                if not self._stop.is_set():
                    self._set_state("RECONNECTING", "Capture interrupted")
                    with self._lock:
                        self._reopen_count += 1
                    self._stop.wait(1.5)
        except Exception as exc:
            LOGGER.exception("%s: unexpected camera worker error", self.config.name)
            self._set_state("ERROR", str(exc))
        finally:
            self._set_state("STOPPED" if self._stop.is_set() else "ERROR", self._error)


class CameraManager:
    def __init__(self, configs: list[CameraConfig], backend: str):
        self.configs = configs
        self.backend = backend
        self.workers = [CameraWorker(c, backend) for c in configs]

    def start(self) -> None:
        # Identify both devices once, before opening either camera. Enumerating
        # while DirectShow is renegotiating a camera graph can be disruptive.
        if any(c.device_name is not None for c in self.configs):
            devices = list_dshow_devices()
            indices = [
                resolve_device_name(c.device_name, devices) if c.device_name is not None else c.index
                for c in self.configs
            ]
            if len(set(indices)) != len(indices):
                raise ValueError('Two camera slots refer to the same physical camera index.')
            for worker, c, index in zip(self.workers, self.configs, indices):
                worker.prepare_index(index)
                LOGGER.info('Resolved %s: %r -> DirectShow index %d',
                            c.name, c.device_name, index)

        # Sequential device startup is deliberate. The old implementation
        # started both DirectShow reconfiguration operations simultaneously.
        for worker in self.workers:
            worker.start()
            if not worker.wait_for_first_frame(timeout=18.0):
                LOGGER.warning('%s: no first frame within 18s; continuing. '
                               'Check camera index/driver or restart Windows camera service.',
                               worker.config.name)
            else:
                # Give the first DirectShow graph time to settle before next.
                time.sleep(0.45)

    def stop(self) -> None:
        for worker in self.workers:
            worker.stop()

    def snapshots(self) -> list[tuple[FramePacket | None, CameraStatus]]:
        return [(w.latest(), w.status()) for w in self.workers]