"""Installation assistant: full ChArUco once, then stereo extrinsics on every move.

python setup.py --preview      # check two camera images / focus
python setup.py                # auto-select full or stereo-only calibration
python setup.py --full         # force both intrinsics and stereo
python setup.py --stereo       # reuse calibrated intrinsics
python run.py                 # C, P and O registration in v14 window
"""
from __future__ import annotations
import argparse
from datetime import datetime
import json
import logging
import os
from pathlib import Path
import shutil
import sys
from types import SimpleNamespace

ROOT = Path(__file__).resolve().parent
ENGINE = ROOT / 'engine'
DATA = ROOT / 'data'
INTRINSICS = DATA / 'camera_intrinsics.json'
CURRENT = DATA / 'current/calibration_result.json'


def atomic_json(path: Path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(path.suffix + '.tmp')
    tmp.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    os.replace(tmp, path)


def main():
    ap = argparse.ArgumentParser(description='Install/reinstall 2-camera tracking calibration')
    group = ap.add_mutually_exclusive_group()
    group.add_argument('--full', action='store_true', help='Re-estimate both camera intrinsics and stereo')
    group.add_argument('--stereo', action='store_true', help='Reuse camera intrinsics; recalibrate only extrinsics')
    group.add_argument('--preview', action='store_true', help='Show live camera images without calibration')
    group.add_argument('--status', action='store_true', help='Show existing calibration files')
    ap.add_argument('--max-single', type=int, default=100)
    ap.add_argument('--max-stereo', type=int, default=50)
    ap.add_argument('--steady-seconds', type=float, default=.25)
    ap.add_argument('--silent', action='store_true')
    opts = ap.parse_args()
    os.chdir(ROOT)
    conf = json.loads((ROOT / 'config.json').read_text(encoding='utf-8'))
    cameras = conf['cameras']
    if len(cameras) != 2:
        ap.error('Exactly two cameras are required.')
    if opts.status:
        print('Camera intrinsics:', INTRINSICS, 'FOUND' if INTRINSICS.exists() else 'NOT FOUND')
        print('Current stereo calibration:', CURRENT, 'FOUND' if CURRENT.exists() else 'NOT FOUND')
        return
    sys.path.insert(0, str(ENGINE))
    if opts.preview:
        from core.camera_manager import CameraManager, load_settings
        from core.monitor import run_monitor
        backend, configured = load_settings(ROOT / 'config.json')
        manager = CameraManager(configured, backend)
        try:
            manager.start()
            run_monitor(manager)
        finally:
            manager.stop()
        return

    import numpy as np
    import stage3_fresh_diagnostic as st
    mode = 'full' if opts.full or (not opts.stereo and not INTRINSICS.exists()) else 'stereo'
    if mode == 'stereo' and not INTRINSICS.exists():
        ap.error('No saved intrinsics: run python setup.py --full first.')
    old = json.loads(INTRINSICS.read_text(encoding='utf-8')) if mode == 'stereo' else None
    names = [c['name'] for c in cameras]
    sizes = [[c['width'], c['height']] for c in cameras]
    if old:
        if old['camera_names'] != names or old['image_sizes'] != sizes:
            ap.error('Camera names/resolutions changed. Run python setup.py --full.')
        board_cfg = old['board']
    else:
        board_cfg = conf['board']
    date = datetime.now().strftime('%Y%m%d_%H%M%S_%f')
    session = DATA / 'sessions' / date
    defaults = dict(
        config=str(ROOT / 'config.json'), out=str(session), test_sound=False,
        solve_only=False, silent=opts.silent, stereo_focus=(mode == 'stereo'),
        no_guidance=False, sound_guidance=True, min_single=6,
        min_stereo_corners=4, min_intrinsic_views=12, min_stereo_views=8,
        steady_seconds=opts.steady_seconds, max_motion=.012,
        different_motion=.004, cooldown=1.0, guide_cooldown=2.0,
        detect_hz=6.0, max_skew_ms=250.0, max_age_ms=550.0,
        max_single=opts.max_single, max_stereo=opts.max_stereo,
        **{k:board_cfg[k] for k in ('columns','rows','square_mm','marker_mm','dictionary')}
    )
    args = SimpleNamespace(**defaults)
    logging.basicConfig(level=logging.INFO, format='%(asctime)s %(levelname)s %(message)s')
    board, detector = st.make_board(args)
    print(f'CALIBRATION MODE: {mode.upper()}', flush=True)
    print(f'Output (kept for review): {session}', flush=True)
    print('Capture different board positions / rotations / heights. Q = finish and solve.', flush=True)
    st.run_capture(args, board, detector)
    candidate = session / 'calibration_result.json'

    if mode == 'full':
        st.run_solve_fresh(args, board)
        if not candidate.exists():
            raise RuntimeError('Stage3 did not create a result file.')
        result = json.loads(candidate.read_text(encoding='utf-8'))
    else:
        # The original Stage3 fitter always recalibrates intrinsics, so invoke
        # ONLY its stereo solver using persistent camera intrinsics here.
        obtained, data = st.load_samples(session, board)
        if obtained != names:
            raise RuntimeError(f'Camera order mismatch: {obtained} != {names}')
        intr = old['intrinsics']
        calibrated = {}
        for name, size in zip(names, sizes):
            info = dict(intr[name])
            if info['image_size'] != size:
                raise RuntimeError(f'{name} image size changed; use --full.')
            info['K'] = np.asarray(info['K'], dtype=np.float64)
            info['D'] = np.asarray(info['D'], dtype=np.float64)
            calibrated[name] = info
        xyz = np.asarray(board.getChessboardCorners(), np.float32)
        st_guess, error = st.cluster_stereo(data['stereo'], names, xyz, calibrated, args)
        if st_guess is None:
            raise RuntimeError(f'Stereo calibration failed: {error}. Saved samples are in {session}')
        refined, error = st.refine_bundle(st_guess, calibrated, xyz, names)
        if refined is None:
            raise RuntimeError(f'Stereo refinement failed: {error}. Saved samples are in {session}')
        stereo = {
            'method': 'two-view PnP consensus + robust joint bundle refinement',
            'coordinate_system': 'X_B = R @ X_A + T_m; world UP not calibrated',
            'R': refined['R'], 'T_m': refined['T'].reshape(3,1),
            'baseline_m': float(np.linalg.norm(refined['T'])),
            'consensus_count': st_guess['used'],
            'candidate_count': st_guess['candidates'],
            'median_rotation_scatter_deg': st_guess['med_rot_deg'],
            'median_translation_scatter_m': st_guess['med_trans_m'],
            **{k:v for k,v in refined.items() if k not in ('R','T')},
        }
        result = {
            'date': datetime.now().isoformat(), 'status': 'PROVISIONAL_STEREO',
            'board': {'columns':args.columns,'rows':args.rows,'square_mm':args.square_mm,
                      'marker_mm':args.marker_mm,'dictionary':args.dictionary,'cameras':names},
            'intrinsics': calibrated, 'stereo': stereo,
            'counts': {'single_camera_A':len(data['single'][names[0]]),
                       'single_camera_B':len(data['single'][names[1]]),
                       'stereo_pairs':len(data['stereo'])},
            'failures': {},
            'warnings': ['Reused intrinsics: focus, zoom, image crop, and capture mode must be unchanged.',
                         'USB shutters are not synchronized; board must be stationary.',
                         'Reference vertical, P and O must be registered in run.py.']
        }
        atomic_json(candidate, st.jsonable(result))

    stereo = result.get('stereo')
    if not stereo:
        raise RuntimeError(f'No stereo solution. Retained observations in {session}; active calibration unchanged.')
    print('Stereo consensus: %s/%s, reprojection RMS %.3f px/component, baseline %.3f m' % (
        stereo['consensus_count'], stereo['candidate_count'],
        stereo['reprojection_rms_component_px'], stereo['baseline_m']))
    if stereo['median_translation_scatter_m'] > .07:
        print('WARNING: Stereo translation scatter exceeds 7cm.')
    if stereo['median_rotation_scatter_deg'] > 3:
        print('WARNING: Stereo rotation scatter exceeds 3 degrees.')
    if stereo['reprojection_rms_component_px'] > 1.5:
        print('WARNING: Reprojection RMS exceeds 1.5px/component.')
    if not stereo.get('optimizer_success'):
        print('WARNING: Stereo optimizer did not report success. Independent validation required.')
    # Update active installation atomically; never copy old C/P/O reference
    # files across a changed extrinsic calibration.
    candidate_doc = st.jsonable(result)
    atomic_json(CURRENT, candidate_doc)
    if mode == 'full':
        storage = {
            'camera_names': names, 'image_sizes': sizes,
            'board': {k:board_cfg[k] for k in ('columns','rows','square_mm','marker_mm','dictionary')},
            'intrinsics': candidate_doc['intrinsics'],
            'created': datetime.now().isoformat(),
        }
        atomic_json(INTRINSICS, storage)
    # Saved C/P/O defaults live next to calibration_result.json; remove them
    # only when replacing calibration, and never from the Git repository.
    for name in ('room_reference.json', 'participant_zone.json', 'circle_space.json'):
        old_registration = CURRENT.parent / name
        if old_registration.exists():
            old_registration.unlink()
    print('ACTIVE:', CURRENT)
    print('Next: python run.py (then press C, P and O in the tracking window)')
    print('IMPORTANT: independently verify camera baseline and arm angles before exhibition use.')


if __name__ == '__main__':
    main()
