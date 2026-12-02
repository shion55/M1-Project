"""Offline regression checks; no USB cameras or GPU required."""
import importlib.util
import json
from pathlib import Path
import subprocess
import sys
import types
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / 'engine'))


class CLIAndDataTests(unittest.TestCase):
    def test_status_no_camera(self):
        for entry in ('setup.py','run.py'):
            out = subprocess.run([sys.executable, str(ROOT/entry),'--status'],capture_output=True,text=True)
            self.assertEqual(out.returncode, 0, out.stderr)

    def test_defaults_and_missing_calibration(self):
        import run
        cfg = run.read_config(ROOT/'config.json')
        self.assertEqual([c['name'] for c in cfg['cameras']], ['camera_A','camera_B'])
        opts = types.SimpleNamespace(osc_test=False,osc_target=None,device=None,pose_width=None,
                                     circle_radius_m=None,osc_test_seconds=1,no_osc=False)
        if not run.CAL.exists():
            with self.assertRaises(FileNotFoundError):
                run.make_v14_args(cfg,opts)
        opts.osc_test = True
        args = run.make_v14_args(cfg,opts)
        self.assertIn('--osc-test', args)
        self.assertIn('9010',args)

    def test_device_discovery_unique(self):
        from core.device_discovery import resolve_device_name
        self.assertEqual(resolve_device_name('Q8 HD Webcam',['HD Pro Webcam C920','Q8 HD Webcam']),1)
        with self.assertRaises(ValueError):
            resolve_device_name('other',['Q8 HD Webcam'])
        with self.assertRaises(ValueError):
            resolve_device_name('Q8 HD Webcam',['Q8 HD Webcam','Q8 HD Webcam'])

    def test_stage3_charuco_detection_on_synthetic_board(self):
        import cv2
        import numpy as np
        from core.camera_manager import FramePacket
        import stage3_fresh_diagnostic as stage3
        from types import SimpleNamespace
        args = SimpleNamespace(columns=4, rows=5, square_mm=130., marker_mm=91.,
                               dictionary='DICT_4X4_50')
        board, detector = stage3.make_board(args)
        raw = board.generateImage((800, 1000), marginSize=60)
        rgb = cv2.cvtColor(raw, cv2.COLOR_GRAY2BGR)
        pkt = FramePacket('camera_A', 1, 1, rgb)
        obs = stage3.detect('camera_A', pkt, None, detector)
        self.assertGreaterEqual(obs.count, 8)

    def test_v14_gate_no_duplicate_frame(self):
        from stage4_3d_v14 import Gate
        gate=Gate()
        self.assertFalse(gate.update(.2,1.,1.,.3,.5,1.4,.15,measured_at=1.))
        for t in (1.05,1.10,1.25,1.40):
            self.assertFalse(gate.update(.2,1.,t,.3,.5,1.4,.15,measured_at=1.))
        self.assertTrue(gate.update(.2,1.,1.5,.3,.5,1.4,.15,measured_at=1.5))

if __name__=='__main__':
    unittest.main()
