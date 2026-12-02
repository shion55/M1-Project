"""Stage 2: RTMPose 2D for two existing Stage-1 USB camera streams.

Launch from the project root: .\\.venv\\Scripts\\python.exe stage2.py
Only additional files are required; main.py, camera_manager.py, and the
existing config/cameras.json are deliberately unchanged.
"""
from __future__ import annotations

import argparse
import logging
import os
from pathlib import Path

import cv2

from core.camera_manager import CameraManager, load_settings
from core.pose_pipeline import PoseProcessor, PoseWorker
from core.pose_view import run_pose_monitor



# Keep handles alive for the entire process. Windows removes a directory from
# the DLL search list as soon as the handle returned by add_dll_directory closes.
_CUDA_DLL_DIR_HANDLES = []


def register_nvidia_dll_directories(ort) -> None:
    """Make pip-installed NVIDIA DLLs visible to cuDNN's *delayed* loads.

    ORT preload_dlls() alone may successfully load cudnn64_9.dll, while
    cudnn's later dynamic LoadLibrary() still cannot find its engine DLLs.
    The original Stage 2 suffered exactly this failure on Windows.
    """
    if os.name != "nt":
        ort.preload_dlls()
        return

    nvidia_root = Path(ort.__file__).resolve().parent.parent / 'nvidia'
    dirs = []
    for component in ('cudnn', 'cublas', 'cufft', 'cuda_runtime', 'cuda_nvrtc', 'curand', 'nvjitlink'):
        dll_dir = nvidia_root / component / 'bin'
        if dll_dir.is_dir():
            # add_dll_directory handles Python's DLL search; PATH additionally
            # covers vendor libraries using a legacy LoadLibrary search path.
            _CUDA_DLL_DIR_HANDLES.append(os.add_dll_directory(str(dll_dir)))
            dirs.append(str(dll_dir))
    if dirs:
        os.environ['PATH'] = os.pathsep.join(dirs + [os.environ.get('PATH', '')])

    required = nvidia_root / 'cudnn' / 'bin' / 'cudnn_engines_tensor_ir64_9.dll'
    if not required.is_file():
        raise RuntimeError(
            f'Missing cuDNN engine DLL: {required}\n'
            r'Repair it with: .\.venv\Scripts\python.exe -m pip install --force-reinstall --no-deps nvidia-cudnn-cu12'
        )
    print(f'cuDNN DLL directory registered: {required.parent}', flush=True)
    ort.preload_dlls(directory='')

def init_model(device: str, mode: str):
    try:
        import onnxruntime as ort
    except ImportError as exc:
        raise RuntimeError('Missing ONNX Runtime. Install the Stage 2 requirements first.') from exc
    if device == 'cuda':
        try:
            # Register paths before ORT or cuDNN tries lazy-loading engine DLLs.
            register_nvidia_dll_directories(ort)
        except Exception as exc:
            raise RuntimeError(f'CUDA/cuDNN preload failed: {exc}. Try --device cpu for diagnosis.') from exc
        if 'CUDAExecutionProvider' not in ort.get_available_providers():
            raise RuntimeError('CUDAExecutionProvider unavailable. GPU package is not installed; try --device cpu.')
    print(f'ONNX Runtime {ort.__version__} | available providers {ort.get_available_providers()}')
    from rtmlib import Body
    print(f'Loading RTMPose model: {mode} / {device}. Initial run may download weights.\n'
          'Model files require internet access on the first run.')
    return Body(mode=mode, backend='onnxruntime', device=device)


def main() -> None:
    ap = argparse.ArgumentParser(description='2-camera RTMPose 2D monitor')
    ap.add_argument('--config', default='config/cameras.json')
    ap.add_argument('--device', choices=['cuda', 'cpu'], default='cuda')
    ap.add_argument('--mode', choices=['lightweight', 'balanced', 'performance'], default='lightweight')
    ap.add_argument('--threshold', type=float, default=0.35)
    args = ap.parse_args()
    if not 0 < args.threshold <= 1:
        ap.error('--threshold must be in (0,1]')
    logging.basicConfig(level=logging.INFO, format='%(asctime)s %(levelname)s %(message)s')
    backend, camera_configs = load_settings(Path(args.config))
    if len(camera_configs) != 2:
        raise RuntimeError('This Stage 2 diagnostic expects exactly two cameras in cameras.json')
    # Instantiate before opening USB devices to avoid retry loops if ML setup fails.
    estimator = init_model(args.device, args.mode)
    manager = CameraManager(camera_configs, backend)
    worker = PoseWorker(manager, PoseProcessor(estimator))
    print('Camera config is reused. Please keep the USB ports from the stable Stage 1 test.')
    print('Keypoints: L shoulder/elbow/wrist GREEN, R shoulder/elbow/wrist YELLOW-BLUE.')
    print('Two views are NOT yet calibrated or fused into 3D.')
    manager.start()
    try:
        worker.start()
        run_pose_monitor(manager, worker, args.threshold)
    except KeyboardInterrupt:
        pass
    finally:
        worker.stop()
        manager.stop()
        cv2.destroyAllWindows()
    print('Stage 2 stopped.')


if __name__ == '__main__':
    main()