"""RTMPose 2D analysis isolated from Stage-1 camera capture.

Design: exactly one inference thread, one shared `rtmlib.Body` model, latest
frame per camera, round-robin scheduling.  It never opens a camera itself.
"""
from __future__ import annotations

import logging
import threading
import time
from collections import deque
from dataclasses import dataclass
from typing import Callable, Protocol

import numpy as np

from core.camera_manager import FramePacket

LOG = logging.getLogger(__name__)


@dataclass(frozen=True)
class PoseResult:
    packet: FramePacket
    # Always (people, 17, 2), COCO-style RTMPose pixel coordinates.
    keypoints: np.ndarray
    # Always (people, 17). These are model confidence scores, not calibrated probabilities.
    scores: np.ndarray
    inference_ms: float
    finished_ns: int


class Estimator(Protocol):
    def __call__(self, frame: np.ndarray) -> tuple[np.ndarray, np.ndarray]: ...


def normalize_predictions(keypoints: object, scores: object) -> tuple[np.ndarray, np.ndarray]:
    """Make rtmlib's single-/multi-person output shape explicit; reject ambiguous data."""
    pts = np.asarray(keypoints, dtype=np.float32)
    conf = np.asarray(scores, dtype=np.float32)
    if pts.size == 0:
        return np.empty((0, 17, 2), np.float32), np.empty((0, 17), np.float32)
    if pts.ndim == 2 and pts.shape == (17, 2):
        pts = pts[None, ...]
    if conf.ndim == 1 and conf.shape == (17,):
        conf = conf[None, ...]
    if pts.ndim != 3 or pts.shape[1:] != (17, 2):
        raise ValueError(f"Expected COCO keypoints (N,17,2), got {pts.shape}")
    if conf.shape != pts.shape[:2]:
        raise ValueError(f"Scores shape {conf.shape} does not match {pts.shape[:2]}")
    return pts, conf


class PoseProcessor:
    """Stateless per-frame processing. Injectable estimator makes tests possible."""

    def __init__(self, estimator: Estimator):
        self.estimator = estimator

    def process(self, packet: FramePacket) -> PoseResult:
        t0 = time.perf_counter_ns()
        # Protect captured image from third-party model preprocessing mutations.
        keypoints, scores = self.estimator(packet.image.copy())
        finish_ns = time.perf_counter_ns()
        pts, conf = normalize_predictions(keypoints, scores)
        return PoseResult(packet, pts, conf, (finish_ns - t0) / 1e6, finish_ns)


class PoseWorker:
    def __init__(self, manager: object, processor: PoseProcessor):
        self.manager = manager
        self.processor = processor
        self._lock = threading.Lock()
        self._stop = threading.Event()
        self._thread: threading.Thread | None = None
        self._last_sequences: dict[str, int] = {}
        self._results: dict[str, PoseResult] = {}
        self._infer_times: dict[str, deque[int]] = {}
        self._error = ""
        self._state = "INITIALIZING"

    def start(self) -> None:
        if self._thread is not None:
            raise RuntimeError("Pose worker already started")
        self._thread = threading.Thread(target=self._run, name="pose-inference", daemon=True)
        self._thread.start()

    def stop(self, timeout: float = 3.0) -> None:
        self._stop.set()
        if self._thread is not None:
            self._thread.join(timeout=timeout)
            if self._thread.is_alive():
                LOG.warning("Pose inference is still finishing an inference call")

    def snapshot(self) -> tuple[dict[str, PoseResult], dict[str, float], str, str]:
        with self._lock:
            rates: dict[str, float] = {}
            for name, values in self._infer_times.items():
                ts = tuple(values)
                rates[name] = ((len(ts) - 1) * 1e9 / (ts[-1] - ts[0])
                               if len(ts) >= 2 and ts[-1] > ts[0] else 0.0)
            return dict(self._results), rates, self._state, self._error

    def _run(self) -> None:
        self._state = "RUNNING"
        try:
            while not self._stop.is_set():
                did_work = False
                # Each round takes one fresh packet per camera. If model is slower
                # than cameras, skipped frames are intentional, not queued.
                for packet, status in self.manager.snapshots():
                    if self._stop.is_set():
                        break
                    if packet is None or status.state not in ("ONLINE", "STALE"):
                        continue
                    if packet.sequence == self._last_sequences.get(packet.camera):
                        continue
                    # Don't infer a frame that was already delayed at capture time.
                    if time.perf_counter_ns() - packet.received_ns > 500_000_000:
                        continue
                    self._last_sequences[packet.camera] = packet.sequence
                    result = self.processor.process(packet)
                    did_work = True
                    with self._lock:
                        self._results[packet.camera] = result
                        self._infer_times.setdefault(packet.camera, deque(maxlen=30)).append(result.finished_ns)
                if not did_work:
                    self._stop.wait(0.008)
        except Exception as exc:
            LOG.exception("Pose worker crashed")
            with self._lock:
                self._error = f"{type(exc).__name__}: {exc}"
                self._state = "ERROR"
        else:
            with self._lock:
                self._state = "STOPPED"