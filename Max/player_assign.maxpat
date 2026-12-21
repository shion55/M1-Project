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
            45.0,
            85.0,
            1020.0,
            520.0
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
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        34.0,
                        22.0,
                        600.0,
                        23.0
                    ],
                    "text": "ARM ASSIGNMENT  |  VALID AZIMUTH AND ELEVATION TRIGGER"
                }
            },
            {
                "box": {
                    "id": "arguments",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        34.0,
                        50.0,
                        785.0,
                        20.0
                    ],
                    "text": "Arguments: body active, left azimuth / valid / elevation / valid, right azimuth / valid / elevation / valid"
                }
            },
            {
                "box": {
                    "id": "body",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        35.0,
                        87.0,
                        80.0,
                        22.0
                    ],
                    "text": "r #1"
                }
            },
            {
                "box": {
                    "id": "threshold",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        175.0,
                        87.0,
                        75.0,
                        22.0
                    ],
                    "text": "r upoffset"
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "left-heading",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        36.0,
                        150.0,
                        160.0,
                        23.0
                    ],
                    "text": "LEFT ARM"
                }
            },
            {
                "box": {
                    "id": "left-azimuth",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        109.0,
                        219.0,
                        55.0,
                        22.0
                    ],
                    "text": "r #2"
                }
            },
            {
                "box": {
                    "id": "left-azimuth-valid",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        34.5,
                        219.0,
                        68.0,
                        22.0
                    ],
                    "text": "r #3"
                }
            },
            {
                "box": {
                    "id": "left-elevation",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        234.0,
                        219.0,
                        55.0,
                        22.0
                    ],
                    "text": "r #4"
                }
            },
            {
                "box": {
                    "id": "left-elevation-valid",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        325.33333333333337,
                        219.0,
                        68.0,
                        22.0
                    ],
                    "text": "r #5"
                }
            },
            {
                "box": {
                    "id": "left-azimuth-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        36.0,
                        187.0,
                        140.0,
                        20.0
                    ],
                    "text": "Azimuth / valid"
                }
            },
            {
                "box": {
                    "id": "left-elevation-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        200.0,
                        187.0,
                        140.0,
                        20.0
                    ],
                    "text": "Elevation / valid"
                }
            },
            {
                "box": {
                    "id": "left-azimuth-gate",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        36.0,
                        287.0,
                        65.0,
                        22.0
                    ],
                    "text": "gate 1 0"
                }
            },
            {
                "box": {
                    "id": "left-playing-values",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        146.0,
                        287.0,
                        288.0,
                        22.0
                    ],
                    "text": "pak 0 -90. 0 -82. 0"
                }
            },
            {
                "box": {
                    "id": "left-playing-condition",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        146.0,
                        327.0,
                        231.0,
                        22.0
                    ],
                    "text": "expr $i1 && $i3 && $i5 && $f2 >= $f4"
                }
            },
            {
                "box": {
                    "id": "left-playing-change",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        146.0,
                        366.0,
                        55.0,
                        22.0
                    ],
                    "text": "change"
                }
            },
            {
                "box": {
                    "comment": "left azimuth",
                    "id": "left-azimuth-out",
                    "index": 1,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        36.0,
                        432.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "left playing",
                    "id": "left-playing-out",
                    "index": 2,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        146.0,
                        432.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "fontface": 1,
                    "fontsize": 14.0,
                    "id": "right-heading",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        527.0,
                        150.0,
                        160.0,
                        23.0
                    ],
                    "text": "RIGHT ARM"
                }
            },
            {
                "box": {
                    "id": "right-azimuth",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        602.0,
                        219.0,
                        55.0,
                        22.0
                    ],
                    "text": "r #6"
                }
            },
            {
                "box": {
                    "id": "right-azimuth-valid",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        527.0,
                        219.0,
                        70.0,
                        22.0
                    ],
                    "text": "r #7"
                }
            },
            {
                "box": {
                    "id": "right-elevation",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        712.0,
                        219.0,
                        55.0,
                        22.0
                    ],
                    "text": "r #8"
                }
            },
            {
                "box": {
                    "id": "right-elevation-valid",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        811.0,
                        219.0,
                        70.0,
                        22.0
                    ],
                    "text": "r #9"
                }
            },
            {
                "box": {
                    "id": "right-azimuth-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        527.0,
                        187.0,
                        140.0,
                        20.0
                    ],
                    "text": "Azimuth / valid"
                }
            },
            {
                "box": {
                    "id": "right-elevation-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        691.0,
                        187.0,
                        140.0,
                        20.0
                    ],
                    "text": "Elevation / valid"
                }
            },
            {
                "box": {
                    "id": "right-azimuth-gate",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        527.0,
                        287.0,
                        65.0,
                        22.0
                    ],
                    "text": "gate 1 0"
                }
            },
            {
                "box": {
                    "id": "right-playing-values",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        637.0,
                        287.0,
                        288.0,
                        22.0
                    ],
                    "text": "pak 0 -90. 0 -82. 0"
                }
            },
            {
                "box": {
                    "id": "right-playing-condition",
                    "maxclass": "newobj",
                    "numinlets": 5,
                    "numoutlets": 1,
                    "outlettype": [
                        ""
                    ],
                    "patching_rect": [
                        637.0,
                        327.0,
                        231.0,
                        22.0
                    ],
                    "text": "expr $i1 && $i3 && $i5 && $f2 >= $f4"
                }
            },
            {
                "box": {
                    "id": "right-playing-change",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [
                        "",
                        "int",
                        "int"
                    ],
                    "patching_rect": [
                        637.0,
                        366.0,
                        55.0,
                        22.0
                    ],
                    "text": "change"
                }
            },
            {
                "box": {
                    "comment": "right azimuth",
                    "id": "right-azimuth-out",
                    "index": 4,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        527.0,
                        432.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
                    "comment": "right playing",
                    "id": "right-playing-out",
                    "index": 5,
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        637.0,
                        432.0,
                        30.0,
                        30.0
                    ]
                }
            },
            {
                "box": {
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
                    "id": "layout-shared",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        18.0,
                        12.0,
                        970.0,
                        112.0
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
                    "id": "layout-left",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        18.0,
                        140.0,
                        468.0,
                        339.0
                    ],
                    "rounded": 10
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-left-az-out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        74.0,
                        438.0,
                        67.0,
                        20.0
                    ],
                    "text": "AZIMUTH"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-left-play-out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        185.0,
                        438.0,
                        81.0,
                        20.0
                    ],
                    "text": "PLAYING"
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
                    "id": "layout-right",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        509.0,
                        140.0,
                        468.0,
                        339.0
                    ],
                    "rounded": 10
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-right-az-out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        565.0,
                        438.0,
                        67.0,
                        20.0
                    ],
                    "text": "AZIMUTH"
                }
            },
            {
                "box": {
                    "fontface": 0,
                    "fontsize": 12.0,
                    "id": "layout-right-play-out",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        676.0,
                        438.0,
                        81.0,
                        20.0
                    ],
                    "text": "PLAYING"
                }
            },
            {
                "box": {
                    "id": "left-elevation-gate",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        407.0,
                        366.0,
                        75.0,
                        22.0
                    ],
                    "text": "gate 1 0"
                }
            },
            {
                "box": {
                    "id": "left-elevation-out",
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        280,
                        432,
                        30,
                        30.0
                    ],
                    "text": "",
                    "index": 3,
                    "comment": "left elevation",
                    "outlettype": []
                }
            },
            {
                "box": {
                    "id": "right-elevation-gate",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "patching_rect": [
                        898.0,
                        366.0,
                        75.0,
                        22.0
                    ],
                    "text": "gate 1 0"
                }
            },
            {
                "box": {
                    "id": "right-elevation-out",
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [
                        750,
                        432,
                        30,
                        30.0
                    ],
                    "text": "",
                    "index": 6,
                    "comment": "right elevation",
                    "outlettype": []
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "color": [
                        0.43,
                        0.34,
                        0.6,
                        0.92
                    ],
                    "destination": [
                        "left-playing-values",
                        0
                    ],
                    "midpoints": [
                        44.5,
                        133.0,
                        139.0,
                        133.0,
                        139.0,
                        270.0,
                        155.5,
                        270.0
                    ],
                    "order": 1,
                    "source": [
                        "body",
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
                        "right-playing-values",
                        0
                    ],
                    "midpoints": [
                        44.5,
                        133.0,
                        630.0,
                        133.0,
                        630.0,
                        270.0,
                        646.5,
                        270.0
                    ],
                    "order": 0,
                    "source": [
                        "body",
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
                        "left-azimuth-gate",
                        1
                    ],
                    "midpoints": [
                        118.5,
                        262.0,
                        91.5,
                        262.0
                    ],
                    "source": [
                        "left-azimuth",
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
                        "left-azimuth-out",
                        0
                    ],
                    "source": [
                        "left-azimuth-gate",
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
                        "left-azimuth-gate",
                        0
                    ],
                    "midpoints": [
                        44.0,
                        254.0,
                        45.5,
                        254.0
                    ],
                    "source": [
                        "left-azimuth-valid",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "left-playing-values",
                        1
                    ],
                    "order": 1,
                    "source": [
                        "left-elevation",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "left-playing-values",
                        2
                    ],
                    "order": 1,
                    "source": [
                        "left-elevation-valid",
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
                        "left-playing-out",
                        0
                    ],
                    "source": [
                        "left-playing-change",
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
                        "left-playing-change",
                        0
                    ],
                    "source": [
                        "left-playing-condition",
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
                        "left-playing-condition",
                        0
                    ],
                    "source": [
                        "left-playing-values",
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
                        "right-azimuth-gate",
                        1
                    ],
                    "midpoints": [
                        611.5,
                        262.0,
                        582.5,
                        262.0
                    ],
                    "source": [
                        "right-azimuth",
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
                        "right-azimuth-out",
                        0
                    ],
                    "source": [
                        "right-azimuth-gate",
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
                        "right-azimuth-gate",
                        0
                    ],
                    "midpoints": [
                        536.5,
                        254.0,
                        536.5,
                        254.0
                    ],
                    "source": [
                        "right-azimuth-valid",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "right-playing-values",
                        1
                    ],
                    "order": 1,
                    "source": [
                        "right-elevation",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "destination": [
                        "right-playing-values",
                        2
                    ],
                    "order": 1,
                    "source": [
                        "right-elevation-valid",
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
                        "right-playing-out",
                        0
                    ],
                    "source": [
                        "right-playing-change",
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
                        "right-playing-change",
                        0
                    ],
                    "source": [
                        "right-playing-condition",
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
                        "right-playing-condition",
                        0
                    ],
                    "source": [
                        "right-playing-values",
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
                        "left-playing-values",
                        3
                    ],
                    "midpoints": [
                        184.5,
                        127.0,
                        441.0,
                        127.0,
                        441.0,
                        270.0,
                        424.5,
                        270.0
                    ],
                    "order": 1,
                    "source": [
                        "threshold",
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
                        "right-playing-values",
                        3
                    ],
                    "midpoints": [
                        184.5,
                        127.0,
                        932.0,
                        127.0,
                        932.0,
                        270.0,
                        915.5,
                        270.0
                    ],
                    "order": 0,
                    "source": [
                        "threshold",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "left-azimuth-valid",
                        0
                    ],
                    "destination": [
                        "left-playing-values",
                        4
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "right-azimuth-valid",
                        0
                    ],
                    "destination": [
                        "right-playing-values",
                        4
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "left-elevation-valid",
                        0
                    ],
                    "destination": [
                        "left-elevation-gate",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "left-elevation",
                        0
                    ],
                    "destination": [
                        "left-elevation-gate",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "left-elevation-gate",
                        0
                    ],
                    "destination": [
                        "left-elevation-out",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "right-elevation-valid",
                        0
                    ],
                    "destination": [
                        "right-elevation-gate",
                        0
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "right-elevation",
                        0
                    ],
                    "destination": [
                        "right-elevation-gate",
                        1
                    ]
                }
            },
            {
                "patchline": {
                    "source": [
                        "right-elevation-gate",
                        0
                    ],
                    "destination": [
                        "right-elevation-out",
                        0
                    ]
                }
            }
        ]
    }
}
