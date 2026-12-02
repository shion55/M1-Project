"""Start the recovered v14 two-camera tracker. Run from anywhere on Windows."""
from __future__ import annotations
import argparse
import json
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ENGINE = ROOT / 'engine'
CAL = ROOT / 'data/current/calibration_result.json'


def read_config(path: Path):
    doc = json.loads(path.read_text(encoding='utf-8'))
    if len(doc.get('cameras', ())) != 2:
        raise ValueError('config must declare exactly two cameras')
    return doc


def make_v14_args(doc, options):
    p = doc.get('runtime', {})
    if not options.osc_test and not CAL.exists():
        raise FileNotFoundError(f'Missing {CAL}. Run: python setup.py')
    radius = options.circle_radius_m if options.circle_radius_m is not None else p.get('circle_radius_m')
    if not options.osc_test and (radius is None or not 0.2 <= float(radius) <= 20.0):
        raise ValueError('Specify measured speaker radius in config.json runtime.circle_radius_m (metres).')
    target = [str(x) for x in p.get('osc_targets', [])] + (options.osc_target or [])
    result = [
        '--config', str(ROOT / 'config.json'),
        '--calibration', str(CAL),
        '--device', options.device or p.get('device', 'cuda'),
        '--mode', p.get('mode', 'lightweight'),
        '--pose-width', str(options.pose_width or p.get('pose_width', 1280)),
        '--osc-host', p.get('osc_host', '127.0.0.1'),
        '--osc-port', str(p.get('osc_port', 9010)),
        '--zone-radius-m', str(p.get('zone_radius_m', 1.25)),
    ]
    if radius is not None:
        result += ['--circle-radius-m', str(radius)]
    for dest in target:
        if ':' not in dest:
            raise ValueError(f'OSC target must be HOST:PORT, got {dest!r}')
        result += ['--osc-target', dest]
    if options.osc_test:
        result += ['--osc-test', '--osc-test-seconds', str(options.osc_test_seconds)]
    if options.no_osc:
        result += ['--no-osc']
    return result


def main():
    ap = argparse.ArgumentParser(description='Two-camera 3D tracker (v14)')
    ap.add_argument('--status', action='store_true', help='Read configuration without opening cameras')
    ap.add_argument('--device', choices=('cuda','cpu'))
    ap.add_argument('--pose-width', type=int)
    ap.add_argument('--circle-radius-m', type=float)
    ap.add_argument('--osc-target', action='append', metavar='HOST:PORT')
    ap.add_argument('--no-osc', action='store_true')
    ap.add_argument('--osc-test', action='store_true')
    ap.add_argument('--osc-test-seconds', type=float, default=8)
    opts = ap.parse_args()
    os.chdir(ROOT)
    doc = read_config(ROOT / 'config.json')
    if opts.status:
        print('Cameras:', [(c['name'], c.get('device_name', c.get('index')), c['width'], c['height']) for c in doc['cameras']])
        print('Stage3:', CAL, 'FOUND' if CAL.exists() else 'NOT FOUND')
        print('OSC:', doc.get('runtime',{}).get('osc_host', '127.0.0.1'), doc.get('runtime',{}).get('osc_port',9010),
              doc.get('runtime',{}).get('osc_targets',[]))
        print('Radius:', doc.get('runtime',{}).get('circle_radius_m'))
        return
    argv = make_v14_args(doc, opts)
    sys.path.insert(0, str(ENGINE))
    import stage4_3d_v14 as tracker
    sys.argv = [str(ENGINE / 'stage4_3d_v14.py'), *argv]
    tracker.main()


if __name__ == '__main__':
    main()
