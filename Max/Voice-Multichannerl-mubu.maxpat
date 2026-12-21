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
            134.0,
            134.0,
            1437.0,
            844.0
        ],
        "openinpresentation": 1,
        "gridsize": [
            15.0,
            15.0
        ],
        "style": "M1_Base",
        "boxes": [
            {
                "box": {
                    "id": "obj-12",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        987.4999905824661,
                        422.6363345980644,
                        88.0,
                        26.0
                    ],
                    "text": "loadmess -90."
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "obj-11",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        987.4999905824661,
                        477.6315743923187,
                        63.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s azoffset"
                }
            },
            {
                "box": {
                    "id": "obj-6",
                    "maxclass": "gain~",
                    "multichannelvariant": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "multichannelsignal",
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1214.0,
                        530.0,
                        132.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        32.0,
                        352.0,
                        132.0,
                        26.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-4",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        34.0,
                        136.0,
                        31.0,
                        26.0
                    ],
                    "text": "*~ 4"
                }
            },
            {
                "box": {
                    "id": "obj-61",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1662.0094628930092,
                        1182.5531333386898,
                        50.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        869.9998548030853,
                        480.0,
                        50.0,
                        26.0
                    ],
                    "varname": "settings_near_period_ms"
                }
            },
            {
                "box": {
                    "id": "obj-62",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1662.0094628930092,
                        1131.48930606246,
                        94.95412051677704,
                        22.018346786499023
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        869.9998548030853,
                        442.0,
                        94.95412051677704,
                        22.018346786499023
                    ],
                    "size": 1000.0
                }
            },
            {
                "box": {
                    "id": "obj-60",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1544.495283961296,
                        1182.5531333386898,
                        50.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        753.3332076072693,
                        480.0,
                        50.0,
                        26.0
                    ],
                    "varname": "settings_near_duration_ms"
                }
            },
            {
                "box": {
                    "id": "obj-59",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1544.495283961296,
                        1131.48930606246,
                        94.95412051677704,
                        22.018346786499023
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        753.3332076072693,
                        442.0,
                        94.95412051677704,
                        22.018346786499023
                    ],
                    "size": 1000.0
                }
            },
            {
                "box": {
                    "id": "obj-57",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1662.0094628930092,
                        1232.4613723754883,
                        88.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s period_num"
                }
            },
            {
                "box": {
                    "id": "obj-56",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1544.2475998401642,
                        1232.4613723754883,
                        100.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s duration_num"
                }
            },
            {
                "box": {
                    "id": "obj-48",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        365.0,
                        136.21428740024567,
                        54.0,
                        26.0
                    ],
                    "style": "R_M1Base",
                    "text": "r record"
                }
            },
            {
                "box": {
                    "id": "obj-47",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        587.1793975830078,
                        1038.4613800048828,
                        55.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s record"
                }
            },
            {
                "box": {
                    "hidden": 1,
                    "id": "obj-29",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        805.5299075841904,
                        8.755759865045547,
                        73.0,
                        26.0
                    ],
                    "text": "loadmess 1"
                }
            },
            {
                "box": {
                    "id": "obj-33",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        805.5299075841904,
                        53.91704759001732,
                        22.0,
                        22.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-46",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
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
                            80.0,
                            100.0,
                            1000.0,
                            450.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-13",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        615.0,
                                        190.0,
                                        71.0,
                                        20.0
                                    ],
                                    "text": "clear region"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-11",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        560.0,
                                        190.0,
                                        29.5,
                                        22.0
                                    ],
                                    "text": "0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "bang",
                                        ""
                                    ],
                                    "patching_rect": [
                                        560.0,
                                        145.0,
                                        34.0,
                                        22.0
                                    ],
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
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        410.0,
                                        205.0,
                                        91.0,
                                        22.0
                                    ],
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
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        410.0,
                                        45.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.866667,
                                        0.866667,
                                        0.866667,
                                        1.0
                                    ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "format": 6,
                                    "htricolor": [
                                        0.87,
                                        0.82,
                                        0.24,
                                        1.0
                                    ],
                                    "id": "obj-7",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        560.0,
                                        250.0,
                                        60.0,
                                        22.0
                                    ],
                                    "textcolor": [
                                        0.0,
                                        0.0,
                                        0.0,
                                        1.0
                                    ],
                                    "tricolor": [
                                        0.75,
                                        0.75,
                                        0.75,
                                        1.0
                                    ],
                                    "triscale": 0.9
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgcolor2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [
                                        0.290196,
                                        0.309804,
                                        0.301961,
                                        1.0
                                    ],
                                    "bgfillcolor_color1": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgfillcolor_color2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_proportion": 0.39,
                                    "bgfillcolor_type": "gradient",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "gradient": 1,
                                    "id": "obj-8",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        560.0,
                                        295.0,
                                        83.0,
                                        22.0
                                    ],
                                    "text": "positionvar $1",
                                    "textcolor": [
                                        0.92,
                                        0.92,
                                        0.92,
                                        1.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgcolor2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [
                                        0.290196,
                                        0.309804,
                                        0.301961,
                                        1.0
                                    ],
                                    "bgfillcolor_color1": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgfillcolor_color2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_proportion": 0.39,
                                    "bgfillcolor_type": "gradient",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "gradient": 1,
                                    "id": "obj-151",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        860.0,
                                        295.0,
                                        85.0,
                                        22.0
                                    ],
                                    "text": "durationvar $1",
                                    "textcolor": [
                                        0.92,
                                        0.92,
                                        0.92,
                                        1.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.866667,
                                        0.866667,
                                        0.866667,
                                        1.0
                                    ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "format": 6,
                                    "htricolor": [
                                        0.87,
                                        0.82,
                                        0.24,
                                        1.0
                                    ],
                                    "id": "obj-157",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        860.0,
                                        250.0,
                                        60.0,
                                        22.0
                                    ],
                                    "textcolor": [
                                        0.0,
                                        0.0,
                                        0.0,
                                        1.0
                                    ],
                                    "tricolor": [
                                        0.75,
                                        0.75,
                                        0.75,
                                        1.0
                                    ],
                                    "triscale": 0.9
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.866667,
                                        0.866667,
                                        0.866667,
                                        1.0
                                    ],
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "format": 6,
                                    "htricolor": [
                                        0.87,
                                        0.82,
                                        0.24,
                                        1.0
                                    ],
                                    "id": "obj-170",
                                    "maxclass": "flonum",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        710.0,
                                        250.0,
                                        60.0,
                                        22.0
                                    ],
                                    "textcolor": [
                                        0.0,
                                        0.0,
                                        0.0,
                                        1.0
                                    ],
                                    "tricolor": [
                                        0.75,
                                        0.75,
                                        0.75,
                                        1.0
                                    ],
                                    "triscale": 0.9
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgcolor2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [
                                        0.290196,
                                        0.309804,
                                        0.301961,
                                        1.0
                                    ],
                                    "bgfillcolor_color1": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgfillcolor_color2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_proportion": 0.39,
                                    "bgfillcolor_type": "gradient",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "gradient": 1,
                                    "id": "obj-171",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        710.0,
                                        295.0,
                                        69.0,
                                        22.0
                                    ],
                                    "text": "duration $1",
                                    "textcolor": [
                                        0.92,
                                        0.92,
                                        0.92,
                                        1.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        410.0,
                                        250.0,
                                        20.0,
                                        20.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgcolor2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [
                                        0.290196,
                                        0.309804,
                                        0.301961,
                                        1.0
                                    ],
                                    "bgfillcolor_color1": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgfillcolor_color2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_proportion": 0.39,
                                    "bgfillcolor_type": "gradient",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "gradient": 1,
                                    "id": "obj-6",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        410.0,
                                        295.0,
                                        72.0,
                                        22.0
                                    ],
                                    "text": "centered $1",
                                    "textcolor": [
                                        0.92,
                                        0.92,
                                        0.92,
                                        1.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "toggle",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        410.0,
                                        100.0,
                                        20.0,
                                        20.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "bgcolor": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgcolor2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_angle": 270.0,
                                    "bgfillcolor_autogradient": 0.0,
                                    "bgfillcolor_color": [
                                        0.290196,
                                        0.309804,
                                        0.301961,
                                        1.0
                                    ],
                                    "bgfillcolor_color1": [
                                        0.38,
                                        0.38,
                                        0.38,
                                        1.0
                                    ],
                                    "bgfillcolor_color2": [
                                        0.3,
                                        0.3,
                                        0.3,
                                        1.0
                                    ],
                                    "bgfillcolor_proportion": 0.39,
                                    "bgfillcolor_type": "gradient",
                                    "fontname": "Arial",
                                    "fontsize": 12.0,
                                    "gradient": 1,
                                    "id": "obj-23",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        410.0,
                                        145.0,
                                        100.0,
                                        22.0
                                    ],
                                    "text": "outputposition $1",
                                    "textcolor": [
                                        0.92,
                                        0.92,
                                        0.92,
                                        1.0
                                    ]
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
                                    "patching_rect": [
                                        410.0,
                                        365.0,
                                        125.0,
                                        22.0
                                    ],
                                    "text": "s mubu-granular-help"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        40.0,
                                        15.0,
                                        340.0,
                                        22.0
                                    ],
                                    "text": "粒の実際の再生範囲を表示"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-43",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "float",
                                        "float"
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        100.0,
                                        105.0,
                                        22.0
                                    ],
                                    "text": "unpack 1. 2."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-42",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        195.0,
                                        105.0,
                                        22.0
                                    ],
                                    "text": "pack 1. 2."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        180.0,
                                        245.0,
                                        167.0,
                                        22.0
                                    ],
                                    "text": "loadmess region color orange"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-40",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "float"
                                    ],
                                    "patching_rect": [
                                        125.0,
                                        145.0,
                                        42.0,
                                        22.0
                                    ],
                                    "text": "+ 100."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-37",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        245.0,
                                        75.0,
                                        22.0
                                    ],
                                    "text": "region $1 $2"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-35",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        180.0,
                                        100.0,
                                        145.0,
                                        22.0
                                    ],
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
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        45.0,
                                        30.0,
                                        30.0
                                    ]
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
                                    "patching_rect": [
                                        40.0,
                                        310.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-18",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-37",
                                        0
                                    ],
                                    "midpoints": [
                                        569.5,
                                        235.0,
                                        49.5,
                                        235.0
                                    ],
                                    "source": [
                                        "obj-11",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "hidden": 1,
                                    "midpoints": [
                                        869.5,
                                        341.0,
                                        419.5,
                                        341.0
                                    ],
                                    "source": [
                                        "obj-151",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-151",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-157",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-171",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-170",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "hidden": 1,
                                    "midpoints": [
                                        719.5,
                                        349.0,
                                        419.5,
                                        349.0
                                    ],
                                    "source": [
                                        "obj-171",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-23",
                                        0
                                    ],
                                    "hidden": 1,
                                    "order": 1,
                                    "source": [
                                        "obj-18",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-9",
                                        0
                                    ],
                                    "midpoints": [
                                        419.5,
                                        132.5,
                                        569.5,
                                        132.5
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-18",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-5",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "hidden": 1,
                                    "midpoints": [
                                        419.5,
                                        177.0,
                                        400.0,
                                        177.0,
                                        400.0,
                                        355.0,
                                        419.5,
                                        355.0
                                    ],
                                    "source": [
                                        "obj-23",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-45",
                                        0
                                    ],
                                    "source": [
                                        "obj-37",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-42",
                                        1
                                    ],
                                    "midpoints": [
                                        134.5,
                                        181.0,
                                        135.5,
                                        181.0
                                    ],
                                    "source": [
                                        "obj-40",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-45",
                                        0
                                    ],
                                    "midpoints": [
                                        189.5,
                                        288.5,
                                        49.5,
                                        288.5
                                    ],
                                    "source": [
                                        "obj-41",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-37",
                                        0
                                    ],
                                    "source": [
                                        "obj-42",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-40",
                                        1
                                    ],
                                    "midpoints": [
                                        135.5,
                                        133.5,
                                        157.5,
                                        133.5
                                    ],
                                    "source": [
                                        "obj-43",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-40",
                                        0
                                    ],
                                    "midpoints": [
                                        49.5,
                                        133.5,
                                        134.5,
                                        133.5
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-43",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-42",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-43",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-35",
                                        1
                                    ],
                                    "midpoints": [
                                        49.5,
                                        87.5,
                                        315.5,
                                        87.5
                                    ],
                                    "order": 0,
                                    "source": [
                                        "obj-44",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-43",
                                        0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "obj-44",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-6",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-5",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-6",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-8",
                                        0
                                    ],
                                    "hidden": 1,
                                    "source": [
                                        "obj-7",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
                                        0
                                    ],
                                    "hidden": 1,
                                    "midpoints": [
                                        569.5,
                                        327.0,
                                        419.5,
                                        327.0
                                    ],
                                    "source": [
                                        "obj-8",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-11",
                                        0
                                    ],
                                    "source": [
                                        "obj-9",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        705.0690838694572,
                        88.47925758361816,
                        120.0,
                        26.0
                    ],
                    "style": "SubP_M1Base",
                    "text": "p highlight position"
                }
            },
            {
                "box": {
                    "alignviewbounds": 0,
                    "autobounds": 0,
                    "autorefreshrate": 0,
                    "autoupdate": 120.0,
                    "bgcolor": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "bgcolordefault": 0,
                    "bufferchooser_bgcolor": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "bufferchooser_bgcolordefault": 0,
                    "bufferchooser_fgcolor": [
                        0.85,
                        0.85,
                        0.85,
                        1.0
                    ],
                    "bufferchooser_fgcolordefault": 0,
                    "bufferchooser_position": 1,
                    "bufferchooser_shape": "buttons",
                    "bufferchooser_size": 15,
                    "bufferchooser_visible": 1,
                    "continousediting": 0,
                    "cursor_circleedgecolor": [
                        1.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_circlefillcolor": [
                        1.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_circlefilled": 1,
                    "cursor_circleheight": 3.0,
                    "cursor_circlewidth": 3.0,
                    "cursor_color": [
                        1.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_crossheight": -1.0,
                    "cursor_crosssizeunit": 0,
                    "cursor_crosswidth": -1.0,
                    "cursor_followmouse": 0,
                    "cursor_label": "",
                    "cursor_labelcolor": [
                        0.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_labelfontsize": 12,
                    "cursor_labelposition": 0,
                    "cursor_labelxoffset": 0,
                    "cursor_labelyoffset": 0,
                    "cursor_nearest": 0,
                    "cursor_nearestcolor": [
                        1.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_noringoffset": 0,
                    "cursor_numextracursors": 0,
                    "cursor_outputdata": 0,
                    "cursor_position": [
                        0.0,
                        -0.79646017699115
                    ],
                    "cursor_shape": "bar",
                    "cursor_size": 3.0,
                    "cursor_sizeunit": 0,
                    "cursor_symbol": "circle",
                    "cursor_symboledgecolor": [
                        1.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_symbolfillcolor": [
                        1.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "cursor_symbolfilled": 1,
                    "cursor_symbolheight": 3.0,
                    "cursor_symbolsizeunit": 0,
                    "cursor_symbolwidth": 3.0,
                    "cursor_visible": 1,
                    "dirtypatcher": 1,
                    "domain_bounds": [
                        0.0,
                        2437.9138321995465
                    ],
                    "domainruler_bgcolor": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "domainruler_bgcolordefault": 0,
                    "domainruler_fgcolor": [
                        0.337254901960784,
                        0.337254901960784,
                        0.337254901960784,
                        1.0
                    ],
                    "domainruler_fgcolordefault": 1,
                    "domainruler_grid": 0,
                    "domainruler_position": 0,
                    "domainruler_size": 15,
                    "domainruler_unit": 3,
                    "domainruler_visible": 1,
                    "domainscrollbar_color": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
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
                    "outlettype": [
                        ""
                    ],
                    "outputkeys": 0,
                    "outputmouse": 0,
                    "outputrangeselection": 0,
                    "outputselection": 0,
                    "outputtimeselection": 0,
                    "outputvalues": 0,
                    "outputviewname": 0,
                    "parameter_enable": 0,
                    "patching_rect": [
                        705.0690838694572,
                        202.04023492336273,
                        311.0,
                        174.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        287.6105844974518,
                        391.1503949165344,
                        423.008798122406,
                        205.3097095489502
                    ],
                    "rangeruler_bgcolor": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "rangeruler_bgcolordefault": 0,
                    "rangeruler_fgcolor": [
                        0.85,
                        0.85,
                        0.85,
                        1.0
                    ],
                    "rangeruler_fgcolordefault": 0,
                    "rangeruler_grid": 0,
                    "rangeruler_size": 30,
                    "rangeruler_visible": 1,
                    "refreshrate": 120.0,
                    "region_color": [
                        1.0,
                        0.647058844566345,
                        0.0,
                        1.0
                    ],
                    "region_visible": 1,
                    "resamplefiles": 0,
                    "ringmaster": -1,
                    "scrollabledomain": 0,
                    "snaprate": 1000.0,
                    "splitbars_color": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "splitbars_size": 2,
                    "splitbars_visible": 1,
                    "tabs_bgcolor": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "tabs_fgcolor": [
                        0.85,
                        0.85,
                        0.85,
                        1.0
                    ],
                    "tabs_position": 0,
                    "tabs_size": 20,
                    "tabs_visible": 1,
                    "tabsbgcolordefault": 0,
                    "tabsfgcolordefault": 1,
                    "tool": "cursor",
                    "toolbar_bgcolor": [
                        0.235,
                        0.235,
                        0.235,
                        1.0
                    ],
                    "toolbar_position": 1,
                    "toolbar_size": 30,
                    "toolbar_transposition": 0,
                    "toolbar_visible": 1,
                    "toolbarbgcolordefault": 0,
                    "useplaceholders": 1,
                    "verbose": 1,
                    "vieworder": [
                        "default"
                    ],
                    "windresize": 0
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "perf-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        60.25640106201172,
                        885.8973007202148,
                        180.0,
                        27.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        31.0,
                        195.0,
                        27.0
                    ],
                    "text": "SELF VOICE PLAYBACK"
                }
            },
            {
                "box": {
                    "id": "perf-granular-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        60.25640106201172,
                        1008.9742050170898,
                        80.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        72.0,
                        85.0,
                        24.0
                    ],
                    "text": "GRANULAR"
                }
            },
            {
                "box": {
                    "id": "perf-granular-mute",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        161.53843688964844,
                        1008.9742050170898,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        146.0,
                        73.0,
                        24.0,
                        24.0
                    ],
                    "varname": "settings_granular_mute"
                }
            },
            {
                "box": {
                    "id": "perf-mute-head",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        153.84613037109375,
                        937.1793441772461,
                        42.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        134.0,
                        56.0,
                        60.0,
                        24.0
                    ],
                    "text": "MUTE"
                }
            },
            {
                "box": {
                    "id": "perf-granular-pack",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        256.41021728515625,
                        1097.4357299804688,
                        78.0,
                        26.0
                    ],
                    "text": "pack 0. 10"
                }
            },
            {
                "box": {
                    "id": "perf-granular-line",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        "bang"
                    ],
                    "patching_rect": [
                        256.41021728515625,
                        1133.3331604003906,
                        45.0,
                        26.0
                    ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "perf-gain",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        157.6922836303711,
                        1092.3075256347656,
                        85.0,
                        43.0
                    ],
                    "text": "r~ gain_adjust"
                }
            },
            {
                "box": {
                    "id": "perf-granular-mul",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        256.41021728515625,
                        1173.0767440795898,
                        54.0,
                        26.0
                    ],
                    "text": "*~"
                }
            },
            {
                "box": {
                    "id": "perf-granular-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        256.41021728515625,
                        1212.820327758789,
                        149.55750393867493,
                        26.0
                    ],
                    "text": "s~ granular_gain_adjust"
                }
            },
            {
                "box": {
                    "id": "perf-mode-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        464.1024932861328,
                        924.3588333129883,
                        80.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        116.0,
                        80.0,
                        24.0
                    ],
                    "text": "OSC / TEST"
                }
            },
            {
                "box": {
                    "id": "perf-mode",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        551.2819671630859,
                        924.3588333129883,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        146.0,
                        116.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "perf-mode-state",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        587.1793975830078,
                        925.6408843994141,
                        100.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        177.0,
                        117.0,
                        96.0,
                        24.0
                    ],
                    "text": "0 OSC / 1 TEST"
                }
            },
            {
                "box": {
                    "id": "perf-mode-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        551.2819671630859,
                        961.5383148193359,
                        167.74192583560944,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s performance_test_mode"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "test-head",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        761.5383453369141,
                        884.6152496337891,
                        285.0,
                        27.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        302.0,
                        31.0,
                        506.0,
                        27.0
                    ],
                    "text": "TEST   |   X: AZIMUTH   Y: ELEVATION"
                }
            },
            {
                "box": {
                    "id": "test-exp",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        464.1024932861328,
                        1002.5639495849609,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        302.0,
                        103.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "test-exp-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        497.4358215332031,
                        1002.5639495849609,
                        80.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        333.0,
                        103.0,
                        80.0,
                        24.0
                    ],
                    "text": "experience"
                }
            },
            {
                "box": {
                    "id": "test-exp-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        464.1024932861328,
                        1038.4613800048828,
                        85.7142807841301,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s experience"
                }
            },
            {
                "box": {
                    "id": "perf-record",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        587.1793975830078,
                        1002.5639495849609,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        450.0,
                        103.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "perf-record-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        619.2306747436523,
                        1002.5639495849609,
                        60.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        481.0,
                        103.0,
                        65.0,
                        24.0
                    ],
                    "text": "record"
                }
            },
            {
                "box": {
                    "id": "test-p1-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        761.5383453369141,
                        1032.051124572754,
                        45.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        302.0,
                        153.0,
                        51.0,
                        24.0
                    ],
                    "text": "P1 ON"
                }
            },
            {
                "box": {
                    "id": "test-p1-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        814.1024398803711,
                        1030.7690734863281,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        360.0,
                        152.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "test-p1-xy",
                    "jsarguments": [
                        1
                    ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        761.5383453369141,
                        1088.4613723754883,
                        214.0,
                        170.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        302.0,
                        187.0,
                        214.0,
                        170.0
                    ]
                }
            },
            {
                "box": {
                    "id": "test-p2-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1006.4101028442383,
                        1032.051124572754,
                        45.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        536.0,
                        153.0,
                        51.0,
                        24.0
                    ],
                    "text": "P2 ON"
                }
            },
            {
                "box": {
                    "id": "test-p2-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1057.6921463012695,
                        1030.7690734863281,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        594.0,
                        152.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "test-p2-xy",
                    "jsarguments": [
                        2
                    ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1006.4101028442383,
                        1088.4613723754883,
                        214.0,
                        170.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        536.0,
                        187.0,
                        214.0,
                        170.0
                    ]
                }
            },
            {
                "box": {
                    "id": "test-p3-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1249.9998092651367,
                        1032.051124572754,
                        45.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        770.0,
                        153.0,
                        51.0,
                        24.0
                    ],
                    "text": "P3 ON"
                }
            },
            {
                "box": {
                    "id": "test-p3-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1301.281852722168,
                        1030.7690734863281,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        828.0,
                        152.0,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "test-p3-xy",
                    "jsarguments": [
                        3
                    ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1249.9998092651367,
                        1088.4613723754883,
                        214.0,
                        170.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        770.0,
                        187.0,
                        214.0,
                        170.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-10",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1212.499988436699,
                        757.1428499221802,
                        159.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.clip~ -0.1 0.1 @chans 8"
                }
            },
            {
                "box": {
                    "id": "obj-7",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1212.499988436699,
                        714.2857074737549,
                        125.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.limi~ 1 @chans 8"
                }
            },
            {
                "box": {
                    "id": "obj-26",
                    "linecount": 2,
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1156.5934631228447,
                        57.1428599357605,
                        306.0,
                        43.0
                    ],
                    "text": "/source/*/direct/mute 0, /source/*/early/mute 1, /source/*/cluster/mute 1, /source/*/reverb/mute 1"
                }
            },
            {
                "box": {
                    "id": "obj-18",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        771.3178414106369,
                        429.992919921875,
                        88.0,
                        26.0
                    ],
                    "text": "loadmess -62."
                }
            },
            {
                "box": {
                    "id": "obj-16",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        771.3178414106369,
                        470.3029980659485,
                        106.0605987906456,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s upoffset"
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
                            "minor": 0,
                            "revision": 8,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "box",
                        "rect": [
                            134.0,
                            84.0,
                            893.0,
                            830.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "style": "M1_Base",
                        "visible": 1,
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        229.81818866729736,
                                        79.27272963523865,
                                        37.0,
                                        26.0
                                    ],
                                    "text": "print"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        243.70369571447372,
                                        763.9346648454666,
                                        45.92592442035675,
                                        24.0
                                    ],
                                    "text": "ID"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        247.40739929676056,
                                        537.6732199788094,
                                        45.92592442035675,
                                        24.0
                                    ],
                                    "text": "ID"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        247.32142621278763,
                                        324.0653699040413,
                                        36.60714250802994,
                                        24.0
                                    ],
                                    "text": "ID"
                                }
                            },
                            {
                                "box": {
                                    "id": "js",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        52.0,
                                        142.66210889816284,
                                        156.0,
                                        26.0
                                    ],
                                    "saved_object_attributes": {
                                        "filename": "v13_arms_step1.js",
                                        "parameter_enable": 0
                                    },
                                    "style": "js_M1Base",
                                    "text": "js v13_arms_step1.js"
                                }
                            },
                            {
                                "box": {
                                    "bubble_bgcolor": [
                                        0.592156862745098,
                                        0.592156862745098,
                                        0.592156862745098,
                                        1.0
                                    ],
                                    "fontsize": 14.0,
                                    "id": "label0",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        247.75,
                                        158.82353442907333,
                                        54.5,
                                        27.0
                                    ],
                                    "text": "人物 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "route0",
                                    "maxclass": "newobj",
                                    "numinlets": 11,
                                    "numoutlets": 11,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        247.71242612600327,
                                        192.81046360731125,
                                        929.0,
                                        26.0
                                    ],
                                    "text": "route id active Raz Rup Laz Lup RazValid RupValid LazValid LupValid"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        247.71242612600327,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        338.56210219860077,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        338.4146422147751,
                                        330.0653699040413,
                                        89.65073084831238,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        430.06537306308746,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az0_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            80.0,
                                            100.0,
                                            280.0,
                                            220.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        120.91031861305237,
                                                        29.0,
                                                        58.0,
                                                        22.0
                                                    ],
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
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        25.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        34.97757965326309,
                                                        75.0,
                                                        104.93273895978928,
                                                        22.0
                                                    ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        120.0,
                                                        220.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        35.0,
                                                        165.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        0
                                                    ],
                                                    "source": [
                                                        "in",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-1",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "wrap",
                                                        0
                                                    ],
                                                    "source": [
                                                        "plus",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "out",
                                                        0
                                                    ],
                                                    "source": [
                                                        "wrap",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        430.06537306308746,
                                        237.9085042476654,
                                        78.0,
                                        26.0
                                    ],
                                    "style": "SubP_M1Base",
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        430.06537306308746,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        520.915049135685,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        520.915049135685,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        611.7647252082825,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az0_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            80.0,
                                            100.0,
                                            280.0,
                                            220.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        120.91031861305237,
                                                        29.0,
                                                        58.0,
                                                        22.0
                                                    ],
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
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        25.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        34.97757965326309,
                                                        75.0,
                                                        104.93273895978928,
                                                        22.0
                                                    ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        120.0,
                                                        220.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        35.0,
                                                        165.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        0
                                                    ],
                                                    "source": [
                                                        "in",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-1",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "wrap",
                                                        0
                                                    ],
                                                    "source": [
                                                        "plus",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "out",
                                                        0
                                                    ],
                                                    "source": [
                                                        "wrap",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        611.7647252082825,
                                        237.9085042476654,
                                        78.0,
                                        26.0
                                    ],
                                    "style": "SubP_M1Base",
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        611.7647252082825,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        702.61440128088,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        702.61440128088,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s Lup1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_6",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        794.1176721453667,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        794.1176721453667,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s RazValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_7",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        884.9673482179642,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        884.9673482179642,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s RupValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_8",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        975.8170242905617,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        975.8170242905617,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s LazValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "n0_9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        1066.6667003631592,
                                        284.96732926368713,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s0_9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1066.6667003631592,
                                        330.0653699040413,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "patching_rect": [
                                        247.71242612600327,
                                        379.0849792957306,
                                        160.0,
                                        27.0
                                    ],
                                    "text": "人物 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "route1",
                                    "maxclass": "newobj",
                                    "numinlets": 11,
                                    "numoutlets": 11,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        247.71242612600327,
                                        413.0719084739685,
                                        929.0,
                                        26.0
                                    ],
                                    "text": "route id active Raz Rup Laz Lup RazValid RupValid LazValid LupValid"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        247.71242612600327,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        338.56210219860077,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        338.3928539156914,
                                        549.6732199788094,
                                        95.53571337461472,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        430.06537306308746,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az1_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            80.0,
                                            100.0,
                                            280.0,
                                            220.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        120.91031861305237,
                                                        29.0,
                                                        58.0,
                                                        22.0
                                                    ],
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
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        25.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        34.97757965326309,
                                                        75.0,
                                                        104.93273895978928,
                                                        22.0
                                                    ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        120.0,
                                                        220.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        35.0,
                                                        165.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        0
                                                    ],
                                                    "source": [
                                                        "in",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-1",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "wrap",
                                                        0
                                                    ],
                                                    "source": [
                                                        "plus",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "out",
                                                        0
                                                    ],
                                                    "source": [
                                                        "wrap",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        430.06537306308746,
                                        458.16994911432266,
                                        78.0,
                                        26.0
                                    ],
                                    "style": "SubP_M1Base",
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        430.06537306308746,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        520.915049135685,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        520.915049135685,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        611.7647252082825,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az1_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            80.0,
                                            100.0,
                                            280.0,
                                            220.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        135.91031861305237,
                                                        44.0,
                                                        58.0,
                                                        22.0
                                                    ],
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
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        50.0,
                                                        40.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        49.97757965326309,
                                                        90.0,
                                                        104.93273895978928,
                                                        22.0
                                                    ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        50.0,
                                                        135.0,
                                                        220.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        50.0,
                                                        180.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        0
                                                    ],
                                                    "source": [
                                                        "in",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-1",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "wrap",
                                                        0
                                                    ],
                                                    "source": [
                                                        "plus",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "out",
                                                        0
                                                    ],
                                                    "source": [
                                                        "wrap",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        611.7647252082825,
                                        458.16994911432266,
                                        78.0,
                                        26.0
                                    ],
                                    "style": "SubP_M1Base",
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        611.7647252082825,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        702.61440128088,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        702.61440128088,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s Lup2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_6",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        794.1176721453667,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        794.1176721453667,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s RazValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_7",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        884.9673482179642,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        884.9673482179642,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s RupValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_8",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        975.8170242905617,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        975.8170242905617,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s LazValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "n1_9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        1066.6667003631592,
                                        505.2287741303444,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s1_9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1066.6667003631592,
                                        549.6732199788094,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "patching_rect": [
                                        247.71242612600327,
                                        598.6928293704987,
                                        160.0,
                                        27.0
                                    ],
                                    "text": "人物 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "route2",
                                    "maxclass": "newobj",
                                    "numinlets": 11,
                                    "numoutlets": 11,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        247.71242612600327,
                                        632.6797585487366,
                                        929.0,
                                        26.0
                                    ],
                                    "text": "route id active Raz Rup Laz Lup RazValid RupValid LazValid LupValid"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_0",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        247.71242612600327,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_1",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        338.56210219860077,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        338.1578915119171,
                                        769.9346648454666,
                                        89.90748155117035,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        430.06537306308746,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az2_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            80.0,
                                            100.0,
                                            280.0,
                                            220.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        120.91031861305237,
                                                        29.0,
                                                        58.0,
                                                        22.0
                                                    ],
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
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        25.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        34.97757965326309,
                                                        75.0,
                                                        104.93273895978928,
                                                        22.0
                                                    ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        120.0,
                                                        220.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        35.0,
                                                        165.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        0
                                                    ],
                                                    "source": [
                                                        "in",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-1",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "wrap",
                                                        0
                                                    ],
                                                    "source": [
                                                        "plus",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "out",
                                                        0
                                                    ],
                                                    "source": [
                                                        "wrap",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        430.06537306308746,
                                        677.7777991890907,
                                        78.0,
                                        26.0
                                    ],
                                    "style": "SubP_M1Base",
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        430.06537306308746,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        520.915049135685,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        520.915049135685,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        611.7647252082825,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "az2_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            80.0,
                                            100.0,
                                            280.0,
                                            220.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        120.91031861305237,
                                                        29.0,
                                                        58.0,
                                                        22.0
                                                    ],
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
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        25.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "plus",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        "float"
                                                    ],
                                                    "patching_rect": [
                                                        34.97757965326309,
                                                        75.0,
                                                        104.93273895978928,
                                                        22.0
                                                    ],
                                                    "text": "+ 90."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "wrap",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        35.0,
                                                        120.0,
                                                        220.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        35.0,
                                                        165.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        0
                                                    ],
                                                    "source": [
                                                        "in",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "plus",
                                                        1
                                                    ],
                                                    "source": [
                                                        "obj-1",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "wrap",
                                                        0
                                                    ],
                                                    "source": [
                                                        "plus",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "out",
                                                        0
                                                    ],
                                                    "source": [
                                                        "wrap",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        611.7647252082825,
                                        677.7777991890907,
                                        78.0,
                                        26.0
                                    ],
                                    "style": "SubP_M1Base",
                                    "text": "p azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        611.7647252082825,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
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
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        702.61440128088,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        702.61440128088,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s Lup3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_6",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        794.1176721453667,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        794.1176721453667,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s RazValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_7",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        884.9673482179642,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        884.9673482179642,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s RupValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_8",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        975.8170242905617,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_8",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        975.8170242905617,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s LazValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "n2_9",
                                    "maxclass": "number",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        "bang"
                                    ],
                                    "parameter_enable": 0,
                                    "patching_rect": [
                                        1066.6667003631592,
                                        724.8366242051125,
                                        77.0,
                                        26.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "s2_9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1066.6667003631592,
                                        769.9346648454666,
                                        86.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s LupValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "osc-mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        52.0,
                                        4.75,
                                        180.00000536441803,
                                        26.0
                                    ],
                                    "style": "R_M1Base",
                                    "text": "r performance_test_mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "osc-enable",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        52.25,
                                        45.5,
                                        35.0,
                                        26.0
                                    ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "osc-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        52.0,
                                        89.0,
                                        62.0,
                                        26.0
                                    ],
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        95.0,
                                        45.25,
                                        113.31057453155518,
                                        26.0
                                    ],
                                    "text": "udpreceive 9010"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_2",
                                        0
                                    ],
                                    "source": [
                                        "az0_2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_4",
                                        0
                                    ],
                                    "source": [
                                        "az0_4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_2",
                                        0
                                    ],
                                    "source": [
                                        "az1_2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_4",
                                        0
                                    ],
                                    "source": [
                                        "az1_4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_2",
                                        0
                                    ],
                                    "source": [
                                        "az2_2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_4",
                                        0
                                    ],
                                    "source": [
                                        "az2_4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "route0",
                                        0
                                    ],
                                    "midpoints": [
                                        61.5,
                                        189.0,
                                        257.21242612600327,
                                        189.0
                                    ],
                                    "source": [
                                        "js",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "route1",
                                        0
                                    ],
                                    "midpoints": [
                                        130.0,
                                        408.0,
                                        257.21242612600327,
                                        408.0
                                    ],
                                    "source": [
                                        "js",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "route2",
                                        0
                                    ],
                                    "midpoints": [
                                        198.5,
                                        627.0,
                                        257.21242612600327,
                                        627.0
                                    ],
                                    "source": [
                                        "js",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_1",
                                        0
                                    ],
                                    "source": [
                                        "n0_1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_2",
                                        0
                                    ],
                                    "source": [
                                        "n0_2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_3",
                                        0
                                    ],
                                    "source": [
                                        "n0_3",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_4",
                                        0
                                    ],
                                    "source": [
                                        "n0_4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_5",
                                        0
                                    ],
                                    "source": [
                                        "n0_5",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_6",
                                        0
                                    ],
                                    "source": [
                                        "n0_6",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_7",
                                        0
                                    ],
                                    "source": [
                                        "n0_7",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_8",
                                        0
                                    ],
                                    "source": [
                                        "n0_8",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s0_9",
                                        0
                                    ],
                                    "source": [
                                        "n0_9",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_1",
                                        0
                                    ],
                                    "source": [
                                        "n1_1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_2",
                                        0
                                    ],
                                    "source": [
                                        "n1_2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_3",
                                        0
                                    ],
                                    "source": [
                                        "n1_3",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_4",
                                        0
                                    ],
                                    "source": [
                                        "n1_4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_5",
                                        0
                                    ],
                                    "source": [
                                        "n1_5",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_6",
                                        0
                                    ],
                                    "source": [
                                        "n1_6",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_7",
                                        0
                                    ],
                                    "source": [
                                        "n1_7",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_8",
                                        0
                                    ],
                                    "source": [
                                        "n1_8",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s1_9",
                                        0
                                    ],
                                    "source": [
                                        "n1_9",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_1",
                                        0
                                    ],
                                    "source": [
                                        "n2_1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_2",
                                        0
                                    ],
                                    "source": [
                                        "n2_2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_3",
                                        0
                                    ],
                                    "source": [
                                        "n2_3",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_4",
                                        0
                                    ],
                                    "source": [
                                        "n2_4",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_5",
                                        0
                                    ],
                                    "source": [
                                        "n2_5",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_6",
                                        0
                                    ],
                                    "source": [
                                        "n2_6",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_7",
                                        0
                                    ],
                                    "source": [
                                        "n2_7",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_8",
                                        0
                                    ],
                                    "source": [
                                        "n2_8",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "s2_9",
                                        0
                                    ],
                                    "source": [
                                        "n2_9",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "osc-gate",
                                        1
                                    ],
                                    "source": [
                                        "obj-1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "osc-gate",
                                        0
                                    ],
                                    "source": [
                                        "osc-enable",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "js",
                                        0
                                    ],
                                    "source": [
                                        "osc-gate",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "osc-enable",
                                        0
                                    ],
                                    "source": [
                                        "osc-mode",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "az0_2",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "az0_4",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        4
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_0",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_1",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_3",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_5",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        5
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_6",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        6
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_7",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        7
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_8",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        8
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n0_9",
                                        0
                                    ],
                                    "source": [
                                        "route0",
                                        9
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "az1_2",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "az1_4",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        4
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_0",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_1",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_3",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_5",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        5
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_6",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        6
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_7",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        7
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_8",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        8
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n1_9",
                                        0
                                    ],
                                    "source": [
                                        "route1",
                                        9
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "az2_2",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        2
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "az2_4",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        4
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_0",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_1",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_3",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_5",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        5
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_6",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        6
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_7",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        7
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_8",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        8
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "n2_9",
                                        0
                                    ],
                                    "source": [
                                        "route2",
                                        9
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
                                        "color": [
                                            0.172137149796092,
                                            0.172137100044002,
                                            0.172137113045018,
                                            1
                                        ],
                                        "color1": [
                                            0.172137149796092,
                                            0.172137100044002,
                                            0.172137113045018,
                                            1
                                        ],
                                        "color2": [
                                            0.172137149796092,
                                            0.172137100044002,
                                            0.172137113045018,
                                            1
                                        ],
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
                                        0.662745098039216,
                                        0.529411764705882,
                                        0.309803921568627,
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
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [
                                        0.654901960784314,
                                        0.866666666666667,
                                        0.788235294117647,
                                        1.0
                                    ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [
                                        0.709803921568627,
                                        0.694117647058824,
                                        0.643137254901961,
                                        1.0
                                    ],
                                    "bgcolor": [
                                        0.952941176470588,
                                        0.717647058823529,
                                        0.552941176470588,
                                        1.0
                                    ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SubP_M1Base",
                                "default": {
                                    "bgcolor": [
                                        0.674509803921569,
                                        0.643137254901961,
                                        0.772549019607843,
                                        1.0
                                    ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "js_M1Base",
                                "default": {
                                    "bgcolor": [
                                        0.662745098039216,
                                        0.709803921568627,
                                        0.870588235294118,
                                        1.0
                                    ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ]
                    },
                    "patching_rect": [
                        361.8992247581482,
                        16.23255705833435,
                        120.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p oscfrompython"
                }
            },
            {
                "box": {
                    "id": "obj-17",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 0,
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
                            1118.0,
                            152.0,
                            440.0,
                            260.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "style": "M1_Base",
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        56.313990354537964,
                                        251.16279458999634,
                                        55.0,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s record"
                                }
                            },
                            {
                                "box": {
                                    "id": "voice-experience",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        196.2457239627838,
                                        251.16279458999634,
                                        80.09950122237206,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s experience"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        330.2325632572174,
                                        182.88736295700073,
                                        126.35659110546112,
                                        26.0
                                    ],
                                    "text": "route /consent"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        330.2325632572174,
                                        251.16279458999634,
                                        73.25581508874893,
                                        26.0
                                    ],
                                    "style": "S_M1Base",
                                    "text": "s consent"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        196.2457239627838,
                                        182.88736295700073,
                                        115.35835599899292,
                                        26.0
                                    ],
                                    "text": "route /experience"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        56.313990354537964,
                                        180.88736295700073,
                                        90.78497838973999,
                                        26.0
                                    ],
                                    "text": "route /record"
                                }
                            },
                            {
                                "box": {
                                    "id": "ctrl-mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        56.313990354537964,
                                        15.262798070907593,
                                        165.52900195121765,
                                        26.0
                                    ],
                                    "style": "R_M1Base",
                                    "text": "r performance_test_mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "ctrl-enable",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        56.313990354537964,
                                        58.26620888710022,
                                        35.0,
                                        22.0
                                    ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ctrl-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        56.201551258563995,
                                        117.06484055519104,
                                        62.115849912166595,
                                        26.0
                                    ],
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        99.31740117073059,
                                        54.26620888710022,
                                        104.09555792808533,
                                        26.0
                                    ],
                                    "text": "udpreceive 9000"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "ctrl-gate",
                                        0
                                    ],
                                    "source": [
                                        "ctrl-enable",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-2",
                                        0
                                    ],
                                    "midpoints": [
                                        65.701551258564,
                                        165.0,
                                        339.7325632572174,
                                        165.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "ctrl-gate",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-3",
                                        0
                                    ],
                                    "order": 2,
                                    "source": [
                                        "ctrl-gate",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-7",
                                        0
                                    ],
                                    "midpoints": [
                                        65.701551258564,
                                        169.11939013004303,
                                        205.7457239627838,
                                        169.11939013004303
                                    ],
                                    "order": 1,
                                    "source": [
                                        "ctrl-gate",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "ctrl-enable",
                                        0
                                    ],
                                    "source": [
                                        "ctrl-mode",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "ctrl-gate",
                                        1
                                    ],
                                    "source": [
                                        "obj-1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-5",
                                        0
                                    ],
                                    "source": [
                                        "obj-2",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-4",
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
                                        "voice-experience",
                                        0
                                    ],
                                    "source": [
                                        "obj-7",
                                        0
                                    ]
                                }
                            }
                        ],
                        "styles": [
                            {
                                "name": "InOut_M1Base",
                                "parentstyle": "",
                                "multi": 0
                            },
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
                                        "color": [
                                            0.172137149796092,
                                            0.172137100044002,
                                            0.172137113045018,
                                            1
                                        ],
                                        "color1": [
                                            0.172137149796092,
                                            0.172137100044002,
                                            0.172137113045018,
                                            1
                                        ],
                                        "color2": [
                                            0.172137149796092,
                                            0.172137100044002,
                                            0.172137113045018,
                                            1
                                        ],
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
                                        0.662745098039216,
                                        0.529411764705882,
                                        0.309803921568627,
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
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [
                                        0.654901960784314,
                                        0.866666666666667,
                                        0.788235294117647,
                                        1.0
                                    ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [
                                        0.709803921568627,
                                        0.694117647058824,
                                        0.643137254901961,
                                        1.0
                                    ],
                                    "bgcolor": [
                                        0.952941176470588,
                                        0.717647058823529,
                                        0.552941176470588,
                                        1.0
                                    ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ],
                        "bgcolor": [
                            0.945098039215686,
                            0.929411764705882,
                            0.890196078431372,
                            1.0
                        ]
                    },
                    "patching_rect": [
                        365.0,
                        86.0,
                        220.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "locked_bgcolor": [
                            0.945098039215686,
                            0.929411764705882,
                            0.890196078431372,
                            1.0
                        ],
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p oscfromtablet"
                }
            },
            {
                "box": {
                    "id": "obj-52",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        1156.5934631228447,
                        28.57142996788025,
                        100.5,
                        26.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "obj-58",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1157.1980409622192,
                        124.175830245018,
                        245.5,
                        26.0
                    ],
                    "text": "loadmess /source/*/aperture 10"
                }
            },
            {
                "box": {
                    "id": "voice-record-state",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        365.0,
                        183.41708958148956,
                        24.0,
                        24.0
                    ]
                }
            },
            {
                "box": {
                    "id": "voice-record-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        397.23500019311905,
                        183.41012769937515,
                        69.0,
                        24.0
                    ],
                    "text": "RECORD"
                }
            },
            {
                "box": {
                    "id": "obj-41",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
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
                            130.0,
                            134.0,
                            540.0,
                            390.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "style": "M1_Base",
                        "boxes": [
                            {
                                "box": {
                                    "id": "raw-container",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        358.0,
                                        100.0,
                                        145.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "dirtypatcher": 1,
                                        "embed": 0,
                                        "externalfiles": 0,
                                        "maintrack": -1,
                                        "parameter_enable": 0,
                                        "parameter_mappable": 0,
                                        "resamplefiles": 0,
                                        "ringmaster": -1,
                                        "savegui": 0,
                                        "snaprate": 1000.0,
                                        "verbose": 1
                                    },
                                    "text": "mubu voiceRaw"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Microphone signal",
                                    "id": "obj-1",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        35.0,
                                        42.0,
                                        30.0,
                                        30.0
                                    ]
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
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        217.0,
                                        42.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        35.0,
                                        166.0,
                                        325.0,
                                        22.0
                                    ],
                                    "saved_object_attributes": {
                                        "verbose": 1
                                    },
                                    "text": "mubu.record~ 1 voiceRaw audio @predef 1 @maxsize 10s"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-8",
                                    "linecount": 2,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        217.0,
                                        100.0,
                                        59.0,
                                        22.0
                                    ],
                                    "text": "record $1"
                                }
                            },
                            {
                                "box": {
                                    "comment": "MuBu recording finished",
                                    "id": "record-done",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        350.0,
                                        222.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-2",
                                        0
                                    ],
                                    "source": [
                                        "obj-1",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "record-done",
                                        0
                                    ],
                                    "source": [
                                        "obj-2",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-8",
                                        0
                                    ],
                                    "source": [
                                        "obj-24",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-2",
                                        0
                                    ],
                                    "source": [
                                        "obj-8",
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
                                        0.662745098039216,
                                        0.529411764705882,
                                        0.309803921568627,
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
                    },
                    "patching_rect": [
                        368.4848232269287,
                        319.39391750097275,
                        117.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p muburecord"
                }
            },
            {
                "box": {
                    "id": "voice-speech-analysis",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 0,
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
                            134.0,
                            134.0,
                            735.0,
                            375.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "style": "M1_Base",
                        "boxes": [
                            {
                                "box": {
                                    "id": "analysis-title",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        26.0,
                                        17.0,
                                        350.0,
                                        24.0
                                    ],
                                    "text": "SPEECH ANALYSIS  |  SILERO VAD"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Recording state",
                                    "id": "record-in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        26.0,
                                        64.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "MuBu recording finished",
                                    "id": "done-in",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        170.0,
                                        64.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "control-record",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        26.0,
                                        113.0,
                                        110.0,
                                        26.0
                                    ],
                                    "text": "prepend record"
                                }
                            },
                            {
                                "box": {
                                    "id": "control-done",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        170.0,
                                        113.0,
                                        160.0,
                                        26.0
                                    ],
                                    "text": "prepend recorder_done"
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
                                        352.0,
                                        70.0,
                                        98.0,
                                        26.0
                                    ],
                                    "text": "r experience"
                                }
                            },
                            {
                                "box": {
                                    "id": "control-experience",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        352.0,
                                        113.0,
                                        144.0,
                                        26.0
                                    ],
                                    "text": "prepend experience"
                                }
                            },
                            {
                                "box": {
                                    "filename": "speech_clip.js",
                                    "id": "clip",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        26.0,
                                        172.0,
                                        150.0,
                                        26.0
                                    ],
                                    "saved_object_attributes": {
                                        "parameter_enable": 0
                                    },
                                    "text": "v8 speech_clip.js",
                                    "textfile": {
                                        "filename": "speech_clip.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "vad-node",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        26.0,
                                        241.0,
                                        407.0,
                                        26.0
                                    ],
                                    "saved_object_attributes": {
                                        "autostart": 1,
                                        "defer": 1,
                                        "node_bin_path": "",
                                        "npm_bin_path": "",
                                        "watch": 0
                                    },
                                    "text": "node.script speech_vad_node.js @autostart 1 @defer 1",
                                    "textfile": {
                                        "filename": "speech_vad_node.js",
                                        "flags": 0,
                                        "embed": 0,
                                        "autowatch": 1
                                    }
                                }
                            },
                            {
                                "box": {
                                    "id": "memory-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        206.0,
                                        173.0,
                                        410.0,
                                        24.0
                                    ],
                                    "text": "PCM in memory; original-rate speech clip goes to voiceDB"
                                }
                            },
                            {
                                "box": {
                                    "id": "worker-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        26.0,
                                        276.0,
                                        420.0,
                                        24.0
                                    ],
                                    "text": "Python returns source-frame speech boundaries"
                                }
                            },
                            {
                                "box": {
                                    "id": "query-link",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        346.0,
                                        303.0,
                                        250.0,
                                        24.0
                                    ],
                                    "text": "切り出し済みの PCM を検索へ送る"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "vad-node",
                                        0
                                    ],
                                    "source": [
                                        "clip",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "clip",
                                        0
                                    ],
                                    "source": [
                                        "control-done",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "clip",
                                        0
                                    ],
                                    "source": [
                                        "control-experience",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "clip",
                                        0
                                    ],
                                    "source": [
                                        "control-record",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "control-done",
                                        0
                                    ],
                                    "source": [
                                        "done-in",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "control-experience",
                                        0
                                    ],
                                    "source": [
                                        "experience",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "control-record",
                                        0
                                    ],
                                    "source": [
                                        "record-in",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "clip",
                                        0
                                    ],
                                    "midpoints": [
                                        14.0,
                                        275.0,
                                        14.0,
                                        159.0,
                                        35.5,
                                        159.0
                                    ],
                                    "source": [
                                        "vad-node",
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
                                        0.662745098039216,
                                        0.529411764705882,
                                        0.309803921568627,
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
                    },
                    "patching_rect": [
                        506.23500019311905,
                        319.39391750097275,
                        132.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p speech_analysis"
                }
            },
            {
                "box": {
                    "id": "voice-archive-manager",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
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
                            134.0,
                            134.0,
                            682.0,
                            836.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "comment": "Record 0/1",
                                    "id": "obj-3",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "int"
                                    ],
                                    "patching_rect": [
                                        240.0,
                                        52.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-6",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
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
                                            787.0,
                                            84.0,
                                            682.0,
                                            836.0
                                        ],
                                        "gridsize": [
                                            15.0,
                                            15.0
                                        ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 15.0,
                                                    "id": "obj-1",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [
                                                        24.0,
                                                        8.0,
                                                        560.0,
                                                        24.0
                                                    ],
                                                    "text": "ARCHIVE SAVE  |  OSC consent and TEST preference"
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
                                                    "outlettype": [
                                                        "int"
                                                    ],
                                                    "patching_rect": [
                                                        24.0,
                                                        54.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        180.0,
                                                        54.0,
                                                        122.0,
                                                        22.0
                                                    ],
                                                    "text": "r consent"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        336.0,
                                                        54.0,
                                                        120.0,
                                                        22.0
                                                    ],
                                                    "text": "r experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        492.0,
                                                        54.0,
                                                        125.0,
                                                        22.0
                                                    ],
                                                    "text": "r speech_clip_ready"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        24.0,
                                                        100.0,
                                                        135.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend record"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        180.0,
                                                        100.0,
                                                        135.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend consent"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        336.0,
                                                        100.0,
                                                        135.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-10",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        492.0,
                                                        100.0,
                                                        135.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend speech_ready"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        24.0,
                                                        235.0,
                                                        190.0,
                                                        22.0
                                                    ],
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
                                                    "patching_rect": [
                                                        24.0,
                                                        273.0,
                                                        130.0,
                                                        20.0
                                                    ],
                                                    "text": "Save clip"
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
                                                    "patching_rect": [
                                                        24.0,
                                                        300.0,
                                                        30.0,
                                                        30.0
                                                    ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "test-mode-receive",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        180.0,
                                                        146.0,
                                                        165.0,
                                                        22.0
                                                    ],
                                                    "text": "r performance_test_mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "test-mode-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        180.0,
                                                        184.0,
                                                        139.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend testmode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "test-save-receive",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        365.0,
                                                        146.0,
                                                        167.0,
                                                        22.0
                                                    ],
                                                    "text": "r m1_test_archive_save"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "test-save-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [
                                                        ""
                                                    ],
                                                    "patching_rect": [
                                                        365.0,
                                                        184.0,
                                                        171.0,
                                                        22.0
                                                    ],
                                                    "text": "prepend test_archive_save"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-10",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-14",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-12",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-7",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-2",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-8",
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
                                                        "obj-9",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-4",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-10",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-5",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-7",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-8",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "obj-9",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "test-mode-message",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "test-mode-message",
                                                        0
                                                    ],
                                                    "source": [
                                                        "test-mode-receive",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "obj-12",
                                                        0
                                                    ],
                                                    "source": [
                                                        "test-save-message",
                                                        0
                                                    ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [
                                                        "test-save-message",
                                                        0
                                                    ],
                                                    "source": [
                                                        "test-save-receive",
                                                        0
                                                    ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [
                                        240.0,
                                        110.0,
                                        730.0,
                                        22.0
                                    ],
                                    "text": "p archive_session"
                                }
                            },
                            {
                                "box": {
                                    "id": "clip-write",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        24.0,
                                        205.0,
                                        150.0,
                                        22.0
                                    ],
                                    "text": "s speech_clip_write"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "id": "heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        26.0,
                                        16.0,
                                        245.0,
                                        24.0
                                    ],
                                    "text": "録音保存・過去音声の管理"
                                }
                            },
                            {
                                "box": {
                                    "id": "consent-note",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        26.0,
                                        40.0,
                                        385.0,
                                        24.0
                                    ],
                                    "text": "保存の同意と連番は左。過去録音の分析・読込は右。"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-6",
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
                                        "clip-write",
                                        0
                                    ],
                                    "source": [
                                        "obj-6",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        362.23500019311905,
                        470.3029980659485,
                        139.0,
                        26.0
                    ],
                    "style": "SubP_M1Base",
                    "text": "p archive_manager"
                }
            },
            {
                "box": {
                    "id": "voice-playback",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 6,
                    "outlettype": [
                        "multichannelsignal",
                        "multichannelsignal",
                        "multichannelsignal",
                        "multichannelsignal",
                        "multichannelsignal",
                        "multichannelsignal"
                    ],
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
                            -434.0,
                            199.0,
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
                                    "id": "controls-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        34.0,
                                        27.0,
                                        235.0,
                                        27.0
                                    ],
                                    "text": "SHARED GRAIN SETTINGS"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        146.909095287323,
                                        53.45454704761505,
                                        117.09091258049011,
                                        26.0
                                    ],
                                    "text": "r duration_num"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        34.18181920051575,
                                        134.0,
                                        101.8181848526001,
                                        26.0
                                    ],
                                    "text": "s granu_dur"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        428.000012755394,
                                        59.2727290391922,
                                        105.45454859733582,
                                        26.0
                                    ],
                                    "text": "r period_num"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-99",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        314.90910029411316,
                                        134.0,
                                        129.81818568706512,
                                        26.0
                                    ],
                                    "text": "s granu_period"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "normalize-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        670.0,
                                        27.0,
                                        391.0,
                                        27.0
                                    ],
                                    "text": "GAIN COMPENSATION BY NUMBER OF PLAYING HANDS"
                                }
                            },
                            {
                                "box": {
                                    "id": "playing-hands",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        670.0,
                                        165.0,
                                        718.0,
                                        26.0
                                    ],
                                    "text": "pak 0 0 0 0 0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "count-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        670.0,
                                        80.0,
                                        380.0,
                                        26.0
                                    ],
                                    "text": "expr 1./sqrt(max(1\\,$i1 + $i2 + $i3 + $i4 + $i5 + $i6))"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-130",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        1070.0,
                                        80.0,
                                        71.0,
                                        43.0
                                    ],
                                    "text": "pack 0. 300"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-133",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [
                                        "signal",
                                        "bang"
                                    ],
                                    "patching_rect": [
                                        1160.0,
                                        80.0,
                                        34.0,
                                        43.0
                                    ],
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-135",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1225.0,
                                        80.0,
                                        86.0,
                                        43.0
                                    ],
                                    "text": "s~ gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "p1-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        36.0,
                                        245.0,
                                        130.0,
                                        27.0
                                    ],
                                    "text": "PLAYER 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-assign",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 6,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        36.000001072883606,
                                        281.0,
                                        431.0,
                                        43.0
                                    ],
                                    "text": "player_assign bodyactive1 Laz1 LazValid1 Lup1 LupValid1 Raz1 RazValid1 Rup1 RupValid1"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-left-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        36.0,
                                        351.0,
                                        110.0,
                                        24.0
                                    ],
                                    "text": "LEFT HAND"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-left-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        35.83333247900009,
                                        385.0,
                                        167.4999960064888,
                                        26.0
                                    ],
                                    "text": "player_granular"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-left-azimuth-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        21.0,
                                        451.351351082325,
                                        130.1666675209999,
                                        26.0
                                    ],
                                    "text": "s p1_left_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-right-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        251.0,
                                        351.0,
                                        110.0,
                                        24.0
                                    ],
                                    "text": "RIGHT HAND"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-right-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        251.0,
                                        385.0,
                                        160.0,
                                        26.0
                                    ],
                                    "text": "player_granular"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-right-azimuth-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        251.0,
                                        440.0,
                                        142.0,
                                        26.0
                                    ],
                                    "text": "s p1_right_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-pair",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        132.0,
                                        498.0,
                                        215.0,
                                        26.0
                                    ],
                                    "text": "mc.combine~ 2 @chans 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-gain-control",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        286.1851751804352,
                                        527.6470808386803,
                                        161.481476187706,
                                        26.0
                                    ],
                                    "text": "r~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        131.85184752941132,
                                        564.1481288671494,
                                        173.33332765102386,
                                        26.0
                                    ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "channels": 2,
                                    "id": "obj-146",
                                    "lastchannelcount": 2,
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
                                        131.85184752941132,
                                        588.1481288671494,
                                        112.0,
                                        104.0
                                    ],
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
                                    "id": "p1-split",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "multichannelsignal",
                                        "multichannelsignal",
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        131.85184752941132,
                                        715.5555320978165,
                                        215.29630494117737,
                                        26.0
                                    ],
                                    "text": "mc.separate~ 1 1"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 left",
                                    "id": "p1-left-out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        132.0,
                                        757.7586604356766,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 right",
                                    "id": "p1-right-out",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        230.0,
                                        761.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "p2-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        515.0,
                                        245.0,
                                        130.0,
                                        27.0
                                    ],
                                    "text": "PLAYER 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-assign",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 6,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        515.2941391468048,
                                        281.0,
                                        415.8823702931404,
                                        43.0
                                    ],
                                    "text": "player_assign bodyactive2 Laz2 LazValid2 Lup2 LupValid2 Raz2 RazValid2 Rup2 RupValid2"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-left-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        515.0,
                                        351.0,
                                        110.0,
                                        24.0
                                    ],
                                    "text": "LEFT HAND"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-left-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        515.0,
                                        385.0,
                                        160.0,
                                        26.0
                                    ],
                                    "text": "player_granular"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-left-azimuth-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        515.2941391468048,
                                        440.0,
                                        140.0000058412552,
                                        26.0
                                    ],
                                    "text": "s p2_left_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-right-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        730.0,
                                        351.0,
                                        110.0,
                                        24.0
                                    ],
                                    "text": "RIGHT HAND"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-right-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        730.0,
                                        385.0,
                                        160.0,
                                        26.0
                                    ],
                                    "text": "player_granular"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-right-azimuth-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        730.0000304579735,
                                        440.0,
                                        144.11765307188034,
                                        26.0
                                    ],
                                    "text": "s p2_right_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-pair",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        611.1764960885048,
                                        494.0,
                                        298.82354187965393,
                                        26.0
                                    ],
                                    "text": "mc.combine~ 2 @chans 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-gain-control",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        732.3529717326164,
                                        527.6470808386803,
                                        163.52941858768463,
                                        26.0
                                    ],
                                    "text": "r~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        611.1764960885048,
                                        568.2353178262711,
                                        140.0,
                                        26.0
                                    ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "channels": 2,
                                    "id": "obj-105",
                                    "lastchannelcount": 2,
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
                                        611.0,
                                        596.4706131219864,
                                        112.0,
                                        104.0
                                    ],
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
                                    "id": "p2-split",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "multichannelsignal",
                                        "multichannelsignal",
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        611.0,
                                        712.0,
                                        215.0,
                                        26.0
                                    ],
                                    "text": "mc.separate~ 1 1"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 left",
                                    "id": "p2-left-out",
                                    "index": 3,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        611.0,
                                        761.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 right",
                                    "id": "p2-right-out",
                                    "index": 4,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        709.0,
                                        764.655212521553,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "p3-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        994.0,
                                        245.0,
                                        130.0,
                                        27.0
                                    ],
                                    "text": "PLAYER 3"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-assign",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 6,
                                    "outlettype": [
                                        "",
                                        "",
                                        "",
                                        "",
                                        "",
                                        ""
                                    ],
                                    "patching_rect": [
                                        994.0,
                                        281.0,
                                        424.0,
                                        43.0
                                    ],
                                    "text": "player_assign bodyactive3 Laz3 LazValid3 Lup3 LupValid3 Raz3 RazValid3 Rup3 RupValid3"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-left-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        994.0,
                                        351.0,
                                        110.0,
                                        24.0
                                    ],
                                    "text": "LEFT HAND"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-left-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        994.0,
                                        385.0,
                                        160.0,
                                        26.0
                                    ],
                                    "text": "player_granular"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-left-azimuth-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        994.0,
                                        440.0,
                                        142.0,
                                        26.0
                                    ],
                                    "text": "s p3_left_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-right-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1209.0,
                                        351.0,
                                        110.0,
                                        24.0
                                    ],
                                    "text": "RIGHT HAND"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-right-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        1209.0,
                                        385.0,
                                        160.0,
                                        26.0
                                    ],
                                    "text": "player_granular"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-right-azimuth-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1209.0,
                                        440.0,
                                        142.0,
                                        26.0
                                    ],
                                    "text": "s p3_right_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-pair",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        1090.0,
                                        494.0,
                                        215.0,
                                        26.0
                                    ],
                                    "text": "mc.combine~ 2 @chans 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-gain-control",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "signal"
                                    ],
                                    "patching_rect": [
                                        1244.0,
                                        518.0,
                                        161.0,
                                        26.0
                                    ],
                                    "text": "r~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        1090.0,
                                        541.0,
                                        140.0,
                                        26.0
                                    ],
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "channels": 2,
                                    "id": "obj-108",
                                    "lastchannelcount": 2,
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
                                        1090.0,
                                        579.0,
                                        112.0,
                                        104.0
                                    ],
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
                                    "id": "p3-split",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [
                                        "multichannelsignal",
                                        "multichannelsignal",
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        1090.0,
                                        712.0,
                                        215.0,
                                        26.0
                                    ],
                                    "text": "mc.separate~ 1 1"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 left",
                                    "id": "p3-left-out",
                                    "index": 5,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1090.0,
                                        761.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 right",
                                    "id": "p3-right-out",
                                    "index": 6,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1188.0,
                                        764.655212521553,
                                        30.0,
                                        30.0
                                    ]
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
                                    "id": "layout-settings",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        29.090909957885742,
                                        14.1818186044693,
                                        548.0,
                                        157.0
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
                                    "id": "layout-compensation",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        652.0,
                                        14.0,
                                        782.0,
                                        183.0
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
                                    "id": "layout-p1",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        21.0,
                                        235.0,
                                        457.0,
                                        570.0
                                    ],
                                    "proportion": 0.5,
                                    "rounded": 10
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontsize": 12.0,
                                    "id": "layout-p1-gain",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        254.81480646133423,
                                        621.0,
                                        116.0,
                                        24.0
                                    ],
                                    "text": "PLAYER GAIN"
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
                                    "id": "layout-p2",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        500.0,
                                        235.0,
                                        457.0,
                                        570.0
                                    ],
                                    "proportion": 0.5,
                                    "rounded": 10
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontsize": 12.0,
                                    "id": "layout-p2-gain",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        737.647089600563,
                                        608.8235548138618,
                                        116.0,
                                        24.0
                                    ],
                                    "text": "PLAYER GAIN"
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
                                    "id": "layout-p3",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        979.0,
                                        235.0,
                                        457.0,
                                        570.0
                                    ],
                                    "proportion": 0.5,
                                    "rounded": 10
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontsize": 12.0,
                                    "id": "layout-p3-gain",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1216.0,
                                        584.0,
                                        116.0,
                                        24.0
                                    ],
                                    "text": "PLAYER GAIN"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-130",
                                        0
                                    ],
                                    "source": [
                                        "count-gain",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-12",
                                        0
                                    ],
                                    "source": [
                                        "obj-1",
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
                                        "p2-split",
                                        0
                                    ],
                                    "source": [
                                        "obj-105",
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
                                        "p3-split",
                                        0
                                    ],
                                    "source": [
                                        "obj-108",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-133",
                                        0
                                    ],
                                    "source": [
                                        "obj-130",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-135",
                                        0
                                    ],
                                    "source": [
                                        "obj-133",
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
                                        "p1-split",
                                        0
                                    ],
                                    "source": [
                                        "obj-146",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "obj-99",
                                        0
                                    ],
                                    "source": [
                                        "obj-2",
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
                                        "p1-left-azimuth-send",
                                        0
                                    ],
                                    "midpoints": [
                                        45.500001072883606,
                                        332.0,
                                        28.0,
                                        332.0,
                                        28.0,
                                        429.0,
                                        30.5,
                                        429.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p1-assign",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p1-left-voice",
                                        2
                                    ],
                                    "source": [
                                        "p1-assign",
                                        2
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
                                        "p1-left-voice",
                                        1
                                    ],
                                    "midpoints": [
                                        127.90000107288361,
                                        373.0,
                                        119.58333048224449,
                                        373.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p1-assign",
                                        1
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
                                        "p1-left-voice",
                                        0
                                    ],
                                    "midpoints": [
                                        45.500001072883606,
                                        366.0,
                                        45.33333247900009,
                                        366.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p1-assign",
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
                                        "p1-right-azimuth-send",
                                        0
                                    ],
                                    "midpoints": [
                                        292.7000010728836,
                                        332.0,
                                        243.0,
                                        332.0,
                                        243.0,
                                        429.0,
                                        260.5,
                                        429.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p1-assign",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p1-right-voice",
                                        2
                                    ],
                                    "source": [
                                        "p1-assign",
                                        5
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
                                        "p1-right-voice",
                                        1
                                    ],
                                    "midpoints": [
                                        375.10000107288363,
                                        373.0,
                                        331.0,
                                        373.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p1-assign",
                                        4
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
                                        "p1-right-voice",
                                        0
                                    ],
                                    "midpoints": [
                                        292.7000010728836,
                                        366.0,
                                        260.5,
                                        366.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p1-assign",
                                        3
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
                                        "playing-hands",
                                        1
                                    ],
                                    "midpoints": [
                                        375.10000107288363,
                                        342.0,
                                        425.0,
                                        342.0,
                                        425.0,
                                        205.0,
                                        819.3,
                                        205.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p1-assign",
                                        4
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
                                        "playing-hands",
                                        0
                                    ],
                                    "midpoints": [
                                        127.90000107288361,
                                        342.0,
                                        210.0,
                                        342.0,
                                        210.0,
                                        200.0,
                                        679.5,
                                        200.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p1-assign",
                                        1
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
                                        "obj-146",
                                        0
                                    ],
                                    "source": [
                                        "p1-gain",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p1-gain",
                                        1
                                    ],
                                    "source": [
                                        "p1-gain-control",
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
                                        "p1-pair",
                                        0
                                    ],
                                    "midpoints": [
                                        45.33333247900009,
                                        417.0,
                                        211.0,
                                        417.0,
                                        211.0,
                                        482.0
                                    ],
                                    "source": [
                                        "p1-left-voice",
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
                                        "p1-gain",
                                        0
                                    ],
                                    "source": [
                                        "p1-pair",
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
                                        "p1-pair",
                                        1
                                    ],
                                    "midpoints": [
                                        260.5,
                                        417.0,
                                        426.0,
                                        417.0,
                                        426.0,
                                        482.0
                                    ],
                                    "source": [
                                        "p1-right-voice",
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
                                        "p1-left-out",
                                        0
                                    ],
                                    "source": [
                                        "p1-split",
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
                                        "p1-right-out",
                                        0
                                    ],
                                    "source": [
                                        "p1-split",
                                        1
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
                                        "p2-left-azimuth-send",
                                        0
                                    ],
                                    "midpoints": [
                                        524.7941391468048,
                                        332.0,
                                        507.0,
                                        332.0,
                                        507.0,
                                        429.0,
                                        524.7941391468048,
                                        429.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p2-assign",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p2-left-voice",
                                        2
                                    ],
                                    "source": [
                                        "p2-assign",
                                        2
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
                                        "p2-left-voice",
                                        1
                                    ],
                                    "midpoints": [
                                        604.1706132054329,
                                        373.0,
                                        595.0,
                                        373.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p2-assign",
                                        1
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
                                        "p2-left-voice",
                                        0
                                    ],
                                    "midpoints": [
                                        524.7941391468048,
                                        366.0,
                                        524.5,
                                        366.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p2-assign",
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
                                        "p2-right-azimuth-send",
                                        0
                                    ],
                                    "midpoints": [
                                        762.923561322689,
                                        332.0,
                                        722.0,
                                        332.0,
                                        722.0,
                                        429.0,
                                        739.5000304579735,
                                        429.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p2-assign",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p2-right-voice",
                                        2
                                    ],
                                    "source": [
                                        "p2-assign",
                                        5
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
                                        "p2-right-voice",
                                        1
                                    ],
                                    "midpoints": [
                                        842.3000353813171,
                                        373.0,
                                        810.0,
                                        373.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p2-assign",
                                        4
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
                                        "p2-right-voice",
                                        0
                                    ],
                                    "midpoints": [
                                        762.923561322689,
                                        366.0,
                                        739.5,
                                        366.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p2-assign",
                                        3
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
                                        "playing-hands",
                                        3
                                    ],
                                    "midpoints": [
                                        842.3000353813171,
                                        342.0,
                                        904.0,
                                        342.0,
                                        904.0,
                                        215.0,
                                        1098.9,
                                        215.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p2-assign",
                                        4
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
                                        "playing-hands",
                                        2
                                    ],
                                    "midpoints": [
                                        604.1706132054329,
                                        342.0,
                                        689.0,
                                        342.0,
                                        689.0,
                                        210.0,
                                        959.1,
                                        210.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p2-assign",
                                        1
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
                                        "obj-105",
                                        0
                                    ],
                                    "source": [
                                        "p2-gain",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p2-gain",
                                        1
                                    ],
                                    "source": [
                                        "p2-gain-control",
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
                                        "p2-pair",
                                        0
                                    ],
                                    "midpoints": [
                                        524.5,
                                        417.0,
                                        690.0,
                                        417.0,
                                        690.0,
                                        482.0
                                    ],
                                    "source": [
                                        "p2-left-voice",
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
                                        "p2-gain",
                                        0
                                    ],
                                    "source": [
                                        "p2-pair",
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
                                        "p2-pair",
                                        1
                                    ],
                                    "midpoints": [
                                        739.5,
                                        417.0,
                                        905.0,
                                        417.0,
                                        900.5000379681587,
                                        482.0
                                    ],
                                    "source": [
                                        "p2-right-voice",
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
                                        "p2-left-out",
                                        0
                                    ],
                                    "source": [
                                        "p2-split",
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
                                        "p2-right-out",
                                        0
                                    ],
                                    "source": [
                                        "p2-split",
                                        1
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
                                        "p3-left-azimuth-send",
                                        0
                                    ],
                                    "midpoints": [
                                        1003.5,
                                        332.0,
                                        986.0,
                                        332.0,
                                        986.0,
                                        429.0,
                                        1003.5,
                                        429.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p3-assign",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p3-left-voice",
                                        2
                                    ],
                                    "source": [
                                        "p3-assign",
                                        2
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
                                        "p3-left-voice",
                                        1
                                    ],
                                    "midpoints": [
                                        1084.5,
                                        373.0,
                                        1074.0,
                                        373.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p3-assign",
                                        1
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
                                        "p3-left-voice",
                                        0
                                    ],
                                    "midpoints": [
                                        1003.5,
                                        366.0,
                                        1003.5,
                                        366.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p3-assign",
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
                                        "p3-right-azimuth-send",
                                        0
                                    ],
                                    "midpoints": [
                                        1246.5,
                                        332.0,
                                        1201.0,
                                        332.0,
                                        1201.0,
                                        429.0,
                                        1218.5,
                                        429.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p3-assign",
                                        3
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p3-right-voice",
                                        2
                                    ],
                                    "source": [
                                        "p3-assign",
                                        5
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
                                        "p3-right-voice",
                                        1
                                    ],
                                    "midpoints": [
                                        1327.5,
                                        373.0,
                                        1289.0,
                                        373.0
                                    ],
                                    "order": 1,
                                    "source": [
                                        "p3-assign",
                                        4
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
                                        "p3-right-voice",
                                        0
                                    ],
                                    "midpoints": [
                                        1246.5,
                                        366.0,
                                        1218.5,
                                        366.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p3-assign",
                                        3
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
                                        "playing-hands",
                                        5
                                    ],
                                    "midpoints": [
                                        1327.5,
                                        342.0,
                                        1383.0,
                                        342.0,
                                        1383.0,
                                        225.0,
                                        1378.5,
                                        225.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p3-assign",
                                        4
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
                                        "playing-hands",
                                        4
                                    ],
                                    "midpoints": [
                                        1084.5,
                                        342.0,
                                        1168.0,
                                        342.0,
                                        1168.0,
                                        220.0,
                                        1238.7,
                                        220.0
                                    ],
                                    "order": 0,
                                    "source": [
                                        "p3-assign",
                                        1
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
                                        "obj-108",
                                        0
                                    ],
                                    "source": [
                                        "p3-gain",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "p3-gain",
                                        1
                                    ],
                                    "source": [
                                        "p3-gain-control",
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
                                        "p3-pair",
                                        0
                                    ],
                                    "midpoints": [
                                        1003.5,
                                        417.0,
                                        1169.0,
                                        417.0,
                                        1169.0,
                                        482.0
                                    ],
                                    "source": [
                                        "p3-left-voice",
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
                                        "p3-gain",
                                        0
                                    ],
                                    "source": [
                                        "p3-pair",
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
                                        "p3-pair",
                                        1
                                    ],
                                    "midpoints": [
                                        1218.5,
                                        417.0,
                                        1384.0,
                                        417.0,
                                        1384.0,
                                        482.0
                                    ],
                                    "source": [
                                        "p3-right-voice",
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
                                        "p3-left-out",
                                        0
                                    ],
                                    "source": [
                                        "p3-split",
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
                                        "p3-right-out",
                                        0
                                    ],
                                    "source": [
                                        "p3-split",
                                        1
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [
                                        "count-gain",
                                        0
                                    ],
                                    "midpoints": [
                                        679.5,
                                        193.0,
                                        646.0,
                                        193.0,
                                        646.0,
                                        68.0,
                                        679.5,
                                        68.0
                                    ],
                                    "source": [
                                        "playing-hands",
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
                    },
                    "patching_rect": [
                        1212.499988436699,
                        230.35714066028595,
                        260.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p playback"
                }
            },
            {
                "box": {
                    "id": "voice-spatial-mix",
                    "maxclass": "newobj",
                    "numinlets": 6,
                    "numoutlets": 2,
                    "outlettype": [
                        "multichannelsignal",
                        ""
                    ],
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
                            45.0,
                            85.0,
                            1270.0,
                            620.0
                        ],
                        "gridsize": [
                            15.0,
                            15.0
                        ],
                        "boxes": [
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        40.0,
                                        28.0,
                                        650.0,
                                        23.0
                                    ],
                                    "text": "SPAT5 AUDIO INPUTS"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-left-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        40.0,
                                        89.0,
                                        135.0,
                                        22.0
                                    ],
                                    "text": "1  P1 LEFT"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 left",
                                    "id": "p1-left-audio",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        121.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-left-azimuth",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        477.0,
                                        145.0,
                                        22.0
                                    ],
                                    "text": "r p1_left_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-left-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        525.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "prepend /source/1/azim"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-right-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        210.0,
                                        89.0,
                                        135.0,
                                        22.0
                                    ],
                                    "text": "2  P1 RIGHT"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P1 right",
                                    "id": "p1-right-audio",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        210.0,
                                        121.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-right-azimuth",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        210.0,
                                        477.0,
                                        145.0,
                                        22.0
                                    ],
                                    "text": "r p1_right_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p1-right-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        210.0,
                                        525.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "prepend /source/2/azim"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-left-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        380.0,
                                        89.0,
                                        135.0,
                                        22.0
                                    ],
                                    "text": "3  P2 LEFT"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 left",
                                    "id": "p2-left-audio",
                                    "index": 3,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        380.0,
                                        121.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-left-azimuth",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        380.0,
                                        477.0,
                                        145.0,
                                        22.0
                                    ],
                                    "text": "r p2_left_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-left-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        380.0,
                                        525.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "prepend /source/3/azim"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-right-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        550.0,
                                        89.0,
                                        135.0,
                                        22.0
                                    ],
                                    "text": "4  P2 RIGHT"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P2 right",
                                    "id": "p2-right-audio",
                                    "index": 4,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        550.0,
                                        121.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-right-azimuth",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        550.0,
                                        477.0,
                                        145.0,
                                        22.0
                                    ],
                                    "text": "r p2_right_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p2-right-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        550.0,
                                        525.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "prepend /source/4/azim"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-left-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        720.0,
                                        89.0,
                                        135.0,
                                        22.0
                                    ],
                                    "text": "5  P3 LEFT"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 left",
                                    "id": "p3-left-audio",
                                    "index": 5,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        720.0,
                                        121.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-left-azimuth",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        720.0,
                                        477.0,
                                        145.0,
                                        22.0
                                    ],
                                    "text": "r p3_left_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-left-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        720.0,
                                        525.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "prepend /source/5/azim"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-right-label",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        890.0,
                                        89.0,
                                        135.0,
                                        22.0
                                    ],
                                    "text": "6  P3 RIGHT"
                                }
                            },
                            {
                                "box": {
                                    "comment": "P3 right",
                                    "id": "p3-right-audio",
                                    "index": 6,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        890.0,
                                        121.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-right-azimuth",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        890.0,
                                        477.0,
                                        145.0,
                                        22.0
                                    ],
                                    "text": "r p3_right_azimuth"
                                }
                            },
                            {
                                "box": {
                                    "id": "p3-right-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        ""
                                    ],
                                    "patching_rect": [
                                        890.0,
                                        525.0,
                                        159.0,
                                        22.0
                                    ],
                                    "text": "prepend /source/6/azim"
                                }
                            },
                            {
                                "box": {
                                    "id": "combine",
                                    "maxclass": "newobj",
                                    "numinlets": 6,
                                    "numoutlets": 1,
                                    "outlettype": [
                                        "multichannelsignal"
                                    ],
                                    "patching_rect": [
                                        40.0,
                                        177.0,
                                        1020.0,
                                        22.0
                                    ],
                                    "text": "mc.pack~ 6"
                                }
                            },
                            {
                                "box": {
                                    "channels": 6,
                                    "id": "obj-157",
                                    "lastchannelcount": 6,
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
                                        40.0,
                                        217.0,
                                        130.0,
                                        111.0
                                    ],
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
                                    "comment": "12 source channels",
                                    "id": "audio-out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        40.0,
                                        351.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "Source azimuth messages",
                                    "id": "positions-out",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1060.0,
                                        568.0,
                                        30.0,
                                        30.0
                                    ]
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontsize": 12.0,
                                    "id": "layout-source-gain",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        186.0,
                                        219.0,
                                        195.0,
                                        23.0
                                    ],
                                    "text": "SPAT5 SOURCE GAIN"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontsize": 12.0,
                                    "id": "layout-audio-out",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        78.0,
                                        355.0,
                                        302.0,
                                        23.0
                                    ],
                                    "text": "6-CHANNEL AUDIO TO spat5.spat~"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 1,
                                    "fontsize": 14.0,
                                    "id": "layout-azimuth-heading",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        40.0,
                                        427.0,
                                        410.0,
                                        23.0
                                    ],
                                    "text": "SOURCE AZIMUTH MESSAGES"
                                }
                            },
                            {
                                "box": {
                                    "fontface": 0,
                                    "fontsize": 12.0,
                                    "id": "layout-position-out",
                                    "maxclass": "comment",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        1098.0,
                                        575.0,
                                        143.0,
                                        23.0
                                    ],
                                    "text": "TO spat5.oper"
                                }
                            },
                            {
                                "box": {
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
                                    "id": "layout-source-audio",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        20.0,
                                        13.0,
                                        1220.0,
                                        385.0
                                    ],
                                    "rounded": 10
                                }
                            },
                            {
                                "box": {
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
                                    "id": "layout-source-messages",
                                    "maxclass": "panel",
                                    "mode": 0,
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [
                                        20.0,
                                        413.0,
                                        1220.0,
                                        200.0
                                    ],
                                    "rounded": 10
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "color": [
                                        0.16,
                                        0.5,
                                        0.41,
                                        0.92
                                    ],
                                    "destination": [
                                        "obj-157",
                                        0
                                    ],
                                    "source": [
                                        "combine",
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
                                        "audio-out",
                                        0
                                    ],
                                    "source": [
                                        "obj-157",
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
                                        "combine",
                                        0
                                    ],
                                    "source": [
                                        "p1-left-audio",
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
                                        "positions-out",
                                        0
                                    ],
                                    "midpoints": [
                                        49.5,
                                        548.0,
                                        1069.5,
                                        548.0
                                    ],
                                    "source": [
                                        "p1-left-message",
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
                                        "combine",
                                        1
                                    ],
                                    "source": [
                                        "p1-right-audio",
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
                                        "positions-out",
                                        0
                                    ],
                                    "midpoints": [
                                        219.5,
                                        551.0,
                                        1069.5,
                                        551.0
                                    ],
                                    "source": [
                                        "p1-right-message",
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
                                        "combine",
                                        2
                                    ],
                                    "source": [
                                        "p2-left-audio",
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
                                        "positions-out",
                                        0
                                    ],
                                    "midpoints": [
                                        389.5,
                                        554.0,
                                        1069.5,
                                        554.0
                                    ],
                                    "source": [
                                        "p2-left-message",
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
                                        "combine",
                                        3
                                    ],
                                    "source": [
                                        "p2-right-audio",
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
                                        "positions-out",
                                        0
                                    ],
                                    "midpoints": [
                                        559.5,
                                        557.0,
                                        1069.5,
                                        557.0
                                    ],
                                    "source": [
                                        "p2-right-message",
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
                                        "combine",
                                        4
                                    ],
                                    "source": [
                                        "p3-left-audio",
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
                                        "positions-out",
                                        0
                                    ],
                                    "midpoints": [
                                        729.5,
                                        560.0,
                                        1069.5,
                                        560.0
                                    ],
                                    "source": [
                                        "p3-left-message",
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
                                        "combine",
                                        5
                                    ],
                                    "source": [
                                        "p3-right-audio",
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
                                        "positions-out",
                                        0
                                    ],
                                    "midpoints": [
                                        899.5,
                                        563.0,
                                        1069.5,
                                        563.0
                                    ],
                                    "source": [
                                        "p3-right-message",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p1-left-azimuth",
                                        0
                                    ],
                                    "destination": [
                                        "p1-left-message",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p1-right-azimuth",
                                        0
                                    ],
                                    "destination": [
                                        "p1-right-message",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p2-left-azimuth",
                                        0
                                    ],
                                    "destination": [
                                        "p2-left-message",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p2-right-azimuth",
                                        0
                                    ],
                                    "destination": [
                                        "p2-right-message",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p3-left-azimuth",
                                        0
                                    ],
                                    "destination": [
                                        "p3-left-message",
                                        0
                                    ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [
                                        "p3-right-azimuth",
                                        0
                                    ],
                                    "destination": [
                                        "p3-right-message",
                                        0
                                    ]
                                }
                            }
                        ]
                    },
                    "patching_rect": [
                        1212.499988436699,
                        296.4285686016083,
                        260.0,
                        26.0
                    ],
                    "style": "SubP_M1Base",
                    "text": "p spat_sources"
                }
            },
            {
                "box": {
                    "id": "obj-19",
                    "lastchannelcount": 8,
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
                        1212.5,
                        572.0665489435196,
                        106.0,
                        132.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        232.0,
                        104.0,
                        120.0
                    ],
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
                    "attr": "edit_mode",
                    "id": "obj-25",
                    "maxclass": "attrui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        101.78571331501007,
                        29.714287757873535,
                        193.0,
                        26.0
                    ]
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
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        35.714285373687744,
                        177.0,
                        92.0,
                        23.0
                    ],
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
                    "outlettype": [
                        "list",
                        "float",
                        "float",
                        "float",
                        "float",
                        "list",
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        101.78571331501007,
                        67.21428740024567,
                        193.0,
                        95.0
                    ],
                    "setfilter": [
                        0,
                        2,
                        1,
                        0,
                        0,
                        185.7497100830078,
                        1.044811725616455,
                        0.917890608310699,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0,
                        0.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-22",
                    "maxclass": "spectroscope~",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        98.5,
                        266.0,
                        193.0,
                        112.0
                    ]
                }
            },
            {
                "box": {
                    "id": "obj-21",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        35.714285373687744,
                        418.0,
                        56.2499994635582,
                        26.0
                    ],
                    "text": "*~ 2."
                }
            },
            {
                "box": {
                    "id": "obj-9",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1633.333294391632,
                        772.566544175148,
                        172.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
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
                    "outlettype": [
                        "signal",
                        "signal",
                        "",
                        "float",
                        "list"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        35.714285373687744,
                        244.0,
                        48.0,
                        136.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        169.0,
                        232.0,
                        48.0,
                        120.0
                    ],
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
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [
                        "",
                        "",
                        "",
                        ""
                    ],
                    "patching_rect": [
                        1212.5,
                        405.3571389913559,
                        347.5,
                        43.0
                    ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    },
                    "style": "Spat_M1Base",
                    "text": "spat5.oper @internals 6 @initwith \"/source/number 6, /room/number 1, /speaker/number 8\""
                }
            },
            {
                "box": {
                    "id": "obj-3",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "multichannelsignal",
                        ""
                    ],
                    "patching_rect": [
                        1212.5,
                        496.42856669425964,
                        264.5,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "parameter_enable": 0
                    },
                    "style": "Spat_M1Base",
                    "text": "spat5.spat~ @inputs 6 @outputs 8 @mc 1"
                }
            },
            {
                "box": {
                    "id": "obj-2",
                    "maxclass": "ezadc~",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        "signal"
                    ],
                    "patching_rect": [
                        35.714285373687744,
                        29.714287757873535,
                        45.0,
                        45.0
                    ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "clean-label-1",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        361.8992247581482,
                        -19.426358222961426,
                        150.0,
                        27.0
                    ],
                    "text": "TRACKING OSC"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "clean-label-2",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        361.8992247581482,
                        51.89147233963013,
                        210.0,
                        27.0
                    ],
                    "text": "RECORDING OSC"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "clean-label-3",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        35.714285373687744,
                        -11.35714042186737,
                        226.0,
                        27.0
                    ],
                    "text": "MIC INPUT"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "clean-label-4",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1212.499988436699,
                        182.1428554058075,
                        239.0,
                        27.0
                    ],
                    "text": "PLAYBACK AND SPAT5"
                }
            },
            {
                "box": {
                    "id": "test-arm-help",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        761.5383453369141,
                        914.102424621582,
                        660.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        302.0,
                        66.0,
                        619.0,
                        24.0
                    ],
                    "text": "Turn P1-P3 ON, click a pad. L: WASD / drag. R: arrows / Shift-drag."
                }
            },
            {
                "box": {
                    "id": "test-arm-focus",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        906.4101181030273,
                        949.9998550415039,
                        130.0,
                        26.0
                    ],
                    "text": "prepend focus"
                }
            },
            {
                "box": {
                    "id": "test-arm-mode",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        761.5383453369141,
                        949.9998550415039,
                        130.0,
                        26.0
                    ],
                    "text": "prepend testmode"
                }
            },
            {
                "box": {
                    "id": "test-arm-key",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 4,
                    "outlettype": [
                        "int",
                        "int",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        1051.2818908691406,
                        949.9998550415039,
                        72.0,
                        26.0
                    ],
                    "text": "key"
                }
            },
            {
                "box": {
                    "id": "test-arm-keydown",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1133.3331604003906,
                        949.9998550415039,
                        115.0,
                        26.0
                    ],
                    "text": "prepend keydown"
                }
            },
            {
                "box": {
                    "id": "test-arm-keyup",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 4,
                    "outlettype": [
                        "int",
                        "int",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        1051.2818908691406,
                        982.0511322021484,
                        72.0,
                        26.0
                    ],
                    "text": "keyup"
                }
            },
            {
                "box": {
                    "id": "test-arm-keyrelease",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1133.3331604003906,
                        982.0511322021484,
                        115.0,
                        43.0
                    ],
                    "text": "prepend keyrelease"
                }
            },
            {
                "box": {
                    "id": "test-arm-active",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "patching_rect": [
                        1261.5382690429688,
                        949.9998550415039,
                        66.0,
                        26.0
                    ],
                    "text": "active"
                }
            },
            {
                "box": {
                    "id": "test-arm-window",
                    "linecount": 2,
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1337.1792831420898,
                        949.9998550415039,
                        138.0,
                        43.0
                    ],
                    "text": "prepend windowactive"
                }
            },
            {
                "box": {
                    "id": "output-mode-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1868.0848836898804,
                        96.8084990978241,
                        85.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        167.0,
                        82.0,
                        24.0
                    ],
                    "text": "OUTPUT"
                }
            },
            {
                "box": {
                    "id": "output-mode",
                    "items": [
                        "8CH",
                        ",",
                        "STEREO"
                    ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "int",
                        "",
                        ""
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1959.5742344856262,
                        96.8084990978241,
                        116.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        145.0,
                        165.0,
                        100.0,
                        26.0
                    ],
                    "varname": "settings_output_mode"
                }
            },
            {
                "box": {
                    "id": "output-fade-time",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1959.5742344856262,
                        132.97870755195618,
                        83.0,
                        26.0
                    ],
                    "text": "pack 0. 35"
                }
            },
            {
                "box": {
                    "id": "output-fade",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        "bang"
                    ],
                    "patching_rect": [
                        1959.5742344856262,
                        168.0850863456726,
                        65.0,
                        26.0
                    ],
                    "text": "line~ 0."
                }
            },
            {
                "box": {
                    "id": "output-inverse",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "signal"
                    ],
                    "patching_rect": [
                        1959.5742344856262,
                        203.19146513938904,
                        65.0,
                        26.0
                    ],
                    "text": "!-~ 1."
                }
            },
            {
                "box": {
                    "id": "output-eight-gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1633.333294391632,
                        419.2332192659378,
                        130.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.*~ @chans 8"
                }
            },
            {
                "box": {
                    "id": "output-sum",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1633.333294391632,
                        464.2332181930542,
                        446.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.+~ @chans 8"
                }
            },
            {
                "box": {
                    "id": "output-eight-ramp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1674.999960064888,
                        372.5665537118912,
                        95.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.dup~ 8"
                }
            },
            {
                "box": {
                    "id": "output-final-lr",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "multichannelsignal",
                        "multichannelsignal",
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1633.333294391632,
                        507.56655049324036,
                        332.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.separate~ 2 6"
                }
            },
            {
                "box": {
                    "id": "output-lr-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1678.3332933187485,
                        547.566549539566,
                        172.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        393.0,
                        180.0,
                        24.0
                    ],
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
                    "outlettype": [
                        "multichannelsignal",
                        "",
                        "float",
                        "list"
                    ],
                    "parameter_enable": 1,
                    "patching_rect": [
                        1633.333294391632,
                        572.5665489435196,
                        104.0,
                        131.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        424.0,
                        104.0,
                        112.0
                    ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [
                                0.0
                            ],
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
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1633.333294391632,
                        727.5665452480316,
                        332.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.combine~ 2 @chans 8"
                }
            },
            {
                "box": {
                    "id": "output-downmix",
                    "linecount": 3,
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1786.6666240692139,
                        239.23322355747223,
                        292.0,
                        61.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.mixdown~ 2 @pancontrolmode 1 @linearpanmode 1 @linearpanscalefactor 0.75 @pans 0.5 0.8 1. 0.8 0.5 0.2 0. 0.2"
                }
            },
            {
                "box": {
                    "id": "output-stereo-limit",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1786.6666240692139,
                        300.899888753891,
                        182.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.clip~ -0.1 0.1 @chans 2"
                }
            },
            {
                "box": {
                    "id": "output-stereo-resize",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1786.6666240692139,
                        340.8998878002167,
                        179.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.resize~ 8 @replicate 0"
                }
            },
            {
                "box": {
                    "id": "output-stereo-ramp",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1996.6666190624237,
                        372.5665537118912,
                        83.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.dup~ 8"
                }
            },
            {
                "box": {
                    "id": "output-stereo-gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1786.6666240692139,
                        419.2332192659378,
                        291.0,
                        26.0
                    ],
                    "style": "SoundProcess_M1Base",
                    "text": "mc.*~ @chans 8"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-arm-threshold",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        768.2170661687851,
                        391.2332293987274,
                        260.0,
                        24.0
                    ],
                    "text": "ARM ELEVATION THRESHOLD"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-spat-config",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1151.9480409622192,
                        -1.949260950088501,
                        256.0,
                        24.0
                    ],
                    "text": "SPAT5 CONFIGURATION"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "layout-output",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1633.333294391632,
                        12.566562294960022,
                        250.0,
                        27.0
                    ],
                    "text": "OUTPUT ROUTING"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-eight",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1633.333294391632,
                        249.23322331905365,
                        120.0,
                        24.0
                    ],
                    "text": "8CH PATH"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-stereo",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1786.6666240692139,
                        207.56655764579773,
                        120.0,
                        24.0
                    ],
                    "text": "STEREO PATH"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-input-gain",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        98.5,
                        419.0,
                        66.0,
                        24.0
                    ],
                    "text": "MIC GAIN"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "layout-mode",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        464.1024932861328,
                        884.6152496337891,
                        155.0,
                        27.0
                    ],
                    "text": "TEST CONTROL"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-present-master",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        47.435890197753906,
                        1529.486946105957,
                        125.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        204.0,
                        128.0,
                        24.0
                    ],
                    "text": "SPAT5 8CH GAIN"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-present-mic",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        193.58971405029297,
                        1529.486946105957,
                        98.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        169.0,
                        204.0,
                        100.0,
                        24.0
                    ],
                    "text": "MIC GAIN"
                }
            },
            {
                "box": {
                    "id": "settings-save-button",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "",
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        42.0,
                        1810.0,
                        110.0,
                        25.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        563.0,
                        109.0,
                        25.0
                    ],
                    "style": "M1_Base",
                    "text": "SAVE SETTINGS"
                }
            },
            {
                "box": {
                    "id": "settings-save-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        42.0,
                        1858.0,
                        111.0,
                        26.0
                    ],
                    "text": "save_settings"
                }
            },
            {
                "box": {
                    "id": "settings-load-button",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "",
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        174.0,
                        1810.0,
                        110.0,
                        25.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        152.0,
                        563.0,
                        109.0,
                        25.0
                    ],
                    "style": "M1_Base",
                    "text": "LOAD SETTINGS"
                }
            },
            {
                "box": {
                    "id": "settings-load-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        174.0,
                        1858.0,
                        111.0,
                        26.0
                    ],
                    "text": "load_settings"
                }
            },
            {
                "box": {
                    "id": "settings-reset-button",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "",
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        306.0,
                        1810.0,
                        110.0,
                        25.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        595.0,
                        109.0,
                        25.0
                    ],
                    "style": "M1_Base",
                    "text": "RESET DEFAULT"
                }
            },
            {
                "box": {
                    "id": "settings-reset-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        306.0,
                        1858.0,
                        111.0,
                        26.0
                    ],
                    "text": "reset_defaults"
                }
            },
            {
                "box": {
                    "id": "settings-loadbang",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "bang"
                    ],
                    "patching_rect": [
                        504.0,
                        1810.0,
                        69.0,
                        26.0
                    ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "settings-defer",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        504.0,
                        1845.0,
                        69.0,
                        26.0
                    ],
                    "text": "deferlow"
                }
            },
            {
                "box": {
                    "id": "settings-controller",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        42.0,
                        1902.0,
                        215.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "filename": "presentation_settings.js",
                        "parameter_enable": 0
                    },
                    "text": "js presentation_settings.js"
                }
            },
            {
                "box": {
                    "id": "settings-status",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        42.0,
                        1942.0,
                        258.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        34.0,
                        627.0,
                        230.0,
                        24.0
                    ],
                    "style": "M1_Base",
                    "text": "Saved local.json"
                }
            },
            {
                "box": {
                    "id": "test-archive-feedback",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        464.0,
                        1080.0,
                        170.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "r m1_test_archive_state"
                }
            },
            {
                "box": {
                    "id": "test-archive-save",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        464.0,
                        1118.0,
                        24.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        560.0,
                        103.0,
                        24.0,
                        24.0
                    ],
                    "style": "M1_Base"
                }
            },
            {
                "box": {
                    "id": "test-archive-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        495.0,
                        1118.0,
                        237.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        591.0,
                        103.0,
                        241.0,
                        24.0
                    ],
                    "text": "SAVE TO ARCHIVE (TEST ONLY)"
                }
            },
            {
                "box": {
                    "id": "test-archive-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        464.0,
                        1154.0,
                        170.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "s m1_test_archive_save"
                }
            },
            {
                "box": {
                    "id": "archive-write",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        705.0,
                        163.0,
                        149.0,
                        26.0
                    ],
                    "style": "S_M1Base",
                    "text": "r speech_clip_write"
                }
            },
            {
                "box": {
                    "id": "self-mute-invert",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "patching_rect": [
                        990.0,
                        1080.0,
                        42.0,
                        26.0
                    ],
                    "text": "== 0"
                }
            },
            {
                "box": {
                    "id": "self-duration-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1540.0,
                        1080.0,
                        110.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        750.0,
                        410.0,
                        110.0,
                        24.0
                    ],
                    "text": "DURATION (ms)"
                }
            },
            {
                "box": {
                    "id": "self-period-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1660.0,
                        1080.0,
                        110.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        865.0,
                        410.0,
                        110.0,
                        24.0
                    ],
                    "text": "PERIOD (ms)"
                }
            },
            {
                "box": {
                    "id": "pitch-controller",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1510.0,
                        1320.0,
                        155.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "filename": "pitch_modulation.js",
                        "parameter_enable": 0
                    },
                    "text": "js pitch_modulation.js"
                }
            },
            {
                "box": {
                    "id": "reverb-mute-invert",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "patching_rect": [
                        1690.0,
                        1450.0,
                        40.0,
                        26.0
                    ],
                    "text": "== 0"
                }
            },
            {
                "box": {
                    "id": "reverb-mute-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1690.0,
                        1490.0,
                        230.0,
                        26.0
                    ],
                    "text": "prepend /source/*/reverb/mute"
                }
            },
            {
                "box": {
                    "id": "random-pitch-toggle-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1380.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        565.0,
                        220.0,
                        24.0
                    ],
                    "text": "GRAIN RANDOM"
                }
            },
            {
                "box": {
                    "id": "random-pitch-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1380.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        565.0,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_random_pitch_enable"
                }
            },
            {
                "box": {
                    "id": "random-pitch-toggle-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1380.0,
                        155.0,
                        26.0
                    ],
                    "text": "prepend random_enable"
                }
            },
            {
                "box": {
                    "id": "random-pitch-depth-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1410.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        595.0,
                        220.0,
                        24.0
                    ],
                    "text": "RANGE (semitones)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "random-pitch-depth",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1410.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        595.0,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_random_pitch_semitones"
                }
            },
            {
                "box": {
                    "id": "random-pitch-depth-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1410.0,
                        155.0,
                        26.0
                    ],
                    "text": "prepend random_depth"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-toggle-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1450.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        635.0,
                        220.0,
                        24.0
                    ],
                    "text": "SLOW PITCH"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1450.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        635.0,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_slow_pitch_enable"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-toggle-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1450.0,
                        155.0,
                        26.0
                    ],
                    "text": "prepend slow_enable"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-depth-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1480.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        665.0,
                        220.0,
                        24.0
                    ],
                    "text": "RANGE (semitones)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "slow-pitch-depth",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1480.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        665.0,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_slow_pitch_semitones"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-depth-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1480.0,
                        155.0,
                        26.0
                    ],
                    "text": "prepend slow_depth"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-rate-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1510.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        695.0,
                        220.0,
                        24.0
                    ],
                    "text": "RATE (Hz)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "slow-pitch-rate",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1510.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        695.0,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_slow_pitch_hz"
                }
            },
            {
                "box": {
                    "id": "slow-pitch-rate-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1510.0,
                        155.0,
                        26.0
                    ],
                    "text": "prepend slow_rate"
                }
            },
            {
                "box": {
                    "id": "reverb-toggle-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1550.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        735.0,
                        220.0,
                        24.0
                    ],
                    "text": "SPAT5 REVERB"
                }
            },
            {
                "box": {
                    "id": "reverb-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1550.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        735.0,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_reverb_enable"
                }
            },
            {
                "box": {
                    "id": "reverb-amount-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1580.0,
                        220.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        765.0,
                        220.0,
                        24.0
                    ],
                    "text": "REVERB MIX"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "reverb-amount",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1580.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        765.0,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_reverb_amount"
                }
            },
            {
                "box": {
                    "id": "elevation-settings-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        2020.0,
                        1700.0,
                        190.0,
                        26.0
                    ],
                    "text": "s m1_elevation_settings"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-enable-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1640.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        579.8936169147491,
                        175.0,
                        24.0
                    ],
                    "text": "ELEV PITCH ON"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-enable",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1640.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        579.8936169147491,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_elev_pitch_enable"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-enable-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1640.0,
                        140.0,
                        26.0
                    ],
                    "text": "prepend pitch_enable"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-range-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1674.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        613.9361698627472,
                        175.0,
                        24.0
                    ],
                    "text": "PITCH RANGE (st)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "elev-pitch-range",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1674.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        613.9361698627472,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_elev_pitch_range"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-range-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1674.0,
                        140.0,
                        26.0
                    ],
                    "text": "prepend pitch_range"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-invert-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1708.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        647.9787228107452,
                        175.0,
                        24.0
                    ],
                    "text": "PITCH INVERT"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-invert",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1708.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        647.9787228107452,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_elev_pitch_invert"
                }
            },
            {
                "box": {
                    "id": "elev-pitch-invert-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1708.0,
                        140.0,
                        26.0
                    ],
                    "text": "prepend pitch_invert"
                }
            },
            {
                "box": {
                    "id": "elev-period-enable-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1742.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        682.0212757587433,
                        175.0,
                        24.0
                    ],
                    "text": "ELEV PERIOD ON"
                }
            },
            {
                "box": {
                    "id": "elev-period-enable",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1742.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        682.0212757587433,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_elev_period_enable"
                }
            },
            {
                "box": {
                    "id": "elev-period-enable-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1742.0,
                        143.0,
                        26.0
                    ],
                    "text": "prepend period_enable"
                }
            },
            {
                "box": {
                    "id": "elev-period-min-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1776.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        716.0638287067413,
                        175.0,
                        24.0
                    ],
                    "text": "PERIOD MIN (ms)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "elev-period-min",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1776.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        716.0638287067413,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_elev_period_min"
                }
            },
            {
                "box": {
                    "id": "elev-period-min-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1776.0,
                        140.0,
                        26.0
                    ],
                    "text": "prepend period_min"
                }
            },
            {
                "box": {
                    "id": "elev-period-max-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1810.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        750.1063816547394,
                        175.0,
                        24.0
                    ],
                    "text": "PERIOD MAX (ms)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "elev-period-max",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1810.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        750.1063816547394,
                        65.0,
                        26.0
                    ],
                    "varname": "settings_elev_period_max"
                }
            },
            {
                "box": {
                    "id": "elev-period-max-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1810.0,
                        140.0,
                        26.0
                    ],
                    "text": "prepend period_max"
                }
            },
            {
                "box": {
                    "id": "elev-period-invert-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1844.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1024.4680777788162,
                        784.1489346027374,
                        175.0,
                        24.0
                    ],
                    "text": "PERIOD INVERT"
                }
            },
            {
                "box": {
                    "id": "elev-period-invert",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        "int"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1844.0,
                        70.0,
                        22.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1205.3191403150558,
                        784.1489346027374,
                        65.0,
                        22.0
                    ],
                    "varname": "settings_elev_period_invert"
                }
            },
            {
                "box": {
                    "id": "elev-period-invert-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1844.0,
                        140.0,
                        26.0
                    ],
                    "text": "prepend period_invert"
                }
            },
            {
                "box": {
                    "id": "reverb-time-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1500.0,
                        1610.0,
                        190.0,
                        24.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        745.0,
                        795.0,
                        175.0,
                        24.0
                    ],
                    "text": "DECAY TIME (s)"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "reverb-time",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        "bang"
                    ],
                    "parameter_enable": 0,
                    "patching_rect": [
                        1740.0,
                        1610.0,
                        70.0,
                        26.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        930.0,
                        795.0,
                        60.0,
                        26.0
                    ],
                    "varname": "settings_reverb_time_s"
                }
            },
            {
                "box": {
                    "id": "reverb-time-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1840.0,
                        1610.0,
                        170.0,
                        26.0
                    ],
                    "text": "prepend /room/1/tr0"
                }
            },
            {
                "box": {
                    "id": "session-mc-gain",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        "multichannelsignal"
                    ],
                    "patching_rect": [
                        1212.0,
                        530.0,
                        70.0,
                        26.0
                    ],
                    "text": "mc.*~"
                }
            },
            {
                "box": {
                    "id": "session-line",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 2,
                    "outlettype": [
                        "signal",
                        "bang"
                    ],
                    "patching_rect": [
                        1390.0,
                        540.0,
                        55.0,
                        26.0
                    ],
                    "text": "line~"
                }
            },
            {
                "box": {
                    "id": "session-controller",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [
                        "",
                        ""
                    ],
                    "patching_rect": [
                        1550.0,
                        530.0,
                        165.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "filename": "reverb_session.js",
                        "parameter_enable": 0
                    },
                    "text": "js reverb_session.js"
                }
            },
            {
                "box": {
                    "id": "session-experience",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1550.0,
                        570.0,
                        120.0,
                        26.0
                    ],
                    "text": "r experience"
                }
            },
            {
                "box": {
                    "id": "session-experience-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1690.0,
                        570.0,
                        150.0,
                        26.0
                    ],
                    "text": "prepend experience"
                }
            },
            {
                "box": {
                    "id": "session-record",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1550.0,
                        610.0,
                        100.0,
                        26.0
                    ],
                    "text": "r record"
                }
            },
            {
                "box": {
                    "id": "session-record-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1690.0,
                        610.0,
                        125.0,
                        26.0
                    ],
                    "text": "prepend record"
                }
            },
            {
                "box": {
                    "id": "reverb-mix-controller",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        1690.0,
                        1580.0,
                        155.0,
                        26.0
                    ],
                    "saved_object_attributes": {
                        "filename": "reverb_mix.js",
                        "parameter_enable": 0
                    },
                    "text": "js reverb_mix.js"
                }
            },
            {
                "box": {
                    "background": 1,
                    "id": "elevation-controls-panel",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1480.0,
                        1610.0,
                        530.0,
                        290.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        1007.4468013048172,
                        565.0,
                        270.0,
                        260.0
                    ],
                    "style": "M1_Base"
                }
            },
            {
                "box": {
                    "background": 1,
                    "id": "effects-panel",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1480.0,
                        1350.0,
                        530.0,
                        270.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        728.0,
                        550.0,
                        270.0,
                        275.0
                    ],
                    "style": "M1_Base"
                }
            },
            {
                "box": {
                    "background": 1,
                    "id": "self-grain-panel",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1510.0,
                        1050.0,
                        290.0,
                        250.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        728.0,
                        391.0,
                        270.0,
                        150.0
                    ],
                    "style": "M1_Base"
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
                    "id": "layout-output-panel",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        1619.9999613761902,
                        -5.766770601272583,
                        478.0,
                        818.0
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
                    "id": "layout-perf-panel",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        42.30768585205078,
                        860.2562789916992,
                        381.0,
                        398.0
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
                    "id": "layout-present-controls",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        42.30768585205078,
                        1520.5125885009766,
                        4.0,
                        4.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        20.0,
                        18.0,
                        258.0,
                        518.0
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
                    "id": "layout-present-test",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        44.871788024902344,
                        1520.5125885009766,
                        4.0,
                        4.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        288.0,
                        18.0,
                        710.0,
                        360.0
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
                    "id": "settings-panel",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        44.0,
                        1788.0,
                        4.0,
                        4.0
                    ],
                    "presentation": 1,
                    "presentation_rect": [
                        20.0,
                        549.0,
                        258.0,
                        112.0
                    ],
                    "proportion": 0.5,
                    "rounded": 10
                }
            },
            {
                "box": {
                    "id": "voice-track-predef",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        705.0,
                        175.0,
                        390.0,
                        22.0
                    ],
                    "text": "mubu.track voiceDB audio @predef 1 @samplerate audio @maxsize 1920000"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [
                        "obj-77",
                        0
                    ],
                    "source": [
                        "archive-write",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-period-enable-message",
                        0
                    ],
                    "source": [
                        "elev-period-enable",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-period-enable-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-period-invert-message",
                        0
                    ],
                    "source": [
                        "elev-period-invert",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-period-invert-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-period-max-message",
                        0
                    ],
                    "source": [
                        "elev-period-max",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-period-max-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-period-min-message",
                        0
                    ],
                    "source": [
                        "elev-period-min",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-period-min-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-pitch-enable-message",
                        0
                    ],
                    "source": [
                        "elev-pitch-enable",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-pitch-enable-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-pitch-invert-message",
                        0
                    ],
                    "source": [
                        "elev-pitch-invert",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-pitch-invert-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elev-pitch-range-message",
                        0
                    ],
                    "source": [
                        "elev-pitch-range",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "elevation-settings-send",
                        0
                    ],
                    "source": [
                        "elev-pitch-range-message",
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
                        "output-downmix",
                        0
                    ],
                    "midpoints": [
                        1221.999988436699,
                        810.0,
                        1620.0,
                        810.0,
                        1620.0,
                        234.0,
                        1796.1666240692139,
                        234.0
                    ],
                    "order": 0,
                    "source": [
                        "obj-10",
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
                        "output-eight-gain",
                        0
                    ],
                    "midpoints": [
                        1221.999988436699,
                        810.0,
                        1620.0,
                        810.0,
                        1620.0,
                        414.0,
                        1642.833294391632,
                        414.0
                    ],
                    "order": 1,
                    "source": [
                        "obj-10",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-11",
                        0
                    ],
                    "source": [
                        "obj-12",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-16",
                        0
                    ],
                    "source": [
                        "obj-18",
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
                        "obj-7",
                        0
                    ],
                    "source": [
                        "obj-19",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-4",
                        0
                    ],
                    "source": [
                        "obj-2",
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
                        "obj-41",
                        0
                    ],
                    "midpoints": [
                        45.214285373687744,
                        463.2727281451225,
                        321.0,
                        463.2727281451225,
                        321.0,
                        299.93093264102936,
                        377.9848232269287,
                        299.93093264102936
                    ],
                    "source": [
                        "obj-21",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-24",
                        0
                    ],
                    "midpoints": [
                        111.28571331501007,
                        176.58598920702934,
                        45.214285373687744,
                        176.58598920702934
                    ],
                    "source": [
                        "obj-23",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-22",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "obj-24",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-8",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "obj-24",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-23",
                        0
                    ],
                    "source": [
                        "obj-25",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "midpoints": [
                        1166.0934631228447,
                        111.0,
                        1143.0,
                        111.0,
                        1143.0,
                        390.0,
                        1222.0,
                        390.0
                    ],
                    "source": [
                        "obj-26",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-33",
                        0
                    ],
                    "source": [
                        "obj-29",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-mc-gain",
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
                        "obj-46",
                        1
                    ],
                    "source": [
                        "obj-33",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-24",
                        0
                    ],
                    "source": [
                        "obj-4",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "voice-speech-analysis",
                        1
                    ],
                    "midpoints": [
                        377.9848232269287,
                        362.0,
                        648.0,
                        362.0,
                        648.0,
                        305.0,
                        628.735000193119,
                        305.0
                    ],
                    "source": [
                        "obj-41",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-77",
                        0
                    ],
                    "source": [
                        "obj-46",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "voice-record-state",
                        0
                    ],
                    "source": [
                        "obj-48",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-3",
                        0
                    ],
                    "source": [
                        "obj-5",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-26",
                        0
                    ],
                    "source": [
                        "obj-52",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "midpoints": [
                        1166.6980409622192,
                        390.0,
                        1222.0,
                        390.0
                    ],
                    "source": [
                        "obj-58",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-60",
                        0
                    ],
                    "source": [
                        "obj-59",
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
                        "obj-19",
                        0
                    ],
                    "source": [
                        "obj-6",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-56",
                        0
                    ],
                    "source": [
                        "obj-60",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-57",
                        0
                    ],
                    "source": [
                        "obj-61",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-61",
                        0
                    ],
                    "source": [
                        "obj-62",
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
                        "obj-10",
                        0
                    ],
                    "source": [
                        "obj-7",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-21",
                        0
                    ],
                    "source": [
                        "obj-8",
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
                        "output-stereo-limit",
                        0
                    ],
                    "source": [
                        "output-downmix",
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
                        "output-sum",
                        0
                    ],
                    "source": [
                        "output-eight-gain",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-eight-gain",
                        1
                    ],
                    "source": [
                        "output-eight-ramp",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-inverse",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "output-fade",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-stereo-ramp",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "output-fade",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-fade",
                        0
                    ],
                    "source": [
                        "output-fade-time",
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
                        "output-lr-gain",
                        0
                    ],
                    "source": [
                        "output-final-lr",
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
                        "output-rejoin",
                        1
                    ],
                    "midpoints": [
                        1958.333294391632,
                        552.310179233551,
                        1955.833294391632,
                        717.310179233551
                    ],
                    "source": [
                        "output-final-lr",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-eight-ramp",
                        0
                    ],
                    "source": [
                        "output-inverse",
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
                        "output-rejoin",
                        0
                    ],
                    "source": [
                        "output-lr-gain",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-fade-time",
                        0
                    ],
                    "source": [
                        "output-mode",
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
                        "obj-9",
                        0
                    ],
                    "source": [
                        "output-rejoin",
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
                        "output-sum",
                        1
                    ],
                    "source": [
                        "output-stereo-gain",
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
                        "output-stereo-resize",
                        0
                    ],
                    "source": [
                        "output-stereo-limit",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "output-stereo-gain",
                        1
                    ],
                    "source": [
                        "output-stereo-ramp",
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
                        "output-stereo-gain",
                        0
                    ],
                    "source": [
                        "output-stereo-resize",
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
                        "output-final-lr",
                        0
                    ],
                    "source": [
                        "output-sum",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "perf-granular-mul",
                        0
                    ],
                    "source": [
                        "perf-gain",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "perf-granular-mul",
                        1
                    ],
                    "source": [
                        "perf-granular-line",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "perf-granular-send",
                        0
                    ],
                    "source": [
                        "perf-granular-mul",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "self-mute-invert",
                        0
                    ],
                    "source": [
                        "perf-granular-mute",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "perf-granular-line",
                        0
                    ],
                    "source": [
                        "perf-granular-pack",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "perf-mode-send",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "perf-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-mode",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "perf-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-47",
                        0
                    ],
                    "source": [
                        "perf-record",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "random-pitch-depth-message",
                        0
                    ],
                    "source": [
                        "random-pitch-depth",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "pitch-controller",
                        0
                    ],
                    "source": [
                        "random-pitch-depth-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "random-pitch-toggle-message",
                        0
                    ],
                    "source": [
                        "random-pitch-toggle",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "pitch-controller",
                        0
                    ],
                    "source": [
                        "random-pitch-toggle-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "reverb-mix-controller",
                        0
                    ],
                    "source": [
                        "reverb-amount",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-3",
                        0
                    ],
                    "source": [
                        "reverb-mix-controller",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "reverb-mute-message",
                        0
                    ],
                    "source": [
                        "reverb-mute-invert",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "source": [
                        "reverb-mute-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "reverb-time-message",
                        0
                    ],
                    "source": [
                        "reverb-time",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-3",
                        0
                    ],
                    "source": [
                        "reverb-time-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "reverb-mute-invert",
                        0
                    ],
                    "source": [
                        "reverb-toggle",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "perf-granular-pack",
                        0
                    ],
                    "source": [
                        "self-mute-invert",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-3",
                        0
                    ],
                    "source": [
                        "session-controller",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-line",
                        0
                    ],
                    "source": [
                        "session-controller",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-experience-message",
                        0
                    ],
                    "source": [
                        "session-experience",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-controller",
                        0
                    ],
                    "source": [
                        "session-experience-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-mc-gain",
                        1
                    ],
                    "source": [
                        "session-line",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-6",
                        0
                    ],
                    "source": [
                        "session-mc-gain",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-record-message",
                        0
                    ],
                    "source": [
                        "session-record",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "session-controller",
                        0
                    ],
                    "source": [
                        "session-record-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-status",
                        0
                    ],
                    "source": [
                        "settings-controller",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-load-message",
                        0
                    ],
                    "source": [
                        "settings-defer",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-load-message",
                        0
                    ],
                    "source": [
                        "settings-load-button",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-controller",
                        0
                    ],
                    "source": [
                        "settings-load-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-defer",
                        0
                    ],
                    "source": [
                        "settings-loadbang",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-reset-message",
                        0
                    ],
                    "source": [
                        "settings-reset-button",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-controller",
                        0
                    ],
                    "source": [
                        "settings-reset-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-save-message",
                        0
                    ],
                    "source": [
                        "settings-save-button",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "settings-controller",
                        0
                    ],
                    "source": [
                        "settings-save-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "slow-pitch-depth-message",
                        0
                    ],
                    "source": [
                        "slow-pitch-depth",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "pitch-controller",
                        0
                    ],
                    "source": [
                        "slow-pitch-depth-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "slow-pitch-rate-message",
                        0
                    ],
                    "source": [
                        "slow-pitch-rate",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "pitch-controller",
                        0
                    ],
                    "source": [
                        "slow-pitch-rate-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "slow-pitch-toggle-message",
                        0
                    ],
                    "source": [
                        "slow-pitch-toggle",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "pitch-controller",
                        0
                    ],
                    "source": [
                        "slow-pitch-toggle-message",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-archive-save",
                        0
                    ],
                    "source": [
                        "test-archive-feedback",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-archive-send",
                        0
                    ],
                    "source": [
                        "test-archive-save",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-window",
                        0
                    ],
                    "source": [
                        "test-arm-active",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p1-xy",
                        0
                    ],
                    "order": 2,
                    "source": [
                        "test-arm-focus",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p2-xy",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "test-arm-focus",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p3-xy",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "test-arm-focus",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-keydown",
                        0
                    ],
                    "source": [
                        "test-arm-key",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p1-xy",
                        0
                    ],
                    "order": 2,
                    "source": [
                        "test-arm-keydown",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p2-xy",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "test-arm-keydown",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p3-xy",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "test-arm-keydown",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p1-xy",
                        0
                    ],
                    "order": 2,
                    "source": [
                        "test-arm-keyrelease",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p2-xy",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "test-arm-keyrelease",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p3-xy",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "test-arm-keyrelease",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-keyrelease",
                        0
                    ],
                    "source": [
                        "test-arm-keyup",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p1-xy",
                        0
                    ],
                    "order": 2,
                    "source": [
                        "test-arm-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p2-xy",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "test-arm-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p3-xy",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "test-arm-mode",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p1-xy",
                        0
                    ],
                    "order": 2,
                    "source": [
                        "test-arm-window",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p2-xy",
                        0
                    ],
                    "order": 1,
                    "source": [
                        "test-arm-window",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p3-xy",
                        0
                    ],
                    "order": 0,
                    "source": [
                        "test-arm-window",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-exp-send",
                        0
                    ],
                    "source": [
                        "test-exp",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p1-xy",
                        0
                    ],
                    "source": [
                        "test-p1-on",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-focus",
                        0
                    ],
                    "source": [
                        "test-p1-xy",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p2-xy",
                        0
                    ],
                    "source": [
                        "test-p2-on",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-focus",
                        0
                    ],
                    "source": [
                        "test-p2-xy",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-p3-xy",
                        0
                    ],
                    "source": [
                        "test-p3-on",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "test-arm-focus",
                        0
                    ],
                    "source": [
                        "test-p3-xy",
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
                        "voice-spatial-mix",
                        5
                    ],
                    "source": [
                        "voice-playback",
                        5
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
                        "voice-spatial-mix",
                        4
                    ],
                    "source": [
                        "voice-playback",
                        4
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
                        "voice-spatial-mix",
                        3
                    ],
                    "source": [
                        "voice-playback",
                        3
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
                        "voice-spatial-mix",
                        2
                    ],
                    "source": [
                        "voice-playback",
                        2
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
                        "voice-spatial-mix",
                        1
                    ],
                    "source": [
                        "voice-playback",
                        1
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
                        "voice-spatial-mix",
                        0
                    ],
                    "source": [
                        "voice-playback",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-41",
                        1
                    ],
                    "midpoints": [
                        374.5,
                        306.0,
                        475.9848232269287,
                        306.0
                    ],
                    "order": 1,
                    "source": [
                        "voice-record-state",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "voice-archive-manager",
                        0
                    ],
                    "midpoints": [
                        374.5,
                        306.0,
                        323.757577419281,
                        306.0,
                        323.757577419281,
                        465.0,
                        371.73500019311905,
                        465.0
                    ],
                    "order": 2,
                    "source": [
                        "voice-record-state",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "voice-speech-analysis",
                        0
                    ],
                    "midpoints": [
                        374.5,
                        306.0,
                        515.735000193119,
                        306.0
                    ],
                    "order": 0,
                    "source": [
                        "voice-record-state",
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
                        "obj-3",
                        0
                    ],
                    "midpoints": [
                        1206.0973881483078,
                        349.30206763744354,
                        1206.0973881483078,
                        484.30206763744354,
                        1222.0,
                        484.30206763744354
                    ],
                    "source": [
                        "voice-spatial-mix",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "obj-5",
                        0
                    ],
                    "midpoints": [
                        1462.999988436699,
                        360.30206763744354,
                        1222.0,
                        360.30206763744354
                    ],
                    "source": [
                        "voice-spatial-mix",
                        1
                    ]
                }
            }
        ],
        "parameters": {
            "obj-19": [
                "mc.live.gain~[1]",
                "mc.live.gain~[1]",
                0
            ],
            "obj-8": [
                "live.gain~",
                "live.gain~",
                0
            ],
            "output-lr-gain": [
                "Output 1-2",
                "L/R",
                0
            ],
            "voice-playback::obj-105": [
                "mc.live.gain~[2]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::obj-108": [
                "mc.live.gain~[3]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::obj-146": [
                "mc.live.gain~",
                "mc.live.gain~",
                0
            ],
            "voice-playback::p1-left-voice::obj-3": [
                "mc.live.gain~[6]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::p1-right-voice::obj-3": [
                "mc.live.gain~[7]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::p2-left-voice::obj-3": [
                "mc.live.gain~[12]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::p2-right-voice::obj-3": [
                "mc.live.gain~[13]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::p3-left-voice::obj-3": [
                "mc.live.gain~[14]",
                "mc.live.gain~",
                0
            ],
            "voice-playback::p3-right-voice::obj-3": [
                "mc.live.gain~[8]",
                "mc.live.gain~",
                0
            ],
            "voice-spatial-mix::obj-157": [
                "mc.live.gain~[4]",
                "mc.live.gain~[4]",
                0
            ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-",
                        "-"
                    ]
                }
            },
            "parameter_overrides": {
                "voice-playback::p1-left-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[6]"
                },
                "voice-playback::p1-right-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[7]"
                },
                "voice-playback::p2-left-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[12]"
                },
                "voice-playback::p2-right-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[13]"
                },
                "voice-playback::p3-left-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[14]"
                },
                "voice-playback::p3-right-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[8]"
                }
            },
            "inherited_shortname": 1
        },
        "dependency_cache": [
            {
                "name": "archive_session.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "elevation_mapping.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "imubu.mxe64",
                "type": "mx64"
            },
            {
                "name": "mubu.granular~.mxe64",
                "type": "mx64"
            },
            {
                "name": "mubu.mxe64",
                "type": "mx64"
            },
            {
                "name": "mubu.record~.mxe64",
                "type": "mx64"
            },
            {
                "name": "pitch_modulation.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "player_assign.maxpat",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "JSON",
                "implicit": 1
            },
            {
                "name": "player_granular.maxpat",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "JSON",
                "implicit": 1
            },
            {
                "name": "presentation_settings.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "reverb_mix.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "reverb_session.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "spat5.oper.mxe64",
                "type": "mx64"
            },
            {
                "name": "spat5.spat~.mxe64",
                "type": "mx64"
            },
            {
                "name": "speech_clip.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "speech_vad_node.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "test_arm_pad.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            },
            {
                "name": "v13_arms_step1.js",
                "bootpath": "~/Desktop/M1-Project/Max",
                "patcherrelativepath": ".",
                "type": "TEXT",
                "implicit": 1
            }
        ],
        "autosave": 0,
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
            },
            {
                "name": "R_M1Base",
                "default": {
                    "bgcolor": [
                        0.654901960784314,
                        0.866666666666667,
                        0.788235294117647,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "S_M1Base",
                "default": {
                    "accentcolor": [
                        0.709803921568627,
                        0.694117647058824,
                        0.643137254901961,
                        1.0
                    ],
                    "bgcolor": [
                        0.952941176470588,
                        0.717647058823529,
                        0.552941176470588,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "SoundProcess_M1Base",
                "default": {
                    "bgcolor": [
                        0.701960784313725,
                        0.847058823529412,
                        0.682352941176471,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "Spat_M1Base",
                "default": {
                    "bgcolor": [
                        0.619607843137255,
                        0.83921568627451,
                        0.874509803921569,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "SubP_M1Base",
                "default": {
                    "bgcolor": [
                        0.674509803921569,
                        0.643137254901961,
                        0.772549019607843,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbodefault",
                "default": {
                    "accentcolor": [
                        0.343034118413925,
                        0.506230533123016,
                        0.86220508813858,
                        1.0
                    ],
                    "bgcolor": [
                        0.031372549019608,
                        0.125490196078431,
                        0.211764705882353,
                        1.0
                    ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [
                            0.031372549019608,
                            0.125490196078431,
                            0.211764705882353,
                            1.0
                        ],
                        "color1": [
                            0.031372549019608,
                            0.125490196078431,
                            0.211764705882353,
                            1.0
                        ],
                        "color2": [
                            0.263682,
                            0.004541,
                            0.038797,
                            1.0
                        ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "color": [
                        0.929412,
                        0.929412,
                        0.352941,
                        1.0
                    ],
                    "elementcolor": [
                        0.357540726661682,
                        0.515565991401672,
                        0.861786782741547,
                        1.0
                    ],
                    "fontname": [
                        "Lato"
                    ],
                    "fontsize": [
                        12.0
                    ],
                    "stripecolor": [
                        0.258338063955307,
                        0.352425158023834,
                        0.511919498443604,
                        1.0
                    ],
                    "textcolor_inverse": [
                        0.968627,
                        0.968627,
                        0.968627,
                        1
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbohighcontrast",
                "default": {
                    "accentcolor": [
                        0.666666666666667,
                        0.666666666666667,
                        0.666666666666667,
                        1.0
                    ],
                    "bgcolor": [
                        0.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [
                            0.0,
                            0.0,
                            0.0,
                            1.0
                        ],
                        "color1": [
                            0.090196078431373,
                            0.090196078431373,
                            0.090196078431373,
                            1.0
                        ],
                        "color2": [
                            0.156862745098039,
                            0.168627450980392,
                            0.164705882352941,
                            1.0
                        ],
                        "proportion": 0.5,
                        "type": "color"
                    },
                    "clearcolor": [
                        1.0,
                        1.0,
                        1.0,
                        0.0
                    ],
                    "color": [
                        1.0,
                        0.874509803921569,
                        0.141176470588235,
                        1.0
                    ],
                    "editing_bgcolor": [
                        0.258823529411765,
                        0.258823529411765,
                        0.258823529411765,
                        1.0
                    ],
                    "elementcolor": [
                        0.223386004567146,
                        0.254748553037643,
                        0.998085916042328,
                        1.0
                    ],
                    "fontsize": [
                        13.0
                    ],
                    "locked_bgcolor": [
                        0.258823529411765,
                        0.258823529411765,
                        0.258823529411765,
                        1.0
                    ],
                    "selectioncolor": [
                        0.301960784313725,
                        0.694117647058824,
                        0.949019607843137,
                        1.0
                    ],
                    "stripecolor": [
                        0.258823529411765,
                        0.258823529411765,
                        0.258823529411765,
                        1.0
                    ],
                    "textcolor": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ],
                    "textcolor_inverse": [
                        1.0,
                        1.0,
                        1.0,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbolight",
                "default": {
                    "accentcolor": [
                        0.443137254901961,
                        0.505882352941176,
                        0.556862745098039,
                        1.0
                    ],
                    "bgcolor": [
                        0.796078431372549,
                        0.862745098039216,
                        0.925490196078431,
                        1.0
                    ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [
                            0.835294117647059,
                            0.901960784313726,
                            0.964705882352941,
                            1.0
                        ],
                        "color1": [
                            0.031372549019608,
                            0.125490196078431,
                            0.211764705882353,
                            1.0
                        ],
                        "color2": [
                            0.263682,
                            0.004541,
                            0.038797,
                            1.0
                        ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "clearcolor": [
                        0.898039,
                        0.898039,
                        0.898039,
                        1.0
                    ],
                    "color": [
                        0.815686274509804,
                        0.509803921568627,
                        0.262745098039216,
                        1.0
                    ],
                    "editing_bgcolor": [
                        0.898039,
                        0.898039,
                        0.898039,
                        1.0
                    ],
                    "elementcolor": [
                        0.337254901960784,
                        0.384313725490196,
                        0.462745098039216,
                        1.0
                    ],
                    "fontname": [
                        "Lato"
                    ],
                    "locked_bgcolor": [
                        0.898039,
                        0.898039,
                        0.898039,
                        1.0
                    ],
                    "stripecolor": [
                        0.309803921568627,
                        0.698039215686274,
                        0.764705882352941,
                        1.0
                    ],
                    "textcolor_inverse": [
                        0.0,
                        0.0,
                        0.0,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbomonokai",
                "default": {
                    "accentcolor": [
                        0.501960784313725,
                        0.501960784313725,
                        0.501960784313725,
                        1.0
                    ],
                    "bgcolor": [
                        0.0,
                        0.0,
                        0.0,
                        1.0
                    ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [
                            0.0,
                            0.0,
                            0.0,
                            1.0
                        ],
                        "color1": [
                            0.031372549019608,
                            0.125490196078431,
                            0.211764705882353,
                            1.0
                        ],
                        "color2": [
                            0.263682,
                            0.004541,
                            0.038797,
                            1.0
                        ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "clearcolor": [
                        0.976470588235294,
                        0.96078431372549,
                        0.917647058823529,
                        1.0
                    ],
                    "color": [
                        0.611764705882353,
                        0.125490196078431,
                        0.776470588235294,
                        1.0
                    ],
                    "editing_bgcolor": [
                        0.976470588235294,
                        0.96078431372549,
                        0.917647058823529,
                        1.0
                    ],
                    "elementcolor": [
                        0.749019607843137,
                        0.83921568627451,
                        1.0,
                        1.0
                    ],
                    "fontname": [
                        "Lato"
                    ],
                    "locked_bgcolor": [
                        0.976470588235294,
                        0.96078431372549,
                        0.917647058823529,
                        1.0
                    ],
                    "stripecolor": [
                        0.796078431372549,
                        0.207843137254902,
                        1.0,
                        1.0
                    ],
                    "textcolor": [
                        0.129412,
                        0.129412,
                        0.129412,
                        1.0
                    ]
                },
                "parentstyle": "",
                "multi": 0
            }
        ]
    }
}
