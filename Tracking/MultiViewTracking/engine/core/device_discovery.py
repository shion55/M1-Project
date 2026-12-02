"""Resolve Windows DirectShow camera names to OpenCV indices.

The ordering returned by pygrabber.FilterGraph matches DirectShow indices used
by OpenCV's CAP_DSHOW for the tested two-webcam setup. Verify on each Windows PC.
"""
from __future__ import annotations


def list_dshow_devices() -> list[str]:
    try:
        from pygrabber.dshow_graph import FilterGraph
    except ImportError as exc:
        raise RuntimeError(
            'Camera name discovery requires pygrabber: python -m pip install pygrabber'
        ) from exc
    names = list(FilterGraph().get_input_devices())
    if not names:
        raise RuntimeError('No DirectShow cameras discovered.')
    return names


def resolve_device_name(requested: str, devices: list[str]) -> int:
    found = [i for i, actual in enumerate(devices) if actual == requested]
    if not found:
        raise ValueError(f'Camera {requested!r} not found. Available: {devices!r}')
    if len(found) > 1:
        raise ValueError(
            f'Camera name {requested!r} appears {len(found)} times; '
            'use an explicit index (or different hardware names).'
        )
    return found[0]
