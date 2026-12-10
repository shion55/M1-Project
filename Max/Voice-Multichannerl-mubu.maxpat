{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 1,
            "revision": 4,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [ 34.0, 77.0, 1437.0, 844.0 ],
        "openinpresentation": 1,
        "boxes": [
            {
                "box": {
                    "id": "perf-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1600.0, 40.0, 180.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 20.0, 180.0, 20.0 ],
                    "text": "PLAYBACK CONTROL"
                }
            },
            {
                "box": {
                    "id": "perf-archive-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1600.0, 75.0, 80.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 60.0, 80.0, 20.0 ],
                    "text": "ARCHIVE"
                }
            },
            {
                "box": {
                    "id": "perf-granular-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1600.0, 110.0, 80.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 100.0, 80.0, 20.0 ],
                    "text": "GRANULAR"
                }
            },
            {
                "box": {
                    "id": "perf-archive-mute",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1690.0, 75.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 120.0, 60.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "perf-archive-solo",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1740.0, 75.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 190.0, 60.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "perf-granular-mute",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1690.0, 110.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 120.0, 100.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "perf-granular-solo",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1740.0, 110.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 190.0, 100.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "perf-mute-head",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1685.0, 40.0, 42.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 112.0, 35.0, 45.0, 20.0 ],
                    "text": "MUTE"
                }
            },
            {
                "box": {
                    "id": "perf-solo-head",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1735.0, 40.0, 42.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 185.0, 35.0, 42.0, 20.0 ],
                    "text": "SOLO"
                }
            },
            {
                "box": {
                    "id": "perf-js",
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patching_rect": [ 1600.0, 160.0, 143.0, 22.0 ],
                    "saved_object_attributes": {
                        "filename": "performance_control.js",
                        "parameter_enable": 0
                    },
                    "text": "js performance_control.js"
                }
            },
            {
                "box": {
                    "id": "perf-archive-pack",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1600.0, 200.0, 78.0, 22.0 ],
                    "text": "pack 0. 10"
                }
            },
            {
                "box": {
                    "id": "perf-granular-pack",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1740.0, 200.0, 78.0, 22.0 ],
                    "text": "pack 0. 10"
                }
            },
            {
                "box": {
                    "id": "perf-archive-line",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 1600.0, 235.0, 45.0, 22.0 ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "perf-granular-line",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 1740.0, 235.0, 45.0, 22.0 ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "perf-gain",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 1510.0, 235.0, 85.0, 22.0 ],
                    "text": "r~ gain_adjust"
                }
            },
            {
                "box": {
                    "id": "perf-archive-mul",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 1600.0, 275.0, 40.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "id": "perf-granular-mul",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 1740.0, 275.0, 40.0, 22.0 ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "id": "perf-archive-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1600.0, 310.0, 135.0, 22.0 ],
                    "text": "s~ archive_gain_adjust"
                }
            },
            {
                "box": {
                    "id": "perf-granular-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1740.0, 310.0, 140.0, 22.0 ],
                    "text": "s~ granular_gain_adjust"
                }
            },
            {
                "box": {
                    "id": "perf-mode-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1600.0, 350.0, 80.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 145.0, 80.0, 20.0 ],
                    "text": "OSC / TEST"
                }
            },
            {
                "box": {
                    "id": "perf-mode",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1690.0, 350.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 120.0, 145.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "perf-mode-state",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1720.0, 350.0, 100.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 155.0, 145.0, 100.0, 20.0 ],
                    "text": "0 OSC / 1 TEST"
                }
            },
            {
                "box": {
                    "id": "perf-mode-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1690.0, 385.0, 155.0, 22.0 ],
                    "text": "s performance_test_mode"
                }
            },
            {
                "box": {
                    "id": "test-head",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1500.0, 430.0, 300.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 20.0, 420.0, 20.0 ],
                    "text": "TEST   |   X: AZIMUTH   Y: ELEVATION"
                }
            },
            {
                "box": {
                    "id": "test-exp",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1500.0, 465.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 60.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "test-exp-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1530.0, 465.0, 80.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 330.0, 60.0, 80.0, 20.0 ],
                    "text": "experience"
                }
            },
            {
                "box": {
                    "id": "test-exp-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1500.0, 500.0, 80.0, 22.0 ],
                    "text": "s experience"
                }
            },
            {
                "box": {
                    "id": "perf-record",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1620.0, 465.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 430.0, 60.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "perf-record-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1650.0, 465.0, 60.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 460.0, 60.0, 60.0, 20.0 ],
                    "text": "record"
                }
            },
            {
                "box": {
                    "id": "archive-dur-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1500.0, 750.0, 186.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 312.0, 186.0, 20.0 ],
                    "text": "ARCHIVE DURATION  min / max"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "archive-dur-min",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1690.0, 750.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 490.0, 312.0, 70.0, 22.0 ]
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "archive-dur-max",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1770.0, 750.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 570.0, 312.0, 70.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "archive-dur-default",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1500.0, 785.0, 115.0, 22.0 ],
                    "text": "loadmess 80 1300"
                }
            },
            {
                "box": {
                    "id": "archive-dur-unpack",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 1625.0, 785.0, 75.0, 22.0 ],
                    "text": "unpack f f"
                }
            },
            {
                "box": {
                    "id": "archive-settings-js",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1710.0, 785.0, 155.0, 22.0 ],
                    "saved_object_attributes": {
                        "filename": "archive_grain_settings.js",
                        "parameter_enable": 0
                    },
                    "text": "js archive_grain_settings.js"
                }
            },
            {
                "box": {
                    "id": "archive-elev-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1500.0, 830.0, 186.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 352.0, 186.0, 20.0 ],
                    "text": "ARCHIVE ELEVATION  start / full"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "archive-elev-start",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1690.0, 830.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 490.0, 352.0, 70.0, 22.0 ]
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "archive-elev-full",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1770.0, 830.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 570.0, 352.0, 70.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "archive-elev-default",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1500.0, 865.0, 115.0, 22.0 ],
                    "text": "loadmess 10 60"
                }
            },
            {
                "box": {
                    "id": "archive-elev-unpack",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "float", "float" ],
                    "patching_rect": [ 1625.0, 865.0, 75.0, 22.0 ],
                    "text": "unpack f f"
                }
            },
            {
                "box": {
                    "id": "archive-elev-settings-js",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1710.0, 865.0, 174.0, 22.0 ],
                    "saved_object_attributes": {
                        "filename": "archive_elevation_settings.js",
                        "parameter_enable": 0
                    },
                    "text": "js archive_elevation_settings.js"
                }
            },
            {
                "box": {
                    "id": "test-p1-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1500.0, 535.0, 45.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 95.0, 47.0, 20.0 ],
                    "text": "P1 ON"
                }
            },
            {
                "box": {
                    "id": "test-p1-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1550.0, 535.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 350.0, 95.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "test-p1-xy",
                    "jsarguments": [ 1 ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1500.0, 565.0, 214.0, 170.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 125.0, 214.0, 170.0 ]
                }
            },
            {
                "box": {
                    "id": "test-p2-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1726.0, 535.0, 45.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 526.0, 95.0, 47.0, 20.0 ],
                    "text": "P2 ON"
                }
            },
            {
                "box": {
                    "id": "test-p2-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1776.0, 535.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 576.0, 95.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "test-p2-xy",
                    "jsarguments": [ 2 ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1726.0, 565.0, 214.0, 170.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 526.0, 125.0, 214.0, 170.0 ]
                }
            },
            {
                "box": {
                    "id": "test-p3-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1952.0, 535.0, 45.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 752.0, 95.0, 47.0, 20.0 ],
                    "text": "P3 ON"
                }
            },
            {
                "box": {
                    "id": "test-p3-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 2002.0, 535.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 802.0, 95.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "test-p3-xy",
                    "jsarguments": [ 3 ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1952.0, 565.0, 214.0, 170.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 752.0, 125.0, 214.0, 170.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 332.89473366737366, 948.0263067483902, 154.0, 22.0 ],
                    "text": "mc.clip~ -0.1 0.1 @chans 8"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 333.5526283979416, 893.4210441112518, 120.0, 22.0 ],
                    "text": "mc.limi~ 1 @chans 8"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "linecount": 4,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1380.8035582602024, 135.0, 151.7857128381729, 64.0 ],
                    "text": "/source/*/direct/mute 0, /source/*/early/mute 1, /source/*/cluster/mute 1, /source/*/reverb/mute 1"
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 795.1219701766968, 361.4634232521057, 84.0, 22.0 ],
                    "text": "loadmess -82."
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 795.1219701766968, 426.8292784690857, 60.0, 22.0 ],
                    "text": "s upoffset"
                }
            },
            {
                "box": {
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1048.6630709767342, 89.54545587301254, 87.0, 22.0 ],
                    "text": "r selected_az3"
                }
            },
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1048.6630709767342, 135.0, 140.0, 22.0 ],
                    "text": "prepend /source/11/azim"
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 897.3261770009995, 89.54545587301254, 87.0, 22.0 ],
                    "text": "r selected_az2"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 897.3261770009995, 135.0, 141.0, 22.0 ],
                    "text": "prepend /source/10/azim"
                }
            },
            {
                "box": {
                    "id": "obj-1",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 34.0, 84.0, 1437.0, 844.0 ],
                        "visible": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 243.70369571447372, 763.9346648454666, 45.92592442035675, 34.0 ],
                                    "text": "ID\n"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 247.40739929676056, 537.6732199788094, 45.92592442035675, 34.0 ],
                                    "text": "ID\n"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 247.40739929676056, 324.0653699040413, 45.92592442035675, 34.0 ],
                                    "text": "ID\n"
                                }
                            },
                            {
                                "box": {
                                    "id": "js",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
                                    "patching_rect": [ 52.941178143024445, 115.68627816438675, 156.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "filename": "v13_arms_step1.js",
                                        "parameter_enable": 0
                                    },
                                    "text": "js v13_arms_step1.js"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 14.0,
                                    "id": "label0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 247.71242612600327, 158.82353442907333, 160.0, 25.0 ],
                                    "text": "人物 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "route0",
                                    "maxclass": "newobj",
                                    "numinlets": 11,
                                    "numoutlets": 11,
                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 247.71242612600327, 192.81046360731125, 929.0, 22.0 ],
                                    "text": "route id active Raz Rup Laz Lup RazValid RupValid LazValid LupValid"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 247.71242612600327, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 338.56210219860077, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 338.56210219860077, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s bodyactive1"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n0_2",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 430.06537306308746, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az0_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 280.0, 220.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                    "text": "r azoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 25.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 34.97757965326309, 75.0, 104.93273895978928, 22.0 ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 120.0, 220.0, 22.0 ],
                                                    "text": "expr fmod(720. - $f1\\, 360.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 165.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 1 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wrap", 0 ],
                                                    "source": [ "plus", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "wrap", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 430.06537306308746, 237.9085042476654, 78.0, 22.0 ],
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 430.06537306308746, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s Raz1"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n0_3",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 520.915049135685, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 520.915049135685, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s Rup1"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n0_4",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 611.7647252082825, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az0_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 280.0, 220.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                    "text": "r azoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 25.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 34.97757965326309, 75.0, 104.93273895978928, 22.0 ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 120.0, 220.0, 22.0 ],
                                                    "text": "expr fmod(720. - $f1\\, 360.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 165.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 1 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wrap", 0 ],
                                                    "source": [ "plus", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "wrap", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 611.7647252082825, 237.9085042476654, 78.0, 22.0 ],
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 611.7647252082825, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s Laz1"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n0_5",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 702.61440128088, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 702.61440128088, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s Lup1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_6",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 794.1176721453667, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 794.1176721453667, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s RazValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_7",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 884.9673482179642, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 884.9673482179642, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s RupValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_8",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 975.8170242905617, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 975.8170242905617, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s LazValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 1066.6667003631592, 284.96732926368713, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1066.6667003631592, 330.0653699040413, 86.0, 22.0 ],
                                    "text": "s LupValid1"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 14.0,
                                    "id": "label1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 247.71242612600327, 379.0849792957306, 160.0, 25.0 ],
                                    "text": "人物 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "route1",
                                    "maxclass": "newobj",
                                    "numinlets": 11,
                                    "numoutlets": 11,
                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 247.71242612600327, 413.0719084739685, 929.0, 22.0 ],
                                    "text": "route id active Raz Rup Laz Lup RazValid RupValid LazValid LupValid"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 247.71242612600327, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 338.56210219860077, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 338.56210219860077, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s bodyactive2"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n1_2",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 430.06537306308746, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az1_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 280.0, 220.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                    "text": "r azoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 25.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 34.97757965326309, 75.0, 104.93273895978928, 22.0 ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 120.0, 220.0, 22.0 ],
                                                    "text": "expr fmod(720. - $f1\\, 360.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 165.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 1 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wrap", 0 ],
                                                    "source": [ "plus", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "wrap", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 430.06537306308746, 458.16994911432266, 78.0, 22.0 ],
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 430.06537306308746, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s Raz2"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n1_3",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 520.915049135685, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 520.915049135685, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s Rup2"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n1_4",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 611.7647252082825, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az1_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 280.0, 220.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 135.91031861305237, 44.0, 58.0, 22.0 ],
                                                    "text": "r azoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 40.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 49.97757965326309, 90.0, 104.93273895978928, 22.0 ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 135.0, 220.0, 22.0 ],
                                                    "text": "expr fmod(720. - $f1\\, 360.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 50.0, 180.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 1 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wrap", 0 ],
                                                    "source": [ "plus", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "wrap", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 611.7647252082825, 458.16994911432266, 78.0, 22.0 ],
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 611.7647252082825, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s Laz2"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n1_5",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 702.61440128088, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 702.61440128088, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s Lup2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_6",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 794.1176721453667, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 794.1176721453667, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s RazValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_7",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 884.9673482179642, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 884.9673482179642, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s RupValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_8",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 975.8170242905617, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 975.8170242905617, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s LazValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 1066.6667003631592, 505.2287741303444, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1066.6667003631592, 549.6732199788094, 86.0, 22.0 ],
                                    "text": "s LupValid2"
                                }
                            },
                            {
                                "box": {
                                    "fontsize": 14.0,
                                    "id": "label2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 247.71242612600327, 598.6928293704987, 160.0, 25.0 ],
                                    "text": "人物 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "route2",
                                    "maxclass": "newobj",
                                    "numinlets": 11,
                                    "numoutlets": 11,
                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "" ],
                                    "patching_rect": [ 247.71242612600327, 632.6797585487366, 929.0, 22.0 ],
                                    "text": "route id active Raz Rup Laz Lup RazValid RupValid LazValid LupValid"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 247.71242612600327, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 338.56210219860077, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 338.56210219860077, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s bodyactive3"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n2_2",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 430.06537306308746, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az2_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 280.0, 220.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                    "text": "r azoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 25.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 34.97757965326309, 75.0, 104.93273895978928, 22.0 ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 120.0, 220.0, 22.0 ],
                                                    "text": "expr fmod(720. - $f1\\, 360.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 165.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 1 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wrap", 0 ],
                                                    "source": [ "plus", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "wrap", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 430.06537306308746, 677.7777991890907, 78.0, 22.0 ],
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 430.06537306308746, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s Raz3"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n2_3",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 520.915049135685, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 520.915049135685, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s Rup3"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n2_4",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 611.7647252082825, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az2_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 280.0, 220.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                    "text": "r azoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "in",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 25.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 34.97757965326309, 75.0, 104.93273895978928, 22.0 ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 120.0, 220.0, 22.0 ],
                                                    "text": "expr fmod(720. - $f1\\, 360.)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 165.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 0 ],
                                                    "source": [ "in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "plus", 1 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "wrap", 0 ],
                                                    "source": [ "plus", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "wrap", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 611.7647252082825, 677.7777991890907, 78.0, 22.0 ],
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 611.7647252082825, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s Laz3"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "n2_5",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 702.61440128088, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 702.61440128088, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s Lup3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_6",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 794.1176721453667, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 794.1176721453667, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s RazValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_7",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 884.9673482179642, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 884.9673482179642, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s RupValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_8",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 975.8170242905617, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 975.8170242905617, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s LazValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 1066.6667003631592, 724.8366242051125, 77.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1066.6667003631592, 769.9346648454666, 86.0, 22.0 ],
                                    "text": "s LupValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "osc-mode",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 53.0, 7.0, 145.0, 36.0 ],
                                    "text": "r performance_test_mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "osc-enable",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 205.0, 45.0, 35.0, 22.0 ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "osc-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 52.0, 80.0, 62.0, 22.0 ],
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 53.0, 45.0, 97.0, 22.0 ],
                                    "text": "udpreceive 9010"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "n0_2", 0 ],
                                    "source": [ "az0_2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_4", 0 ],
                                    "source": [ "az0_4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_2", 0 ],
                                    "source": [ "az1_2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_4", 0 ],
                                    "source": [ "az1_4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_2", 0 ],
                                    "source": [ "az2_2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_4", 0 ],
                                    "source": [ "az2_4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route0", 0 ],
                                    "midpoints": [ 62.441178143024445, 148.9346648454666, 64.66670036315918, 148.9346648454666, 64.66670036315918, 184.9346648454666, 257.21242612600327, 184.9346648454666 ],
                                    "source": [ "js", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route1", 0 ],
                                    "midpoints": [ 130.94117814302444, 408.0, 257.21242612600327, 408.0 ],
                                    "source": [ "js", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "route2", 0 ],
                                    "midpoints": [ 199.44117814302444, 627.0, 257.21242612600327, 627.0 ],
                                    "source": [ "js", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_1", 0 ],
                                    "source": [ "n0_1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_2", 0 ],
                                    "source": [ "n0_2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_3", 0 ],
                                    "source": [ "n0_3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_4", 0 ],
                                    "source": [ "n0_4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_5", 0 ],
                                    "source": [ "n0_5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_6", 0 ],
                                    "source": [ "n0_6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_7", 0 ],
                                    "source": [ "n0_7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_8", 0 ],
                                    "source": [ "n0_8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s0_9", 0 ],
                                    "source": [ "n0_9", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_1", 0 ],
                                    "source": [ "n1_1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_2", 0 ],
                                    "source": [ "n1_2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_3", 0 ],
                                    "source": [ "n1_3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_4", 0 ],
                                    "source": [ "n1_4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_5", 0 ],
                                    "source": [ "n1_5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_6", 0 ],
                                    "source": [ "n1_6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_7", 0 ],
                                    "source": [ "n1_7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_8", 0 ],
                                    "source": [ "n1_8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s1_9", 0 ],
                                    "source": [ "n1_9", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_1", 0 ],
                                    "source": [ "n2_1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_2", 0 ],
                                    "source": [ "n2_2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_3", 0 ],
                                    "source": [ "n2_3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_4", 0 ],
                                    "source": [ "n2_4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_5", 0 ],
                                    "source": [ "n2_5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_6", 0 ],
                                    "source": [ "n2_6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_7", 0 ],
                                    "source": [ "n2_7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_8", 0 ],
                                    "source": [ "n2_8", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "s2_9", 0 ],
                                    "source": [ "n2_9", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "osc-gate", 1 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "osc-gate", 0 ],
                                    "source": [ "osc-enable", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "js", 0 ],
                                    "source": [ "osc-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "osc-enable", 0 ],
                                    "source": [ "osc-mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "az0_2", 0 ],
                                    "source": [ "route0", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "az0_4", 0 ],
                                    "source": [ "route0", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_0", 0 ],
                                    "source": [ "route0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_1", 0 ],
                                    "source": [ "route0", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_3", 0 ],
                                    "source": [ "route0", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_5", 0 ],
                                    "source": [ "route0", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_6", 0 ],
                                    "source": [ "route0", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_7", 0 ],
                                    "source": [ "route0", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_8", 0 ],
                                    "source": [ "route0", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n0_9", 0 ],
                                    "source": [ "route0", 9 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "az1_2", 0 ],
                                    "source": [ "route1", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "az1_4", 0 ],
                                    "source": [ "route1", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_0", 0 ],
                                    "source": [ "route1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_1", 0 ],
                                    "source": [ "route1", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_3", 0 ],
                                    "source": [ "route1", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_5", 0 ],
                                    "source": [ "route1", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_6", 0 ],
                                    "source": [ "route1", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_7", 0 ],
                                    "source": [ "route1", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_8", 0 ],
                                    "source": [ "route1", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n1_9", 0 ],
                                    "source": [ "route1", 9 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "az2_2", 0 ],
                                    "source": [ "route2", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "az2_4", 0 ],
                                    "source": [ "route2", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_0", 0 ],
                                    "source": [ "route2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_1", 0 ],
                                    "source": [ "route2", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_3", 0 ],
                                    "source": [ "route2", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_5", 0 ],
                                    "source": [ "route2", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_6", 0 ],
                                    "source": [ "route2", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_7", 0 ],
                                    "source": [ "route2", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_8", 0 ],
                                    "source": [ "route2", 8 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "n2_9", 0 ],
                                    "source": [ "route2", 9 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 37.5, 40.41666570305824, 97.0, 22.0 ],
                    "text": "p oscfrompython"
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 2,
                    "outlettype": [ "", "" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 80.0, 100.0, 440.0, 260.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 374.0, 183.0, 50.0, 22.0 ],
                                    "text": "1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 287.0, 105.0, 100.0, 22.0 ],
                                    "text": "route /consent"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 287.0, 155.0, 73.5, 22.0 ],
                                    "text": "s consent"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-4",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 180.0, 160.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 180.0, 105.0, 101.0, 22.0 ],
                                    "text": "route /experience"
                                }
                            },
                            {
                                "box": {
                                    "comment": "",
                                    "id": "obj-6",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 40.0, 160.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 40.0, 105.0, 77.0, 22.0 ],
                                    "text": "route /record"
                                }
                            },
                            {
                                "box": {
                                    "id": "ctrl-mode",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 150.0, 35.0, 145.0, 36.0 ],
                                    "text": "r performance_test_mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "ctrl-enable",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 300.0, 35.0, 35.0, 22.0 ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ctrl-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 40.0, 70.0, 62.0, 22.0 ],
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 40.0, 35.0, 97.0, 22.0 ],
                                    "text": "udpreceive 9000"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "ctrl-gate", 0 ],
                                    "source": [ "ctrl-enable", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "order": 0,
                                    "source": [ "ctrl-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "order": 2,
                                    "source": [ "ctrl-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "midpoints": [ 49.5, 81.0, 189.5, 81.0 ],
                                    "order": 1,
                                    "source": [ "ctrl-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ctrl-enable", 0 ],
                                    "source": [ "ctrl-mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ctrl-gate", 1 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "order": 1,
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 1 ],
                                    "order": 0,
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 335.0, 45.0, 120.0, 22.0 ],
                    "text": "p oscfromtablet"
                }
            },
            {
                "box": {
                    "id": "obj-52",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 1208.0213550925255, 90.08021521568298, 58.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-49",
                    "linecount": 8,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1208.0213550925255, 135.0, 155.0, 119.0 ],
                    "text": "/source/2/azim 0, /source/3/azim 45, /source/4/azim 90, /source/5/azim 135, /source/6/azim 180, /source/7/azim 225, /source/8/azim 270, /source/9/azim 315"
                }
            },
            {
                "box": {
                    "id": "obj-58",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 750.0, 2.139037370681763, 175.0, 22.0 ],
                    "text": "loadmess /source/*/aperture 10"
                }
            },
            {
                "box": {
                    "id": "voice-record-state",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 335.0, 507.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "voice-record-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 365.0, 509.0, 69.0, 20.0 ],
                    "text": "RECORD"
                }
            },
            {
                "box": {
                    "id": "voice-experience",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 570.0, 507.0, 83.0, 22.0 ],
                    "text": "s experience"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 130.0, 134.0, 540.0, 390.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "Microphone signal",
                                    "id": "obj-1",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 35.0, 42.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "Record 0/1",
                                    "id": "obj-24",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 217.0, 42.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 35.0, 166.0, 325.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "verbose": 1
                                    },
                                    "text": "mubu.record~ 1 voiceDB audio @predef 1 @maxsize 10s"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 217.0, 100.0, 59.0, 22.0 ],
                                    "text": "record $1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-24", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-2", 0 ],
                                    "source": [ "obj-8", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 335.0, 563.0, 117.0, 22.0 ],
                    "text": "p muburecord"
                }
            },
            {
                "box": {
                    "id": "voice-speech-analysis",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 130.0, 134.0, 710.0, 830.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "Record 0/1",
                                    "id": "record-in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 35.0, 42.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "clean-record-stop",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 35.0, 90.0, 46.0, 22.0 ],
                                    "text": "sel 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 35.0, 125.0, 61.0, 22.0 ],
                                    "text": "delay 500"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-93",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 35.0, 160.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-91",
                                    "linecount": 5,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "int", "" ],
                                    "patching_rect": [ 35.0, 200.0, 330.0, 77.0 ],
                                    "saved_object_attributes": {
                                        "verbose": 1
                                    },
                                    "text": "mubu.process voiceDB audio descr:gate @name speech @process 0 @timetagged 1 @gate.colindex 4 @gate.numcols 1 @gate.threshold -40 @gate.offthresh -50 @gate.durthresh 50 @gate.mininter 100 @gate.duration 1 @gate.mean 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-117",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 35.0, 298.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-115",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 35.0, 340.0, 35.0, 22.0 ],
                                    "text": "get 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-119",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 252.0, 340.0, 47.0, 22.0 ],
                                    "text": "getsize"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-113",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
                                    "patching_rect": [ 35.0, 385.0, 158.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "savegui": 0,
                                        "verbose": 1
                                    },
                                    "text": "mubu.track voiceDB speech"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-94",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
                                    "patching_rect": [ 252.0, 385.0, 158.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "savegui": 0,
                                        "verbose": 1
                                    },
                                    "text": "mubu.track voiceDB speech"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-100",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 448.0, 425.0, 61.0, 22.0 ],
                                    "text": "route size"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-109",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 448.0, 465.0, 42.0, 22.0 ],
                                    "text": "get $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-110",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 35.0, 425.0, 61.0, 22.0 ],
                                    "text": "unpack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-120",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "float", "float" ],
                                    "patching_rect": [ 252.0, 425.0, 61.0, 22.0 ],
                                    "text": "unpack f f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-123",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 252.0, 485.0, 82.0, 22.0 ],
                                    "text": "expr $f1 + $f2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-145",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 35.0, 548.0, 62.0, 22.0 ],
                                    "text": "s startPos"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-149",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 252.0, 548.0, 59.0, 22.0 ],
                                    "text": "s endPos"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-62",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 150.0, 590.0, 34.0, 22.0 ],
                                    "text": "pack"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-67",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 150.0, 628.0, 74.0, 22.0 ],
                                    "text": "s speechdur"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-37", 0 ],
                                    "source": [ "clean-record-stop", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-109", 0 ],
                                    "source": [ "obj-100", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "source": [ "obj-109", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-145", 0 ],
                                    "order": 1,
                                    "source": [ "obj-110", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-62", 0 ],
                                    "order": 0,
                                    "source": [ "obj-110", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-110", 0 ],
                                    "source": [ "obj-113", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-113", 0 ],
                                    "source": [ "obj-115", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-115", 0 ],
                                    "order": 1,
                                    "source": [ "obj-117", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-119", 0 ],
                                    "order": 0,
                                    "source": [ "obj-117", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-94", 0 ],
                                    "source": [ "obj-119", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-123", 1 ],
                                    "source": [ "obj-120", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-123", 0 ],
                                    "source": [ "obj-120", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-149", 0 ],
                                    "order": 0,
                                    "source": [ "obj-123", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-62", 1 ],
                                    "order": 1,
                                    "source": [ "obj-123", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-93", 0 ],
                                    "source": [ "obj-37", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-67", 0 ],
                                    "source": [ "obj-62", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-117", 0 ],
                                    "source": [ "obj-91", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-91", 0 ],
                                    "source": [ "obj-93", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-100", 0 ],
                                    "source": [ "obj-94", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-120", 0 ],
                                    "source": [ "obj-94", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "clean-record-stop", 0 ],
                                    "source": [ "record-in", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 475.0, 563.0, 132.0, 22.0 ],
                    "text": "p speech_analysis"
                }
            },
            {
                "box": {
                    "id": "voice-archive-manager",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 134.0, 134.0, 682.0, 836.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 15.0,
                                    "id": "obj-1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 8.0, 900.0, 24.0 ],
                                    "text": "02  Archive manager"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Microphone signal",
                                    "id": "obj-2",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 24.0, 52.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "Record 0/1",
                                    "id": "obj-3",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 240.0, 52.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 62.0, 56.0, 135.0, 20.0 ],
                                    "text": "Mic"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 278.0, 56.0, 130.0, 20.0 ],
                                    "text": "Record"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 5,
                                    "outlettype": [ "", "", "", "", "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 787.0, 84.0, 682.0, 836.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 8.0, 750.0, 24.0 ],
                                                    "text": "Session control  |  file selection + consent"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "record 0/1",
                                                    "id": "obj-2",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 24.0, 54.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 180.0, 54.0, 122.0, 22.0 ],
                                                    "text": "r consent"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 336.0, 54.0, 120.0, 22.0 ],
                                                    "text": "r experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 492.0, 54.0, 125.0, 22.0 ],
                                                    "text": "r speechdur"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 648.0, 54.0, 150.0, 22.0 ],
                                                    "text": "r archiveClean_sync"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 24.0, 100.0, 135.0, 22.0 ],
                                                    "text": "prepend record"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 180.0, 100.0, 135.0, 22.0 ],
                                                    "text": "prepend consent"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 336.0, 100.0, 135.0, 22.0 ],
                                                    "text": "prepend experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 492.0, 100.0, 135.0, 22.0 ],
                                                    "text": "prepend speechdur"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 648.0, 100.0, 135.0, 22.0 ],
                                                    "text": "prepend sync"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 5,
                                                    "outlettype": [ "", "", "", "", "" ],
                                                    "patching_rect": [ 24.0, 165.0, 750.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "filename": "archive_session.js",
                                                        "parameter_enable": 0
                                                    },
                                                    "text": "js archive_session.js"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-13",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 217.0, 130.0, 20.0 ],
                                                    "text": "Capture"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Capture",
                                                    "id": "obj-14",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 242.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-15",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 207.0, 217.0, 130.0, 20.0 ],
                                                    "text": "Slot 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Slot 1",
                                                    "id": "obj-16",
                                                    "index": 2,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 207.0, 242.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-17",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 390.0, 217.0, 130.0, 20.0 ],
                                                    "text": "Slot 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Slot 2",
                                                    "id": "obj-18",
                                                    "index": 3,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 390.0, 242.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-19",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 573.0, 217.0, 130.0, 20.0 ],
                                                    "text": "Slot 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Slot 3",
                                                    "id": "obj-20",
                                                    "index": 4,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 573.0, 242.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-21",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 756.0, 217.0, 130.0, 20.0 ],
                                                    "text": "Slot 4"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Slot 4",
                                                    "id": "obj-22",
                                                    "index": 5,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 756.0, 242.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 501.5, 155.0, 33.5, 155.0 ],
                                                    "source": [ "obj-10", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 657.5, 148.0, 33.5, 148.0 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-14", 0 ],
                                                    "source": [ "obj-12", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-16", 0 ],
                                                    "source": [ "obj-12", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-18", 0 ],
                                                    "source": [ "obj-12", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-20", 0 ],
                                                    "source": [ "obj-12", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-22", 0 ],
                                                    "source": [ "obj-12", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-8", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-9", 0 ],
                                                    "source": [ "obj-4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-10", 0 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 33.5, 146.0, 33.5, 146.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 189.5, 149.0, 33.5, 149.0 ],
                                                    "source": [ "obj-8", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "midpoints": [ 345.5, 152.0, 33.5, 152.0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 240.0, 110.0, 730.0, 22.0 ],
                                    "text": "p archive_session"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 660.0, 360.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 8.0, 620.0, 24.0 ],
                                                    "text": "Capture  |  commands only when consent = 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Microphone signal",
                                                    "id": "obj-2",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 24.0, 48.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Session commands",
                                                    "id": "obj-3",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 204.0, 48.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 4,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "", "", "", "" ],
                                                    "patching_rect": [ 204.0, 100.0, 406.0, 22.0 ],
                                                    "text": "route record buffer snapshot"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 24.0, 190.0, 325.0, 22.0 ],
                                                    "text": "record~ archiveCleanCapture @loop 0 @append 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "bang" ],
                                                    "patching_rect": [ 390.0, 190.0, 245.0, 22.0 ],
                                                    "text": "buffer~ archiveCleanCapture 10000 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 24.0, 252.0, 84.0, 22.0 ],
                                                    "text": "snapshot~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 296.0, 150.0, 22.0 ],
                                                    "text": "s archiveClean_sync"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "midpoints": [ 213.5, 152.0, 33.5, 152.0 ],
                                                    "source": [ "obj-4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-6", 0 ],
                                                    "midpoints": [ 342.5, 145.0, 399.5, 145.0 ],
                                                    "source": [ "obj-4", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "midpoints": [ 471.5, 174.0, 365.0, 174.0, 365.0, 235.0, 33.5, 235.0 ],
                                                    "source": [ "obj-4", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-8", 0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 24.0, 205.0, 235.0, 22.0 ],
                                    "text": "p archive_capture"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 540.0, 300.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 8.0, 460.0, 24.0 ],
                                                    "text": "Slot 1  |  WAV load"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "readtrack / length",
                                                    "id": "obj-2",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 24.0, 48.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 24.0, 96.0, 250.0, 22.0 ],
                                                    "text": "route length"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 160.0, 165.0, 22.0 ],
                                                    "text": "s archiveClean_len1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 255.0, 216.0, 220.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "dirtypatcher": 1,
                                                        "embed": 0,
                                                        "externalfiles": 1,
                                                        "maintrack": -1,
                                                        "parameter_enable": 0,
                                                        "parameter_mappable": 0,
                                                        "resamplefiles": 0,
                                                        "ringmaster": -1,
                                                        "savegui": 0,
                                                        "snaprate": 1000.0,
                                                        "verbose": 1
                                                    },
                                                    "text": "mubu archiveClean1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 310.0, 48.0, 80.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 310.0, 96.0, 205.0, 22.0 ],
                                                    "text": "addtrack audio @samplerate audio"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-3", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "midpoints": [ 319.5, 192.0, 264.5, 192.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 418.0, 205.0, 130.0, 22.0 ],
                                    "text": "p load_slot1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 540.0, 300.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 8.0, 460.0, 25.0 ],
                                                    "text": "Slot 2  |  WAV load"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "readtrack / length",
                                                    "id": "obj-2",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 24.0, 48.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 24.0, 96.0, 250.0, 22.0 ],
                                                    "text": "route length"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 160.0, 165.0, 22.0 ],
                                                    "text": "s archiveClean_len2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 255.0, 216.0, 220.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "dirtypatcher": 1,
                                                        "embed": 0,
                                                        "externalfiles": 1,
                                                        "maintrack": -1,
                                                        "parameter_enable": 0,
                                                        "parameter_mappable": 0,
                                                        "resamplefiles": 0,
                                                        "ringmaster": -1,
                                                        "savegui": 0,
                                                        "snaprate": 1000.0,
                                                        "verbose": 1
                                                    },
                                                    "text": "mubu archiveClean2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 310.0, 48.0, 80.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 310.0, 96.0, 205.0, 22.0 ],
                                                    "text": "addtrack audio @samplerate audio"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-3", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "midpoints": [ 319.5, 192.0, 264.5, 192.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 596.0, 205.0, 130.0, 22.0 ],
                                    "text": "p load_slot2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 540.0, 300.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 8.0, 460.0, 25.0 ],
                                                    "text": "Slot 3  |  WAV load"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "readtrack / length",
                                                    "id": "obj-2",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 24.0, 48.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 24.0, 96.0, 250.0, 22.0 ],
                                                    "text": "route length"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 160.0, 165.0, 22.0 ],
                                                    "text": "s archiveClean_len3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 255.0, 216.0, 220.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "dirtypatcher": 1,
                                                        "embed": 0,
                                                        "externalfiles": 1,
                                                        "maintrack": -1,
                                                        "parameter_enable": 0,
                                                        "parameter_mappable": 0,
                                                        "resamplefiles": 0,
                                                        "ringmaster": -1,
                                                        "savegui": 0,
                                                        "snaprate": 1000.0,
                                                        "verbose": 1
                                                    },
                                                    "text": "mubu archiveClean3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 310.0, 48.0, 80.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 310.0, 96.0, 205.0, 22.0 ],
                                                    "text": "addtrack audio @samplerate audio"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-3", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "midpoints": [ 319.5, 192.0, 264.5, 192.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 774.0, 205.0, 130.0, 22.0 ],
                                    "text": "p load_slot3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 540.0, 300.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 8.0, 460.0, 25.0 ],
                                                    "text": "Slot 4  |  WAV load"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "readtrack / length",
                                                    "id": "obj-2",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 24.0, 48.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 24.0, 96.0, 250.0, 22.0 ],
                                                    "text": "route length"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 24.0, 160.0, 165.0, 22.0 ],
                                                    "text": "s archiveClean_len4"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 255.0, 216.0, 220.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "dirtypatcher": 1,
                                                        "embed": 0,
                                                        "externalfiles": 1,
                                                        "maintrack": -1,
                                                        "parameter_enable": 0,
                                                        "parameter_mappable": 0,
                                                        "resamplefiles": 0,
                                                        "ringmaster": -1,
                                                        "savegui": 0,
                                                        "snaprate": 1000.0,
                                                        "verbose": 1
                                                    },
                                                    "text": "mubu archiveClean4"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "bang" ],
                                                    "patching_rect": [ 310.0, 48.0, 80.0, 22.0 ],
                                                    "text": "loadbang"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 310.0, 96.0, 205.0, 22.0 ],
                                                    "text": "addtrack audio @samplerate audio"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-3", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "source": [ "obj-3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "source": [ "obj-3", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "midpoints": [ 319.5, 192.0, 264.5, 192.0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 952.0, 205.0, 130.0, 22.0 ],
                                    "text": "p load_slot4"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 240.0, 220.0, 20.0 ],
                                    "text": "Audio capture"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 415.0, 240.0, 570.0, 20.0 ],
                                    "text": "Selected recordings  /  shared by players 1–3"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-6", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-6", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 1 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-8", 0 ],
                                    "source": [ "obj-6", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-6", 2 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 630.0, 563.0, 139.0, 22.0 ],
                    "text": "p archive_manager"
                }
            },
            {
                "box": {
                    "id": "voice-preview",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 130.0, 134.0, 700.0, 780.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "hidden": 1,
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 181.0, 37.0, 70.0, 22.0 ],
                                    "text": "loadmess 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 181.0, 78.0, 22.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-46",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 100.0, 1000.0, 450.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-13",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 615.0, 190.0, 71.0, 20.0 ],
                                                    "text": "clear region"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-11",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 560.0, 190.0, 29.5, 22.0 ],
                                                    "text": "0 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 560.0, 145.0, 34.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "hidden": 1,
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 410.0, 205.0, 91.0, 22.0 ],
                                                    "text": "loadmess set 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "hidden": 1,
                                                    "id": "obj-1",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 410.0, 45.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.866667, 0.866667, 0.866667, 1.0 ],
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "format": 6,
                                                    "htricolor": [ 0.87, 0.82, 0.24, 1.0 ],
                                                    "id": "obj-7",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 560.0, 250.0, 60.0, 22.0 ],
                                                    "textcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                                                    "tricolor": [ 0.75, 0.75, 0.75, 1.0 ],
                                                    "triscale": 0.9
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgcolor2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_angle": 270.0,
                                                    "bgfillcolor_autogradient": 0.0,
                                                    "bgfillcolor_color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                    "bgfillcolor_color1": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgfillcolor_color2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_proportion": 0.39,
                                                    "bgfillcolor_type": "gradient",
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "gradient": 1,
                                                    "id": "obj-8",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 560.0, 295.0, 83.0, 22.0 ],
                                                    "text": "positionvar $1",
                                                    "textcolor": [ 0.92, 0.92, 0.92, 1.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgcolor2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_angle": 270.0,
                                                    "bgfillcolor_autogradient": 0.0,
                                                    "bgfillcolor_color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                    "bgfillcolor_color1": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgfillcolor_color2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_proportion": 0.39,
                                                    "bgfillcolor_type": "gradient",
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "gradient": 1,
                                                    "id": "obj-151",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 860.0, 295.0, 85.0, 22.0 ],
                                                    "text": "durationvar $1",
                                                    "textcolor": [ 0.92, 0.92, 0.92, 1.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.866667, 0.866667, 0.866667, 1.0 ],
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "format": 6,
                                                    "htricolor": [ 0.87, 0.82, 0.24, 1.0 ],
                                                    "id": "obj-157",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 860.0, 250.0, 60.0, 22.0 ],
                                                    "textcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                                                    "tricolor": [ 0.75, 0.75, 0.75, 1.0 ],
                                                    "triscale": 0.9
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.866667, 0.866667, 0.866667, 1.0 ],
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "format": 6,
                                                    "htricolor": [ 0.87, 0.82, 0.24, 1.0 ],
                                                    "id": "obj-170",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 710.0, 250.0, 60.0, 22.0 ],
                                                    "textcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                                                    "tricolor": [ 0.75, 0.75, 0.75, 1.0 ],
                                                    "triscale": 0.9
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgcolor2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_angle": 270.0,
                                                    "bgfillcolor_autogradient": 0.0,
                                                    "bgfillcolor_color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                    "bgfillcolor_color1": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgfillcolor_color2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_proportion": 0.39,
                                                    "bgfillcolor_type": "gradient",
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "gradient": 1,
                                                    "id": "obj-171",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 710.0, 295.0, 69.0, 22.0 ],
                                                    "text": "duration $1",
                                                    "textcolor": [ 0.92, 0.92, 0.92, 1.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 410.0, 250.0, 20.0, 20.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgcolor2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_angle": 270.0,
                                                    "bgfillcolor_autogradient": 0.0,
                                                    "bgfillcolor_color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                    "bgfillcolor_color1": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgfillcolor_color2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_proportion": 0.39,
                                                    "bgfillcolor_type": "gradient",
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "gradient": 1,
                                                    "id": "obj-6",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 410.0, 295.0, 72.0, 22.0 ],
                                                    "text": "centered $1",
                                                    "textcolor": [ 0.92, 0.92, 0.92, 1.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-18",
                                                    "maxclass": "toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 410.0, 100.0, 20.0, 20.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "bgcolor": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgcolor2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_angle": 270.0,
                                                    "bgfillcolor_autogradient": 0.0,
                                                    "bgfillcolor_color": [ 0.290196, 0.309804, 0.301961, 1.0 ],
                                                    "bgfillcolor_color1": [ 0.38, 0.38, 0.38, 1.0 ],
                                                    "bgfillcolor_color2": [ 0.3, 0.3, 0.3, 1.0 ],
                                                    "bgfillcolor_proportion": 0.39,
                                                    "bgfillcolor_type": "gradient",
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "gradient": 1,
                                                    "id": "obj-23",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 410.0, 145.0, 100.0, 22.0 ],
                                                    "text": "outputposition $1",
                                                    "textcolor": [ 0.92, 0.92, 0.92, 1.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "fontname": "Arial",
                                                    "fontsize": 12.0,
                                                    "hidden": 1,
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 410.0, 365.0, 125.0, 22.0 ],
                                                    "text": "s mubu-granular-help"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 40.0, 15.0, 340.0, 22.0 ],
                                                    "text": "粒の実際の再生範囲を表示"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-43",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "float", "float" ],
                                                    "patching_rect": [ 40.0, 100.0, 105.0, 22.0 ],
                                                    "text": "unpack 1. 2."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-42",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 40.0, 195.0, 105.0, 22.0 ],
                                                    "text": "pack 1. 2."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-41",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 180.0, 245.0, 167.0, 22.0 ],
                                                    "text": "loadmess region color orange"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-40",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 125.0, 145.0, 42.0, 22.0 ],
                                                    "text": "+ 100."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-37",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 40.0, 245.0, 75.0, 22.0 ],
                                                    "text": "region $1 $2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-35",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 180.0, 100.0, 145.0, 22.0 ],
                                                    "text": "-52.903481 100."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-44",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 40.0, 45.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "",
                                                    "id": "obj-45",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 40.0, 310.0, 30.0, 30.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-18", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-37", 0 ],
                                                    "midpoints": [ 569.5, 235.0, 49.5, 235.0 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "hidden": 1,
                                                    "midpoints": [ 869.5, 341.0, 419.5, 341.0 ],
                                                    "source": [ "obj-151", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-151", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-157", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-171", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-170", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "hidden": 1,
                                                    "midpoints": [ 719.5, 349.0, 419.5, 349.0 ],
                                                    "source": [ "obj-171", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-23", 0 ],
                                                    "hidden": 1,
                                                    "order": 1,
                                                    "source": [ "obj-18", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-9", 0 ],
                                                    "midpoints": [ 419.5, 132.5, 569.5, 132.5 ],
                                                    "order": 0,
                                                    "source": [ "obj-18", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-5", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "hidden": 1,
                                                    "midpoints": [ 419.5, 177.0, 400.0, 177.0, 400.0, 355.0, 419.5, 355.0 ],
                                                    "source": [ "obj-23", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-45", 0 ],
                                                    "source": [ "obj-37", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-42", 1 ],
                                                    "midpoints": [ 134.5, 181.0, 135.5, 181.0 ],
                                                    "source": [ "obj-40", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-45", 0 ],
                                                    "midpoints": [ 189.5, 288.5, 49.5, 288.5 ],
                                                    "source": [ "obj-41", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-37", 0 ],
                                                    "source": [ "obj-42", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-40", 1 ],
                                                    "midpoints": [ 135.5, 133.5, 157.5, 133.5 ],
                                                    "source": [ "obj-43", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-40", 0 ],
                                                    "midpoints": [ 49.5, 133.5, 134.5, 133.5 ],
                                                    "order": 0,
                                                    "source": [ "obj-43", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-42", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-43", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-35", 1 ],
                                                    "midpoints": [ 49.5, 87.5, 315.5, 87.5 ],
                                                    "order": 0,
                                                    "source": [ "obj-44", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-43", 0 ],
                                                    "order": 1,
                                                    "source": [ "obj-44", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-6", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-8", 0 ],
                                                    "hidden": 1,
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "hidden": 1,
                                                    "midpoints": [ 569.5, 327.0, 419.5, 327.0 ],
                                                    "source": [ "obj-8", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 35.0, 121.0, 108.0, 22.0 ],
                                    "text": "p highlight position"
                                }
                            },
                            {
                                "box": {
                                    "alignviewbounds": 0,
                                    "autobounds": 0,
                                    "autorefreshrate": 0,
                                    "autoupdate": 120.0,
                                    "bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "bgcolordefault": 1,
                                    "bufferchooser_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "bufferchooser_bgcolordefault": 1,
                                    "bufferchooser_fgcolor": [ 0.85, 0.85, 0.85, 1.0 ],
                                    "bufferchooser_fgcolordefault": 0,
                                    "bufferchooser_position": 1,
                                    "bufferchooser_shape": "buttons",
                                    "bufferchooser_size": 15,
                                    "bufferchooser_visible": 1,
                                    "continousediting": 0,
                                    "cursor_circleedgecolor": [ 1.0, 0.0, 0.0, 1.0 ],
                                    "cursor_circlefillcolor": [ 1.0, 0.0, 0.0, 1.0 ],
                                    "cursor_circlefilled": 1,
                                    "cursor_circleheight": 3.0,
                                    "cursor_circlewidth": 3.0,
                                    "cursor_color": [ 1.0, 0.0, 0.0, 1.0 ],
                                    "cursor_crossheight": -1.0,
                                    "cursor_crosswidth": -1.0,
                                    "cursor_followmouse": 0,
                                    "cursor_label": "",
                                    "cursor_labelcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                                    "cursor_labelfontsize": 12,
                                    "cursor_labelposition": 0,
                                    "cursor_labelxoffset": 0,
                                    "cursor_labelyoffset": 0,
                                    "cursor_nearest": 0,
                                    "cursor_nearestcolor": [ 1.0, 0.0, 0.0, 1.0 ],
                                    "cursor_noringoffset": 0,
                                    "cursor_numextracursors": 0,
                                    "cursor_outputdata": 0,
                                    "cursor_position": [ 0.0, 0.066666666666667 ],
                                    "cursor_shape": "bar",
                                    "cursor_size": 3.0,
                                    "cursor_sizeunit": 0,
                                    "cursor_symbol": "circle",
                                    "cursor_symboledgecolor": [ 1.0, 0.0, 0.0, 1.0 ],
                                    "cursor_symbolfillcolor": [ 1.0, 0.0, 0.0, 1.0 ],
                                    "cursor_symbolfilled": 1,
                                    "cursor_symbolheight": 3.0,
                                    "cursor_symbolwidth": 3.0,
                                    "cursor_visible": 1,
                                    "dirtypatcher": 1,
                                    "domain_bounds": [ -215.87676546828345, 3699.077603118519 ],
                                    "domainruler_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "domainruler_bgcolordefault": 1,
                                    "domainruler_fgcolor": [ 0.85, 0.85, 0.85, 1.0 ],
                                    "domainruler_fgcolordefault": 1,
                                    "domainruler_grid": 0,
                                    "domainruler_position": 0,
                                    "domainruler_size": 15,
                                    "domainruler_unit": 3,
                                    "domainruler_visible": 1,
                                    "domainscrollbar_color": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "domainscrollbar_colordefault": 1,
                                    "domainscrollbar_size": 10,
                                    "domainscrollbar_visible": 1,
                                    "embed": 0,
                                    "enablemousewheel": 1,
                                    "externalfiles": 1,
                                    "filename": "",
                                    "foremost": 1,
                                    "freeze": 0,
                                    "id": "obj-77",
                                    "layout": 0,
                                    "maintrack": -1,
                                    "maxclass": "imubu",
                                    "mousewheelscroll": 1,
                                    "mousewheelshiftstep": 40,
                                    "mousewheelstep": 4,
                                    "name": "voiceDB",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "opacity": 0.0,
                                    "opacityprogressive": 0,
                                    "orientation": 0,
                                    "outlettype": [ "" ],
                                    "outputkeys": 0,
                                    "outputmouse": 0,
                                    "outputrangeselection": 0,
                                    "outputselection": 0,
                                    "outputtimeselection": 0,
                                    "outputvalues": 0,
                                    "outputviewname": 0,
                                    "parameter_enable": 0,
                                    "patching_rect": [ 35.0, 165.0, 475.0, 245.0 ],
                                    "rangeruler_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "rangeruler_bgcolordefault": 1,
                                    "rangeruler_fgcolor": [ 0.85, 0.85, 0.85, 1.0 ],
                                    "rangeruler_fgcolordefault": 1,
                                    "rangeruler_grid": 0,
                                    "rangeruler_size": 30,
                                    "rangeruler_visible": 1,
                                    "refreshrate": 120.0,
                                    "region_color": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "region_visible": 1,
                                    "resamplefiles": 0,
                                    "ringmaster": -1,
                                    "snaprate": 1000.0,
                                    "splitbars_color": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "splitbars_size": 2,
                                    "splitbars_visible": 1,
                                    "tabs_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "tabs_fgcolor": [ 0.85, 0.85, 0.85, 1.0 ],
                                    "tabs_position": 0,
                                    "tabs_size": 20,
                                    "tabs_visible": 1,
                                    "tabsbgcolordefault": 1,
                                    "tabsfgcolordefault": 1,
                                    "tool": "cursor",
                                    "toolbar_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                                    "toolbar_position": 1,
                                    "toolbar_size": 30,
                                    "toolbar_transposition": 0,
                                    "toolbar_visible": 1,
                                    "toolbarbgcolordefault": 1,
                                    "useplaceholders": 1,
                                    "verbose": 1,
                                    "vieworder": [ "default" ],
                                    "windresize": 0
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "hidden": 1,
                                    "id": "obj-81",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 35.0, 430.0, 75.0, 22.0 ],
                                    "text": "route cursor"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "hidden": 1,
                                    "id": "obj-13",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 35.0, 465.0, 75.0, 22.0 ],
                                    "text": "route visible"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "format": 6,
                                    "id": "obj-82",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 35.0, 501.0, 58.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "hidden": 1,
                                    "id": "obj-26",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 35.0, 538.0, 99.0, 22.0 ],
                                    "text": "prepend position"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 35.0, 575.0, 68.0, 22.0 ],
                                    "text": "s granpos1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-82", 0 ],
                                    "source": [ "obj-13", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "source": [ "obj-26", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-46", 1 ],
                                    "source": [ "obj-33", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-77", 0 ],
                                    "source": [ "obj-46", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-81", 0 ],
                                    "source": [ "obj-77", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-13", 0 ],
                                    "source": [ "obj-81", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "source": [ "obj-82", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 792.0, 563.0, 118.0, 22.0 ],
                    "text": "p voice_preview"
                }
            },
            {
                "box": {
                    "id": "voice-playback",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 6,
                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal", "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 130.0, 134.0, 1570.0, 770.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "player-label-0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 35.0, 150.0, 240.0, 20.0 ],
                                    "text": "PLAYER 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-47",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 34.0, 77.0, 1437.0, 844.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "a1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 60.0, 85.0, 22.0 ],
                                                    "text": "r Rup1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 150.0, 60.0, 85.0, 22.0 ],
                                                    "text": "r Lup1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 250.0, 60.0, 85.0, 22.0 ],
                                                    "text": "r RupValid1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 350.0, 60.0, 85.0, 22.0 ],
                                                    "text": "r LupValid1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 450.0, 60.0, 85.0, 22.0 ],
                                                    "text": "r bodyactive1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 550.0, 60.0, 85.0, 22.0 ],
                                                    "text": "r upoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pak",
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 120.0, 520.0, 22.0 ],
                                                    "text": "pak -90. -90. 0 0 0 -70."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "state",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 175.0, 790.0, 36.0 ],
                                                    "text": "expr $i5 * (3 * ($i3 && $i4 && $f1 >= 0. && $f2 >= 0.) + (($i3 && $i4 && $f1 >= 0. && $f2 >= 0.) == 0) * (($i3 && $f1 >= $f6 && ($i4 == 0 || $f2 < $f6 || $f1 >= $f2)) + 2 * ($i4 && $f2 >= $f6 && ($i3 == 0 || $f1 < $f6 || $f2 > $f1))))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 50.0, 225.0, 48.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "sel",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 50.0, 275.0, 80.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "raz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 130.0, 330.0, 55.0, 22.0 ],
                                                    "text": "r Raz1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "laz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 195.0, 330.0, 55.0, 22.0 ],
                                                    "text": "r Laz1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "rup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 340.0, 330.0, 55.0, 22.0 ],
                                                    "text": "r Rup1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 405.0, 330.0, 55.0, 22.0 ],
                                                    "text": "r Lup1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "swaz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 65.0, 380.0, 150.0, 22.0 ],
                                                    "text": "switch 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "swup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 275.0, 380.0, 150.0, 22.0 ],
                                                    "text": "switch 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "azsend",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 65.0, 430.0, 95.0, 22.0 ],
                                                    "text": "s selected_az1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "upsend",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 275.0, 430.0, 95.0, 22.0 ],
                                                    "text": "s selected_up1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 490.0, 275.0, 40.0, 22.0 ],
                                                    "text": "> 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pc",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 490.0, 380.0, 48.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ps",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 490.0, 430.0, 75.0, 22.0 ],
                                                    "text": "s playing1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "b",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 600.0, 380.0, 40.0, 22.0 ],
                                                    "text": "== 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "bs",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 600.0, 430.0, 90.0, 22.0 ],
                                                    "text": "s bothhands1"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 0 ],
                                                    "source": [ "a1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 1 ],
                                                    "source": [ "a2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 2 ],
                                                    "source": [ "a3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 3 ],
                                                    "source": [ "a4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 4 ],
                                                    "source": [ "a5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 5 ],
                                                    "source": [ "a6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "bs", 0 ],
                                                    "source": [ "b", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "b", 0 ],
                                                    "midpoints": [ 59.5, 261.0, 609.5, 261.0 ],
                                                    "order": 0,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p", 0 ],
                                                    "order": 1,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "sel", 0 ],
                                                    "order": 2,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 2 ],
                                                    "source": [ "laz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 2 ],
                                                    "source": [ "lup", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pc", 0 ],
                                                    "source": [ "p", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "state", 0 ],
                                                    "source": [ "pak", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ps", 0 ],
                                                    "source": [ "pc", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 1 ],
                                                    "source": [ "raz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 1 ],
                                                    "source": [ "rup", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 0 ],
                                                    "midpoints": [ 120.5, 315.0, 74.5, 315.0 ],
                                                    "order": 1,
                                                    "source": [ "sel", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 0 ],
                                                    "midpoints": [ 120.5, 315.0, 284.5, 315.0 ],
                                                    "order": 0,
                                                    "source": [ "sel", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "change", 0 ],
                                                    "source": [ "state", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "azsend", 0 ],
                                                    "source": [ "swaz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "upsend", 0 ],
                                                    "source": [ "swup", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 35.0, 181.0, 99.0, 22.0 ],
                                    "text": "p player1_assign"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-97",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 35.0, 235.0, 355.0, 22.0 ],
                                    "text": "player_granular selected_az1 selected_up1 playing1 bothhands1 granpos1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-142",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 65.0, 276.0, 135.0, 22.0 ],
                                    "text": "r~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-136",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 35.0, 321.0, 108.52018302679062, 22.0 ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-146",
                                    "lastchannelcount": 9,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 35.0, 373.0, 112.0, 104.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 201.0, 321.0, 205.0, 22.0 ],
                                    "text": "player_archive playing1 bothhands1 selected_up1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "lastchannelcount": 1,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 201.0, 373.0, 112.0, 104.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~[6]",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~[4]"
                                }
                            },
                            {
                                "box": {
                                    "id": "player-label-1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 429.0, 150.0, 240.0, 20.0 ],
                                    "text": "PLAYER 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-104",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 107.0, 1000.0, 780.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "a1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 20.0, 30.0, 85.0, 22.0 ],
                                                    "text": "r Rup2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 120.0, 30.0, 85.0, 22.0 ],
                                                    "text": "r Lup2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 220.0, 30.0, 85.0, 22.0 ],
                                                    "text": "r RupValid2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 320.0, 30.0, 85.0, 22.0 ],
                                                    "text": "r LupValid2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 420.0, 30.0, 85.0, 22.0 ],
                                                    "text": "r bodyactive2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 520.0, 30.0, 85.0, 22.0 ],
                                                    "text": "r upoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pak",
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 20.0, 90.0, 520.0, 22.0 ],
                                                    "text": "pak -90. -90. 0 0 0 -70."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "state",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 20.0, 145.0, 790.0, 36.0 ],
                                                    "text": "expr $i5 * (3 * ($i3 && $i4 && $f1 >= 0. && $f2 >= 0.) + (($i3 && $i4 && $f1 >= 0. && $f2 >= 0.) == 0) * (($i3 && $f1 >= $f6 && ($i4 == 0 || $f2 < $f6 || $f1 >= $f2)) + 2 * ($i4 && $f2 >= $f6 && ($i3 == 0 || $f1 < $f6 || $f2 > $f1))))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 20.0, 195.0, 48.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "sel",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 20.0, 245.0, 80.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "raz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 100.0, 300.0, 55.0, 22.0 ],
                                                    "text": "r Raz2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "laz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 165.0, 300.0, 55.0, 22.0 ],
                                                    "text": "r Laz2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "rup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 310.0, 300.0, 55.0, 22.0 ],
                                                    "text": "r Rup2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 375.0, 300.0, 55.0, 22.0 ],
                                                    "text": "r Lup2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "swaz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 350.0, 150.0, 22.0 ],
                                                    "text": "switch 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "swup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 245.0, 350.0, 150.0, 22.0 ],
                                                    "text": "switch 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "azsend",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 400.0, 95.0, 22.0 ],
                                                    "text": "s selected_az2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "upsend",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 245.0, 400.0, 95.0, 22.0 ],
                                                    "text": "s selected_up2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 460.0, 245.0, 40.0, 22.0 ],
                                                    "text": "> 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pc",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 460.0, 350.0, 48.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ps",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 460.0, 400.0, 75.0, 22.0 ],
                                                    "text": "s playing2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "b",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 570.0, 350.0, 40.0, 22.0 ],
                                                    "text": "== 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "bs",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 570.0, 400.0, 90.0, 22.0 ],
                                                    "text": "s bothhands2"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 0 ],
                                                    "source": [ "a1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 1 ],
                                                    "source": [ "a2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 2 ],
                                                    "source": [ "a3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 3 ],
                                                    "source": [ "a4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 4 ],
                                                    "source": [ "a5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 5 ],
                                                    "source": [ "a6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "bs", 0 ],
                                                    "source": [ "b", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "b", 0 ],
                                                    "order": 0,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p", 0 ],
                                                    "order": 1,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "sel", 0 ],
                                                    "order": 2,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 2 ],
                                                    "source": [ "laz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 2 ],
                                                    "source": [ "lup", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pc", 0 ],
                                                    "source": [ "p", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "state", 0 ],
                                                    "source": [ "pak", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ps", 0 ],
                                                    "source": [ "pc", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 1 ],
                                                    "source": [ "raz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 1 ],
                                                    "source": [ "rup", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 0 ],
                                                    "order": 1,
                                                    "source": [ "sel", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 0 ],
                                                    "order": 0,
                                                    "source": [ "sel", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "change", 0 ],
                                                    "source": [ "state", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "azsend", 0 ],
                                                    "source": [ "swaz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "upsend", 0 ],
                                                    "source": [ "swup", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 429.0, 181.0, 99.0, 22.0 ],
                                    "text": "p player2_assign"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-102",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 429.0, 235.0, 355.0, 22.0 ],
                                    "text": "player_granular selected_az2 selected_up2 playing2 bothhands2 granpos 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-143",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 459.0, 276.0, 135.0, 22.0 ],
                                    "text": "r~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-137",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 429.0, 321.0, 108.52018302679062, 22.0 ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-105",
                                    "lastchannelcount": 9,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 429.0, 373.0, 112.0, 104.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~[2]",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~[1]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 595.0, 321.0, 205.0, 22.0 ],
                                    "text": "player_archive playing2 bothhands2 selected_up2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "lastchannelcount": 1,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 595.0, 373.0, 112.0, 104.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~[7]",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~[5]"
                                }
                            },
                            {
                                "box": {
                                    "id": "player-label-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 823.0, 150.0, 240.0, 20.0 ],
                                    "text": "PLAYER 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-107",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 59.0, 107.0, 1000.0, 780.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "a1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 45.0, 85.0, 22.0 ],
                                                    "text": "r Rup3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 135.0, 45.0, 85.0, 22.0 ],
                                                    "text": "r Lup3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 235.0, 45.0, 85.0, 22.0 ],
                                                    "text": "r RupValid3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 335.0, 45.0, 85.0, 22.0 ],
                                                    "text": "r LupValid3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 435.0, 45.0, 85.0, 22.0 ],
                                                    "text": "r bodyactive3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "a6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 535.0, 45.0, 85.0, 22.0 ],
                                                    "text": "r upoffset"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pak",
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 105.0, 520.0, 22.0 ],
                                                    "text": "pak -90. -90. 0 0 0 -70."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "state",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 160.0, 790.0, 36.0 ],
                                                    "text": "expr $i5 * (3 * ($i3 && $i4 && $f1 >= 0. && $f2 >= 0.) + (($i3 && $i4 && $f1 >= 0. && $f2 >= 0.) == 0) * (($i3 && $f1 >= $f6 && ($i4 == 0 || $f2 < $f6 || $f1 >= $f2)) + 2 * ($i4 && $f2 >= $f6 && ($i3 == 0 || $f1 < $f6 || $f2 > $f1))))"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 35.0, 210.0, 48.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "sel",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "bang", "" ],
                                                    "patching_rect": [ 35.0, 260.0, 80.0, 22.0 ],
                                                    "text": "sel 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "raz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 115.0, 315.0, 55.0, 22.0 ],
                                                    "text": "r Raz3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "laz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 180.0, 315.0, 55.0, 22.0 ],
                                                    "text": "r Laz3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "rup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 325.0, 315.0, 55.0, 22.0 ],
                                                    "text": "r Rup3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "lup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 390.0, 315.0, 55.0, 22.0 ],
                                                    "text": "r Lup3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "swaz",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 50.0, 365.0, 150.0, 22.0 ],
                                                    "text": "switch 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "swup",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 260.0, 365.0, 150.0, 22.0 ],
                                                    "text": "switch 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "azsend",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 50.0, 415.0, 95.0, 22.0 ],
                                                    "text": "s selected_az3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "upsend",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 260.0, 415.0, 95.0, 22.0 ],
                                                    "text": "s selected_up3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 475.0, 260.0, 40.0, 22.0 ],
                                                    "text": "> 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pc",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 475.0, 365.0, 48.0, 22.0 ],
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ps",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 475.0, 415.0, 75.0, 22.0 ],
                                                    "text": "s playing3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "b",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 585.0, 365.0, 40.0, 22.0 ],
                                                    "text": "== 3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "bs",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 585.0, 415.0, 90.0, 22.0 ],
                                                    "text": "s bothhands3"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 0 ],
                                                    "source": [ "a1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 1 ],
                                                    "source": [ "a2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 2 ],
                                                    "source": [ "a3", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 3 ],
                                                    "source": [ "a4", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 4 ],
                                                    "source": [ "a5", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pak", 5 ],
                                                    "source": [ "a6", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "bs", 0 ],
                                                    "source": [ "b", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "b", 0 ],
                                                    "order": 0,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p", 0 ],
                                                    "order": 1,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "sel", 0 ],
                                                    "order": 2,
                                                    "source": [ "change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 2 ],
                                                    "source": [ "laz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 2 ],
                                                    "source": [ "lup", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pc", 0 ],
                                                    "source": [ "p", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "state", 0 ],
                                                    "source": [ "pak", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ps", 0 ],
                                                    "source": [ "pc", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 1 ],
                                                    "source": [ "raz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 1 ],
                                                    "source": [ "rup", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swaz", 0 ],
                                                    "order": 1,
                                                    "source": [ "sel", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "swup", 0 ],
                                                    "order": 0,
                                                    "source": [ "sel", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "change", 0 ],
                                                    "source": [ "state", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "azsend", 0 ],
                                                    "source": [ "swaz", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "upsend", 0 ],
                                                    "source": [ "swup", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 823.0, 181.0, 99.0, 22.0 ],
                                    "text": "p player3_assign"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-106",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 823.0, 235.0, 355.0, 22.0 ],
                                    "text": "player_granular selected_az3 selected_up3 playing3 bothhands3 granpos 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-144",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 853.0, 276.0, 135.0, 22.0 ],
                                    "text": "r~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-139",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 823.0, 321.0, 108.52018302679062, 22.0 ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-108",
                                    "lastchannelcount": 9,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 823.0, 373.0, 112.0, 104.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~[3]",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~[2]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 989.0, 321.0, 205.0, 22.0 ],
                                    "text": "player_archive playing3 bothhands3 selected_up3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "lastchannelcount": 1,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 989.0, 373.0, 112.0, 104.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~[8]",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~[6]"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 35.0, 55.0, 83.0, 22.0 ],
                                    "text": "loadmess 100"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-80",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 35.0, 86.0, 71.0, 22.0 ],
                                    "text": "duration $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 35.0, 117.0, 73.0, 22.0 ],
                                    "text": "s granu_dur"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 155.0, 55.0, 70.0, 22.0 ],
                                    "text": "loadmess 5"
                                }
                            },
                            {
                                "box": {
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "id": "obj-7",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 155.0, 86.0, 61.0, 22.0 ],
                                    "text": "period $1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-99",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 155.0, 117.0, 89.0, 22.0 ],
                                    "text": "s granu_period"
                                }
                            },
                            {
                                "box": {
                                    "id": "test-control",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 0,
                                    "patcher": {
                                        "fileversion": 1,
                                        "appversion": {
                                            "major": 9,
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 80.0, 80.0, 620.0, 270.0 ],
                                        "openinpresentation": 1,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "title",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 20.0, 240.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 25.0, 20.0, 240.0, 22.0 ],
                                                    "text": "TEST CONTROL  |  OSC disconnected"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "experience",
                                                    "maxclass": "toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 285.0, 20.0, 24.0, 24.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 285.0, 20.0, 24.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "experience-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 315.0, 21.0, 80.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 315.0, 21.0, 80.0, 22.0 ],
                                                    "text": "experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "experience-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 285.0, 55.0, 80.0, 22.0 ],
                                                    "text": "s experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "headers",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 65.0, 430.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 25.0, 65.0, 430.0, 22.0 ],
                                                    "text": "PLAYER                 ON          AZIMUTH          ELEVATION"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 105.0, 60.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 25.0, 105.0, 60.0, 22.0 ],
                                                    "text": "1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-on",
                                                    "maxclass": "toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 150.0, 105.0, 24.0, 24.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 150.0, 105.0, 24.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "format": 6,
                                                    "id": "p1-az",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 245.0, 105.0, 70.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 245.0, 105.0, 70.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "format": 6,
                                                    "id": "p1-up",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 365.0, 105.0, 70.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 365.0, 105.0, 70.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-on-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 150.0, 140.0, 70.0, 22.0 ],
                                                    "text": "s playing1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-az-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 245.0, 140.0, 95.0, 22.0 ],
                                                    "text": "s selected_az1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-up-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 365.0, 140.0, 95.0, 22.0 ],
                                                    "text": "s selected_up1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p2-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 145.0, 60.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 25.0, 145.0, 60.0, 22.0 ],
                                                    "text": "2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p2-on",
                                                    "maxclass": "toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 150.0, 175.0, 24.0, 24.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 150.0, 145.0, 24.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "format": 6,
                                                    "id": "p2-az",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 245.0, 175.0, 70.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 245.0, 145.0, 70.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "format": 6,
                                                    "id": "p2-up",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 365.0, 175.0, 70.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 365.0, 145.0, 70.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p2-on-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 150.0, 210.0, 70.0, 22.0 ],
                                                    "text": "s playing2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p2-az-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 245.0, 210.0, 95.0, 22.0 ],
                                                    "text": "s selected_az2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p2-up-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 365.0, 210.0, 95.0, 22.0 ],
                                                    "text": "s selected_up2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p3-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 185.0, 60.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 25.0, 185.0, 60.0, 22.0 ],
                                                    "text": "3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p3-on",
                                                    "maxclass": "toggle",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 485.0, 105.0, 24.0, 24.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 150.0, 185.0, 24.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "format": 6,
                                                    "id": "p3-az",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 485.0, 140.0, 70.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 245.0, 185.0, 70.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "format": 6,
                                                    "id": "p3-up",
                                                    "maxclass": "flonum",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 485.0, 175.0, 70.0, 22.0 ],
                                                    "presentation": 1,
                                                    "presentation_rect": [ 365.0, 185.0, 70.0, 22.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p3-on-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 485.0, 210.0, 70.0, 22.0 ],
                                                    "text": "s playing3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p3-az-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 485.0, 235.0, 95.0, 22.0 ],
                                                    "text": "s selected_az3"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p3-up-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 485.0, 260.0, 95.0, 22.0 ],
                                                    "text": "s selected_up3"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "experience-send", 0 ],
                                                    "source": [ "experience", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-az-send", 0 ],
                                                    "source": [ "p1-az", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-on-send", 0 ],
                                                    "source": [ "p1-on", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-up-send", 0 ],
                                                    "source": [ "p1-up", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p2-az-send", 0 ],
                                                    "source": [ "p2-az", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p2-on-send", 0 ],
                                                    "source": [ "p2-on", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p2-up-send", 0 ],
                                                    "source": [ "p2-up", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p3-az-send", 0 ],
                                                    "source": [ "p3-az", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p3-on-send", 0 ],
                                                    "source": [ "p3-on", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p3-up-send", 0 ],
                                                    "source": [ "p3-up", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 354.0, 55.0, 110.0, 22.0 ],
                                    "text": "p test_control"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-126",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1236.0, 150.0, 150.0, 22.0 ],
                                    "text": "音量適正化"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-112",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1236.0, 181.0, 61.0, 22.0 ],
                                    "text": "r playing1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-114",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1316.0, 181.0, 61.0, 22.0 ],
                                    "text": "r playing2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-116",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1396.0, 181.0, 61.0, 22.0 ],
                                    "text": "r playing3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-122",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1236.0, 220.0, 201.88849425315857, 22.0 ],
                                    "text": "pak 0 0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-128",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1236.0, 261.0, 111.0, 22.0 ],
                                    "text": "expr $i1 + $i2 + $i3"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-129",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1236.0, 302.0, 133.0, 22.0 ],
                                    "text": "expr 1./sqrt(max(1\\,$i1))"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-130",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1236.0, 343.0, 71.0, 22.0 ],
                                    "text": "pack 0. 300"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-133",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 1236.0, 384.0, 34.0, 22.0 ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-135",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1236.0, 425.0, 86.0, 22.0 ],
                                    "text": "s~ gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 GRANULAR (9ch)",
                                    "id": "lane-out-0",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 35.0, 532.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 ARCHIVE (1ch)",
                                    "id": "lane-out-1",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 201.0, 532.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 GRANULAR (9ch)",
                                    "id": "lane-out-2",
                                    "index": 3,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 429.0, 532.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 ARCHIVE (1ch)",
                                    "id": "lane-out-3",
                                    "index": 4,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 595.0, 532.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 GRANULAR (9ch)",
                                    "id": "lane-out-4",
                                    "index": 5,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 823.0, 532.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 ARCHIVE (1ch)",
                                    "id": "lane-out-5",
                                    "index": 6,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 989.0, 532.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-137", 0 ],
                                    "source": [ "obj-102", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "lane-out-2", 0 ],
                                    "source": [ "obj-105", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-139", 0 ],
                                    "source": [ "obj-106", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "lane-out-4", 0 ],
                                    "source": [ "obj-108", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-122", 0 ],
                                    "source": [ "obj-112", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-122", 1 ],
                                    "source": [ "obj-114", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-122", 2 ],
                                    "source": [ "obj-116", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-128", 0 ],
                                    "source": [ "obj-122", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-129", 0 ],
                                    "source": [ "obj-128", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-130", 0 ],
                                    "source": [ "obj-129", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-133", 0 ],
                                    "source": [ "obj-130", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-135", 0 ],
                                    "source": [ "obj-133", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-146", 0 ],
                                    "source": [ "obj-136", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-105", 0 ],
                                    "source": [ "obj-137", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-108", 0 ],
                                    "source": [ "obj-139", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-136", 1 ],
                                    "source": [ "obj-142", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-137", 1 ],
                                    "source": [ "obj-143", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-139", 1 ],
                                    "source": [ "obj-144", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "lane-out-0", 0 ],
                                    "source": [ "obj-146", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "lane-out-1", 0 ],
                                    "source": [ "obj-15", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "obj-19", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "source": [ "obj-20", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "lane-out-3", 0 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-80", 0 ],
                                    "source": [ "obj-22", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "lane-out-5", 0 ],
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-99", 0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-12", 0 ],
                                    "source": [ "obj-80", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-136", 0 ],
                                    "source": [ "obj-97", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 335.0, 613.0, 460.0, 22.0 ],
                    "text": "p playback"
                }
            },
            {
                "box": {
                    "id": "voice-archive-settings",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 152.0, 146.0, 1430.0, 500.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 15.0,
                                    "id": "obj-1",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 8.0, 780.0, 24.0 ],
                                    "text": "ARCHIVE RANDOM  |  Shared settings for all three players"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 38.0, 750.0, 20.0 ],
                                    "text": "Enable only after checking levels with the loudspeakers muted."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 24.0, 72.0, 80.0, 22.0 ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "button",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 126.0, 72.0, 22.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 156.0, 72.0, 290.0, 20.0 ],
                                    "text": "Reset defaults (mutes archive)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24.0, 108.0, 182.0, 22.0 ],
                                    "text": "1 1000 3000 150 10 100 50 0.05"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 8,
                                    "outlettype": [ "int", "int", "int", "int", "int", "int", "int", "float" ],
                                    "patching_rect": [ 24.0, 148.0, 1244.0, 22.0 ],
                                    "text": "unpack i i i i i i i f"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 198.0, 165.0, 20.0 ],
                                    "text": "ENABLE"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 24.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 0 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_enable"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 199.0, 198.0, 165.0, 20.0 ],
                                    "text": "Min hold (ms)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 199.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 199.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 500 60000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-15",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 199.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_min"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 374.0, 198.0, 165.0, 20.0 ],
                                    "text": "Max hold (ms)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-17",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 374.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 374.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 500 60000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-19",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 374.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_max"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-20",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 549.0, 198.0, 165.0, 20.0 ],
                                    "text": "Fade (ms)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 549.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 549.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 20 450"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-23",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 549.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_fade"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-24",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 724.0, 198.0, 165.0, 20.0 ],
                                    "text": "Dead (deg)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-25",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 724.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-26",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 724.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 0 30"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-27",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 724.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_dead"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-28",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 899.0, 198.0, 165.0, 20.0 ],
                                    "text": "Grain (ms)"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-29",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 899.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-30",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 899.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 20 500"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-31",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 899.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_dur"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-32",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1074.0, 198.0, 165.0, 20.0 ],
                                    "text": "Grain step"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-33",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 1074.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-34",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1074.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 10 1000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1074.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_period"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-36",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1249.0, 198.0, 165.0, 20.0 ],
                                    "text": "Max gain"
                                }
                            },
                            {
                                "box": {
                                    "format": 6,
                                    "id": "obj-37",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "bang" ],
                                    "parameter_enable": 0,
                                    "patching_rect": [ 1249.0, 230.0, 100.0, 22.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-38",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1249.0, 275.0, 142.0, 22.0 ],
                                    "text": "clip 0. 0.25"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-39",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 1249.0, 322.0, 160.0, 22.0 ],
                                    "text": "s archiveRandom_gain"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-40",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 375.0, 600.0, 20.0 ],
                                    "text": "0 = mute / 1 = enable. Startup default: 0."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 402.0, 850.0, 20.0 ],
                                    "text": "Hold min/max are sorted automatically. Fade <= 450 ms, hold >= 500 ms."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 429.0, 1100.0, 20.0 ],
                                    "text": "Actual grain step >= half the grain duration. Fixed output ceiling: +/-0.05 per player."
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-10", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "source": [ "obj-13", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-15", 0 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-18", 0 ],
                                    "source": [ "obj-17", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-19", 0 ],
                                    "source": [ "obj-18", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-22", 0 ],
                                    "source": [ "obj-21", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-23", 0 ],
                                    "source": [ "obj-22", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "source": [ "obj-25", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-27", 0 ],
                                    "source": [ "obj-26", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-30", 0 ],
                                    "source": [ "obj-29", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-31", 0 ],
                                    "source": [ "obj-30", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-34", 0 ],
                                    "source": [ "obj-33", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-35", 0 ],
                                    "source": [ "obj-34", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-38", 0 ],
                                    "source": [ "obj-37", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-39", 0 ],
                                    "source": [ "obj-38", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-6", 0 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-7", 0 ],
                                    "source": [ "obj-6", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-13", 0 ],
                                    "midpoints": [ 208.5, 178.0, 196.0, 178.0, 196.0, 222.0, 208.5, 222.0 ],
                                    "source": [ "obj-7", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-17", 0 ],
                                    "midpoints": [ 383.5, 178.0, 371.0, 178.0, 371.0, 222.0, 383.5, 222.0 ],
                                    "source": [ "obj-7", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "midpoints": [ 558.5, 178.0, 546.0, 178.0, 546.0, 222.0, 558.5, 222.0 ],
                                    "source": [ "obj-7", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-25", 0 ],
                                    "midpoints": [ 733.5, 178.0, 721.0, 178.0, 721.0, 222.0, 733.5, 222.0 ],
                                    "source": [ "obj-7", 4 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-29", 0 ],
                                    "midpoints": [ 908.5, 178.0, 896.0, 178.0, 896.0, 222.0, 908.5, 222.0 ],
                                    "source": [ "obj-7", 5 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-33", 0 ],
                                    "midpoints": [ 1083.5, 178.0, 1071.0, 178.0, 1071.0, 222.0, 1083.5, 222.0 ],
                                    "source": [ "obj-7", 6 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-37", 0 ],
                                    "midpoints": [ 1258.5, 178.0, 1246.0, 178.0, 1246.0, 222.0, 1258.5, 222.0 ],
                                    "source": [ "obj-7", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "midpoints": [ 33.5, 178.0, 20.0, 178.0, 20.0, 222.0, 33.5, 222.0 ],
                                    "source": [ "obj-7", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 856.0, 613.0, 162.0, 22.0 ],
                    "text": "p archive_random_settings"
                }
            },
            {
                "box": {
                    "id": "voice-spatial-mix",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [ 130.0, 134.0, 1100.0, 730.0 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-150",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                                    "patching_rect": [ 35.0, 102.0, 102.0, 22.0 ],
                                    "text": "mc.separate~ 1 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-151",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                                    "patching_rect": [ 275.0, 102.0, 102.0, 22.0 ],
                                    "text": "mc.separate~ 1 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-152",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                                    "patching_rect": [ 515.0, 102.0, 102.0, 22.0 ],
                                    "text": "mc.separate~ 1 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 35.0, 160.0, 146.0, 22.0 ],
                                    "text": "mc.+~ @chans 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 275.0, 160.0, 146.0, 22.0 ],
                                    "text": "mc.+~ @chans 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-14",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 515.0, 160.0, 146.0, 22.0 ],
                                    "text": "mc.+~ @chans 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-153",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 765.0, 156.0, 128.0, 22.0 ],
                                    "text": "mc.+~ @chans 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-154",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 765.0, 205.0, 128.0, 22.0 ],
                                    "text": "mc.+~ @chans 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-155",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 35.0, 271.0, 430.0, 22.0 ],
                                    "text": "mc.combine~ 4 @chans 11"
                                }
                            },
                            {
                                "box": {
                                    "channels": 11,
                                    "id": "obj-157",
                                    "lastchannelcount": 11,
                                    "maxclass": "mc.live.gain~",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                    "parameter_enable": 1,
                                    "patching_rect": [ 35.0, 318.0, 209.0, 134.0 ],
                                    "saved_attribute_attributes": {
                                        "valueof": {
                                            "parameter_longname": "mc.live.gain~[4]",
                                            "parameter_mmax": 6.0,
                                            "parameter_mmin": -70.0,
                                            "parameter_modmode": 3,
                                            "parameter_shortname": "mc.live.gain~[4]",
                                            "parameter_type": 0,
                                            "parameter_unitstyle": 4
                                        }
                                    },
                                    "varname": "mc.live.gain~[3]"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 GRANULAR (9ch)",
                                    "id": "lane-in-0",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 35.0, 38.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 ARCHIVE (1ch)",
                                    "id": "lane-in-1",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 155.0, 38.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 GRANULAR (9ch)",
                                    "id": "lane-in-2",
                                    "index": 3,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 275.0, 38.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 ARCHIVE (1ch)",
                                    "id": "lane-in-3",
                                    "index": 4,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 395.0, 38.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 GRANULAR (9ch)",
                                    "id": "lane-in-4",
                                    "index": 5,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 515.0, 38.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 ARCHIVE (1ch)",
                                    "id": "lane-in-5",
                                    "index": 6,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 635.0, 38.0, 30.0, 30.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "Spat5: P1, 8 fixed directions, P2, P3",
                                    "id": "obj-10",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 35.0, 480.0, 30.0, 30.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-150", 0 ],
                                    "source": [ "lane-in-0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 1 ],
                                    "source": [ "lane-in-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-151", 0 ],
                                    "source": [ "lane-in-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 1 ],
                                    "source": [ "lane-in-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-152", 0 ],
                                    "source": [ "lane-in-4", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 1 ],
                                    "source": [ "lane-in-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-155", 3 ],
                                    "source": [ "obj-14", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-153", 0 ],
                                    "source": [ "obj-150", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "obj-150", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-153", 1 ],
                                    "source": [ "obj-151", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-9", 0 ],
                                    "source": [ "obj-151", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-14", 0 ],
                                    "source": [ "obj-152", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-154", 1 ],
                                    "source": [ "obj-152", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-154", 0 ],
                                    "source": [ "obj-153", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-155", 1 ],
                                    "source": [ "obj-154", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-157", 0 ],
                                    "source": [ "obj-155", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-10", 0 ],
                                    "source": [ "obj-157", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-155", 0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-155", 2 ],
                                    "source": [ "obj-9", 0 ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [ 335.0, 657.0, 460.0, 22.0 ],
                    "text": "p spatial_mix"
                }
            },
            {
                "box": {
                    "id": "obj-13",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 750.0, 90.0, 87.0, 22.0 ],
                    "text": "r selected_az1"
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "lastchannelcount": 8,
                    "maxclass": "mc.live.gain~",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 335.0, 732.9412070512772, 106.0, 132.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 230.0, 106.0, 132.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "mc.live.gain~[1]",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "mc.live.gain~[1]",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "mc.live.gain~[1]"
                }
            },
            {
                "box": {
                    "id": "obj-63",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 750.0, 135.0, 134.0, 22.0 ],
                    "text": "prepend /source/1/azim"
                }
            },
            {
                "box": {
                    "id": "obj-30",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 145.0, 550.0, 24.0, 24.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-27",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 145.0, 610.0, 60.0, 22.0 ],
                    "text": "record~ a"
                }
            },
            {
                "box": {
                    "attr": "edit_mode",
                    "id": "obj-25",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 120.0, 135.0, 228.14814066886902, 22.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 13.0,
                    "id": "obj-24",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 40.0, 330.0, 92.0, 23.0 ],
                    "text": "biquad~"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "id": "obj-23",
                    "maxclass": "filtergraph~",
                    "nfilters": 1,
                    "numinlets": 8,
                    "numoutlets": 7,
                    "outlettype": [ "list", "float", "float", "float", "float", "list", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 120.0, 173.0, 256.0, 128.0 ],
                    "setfilter": [ 0, 2, 1, 0, 0, 147.1717987060547, 1.0388779640197754, 0.9178906083106995, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "spectroscope~",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 233.0508530139923, 335.5932283401489, 332.0, 106.0 ]
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 40.0, 550.0, 34.0, 22.0 ],
                    "text": "*~ 2."
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 335.0, 1610.0, 134.0, 22.0 ],
                    "text": "mc.dac~ 1 2 3 4 5 6 7 8"
                }
            },
            {
                "box": {
                    "id": "obj-8",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 40.0, 380.0, 48.0, 136.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 155.0, 230.0, 48.0, 136.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_longname": "live.gain~",
                            "parameter_mmax": 6.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "live.gain~",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "live.gain~"
                }
            },
            {
                "box": {
                    "id": "obj-5",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "", "", "", "" ],
                    "patching_rect": [ 750.0, 285.0, 503.0, 22.0 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    },
                    "text": "spat5.oper @internals 11 @initwith \"/source/number 11, /room/number 1, /speaker/number 8\""
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "multichannelsignal", "" ],
                    "patching_rect": [ 335.0, 697.286832511425, 241.0, 22.0 ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    },
                    "text": "spat5.spat~ @inputs 11 @outputs 8 @mc 1"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "ezadc~",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "signal" ],
                    "patching_rect": [ 40.0, 135.0, 45.0, 45.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "clean-label-1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 38.91666778922081, 15.0, 94.16666442155838, 24.0 ],
                    "text": "身体トラッキング"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "clean-label-2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 335.0, 15.0, 220.0, 24.0 ],
                    "text": "タブレット OSC"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "clean-label-3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 40.0, 105.0, 220.0, 24.0 ],
                    "text": "マイク入力・フィルター"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "clean-label-4",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750.0, 55.0, 220.0, 24.0 ],
                    "text": "空間音響  /  8ch"
                }
            },
            {
                "box": {
                    "id": "test-arm-help",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1810.0, 430.0, 580.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 300.0, 40.0, 640.0, 20.0 ],
                    "text": "Turn P1-P3 ON, click a pad. L: WASD / drag. R: arrows / Shift-drag."
                }
            },
            {
                "box": {
                    "id": "test-arm-focus",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 2185.0, 565.0, 130.0, 22.0 ],
                    "text": "prepend focus"
                }
            },
            {
                "box": {
                    "id": "test-arm-mode",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 2185.0, 595.0, 130.0, 22.0 ],
                    "text": "prepend testmode"
                }
            },
            {
                "box": {
                    "id": "test-arm-key",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 4,
                    "outlettype": [ "int", "int", "int", "int" ],
                    "patching_rect": [ 2185.0, 625.0, 130.0, 22.0 ],
                    "text": "key"
                }
            },
            {
                "box": {
                    "id": "test-arm-keydown",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 2325.0, 625.0, 130.0, 22.0 ],
                    "text": "prepend keydown"
                }
            },
            {
                "box": {
                    "id": "test-arm-keyup",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 4,
                    "outlettype": [ "int", "int", "int", "int" ],
                    "patching_rect": [ 2185.0, 655.0, 130.0, 22.0 ],
                    "text": "keyup"
                }
            },
            {
                "box": {
                    "id": "test-arm-keyrelease",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 2325.0, 655.0, 130.0, 22.0 ],
                    "text": "prepend keyrelease"
                }
            },
            {
                "box": {
                    "id": "test-arm-active",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 2185.0, 685.0, 130.0, 22.0 ],
                    "text": "active"
                }
            },
            {
                "box": {
                    "id": "test-arm-window",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 2325.0, 685.0, 130.0, 22.0 ],
                    "text": "prepend windowactive"
                }
            },
            {
                "box": {
                    "id": "output-mode-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 680.0, 950.0, 90.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 188.0, 64.0, 20.0 ],
                    "text": "OUTPUT"
                }
            },
            {
                "box": {
                    "id": "output-mode",
                    "items": [ "8CH", ",", "STEREO" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 780.0, 950.0, 116.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 92.0, 187.0, 125.0, 22.0 ]
                }
            },
            {
                "box": {
                    "id": "output-load",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 920.0, 930.0, 65.0, 22.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "output-default",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 920.0, 965.0, 32.0, 22.0 ],
                    "text": "0"
                }
            },
            {
                "box": {
                    "id": "output-fade-time",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 780.0, 988.0, 83.0, 22.0 ],
                    "text": "pack 0. 35"
                }
            },
            {
                "box": {
                    "id": "output-fade",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [ "signal", "bang" ],
                    "patching_rect": [ 780.0, 1024.0, 65.0, 22.0 ],
                    "text": "line~ 0."
                }
            },
            {
                "box": {
                    "id": "output-inverse",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 441.0, 1175.0, 65.0, 22.0 ],
                    "text": "!-~ 1."
                }
            },
            {
                "box": {
                    "id": "output-downmix-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 565.0, 1091.0, 435.0, 20.0 ],
                    "text": "Stereo pan by channel: front 1, right 3, rear 5, left 7."
                }
            },
            {
                "box": {
                    "id": "output-eight-gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 335.0, 1270.0, 125.0, 22.0 ],
                    "text": "mc.*~ @chans 8"
                }
            },
            {
                "box": {
                    "id": "output-sum",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 335.29411125183105, 1330.0, 248.52940702438354, 22.0 ],
                    "text": "mc.+~ @chans 8"
                }
            },
            {
                "box": {
                    "id": "output-eight-ramp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 441.0, 1215.4411532878876, 78.0, 22.0 ],
                    "text": "mc.dup~ 8"
                }
            },
            {
                "box": {
                    "id": "output-final-lr",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                    "patching_rect": [ 335.0, 1370.0, 245.0, 22.0 ],
                    "text": "mc.separate~ 2 6"
                }
            },
            {
                "box": {
                    "id": "output-lr-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 114.0, 1415.0, 180.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 394.0, 198.0, 20.0 ],
                    "text": "OUTPUT GAIN  |  CH 1 / 2"
                }
            },
            {
                "box": {
                    "channels": 2,
                    "id": "output-lr-gain",
                    "lastchannelcount": 2,
                    "maxclass": "mc.live.gain~",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 335.0, 1415.0, 104.0, 131.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 25.0, 422.0, 104.0, 131.0 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.0 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "Output 1-2",
                            "parameter_mmax": 0.0,
                            "parameter_mmin": -70.0,
                            "parameter_modmode": 3,
                            "parameter_shortname": "L/R",
                            "parameter_type": 0,
                            "parameter_unitstyle": 4
                        }
                    },
                    "varname": "output_lr_gain"
                }
            },
            {
                "box": {
                    "id": "output-rejoin",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 335.0, 1568.0, 245.0, 22.0 ],
                    "text": "mc.combine~ 2 @chans 8"
                }
            },
            {
                "box": {
                    "id": "output-downmix",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 565.0, 1060.0, 695.0, 22.0 ],
                    "text": "mc.mixdown~ 2 @pancontrolmode 1 @linearpanmode 1 @linearpanscalefactor 0.75 @pans 0.5 0.8 1. 0.8 0.5 0.2 0. 0.2"
                }
            },
            {
                "box": {
                    "id": "output-stereo-limit",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 565.0, 1130.0, 182.0, 22.0 ],
                    "text": "mc.clip~ -0.1 0.1 @chans 2"
                }
            },
            {
                "box": {
                    "id": "output-stereo-resize",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 565.0, 1175.0, 168.0, 22.0 ],
                    "text": "mc.resize~ 8 @replicate 0"
                }
            },
            {
                "box": {
                    "id": "output-stereo-ramp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 780.0, 1175.0, 82.0, 22.0 ],
                    "text": "mc.dup~ 8"
                }
            },
            {
                "box": {
                    "id": "output-stereo-gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 565.0, 1270.0, 125.0, 22.0 ],
                    "text": "mc.*~ @chans 8"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "archive-dur-unpack", 0 ],
                    "source": [ "archive-dur-default", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-settings-js", 1 ],
                    "source": [ "archive-dur-max", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-settings-js", 0 ],
                    "source": [ "archive-dur-min", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-dur-max", 0 ],
                    "source": [ "archive-dur-unpack", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-dur-min", 0 ],
                    "source": [ "archive-dur-unpack", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-elev-unpack", 0 ],
                    "source": [ "archive-elev-default", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-elev-settings-js", 1 ],
                    "source": [ "archive-elev-full", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-elev-settings-js", 0 ],
                    "source": [ "archive-elev-start", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-elev-full", 0 ],
                    "source": [ "archive-elev-unpack", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "archive-elev-start", 0 ],
                    "source": [ "archive-elev-unpack", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-downmix", 0 ],
                    "order": 0,
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-eight-gain", 0 ],
                    "order": 1,
                    "source": [ "obj-10", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-12", 0 ],
                    "source": [ "obj-11", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "midpoints": [ 1058.1630709767342, 270.0, 759.5, 270.0 ],
                    "source": [ "obj-12", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-63", 0 ],
                    "source": [ "obj-13", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-experience", 0 ],
                    "source": [ "obj-17", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-record-state", 0 ],
                    "source": [ "obj-17", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-16", 0 ],
                    "source": [ "obj-18", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-7", 0 ],
                    "source": [ "obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "source": [ "obj-2", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "midpoints": [ 49.5, 591.0, 154.5, 591.0 ],
                    "order": 2,
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 0 ],
                    "order": 1,
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-archive-manager", 0 ],
                    "order": 0,
                    "source": [ "obj-21", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-24", 0 ],
                    "midpoints": [ 129.5, 315.5, 49.5, 315.5 ],
                    "source": [ "obj-23", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-22", 0 ],
                    "midpoints": [ 49.5, 363.0, 215.0, 363.0, 215.0, 320.0, 242.5508530139923, 320.0 ],
                    "order": 0,
                    "source": [ "obj-24", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-8", 0 ],
                    "order": 1,
                    "source": [ "obj-24", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-23", 0 ],
                    "source": [ "obj-25", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "midpoints": [ 1390.3035582602024, 270.0, 759.5, 270.0 ],
                    "source": [ "obj-26", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-19", 0 ],
                    "source": [ "obj-3", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-27", 0 ],
                    "source": [ "obj-30", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-6", 0 ],
                    "source": [ "obj-4", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "midpoints": [ 1217.5213550925255, 269.5, 759.5, 269.5 ],
                    "source": [ "obj-49", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "midpoints": [ 759.5, 671.0698464512825, 344.5, 671.0698464512825 ],
                    "source": [ "obj-5", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-26", 0 ],
                    "order": 0,
                    "source": [ "obj-52", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-49", 0 ],
                    "order": 1,
                    "source": [ "obj-52", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "midpoints": [ 759.5, 221.0, 759.5, 221.0 ],
                    "source": [ "obj-58", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "midpoints": [ 906.8261770009995, 270.0, 759.5, 270.0 ],
                    "source": [ "obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-5", 0 ],
                    "source": [ "obj-63", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-10", 0 ],
                    "source": [ "obj-7", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-21", 0 ],
                    "source": [ "obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-mode", 0 ],
                    "source": [ "output-default", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-stereo-limit", 0 ],
                    "source": [ "output-downmix", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-sum", 0 ],
                    "source": [ "output-eight-gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-eight-gain", 1 ],
                    "source": [ "output-eight-ramp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-inverse", 0 ],
                    "order": 1,
                    "source": [ "output-fade", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-stereo-ramp", 0 ],
                    "order": 0,
                    "source": [ "output-fade", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-fade", 0 ],
                    "source": [ "output-fade-time", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-lr-gain", 0 ],
                    "source": [ "output-final-lr", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-rejoin", 1 ],
                    "source": [ "output-final-lr", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-eight-ramp", 0 ],
                    "source": [ "output-inverse", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-default", 0 ],
                    "source": [ "output-load", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-rejoin", 0 ],
                    "source": [ "output-lr-gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-fade-time", 0 ],
                    "source": [ "output-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-9", 0 ],
                    "source": [ "output-rejoin", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-sum", 1 ],
                    "source": [ "output-stereo-gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-stereo-resize", 0 ],
                    "source": [ "output-stereo-limit", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-stereo-gain", 1 ],
                    "source": [ "output-stereo-ramp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-stereo-gain", 0 ],
                    "source": [ "output-stereo-resize", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "output-final-lr", 0 ],
                    "source": [ "output-sum", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-archive-mul", 1 ],
                    "source": [ "perf-archive-line", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-archive-send", 0 ],
                    "source": [ "perf-archive-mul", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-js", 0 ],
                    "source": [ "perf-archive-mute", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-archive-line", 0 ],
                    "source": [ "perf-archive-pack", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-js", 1 ],
                    "source": [ "perf-archive-solo", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-archive-mul", 0 ],
                    "order": 1,
                    "source": [ "perf-gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-granular-mul", 0 ],
                    "order": 0,
                    "source": [ "perf-gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-granular-mul", 1 ],
                    "source": [ "perf-granular-line", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-granular-send", 0 ],
                    "source": [ "perf-granular-mul", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-js", 2 ],
                    "source": [ "perf-granular-mute", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-granular-line", 0 ],
                    "source": [ "perf-granular-pack", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-js", 3 ],
                    "source": [ "perf-granular-solo", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-archive-pack", 0 ],
                    "source": [ "perf-js", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-granular-pack", 0 ],
                    "source": [ "perf-js", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "perf-mode-send", 0 ],
                    "order": 1,
                    "source": [ "perf-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-mode", 0 ],
                    "order": 0,
                    "source": [ "perf-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-record-state", 0 ],
                    "source": [ "perf-record", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-window", 0 ],
                    "source": [ "test-arm-active", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p1-xy", 0 ],
                    "order": 2,
                    "source": [ "test-arm-focus", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p2-xy", 0 ],
                    "order": 1,
                    "source": [ "test-arm-focus", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p3-xy", 0 ],
                    "order": 0,
                    "source": [ "test-arm-focus", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-keydown", 0 ],
                    "source": [ "test-arm-key", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p1-xy", 0 ],
                    "order": 2,
                    "source": [ "test-arm-keydown", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p2-xy", 0 ],
                    "order": 1,
                    "source": [ "test-arm-keydown", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p3-xy", 0 ],
                    "order": 0,
                    "source": [ "test-arm-keydown", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p1-xy", 0 ],
                    "order": 2,
                    "source": [ "test-arm-keyrelease", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p2-xy", 0 ],
                    "order": 1,
                    "source": [ "test-arm-keyrelease", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p3-xy", 0 ],
                    "order": 0,
                    "source": [ "test-arm-keyrelease", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-keyrelease", 0 ],
                    "source": [ "test-arm-keyup", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p1-xy", 0 ],
                    "order": 2,
                    "source": [ "test-arm-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p2-xy", 0 ],
                    "order": 1,
                    "source": [ "test-arm-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p3-xy", 0 ],
                    "order": 0,
                    "source": [ "test-arm-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p1-xy", 0 ],
                    "order": 2,
                    "source": [ "test-arm-window", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p2-xy", 0 ],
                    "order": 1,
                    "source": [ "test-arm-window", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p3-xy", 0 ],
                    "order": 0,
                    "source": [ "test-arm-window", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-exp-send", 0 ],
                    "source": [ "test-exp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p1-xy", 0 ],
                    "source": [ "test-p1-on", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-focus", 0 ],
                    "source": [ "test-p1-xy", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p2-xy", 0 ],
                    "source": [ "test-p2-on", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-focus", 0 ],
                    "source": [ "test-p2-xy", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-p3-xy", 0 ],
                    "source": [ "test-p3-on", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "test-arm-focus", 0 ],
                    "source": [ "test-p3-xy", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-spatial-mix", 5 ],
                    "source": [ "voice-playback", 5 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-spatial-mix", 4 ],
                    "source": [ "voice-playback", 4 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-spatial-mix", 3 ],
                    "source": [ "voice-playback", 3 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-spatial-mix", 2 ],
                    "source": [ "voice-playback", 2 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-spatial-mix", 1 ],
                    "source": [ "voice-playback", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-spatial-mix", 0 ],
                    "source": [ "voice-playback", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-41", 1 ],
                    "order": 2,
                    "source": [ "voice-record-state", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-archive-manager", 1 ],
                    "order": 0,
                    "source": [ "voice-record-state", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "voice-speech-analysis", 0 ],
                    "order": 1,
                    "source": [ "voice-record-state", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "obj-3", 0 ],
                    "source": [ "voice-spatial-mix", 0 ]
                }
            }
        ],
        "parameters": {
            "obj-19": [ "mc.live.gain~[1]", "mc.live.gain~[1]", 0 ],
            "obj-8": [ "live.gain~", "live.gain~", 0 ],
            "output-lr-gain": [ "Output 1-2", "L/R", 0 ],
            "voice-playback::obj-105": [ "mc.live.gain~[2]", "mc.live.gain~", 0 ],
            "voice-playback::obj-108": [ "mc.live.gain~[3]", "mc.live.gain~", 0 ],
            "voice-playback::obj-146": [ "mc.live.gain~", "mc.live.gain~", 0 ],
            "voice-playback::obj-15": [ "mc.live.gain~[6]", "mc.live.gain~", 0 ],
            "voice-playback::obj-21": [ "mc.live.gain~[7]", "mc.live.gain~", 0 ],
            "voice-playback::obj-25": [ "mc.live.gain~[8]", "mc.live.gain~", 0 ],
            "voice-spatial-mix::obj-157": [ "mc.live.gain~[4]", "mc.live.gain~[4]", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0
    }
}