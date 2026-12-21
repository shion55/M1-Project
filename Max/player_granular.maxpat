{
    "patcher": {
        "fileversion": 1,
        "appversion": {
            "major": 9,
            "minor": 0,
            "revision": 8,
            "architecture": "x64",
            "modernui": 1
        },
        "classnamespace": "box",
        "rect": [
            34.0,
            77.0,
            1852.0,
            921.0
        ],
        "gridsize": [
            15.0,
            15.0
        ],
        "style": "M1_Base",
        "boxes": [
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        37.0,
                        26.0,
                        298.0,
                        27.0
                    ],
                    "text": "GRANULAR  |  ONE HAND / CURRENT VOICE"
                }
            },
            {
                "box": {
                    "comment": "Hand azimuth",
                    "id": "azimuth",
                    "index": 1,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        36.0,
                        102.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "Hand playing",
                    "id": "playing",
                    "index": 2,
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        354.0,
                        102.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "id": "start",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        161.8675231039524,
                        102.0,
                        72.0,
                        26.0
                    ],
                    "text": "r startPos"
                }
            },
            {
                "box": {
                    "id": "end",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        287.83760994672775,
                        104.0,
                        73.50427424907684,
                        26.0
                    ],
                    "text": "r endPos"
                }
            },
            {
                "box": {
                    "id": "position-values",
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        35.89743626117706,
                        157.0,
                        270.9401736855507,
                        26.0
                    ],
                    "text": "pak 0. 0. 1200. 100."
                }
            },
            {
                "box": {
                    "id": "position-map",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 4,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        35.89743626117706,
                        196.0,
                        246.9401736855507,
                        43.0
                    ],
                    "text": "expr $f2 + max(0.\\,$f3-$f2-$f4) * ($f1 / 360.)"
                }
            },
            {
                "box": {
                    "id": "position-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        35.89743626117706,
                        236.0,
                        121.36752259731293,
                        26.0
                    ],
                    "text": "prepend position"
                }
            },
            {
                "box": {
                    "id": "experience",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        477.7777826189995,
                        106.0,
                        88.03418892621994,
                        26.0
                    ],
                    "text": "r experience"
                }
            },
            {
                "box": {
                    "id": "play-values",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        353.8461574316025,
                        157.0,
                        217.0940192937851,
                        26.0
                    ],
                    "text": "pak 0 0 0"
                }
            },
            {
                "box": {
                    "id": "play-condition",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        353.8461574316025,
                        196.0,
                        133.0,
                        26.0
                    ],
                    "text": "expr $i1 && $i2 && $i3"
                }
            },
            {
                "box": {
                    "id": "play-change",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        353.8461574316025,
                        236.0,
                        52.991453528404236,
                        26.0
                    ],
                    "text": "change"
                }
            },
            {
                "box": {
                    "id": "play-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        353.8461574316025,
                        272.0,
                        90.59829151630402,
                        26.0
                    ],
                    "text": "prepend play"
                }
            },
            {
                "box": {
                    "id": "duration",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        658.0,
                        148.0,
                        106.0,
                        26.0
                    ],
                    "text": "r granu_dur"
                }
            },
            {
                "box": {
                    "id": "period",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        810.0,
                        148.0,
                        114.0,
                        26.0
                    ],
                    "text": "r granu_period"
                }
            },
            {
                "box": {
                    "id": "granulator",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        ""
                    ],
                    "patching_rect": [
                        35.89743626117706,
                        417.0,
                        517.9487231969833,
                        43.0
                    ],
                    "saved_object_attributes": {
                        "resampleaudioinput": 0,
                        "verbose": 1
                    },
                    "text": "mubu.granular~ 1 voiceDB @audio audio @play 0 @resampling 0 @resamplingvar 0 @centered 0 @outputposition 1 @durationvar 0 @periodvar 0 @maxresampling 3600"
                }
            },
            {
                "box": {
                    "id": "pack",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        35.89743626117706,
                        458.0,
                        94.01709496974945,
                        26.0
                    ],
                    "text": "mc.pack~ 1"
                }
            },
            {
                "box": {
                    "channels": 1,
                    "id": "obj-3",
                    "lastchannelcount": 1,
                    "maxclass": "mc.live.gain~",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [
                        "multichannelsignal",
                        "",
                        "float",
                        "list"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        36.0,
                        494.0,
                        47.0,
                        76.0
                    ],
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
                    "varname": "mc.live.gain~"
                }
            },
            {
                "box": {
                    "comment": "Hand audio",
                    "id": "out",
                    "index": 1,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        36.0,
                        597.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "layout-position-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        35.0,
                        65.0,
                        204.0,
                        27.0
                    ],
                    "text": "POSITION"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [
                        0.18,
                        0.43,
                        0.66,
                        0.1
                    ],
                    "border": 1,
                    "bordercolor": [
                        0.18,
                        0.43,
                        0.66,
                        0.45
                    ],
                    "id": "layout-position",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        21.0,
                        53.0,
                        294.0,
                        252.0
                    ],
                    "proportion": 0.5,
                    "rounded": 10
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "layout-play-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        353.0,
                        65.0,
                        204.0,
                        27.0
                    ],
                    "text": "PLAY / STOP"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [
                        0.43,
                        0.34,
                        0.6,
                        0.1
                    ],
                    "border": 1,
                    "bordercolor": [
                        0.43,
                        0.34,
                        0.6,
                        0.45
                    ],
                    "id": "layout-play",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        339.0,
                        53.0,
                        266.0,
                        252.0
                    ],
                    "proportion": 0.5,
                    "rounded": 10
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "layout-settings-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        658.0,
                        65.0,
                        204.0,
                        27.0
                    ],
                    "text": "GRAIN SETTINGS"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [
                        0.46,
                        0.47,
                        0.5,
                        0.1
                    ],
                    "border": 1,
                    "bordercolor": [
                        0.46,
                        0.47,
                        0.5,
                        0.45
                    ],
                    "id": "layout-settings",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        644.0,
                        53.0,
                        498.0,
                        252.0
                    ],
                    "proportion": 0.5,
                    "rounded": 10
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [
                        0.16,
                        0.5,
                        0.41,
                        0.1
                    ],
                    "border": 1,
                    "bordercolor": [
                        0.16,
                        0.5,
                        0.41,
                        0.45
                    ],
                    "id": "layout-audio",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        19.65811985731125,
                        323.07692635059357,
                        910.256419479847,
                        317.9487211704254
                    ],
                    "proportion": 0.5,
                    "rounded": 10
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "layout-voice-audio",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        86.0,
                        390.0,
                        189.0,
                        27.0
                    ],
                    "text": "MONO VOICE AUDIO"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-voice-out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        75.0,
                        575.0,
                        139.0,
                        24.0
                    ],
                    "text": "HAND AUDIO"
                }
            },
            {
                "box": {
                    "id": "clip-ready",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        434.0,
                        133.0,
                        137.0,
                        26.0
                    ],
                    "text": "r speech_clip_ready"
                }
            },
            {
                "box": {
                    "id": "duration-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        600.0,
                        275.0,
                        115.0,
                        26.0
                    ],
                    "text": "duration $1 0"
                }
            },
            {
                "box": {
                    "id": "pitch-random-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        985.0,
                        148.0,
                        145.0,
                        26.0
                    ],
                    "text": "r m1_pitch_random"
                }
            },
            {
                "box": {
                    "id": "elevation",
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        658.0,
                        102.0,
                        30.0,
                        30.0
                    ],
                    "text": "",
                    "index": 3,
                    "comment": "Valid hand elevation",
                    "outlettype": [
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "elev-settings",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        710.0,
                        106.0,
                        165.0,
                        26.0
                    ],
                    "text": "r m1_elevation_settings"
                }
            },
            {
                "box": {
                    "id": "slow-cents",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [
                        902.0,
                        106.0,
                        165.0,
                        26.0
                    ],
                    "text": "r m1_pitch_slow_cents"
                }
            },
            {
                "box": {
                    "id": "mapper",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "patching_rect": [
                        710.0,
                        235.0,
                        155.0,
                        26.0
                    ],
                    "text": "js elevation_mapping.js",
                    "outlettype": [
                        "",
                        ""
                    ]
                }
            },
            {
                "box": {
                    "id": "manual-period-prepend",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        810.0,
                        188.0,
                        155.0,
                        26.0
                    ],
                    "text": "prepend manual_period"
                }
            },
            {
                "box": {
                    "id": "duration-prepend",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        658.0,
                        188.0,
                        115.0,
                        26.0
                    ],
                    "text": "prepend duration"
                }
            },
            {
                "box": {
                    "id": "overlap-pack",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        570,
                        410,
                        90,
                        22
                    ],
                    "text": "pack 0. 40"
                }
            },
            {
                "box": {
                    "id": "overlap-line",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [
                        570,
                        445,
                        55,
                        22
                    ],
                    "text": "line~",
                    "outlettype": [
                        "signal"
                    ]
                }
            },
            {
                "box": {
                    "id": "overlap-gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        340,
                        445,
                        80,
                        22
                    ],
                    "text": "mc.*~",
                    "outlettype": [
                        "multichannelsignal"
                    ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [
                        "position-values",
                        0
                    ],
                    "source": [
                        "azimuth",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "play-values",
                        2
                    ],
                    "source": [
                        "clip-ready",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "duration-message",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "duration",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "position-values",
                        3
                    ],
                    "order": 1,
                    "source": [
                        "duration",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "granulator",
                        0
                    ],
                    "source": [
                        "duration-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "position-values",
                        2
                    ],
                    "source": [
                        "end",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "play-values",
                        1
                    ],
                    "source": [
                        "experience",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "color": [
                        0.16,
                        0.5,
                        0.41,
                        0.92
                    ],
                    "destination": [
                        "pack",
                        0
                    ],
                    "source": [
                        "granulator",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "color": [
                        0.16,
                        0.5,
                        0.41,
                        0.92
                    ],
                    "destination": [
                        "out",
                        0
                    ],
                    "source": [
                        "obj-3",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "play-message",
                        0
                    ],
                    "source": [
                        "play-change",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "play-change",
                        0
                    ],
                    "source": [
                        "play-condition",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "color": [
                        0.43,
                        0.34,
                        0.6,
                        0.92
                    ],
                    "destination": [
                        "granulator",
                        0
                    ],
                    "midpoints": [
                        363.3461574316025,
                        319.0,
                        45.39743626117706,
                        319.0
                    ],
                    "source": [
                        "play-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "play-condition",
                        0
                    ],
                    "source": [
                        "play-values",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "play-values",
                        0
                    ],
                    "source": [
                        "playing",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "position-message",
                        0
                    ],
                    "source": [
                        "position-map",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "color": [
                        0.18,
                        0.43,
                        0.66,
                        0.92
                    ],
                    "destination": [
                        "granulator",
                        0
                    ],
                    "midpoints": [
                        45.39743626117706,
                        317.0,
                        45.39743626117706,
                        317.0
                    ],
                    "source": [
                        "position-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "position-map",
                        0
                    ],
                    "source": [
                        "position-values",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "position-values",
                        1
                    ],
                    "source": [
                        "start",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "pitch-random-receive",
                        0
                    ],
                    "destination": [
                        "granulator",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "elevation",
                        0
                    ],
                    "destination": [
                        "mapper",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "elev-settings",
                        0
                    ],
                    "destination": [
                        "mapper",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "period",
                        0
                    ],
                    "destination": [
                        "manual-period-prepend",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "manual-period-prepend",
                        0
                    ],
                    "destination": [
                        "mapper",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "duration",
                        0
                    ],
                    "destination": [
                        "duration-prepend",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "duration-prepend",
                        0
                    ],
                    "destination": [
                        "mapper",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "mapper",
                        0
                    ],
                    "destination": [
                        "granulator",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "slow-cents",
                        0
                    ],
                    "destination": [
                        "mapper",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "mapper",
                        1
                    ],
                    "destination": [
                        "overlap-pack",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "overlap-pack",
                        0
                    ],
                    "destination": [
                        "overlap-line",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "pack",
                        0
                    ],
                    "destination": [
                        "overlap-gain",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "overlap-line",
                        0
                    ],
                    "destination": [
                        "overlap-gain",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "overlap-gain",
                        0
                    ],
                    "destination": [
                        "obj-3",
                        0
                    ]
                }
            }
        ],
        "styles": [
            {
                "name": "M1_Base",
                "default": {
                    "accentcolor": [
                        0.709803921568627,
                        0.694117647058824,
                        0.643137254901961,
                        1.0
                    ],
                    "bgcolor": [
                        1.0,
                        0.988235294117647,
                        0.964705882352941,
                        1.0
                    ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [
                            0.709803921568627,
                            0.694117647058824,
                            0.643137254901961,
                            1.0
                        ],
                        "color1": [
                            1.0,
                            0.956862745098039,
                            0.850980392156863,
                            1.0
                        ],
                        "color2": [
                            0.709803921568627,
                            0.694117647058824,
                            0.643137254901961,
                            1.0
                        ],
                        "proportion": 0.5,
                        "type": "gradient"
                    },
                    "bubble_outlinecolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "editing_bgcolor": [
                        0.945098039215686,
                        0.929411764705882,
                        0.890196078431372,
                        1.0
                    ],
                    "fontface": [
                        0
                    ],
                    "fontname": [
                        "Noto Sans JP Medium"
                    ],
                    "locked_bgcolor": [
                        0.945098039215686,
                        0.929411764705882,
                        0.890196078431372,
                        1.0
                    ],
                    "patchlinecolor": [
                        0.498039215686275,
                        0.498039215686275,
                        0.470588235294118,
                        1.0
                    ],
                    "selectioncolor": [
                        0.922234290352602,
                        0.71007200526417,
                        0.329758341965716,
                        1.0
                    ],
                    "stripecolor": [
                        0.556862745098039,
                        0.556862745098039,
                        0.556862745098039,
                        1.0
                    ],
                    "syntax_objargcolor": [
                        0.050980392156863,
                        0.050980392156863,
                        0.074509803921569,
                        1.0
                    ],
                    "syntax_objectcolor": [
                        0.831372549019608,
                        0.580392156862745,
                        0.168627450980392,
                        1.0
                    ],
                    "textcolor": [
                        0.337254901960784,
                        0.337254901960784,
                        0.337254901960784,
                        1.0
                    ],
                    "textcolor_inverse": [
                        0.207843137254902,
                        0.231372549019608,
                        0.207843137254902,
                        1.0
                    ],
                    "textjustification": [
                        0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            }
        ]
    }
}
