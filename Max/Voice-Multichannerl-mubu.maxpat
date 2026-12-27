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
        "style": "M1_Base",
        "boxes": [
            {
                "box": {
                    "id": "shared_microphone",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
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
                        "rect": [ 134.0, 134.0, 600.0, 520.0 ],
                        "style": "M1_Base",
                        "boxes": [
                            {
                                "box": {
                                    "id": "obj-1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 74.0, 98.0, 46.0, 26.0 ],
                                    "text": "adc~ 9"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-2",
                                    "maxclass": "ezadc~",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 24.0, 35.0, 45.0, 45.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-4",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 24.0, 98.0, 31.0, 26.0 ],
                                    "text": "*~ 4"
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
                                    "patching_rect": [ 200.0, 36.0, 193.0, 26.0 ]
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
                                    "patching_rect": [ 200.0, 84.0, 193.0, 95.0 ],
                                    "setfilter": [ 0, 2, 1, 0, 0, 185.7497100830078, 1.044811725616455, 0.9178906083106995, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0 ]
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
                                    "patching_rect": [ 24.0, 235.0, 92.0, 23.0 ],
                                    "text": "biquad~"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-22",
                                    "maxclass": "spectroscope~",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 200.0, 295.0, 193.0, 112.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "obj-24",
                                    "id": "panel-signal-obj-24-0",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 24.0, 370.0, 28.0, 26.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "panel-signal-obj-24-0", 0 ],
                                    "midpoints": [ 83.5, 224.0, 8.0, 224.0, 8.0, 360.0, 33.5, 360.0 ],
                                    "source": [ "obj-1", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-4", 0 ],
                                    "source": [ "obj-2", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-24", 0 ],
                                    "midpoints": [ 209.5, 225.0, 33.5, 225.0 ],
                                    "source": [ "obj-23", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-22", 0 ],
                                    "midpoints": [ 33.5, 268.0, 209.5, 268.0 ],
                                    "order": 0,
                                    "source": [ "obj-24", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "panel-signal-obj-24-0", 0 ],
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
                                    "destination": [ "obj-24", 0 ],
                                    "source": [ "obj-4", 0 ]
                                }
                            }
                        ],
                        "styles": [
                            {
                                "name": "M1_Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                    "bgfillcolor": {
                                        "angle": 270.0,
                                        "autogradient": 0.0,
                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "proportion": 0.5,
                                        "type": "gradient"
                                    },
                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "fontface": [ 0 ],
                                    "fontname": [ "Noto Sans JP Medium" ],
                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                    "textjustification": [ 0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SoundProcess_M1Base",
                                "default": {
                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "Spat_M1Base",
                                "default": {
                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SubP_M1Base",
                                "default": {
                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ],
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                    },
                    "patching_rect": [ 30.0, 43.70370227098465, 205.0, 26.0 ],
                    "saved_object_attributes": {
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p microphone",
                    "varname": "shared_microphone"
                }
            },
            {
                "box": {
                    "id": "shared_tracking",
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
                        "rect": [ 134.0, 134.0, 1050.0, 620.0 ],
                        "style": "M1_Base",
                        "visible": 1,
                        "boxes": [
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
                                        "rect": [ 34.0, 77.0, 928.0, 844.0 ],
                                        "style": "M1_Base",
                                        "visible": 1,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 242.0, 329.0, 36.60714250802994, 24.0 ],
                                                    "text": "ID"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "js",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 52.0, 142.66210889816284, 156.0, 26.0 ],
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
                                                    "bubble_bgcolor": [ 0.592156862745098, 0.592156862745098, 0.592156862745098, 1.0 ],
                                                    "fontsize": 14.0,
                                                    "id": "label0",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 393.0, 159.0, 160.0, 27.0 ],
                                                    "text": "操作する人物"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "route0",
                                                    "maxclass": "newobj",
                                                    "numinlets": 11,
                                                    "numoutlets": 11,
                                                    "outlettype": [ "", "", "", "", "", "", "", "", "", "", "" ],
                                                    "patching_rect": [ 242.0, 191.0, 999.0, 26.0 ],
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
                                                    "patching_rect": [ 242.0, 285.0, 77.0, 26.0 ]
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
                                                    "patching_rect": [ 340.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 340.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 438.0, 285.0, 77.0, 26.0 ]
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
                                                        "style": "M1_Base",
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-1",
                                                                    "linecount": 2,
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                                    "style": "R_M1Base",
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
                                                        ],
                                                        "styles": [
                                                            {
                                                                "name": "M1_Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                                    "bgfillcolor": {
                                                                        "angle": 270.0,
                                                                        "autogradient": 0.0,
                                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "proportion": 0.5,
                                                                        "type": "gradient"
                                                                    },
                                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "fontface": [ 0 ],
                                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                                    "textjustification": [ 0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "R_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "S_M1Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SoundProcess_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "Spat_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SubP_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            }
                                                        ],
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                                    },
                                                    "patching_rect": [ 438.0, 238.0, 78.0, 26.0 ],
                                                    "saved_object_attributes": {
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                        "style": "M1_Base"
                                                    },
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
                                                    "patching_rect": [ 438.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 536.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 536.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 634.0, 285.0, 77.0, 26.0 ]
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
                                                        "style": "M1_Base",
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "id": "obj-1",
                                                                    "linecount": 2,
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 120.91031861305237, 29.0, 58.0, 22.0 ],
                                                                    "style": "R_M1Base",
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
                                                        ],
                                                        "styles": [
                                                            {
                                                                "name": "M1_Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                                    "bgfillcolor": {
                                                                        "angle": 270.0,
                                                                        "autogradient": 0.0,
                                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "proportion": 0.5,
                                                                        "type": "gradient"
                                                                    },
                                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "fontface": [ 0 ],
                                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                                    "textjustification": [ 0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "R_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "S_M1Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SoundProcess_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "Spat_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SubP_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            }
                                                        ],
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                                    },
                                                    "patching_rect": [ 634.0, 238.0, 78.0, 26.0 ],
                                                    "saved_object_attributes": {
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                        "style": "M1_Base"
                                                    },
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
                                                    "patching_rect": [ 634.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 732.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_5",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 732.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 830.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_6",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 830.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 928.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 928.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 1026.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_8",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 1026.0, 330.0, 92.0, 26.0 ],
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
                                                    "outlettype": [ "", "bang" ],
                                                    "parameter_enable": 0,
                                                    "patching_rect": [ 1124.0, 285.0, 77.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "s0_9",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 1124.0, 330.0, 92.0, 26.0 ],
                                                    "style": "S_M1Base",
                                                    "text": "s LupValid1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "osc-mode",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 52.0, 4.75, 180.00000536441803, 26.0 ],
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
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 52.25, 45.5, 35.0, 26.0 ],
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
                                                    "patching_rect": [ 52.0, 89.0, 62.0, 26.0 ],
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
                                                    "patching_rect": [ 95.0, 45.25, 113.31057453155518, 26.0 ],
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
                                                    "destination": [ "route0", 0 ],
                                                    "source": [ "js", 0 ]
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
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "color": [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
                                                        "color1": [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
                                                        "color2": [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.662745098039216, 0.529411764705882, 0.309803921568627, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "js_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.662745098039216, 0.709803921568627, 0.870588235294118, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 25.0, 120.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p oscfrompython"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-12",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 275.0, 25.0, 90.0, 26.0 ],
                                    "text": "loadmess 180."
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
                                    "patching_rect": [ 275.0, 75.0, 63.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s azoffset"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-18",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 500.0, 25.0, 88.0, 26.0 ],
                                    "text": "loadmess -62."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-16",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 500.0, 75.0, 106.0605987906456, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s upoffset"
                                }
                            },
                            {
                                "box": {
                                    "id": "perf-mode-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 230.0, 167.74192583560944, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s performance_test_mode"
                                }
                            },
                            {
                                "box": {
                                    "id": "test-arm-mode",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 245.0, 230.0, 130.0, 26.0 ],
                                    "text": "prepend testmode"
                                }
                            },
                            {
                                "box": {
                                    "id": "test-arm-focus",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 355.0, 610.0, 130.0, 26.0 ],
                                    "text": "prepend focus"
                                }
                            },
                            {
                                "box": {
                                    "id": "test-arm-key",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 4,
                                    "outlettype": [ "int", "int", "int", "int" ],
                                    "patching_rect": [ 30.0, 313.0, 72.0, 26.0 ],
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
                                    "patching_rect": [ 83.0, 375.0, 115.0, 26.0 ],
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
                                    "patching_rect": [ 450.0, 313.0, 72.0, 26.0 ],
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
                                    "patching_rect": [ 503.0, 375.0, 160.0, 26.0 ],
                                    "text": "prepend keyrelease"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-tracking-perf-mode-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 160.0, 259.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_tracking_perf-mode_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-tracking-test-arm-focus-0-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 355.0, 665.0, 320.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s m1_ui_tracking_test-arm-focus_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-tracking-test-arm-keydown-0-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 83.0, 438.0, 300.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s m1_ui_tracking_test-arm-keydown_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-tracking-test-arm-keyrelease-0-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 503.0, 438.0, 312.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s m1_ui_tracking_test-arm-keyrelease_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-tracking-test-arm-mode-0-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 245.0, 282.0, 259.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s m1_ui_tracking_test-arm-mode_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-tracking-test-p1-xy-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 540.0, 294.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_tracking_test-p1-xy_0"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "obj-11", 0 ],
                                    "source": [ "obj-12", 0 ]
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
                                    "destination": [ "ui-tracking-test-arm-focus-0-send", 0 ],
                                    "source": [ "test-arm-focus", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test-arm-keydown", 0 ],
                                    "source": [ "test-arm-key", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-tracking-test-arm-keydown-0-send", 0 ],
                                    "source": [ "test-arm-keydown", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-tracking-test-arm-keyrelease-0-send", 0 ],
                                    "source": [ "test-arm-keyrelease", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test-arm-keyrelease", 0 ],
                                    "source": [ "test-arm-keyup", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-tracking-test-arm-mode-0-send", 0 ],
                                    "source": [ "test-arm-mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "perf-mode-send", 0 ],
                                    "order": 1,
                                    "source": [ "ui-tracking-perf-mode-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test-arm-mode", 0 ],
                                    "midpoints": [ 39.5, 194.0, 254.5, 194.0 ],
                                    "order": 0,
                                    "source": [ "ui-tracking-perf-mode-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test-arm-focus", 0 ],
                                    "midpoints": [ 39.5, 600.0, 364.5, 600.0 ],
                                    "source": [ "ui-tracking-test-p1-xy-0-receive", 0 ]
                                }
                            }
                        ],
                        "styles": [
                            {
                                "name": "M1_Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                    "bgfillcolor": {
                                        "angle": 270.0,
                                        "autogradient": 0.0,
                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "proportion": 0.5,
                                        "type": "gradient"
                                    },
                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "fontface": [ 0 ],
                                    "fontname": [ "Noto Sans JP Medium" ],
                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                    "textjustification": [ 0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SoundProcess_M1Base",
                                "default": {
                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "Spat_M1Base",
                                "default": {
                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SubP_M1Base",
                                "default": {
                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ],
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                    },
                    "patching_rect": [ 550.0, 35.55555438995361, 185.0, 26.0 ],
                    "saved_object_attributes": {
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p tracking",
                    "varname": "shared_tracking"
                }
            },
            {
                "box": {
                    "id": "mode_interaction",
                    "maxclass": "newobj",
                    "numinlets": 1,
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
                        "rect": [ 134.0, 134.0, 1437.0, 844.0 ],
                        "style": "M1_Base",
                        "visible": 1,
                        "boxes": [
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
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 34.0, 77.0, 1437.0, 844.0 ],
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-4",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 25.0, 317.0, 55.0, 26.0 ],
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
                                                    "patching_rect": [ 196.0, 317.0, 80.09950122237206, 26.0 ],
                                                    "style": "S_M1Base",
                                                    "text": "s experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-7",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 196.0, 261.0, 115.35835599899292, 26.0 ],
                                                    "text": "route /experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-3",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 25.0, 261.0, 90.78497838973999, 26.0 ],
                                                    "text": "route /record"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ctrl-mode",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 25.0, 26.0, 165.52900195121765, 26.0 ],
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
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 25.0, 76.0, 35.0, 26.0 ],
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
                                                    "patching_rect": [ 25.0, 192.0, 201.0, 26.0 ],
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
                                                    "patching_rect": [ 370.0, 76.0, 104.09555792808533, 26.0 ],
                                                    "text": "udpreceive 9000"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "operating-mode",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 207.0, 26.0, 170.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "r experience_mode_select"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "interaction-osc-open",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 207.0, 76.0, 54.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "== 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "interaction-osc-gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 207.0, 131.0, 182.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "gate 1 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "performance-route",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 370.0, 131.0, 185.0, 24.0 ],
                                                    "text": "route /performance/record"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "performance-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 370.0, 198.0, 177.0, 24.0 ],
                                                    "text": "s m1_performance_record"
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
                                                    "destination": [ "obj-3", 0 ],
                                                    "order": 1,
                                                    "source": [ "ctrl-gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-7", 0 ],
                                                    "midpoints": [ 34.5, 228.0, 205.5, 228.0 ],
                                                    "order": 0,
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
                                                    "source": [ "interaction-osc-gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "interaction-osc-gate", 0 ],
                                                    "source": [ "interaction-osc-open", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "performance-route", 0 ],
                                                    "source": [ "obj-1", 0 ]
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
                                                    "destination": [ "voice-experience", 0 ],
                                                    "source": [ "obj-7", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "interaction-osc-open", 0 ],
                                                    "source": [ "operating-mode", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "interaction-osc-gate", 1 ],
                                                    "source": [ "performance-route", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "performance-send", 0 ],
                                                    "source": [ "performance-route", 0 ]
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
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "color": [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
                                                        "color1": [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
                                                        "color2": [ 0.172137149796092, 0.172137100044002, 0.172137113045018, 1 ],
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.662745098039216, 0.529411764705882, 0.309803921568627, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 26.0, 220.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p oscfromtablet"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-21",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 150.0, 56.2499994635582, 26.0 ],
                                    "text": "*~ 2."
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-41",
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
                                        "rect": [ 130.0, 134.0, 540.0, 390.0 ],
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "raw-container",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 358.0, 100.0, 145.0, 22.0 ],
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
                                                    "style": "SoundProcess_M1Base",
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
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 35.0, 166.0, 325.0, 22.0 ],
                                                    "saved_object_attributes": {
                                                        "verbose": 1
                                                    },
                                                    "style": "SoundProcess_M1Base",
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 217.0, 100.0, 59.0, 22.0 ],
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
                                                    "patching_rect": [ 350.0, 222.0, 30.0, 30.0 ]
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
                                                    "destination": [ "record-done", 0 ],
                                                    "source": [ "obj-2", 1 ]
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
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.662745098039216, 0.529411764705882, 0.309803921568627, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 214.0, 189.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p muburecord"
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
                                    "patching_rect": [ 200.0, 150.0, 24.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-48",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 200.0, 92.0, 54.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r record"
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
                                            "minor": 1,
                                            "revision": 4,
                                            "architecture": "x64",
                                            "modernui": 1
                                        },
                                        "classnamespace": "box",
                                        "rect": [ 134.0, 134.0, 735.0, 375.0 ],
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "analysis-title",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 26.0, 17.0, 350.0, 24.0 ],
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
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 26.0, 64.0, 30.0, 30.0 ]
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 170.0, 64.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "control-record",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 26.0, 113.0, 110.0, 26.0 ],
                                                    "text": "prepend record"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "control-done",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 170.0, 113.0, 160.0, 26.0 ],
                                                    "text": "prepend recorder_done"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "experience",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 352.0, 70.0, 98.0, 26.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r experience"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "control-experience",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 352.0, 113.0, 144.0, 26.0 ],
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
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 26.0, 193.0, 160.0, 26.0 ],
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
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 26.0, 250.0, 455.0, 26.0 ],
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
                                                    "patching_rect": [ 206.0, 173.0, 410.0, 24.0 ],
                                                    "text": "PCM in memory; original-rate speech clip goes to voiceDB"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "worker-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 26.0, 303.0, 470.0, 24.0 ],
                                                    "text": "Python returns source-frame speech boundaries"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "vad-node", 0 ],
                                                    "source": [ "clip", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "clip", 0 ],
                                                    "midpoints": [ 179.5, 183.0, 35.5, 183.0 ],
                                                    "source": [ "control-done", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "clip", 0 ],
                                                    "midpoints": [ 361.5, 160.0, 188.0, 160.0, 188.0, 184.0, 35.5, 184.0 ],
                                                    "source": [ "control-experience", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "clip", 0 ],
                                                    "source": [ "control-record", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "control-done", 0 ],
                                                    "source": [ "done-in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "control-experience", 0 ],
                                                    "source": [ "experience", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "control-record", 0 ],
                                                    "source": [ "record-in", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "clip", 0 ],
                                                    "midpoints": [ 35.5, 286.0, 20.0, 286.0, 20.0, 183.0, 35.5, 183.0 ],
                                                    "source": [ "vad-node", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.662745098039216, 0.529411764705882, 0.309803921568627, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 280.0, 189.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p speech_analysis"
                                }
                            },
                            {
                                "box": {
                                    "id": "voice-playback",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 2,
                                    "outlettype": [ "multichannelsignal", "multichannelsignal" ],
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
                                        "rect": [ 80.0, 525.0, 1852.0, 921.0 ],
                                        "style": "M1_Base",
                                        "visible": 1,
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 14.0,
                                                    "id": "controls-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 762.0, 286.0, 27.0 ],
                                                    "text": "SHARED BASE GRAIN SETTINGS"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-1",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 35.0, 824.0, 117.09091258049011, 26.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r duration_num"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-12",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 35.0, 897.0, 101.8181848526001, 26.0 ],
                                                    "style": "S_M1Base",
                                                    "text": "s granu_dur"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-2",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 193.0, 824.0, 105.45454859733582, 26.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r period_num"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "obj-99",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 193.0, 897.0, 129.81818568706512, 26.0 ],
                                                    "style": "S_M1Base",
                                                    "text": "s granu_period"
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
                                                    "patching_rect": [ 46.0, 25.0, 160.0, 27.0 ],
                                                    "text": "ONE VOICE"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-assign",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 6,
                                                    "outlettype": [ "", "", "", "", "", "" ],
                                                    "patching_rect": [ 46.0, 80.0, 609.0, 26.0 ],
                                                    "text": "player_assign bodyactive1 Laz1 LazValid1 Lup1 LupValid1 Raz1 RazValid1 Rup1 RupValid1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-left-heading",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 46.0, 158.0, 211.0, 24.0 ],
                                                    "text": "LEFT HAND  |  POSITION"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-left-voice",
                                                    "maxclass": "newobj",
                                                    "numinlets": 4,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "multichannelsignal" ],
                                                    "patching_rect": [ 46.0, 214.0, 390.0, 26.0 ],
                                                    "text": "player_granular"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-left-azimuth-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 81.0, 269.0, 171.0, 26.0 ],
                                                    "style": "S_M1Base",
                                                    "text": "s p1_left_azimuth"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-right-heading",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 309.0, 162.0, 148.0, 24.0 ],
                                                    "text": "RIGHT HAND  |  GRAIN"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-right-azimuth-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 505.0, 214.0, 155.0, 26.0 ],
                                                    "style": "S_M1Base",
                                                    "text": "s p1_right_azimuth"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-pair",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "multichannelsignal" ],
                                                    "patching_rect": [ 46.0, 333.0, 259.0, 26.0 ],
                                                    "style": "SoundProcess_M1Base",
                                                    "text": "mc.combine~ 2 @chans 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-gain-control",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 262.0, 373.0, 188.0, 26.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r~ granular_gain_adjust"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-gain",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "multichannelsignal" ],
                                                    "patching_rect": [ 46.0, 415.0, 235.0, 26.0 ],
                                                    "style": "SoundProcess_M1Base",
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
                                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                                    "parameter_enable": 1,
                                                    "patching_rect": [ 46.0, 466.0, 112.0, 104.0 ],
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
                                                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                                                    "patching_rect": [ 46.0, 587.0, 220.0, 26.0 ],
                                                    "style": "SoundProcess_M1Base",
                                                    "text": "mc.separate~ 1 1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Voice / source 1",
                                                    "id": "p1-left-out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 46.0, 634.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Silent in Interaction / source 2",
                                                    "id": "p1-right-out",
                                                    "index": 2,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 146.5, 634.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "angle": 270.0,
                                                    "background": 1,
                                                    "bgcolor": [ 0.18, 0.43, 0.66, 0.1 ],
                                                    "border": 1,
                                                    "bordercolor": [ 0.18, 0.43, 0.66, 0.45 ],
                                                    "id": "layout-settings",
                                                    "maxclass": "panel",
                                                    "mode": 0,
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 18.0, 745.0, 338.0, 214.0 ],
                                                    "proportion": 0.5,
                                                    "rounded": 10
                                                }
                                            },
                                            {
                                                "box": {
                                                    "angle": 270.0,
                                                    "background": 1,
                                                    "bgcolor": [ 0.16, 0.5, 0.41, 0.1 ],
                                                    "border": 1,
                                                    "bordercolor": [ 0.16, 0.5, 0.41, 0.45 ],
                                                    "id": "layout-p1",
                                                    "maxclass": "panel",
                                                    "mode": 0,
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 18.0, 13.0, 742.0, 674.0 ],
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
                                                    "patching_rect": [ 238.0, 457.0, 116.0, 24.0 ],
                                                    "text": "VOICE GAIN"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "silent-source",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 300.0, 269.0, 58.0, 26.0 ],
                                                    "text": "sig~ 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "left-elevation-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 370.0, 343.0, 165.0, 26.0 ],
                                                    "text": "s m1_left_elevation"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "right-elevation-send",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 665.0, 343.0, 165.0, 26.0 ],
                                                    "text": "s m1_right_elevation"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-12", 0 ],
                                                    "source": [ "obj-1", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "p1-split", 0 ],
                                                    "source": [ "obj-146", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-99", 0 ],
                                                    "source": [ "obj-2", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "left-elevation-send", 0 ],
                                                    "order": 0,
                                                    "source": [ "p1-assign", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.18, 0.43, 0.66, 0.92 ],
                                                    "destination": [ "p1-left-azimuth-send", 0 ],
                                                    "midpoints": [ 55.5, 146.0, 40.5, 146.0, 40.5, 253.0, 90.5, 253.0 ],
                                                    "order": 0,
                                                    "source": [ "p1-assign", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-left-voice", 3 ],
                                                    "midpoints": [ 645.5, 146.0, 466.0, 146.0, 466.0, 198.0, 426.5, 198.0 ],
                                                    "order": 1,
                                                    "source": [ "p1-assign", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-left-voice", 2 ],
                                                    "midpoints": [ 291.5, 137.0, 477.0, 137.0, 477.0, 205.0, 302.83333333333337, 205.0 ],
                                                    "order": 1,
                                                    "source": [ "p1-assign", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.43, 0.34, 0.6, 0.92 ],
                                                    "destination": [ "p1-left-voice", 1 ],
                                                    "midpoints": [ 173.5, 145.0, 266.0, 145.0, 266.0, 194.0, 179.16666666666669, 194.0 ],
                                                    "source": [ "p1-assign", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.18, 0.43, 0.66, 0.92 ],
                                                    "destination": [ "p1-left-voice", 0 ],
                                                    "order": 1,
                                                    "source": [ "p1-assign", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.18, 0.43, 0.66, 0.92 ],
                                                    "destination": [ "p1-right-azimuth-send", 0 ],
                                                    "midpoints": [ 409.5, 132.0, 705.0, 132.0, 705.0, 198.0, 514.5, 198.0 ],
                                                    "source": [ "p1-assign", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "right-elevation-send", 0 ],
                                                    "order": 0,
                                                    "source": [ "p1-assign", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "obj-146", 0 ],
                                                    "source": [ "p1-gain", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-gain", 1 ],
                                                    "source": [ "p1-gain-control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "p1-pair", 0 ],
                                                    "source": [ "p1-left-voice", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "p1-gain", 0 ],
                                                    "source": [ "p1-pair", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "p1-left-out", 0 ],
                                                    "source": [ "p1-split", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "p1-right-out", 0 ],
                                                    "source": [ "p1-split", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-pair", 1 ],
                                                    "midpoints": [ 309.5, 312.0, 295.5, 312.0 ],
                                                    "source": [ "silent-source", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 422.0, 290.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p playback"
                                }
                            },
                            {
                                "box": {
                                    "hidden": 1,
                                    "id": "obj-29",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 661.0, 450.0, 73.0, 26.0 ],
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
                                    "patching_rect": [ 661.0, 500.0, 22.0, 22.0 ]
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
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "obj-13",
                                                    "linecount": 2,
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
                                                    "patching_rect": [ 410.0, 237.0, 91.0, 22.0 ],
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
                                                    "patching_rect": [ 410.0, 284.0, 20.0, 20.0 ]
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
                                                    "patching_rect": [ 410.0, 331.0, 72.0, 22.0 ],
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
                                                    "patching_rect": [ 410.0, 438.0, 190.0, 22.0 ],
                                                    "style": "S_M1Base",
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
                                                    "linecount": 2,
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
                                                    "linecount": 2,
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
                                                    "midpoints": [ 569.5, 227.0, 140.0, 227.0, 140.0, 235.0, 49.5, 235.0 ],
                                                    "source": [ "obj-11", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-4", 0 ],
                                                    "hidden": 1,
                                                    "midpoints": [ 869.5, 424.0, 419.5, 424.0 ],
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
                                                    "midpoints": [ 719.5, 432.0, 419.5, 432.0 ],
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
                                                    "midpoints": [ 419.5, 135.0, 569.5, 135.0 ],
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
                                                    "midpoints": [ 419.5, 224.0, 404.0, 224.0, 404.0, 428.0, 419.5, 428.0 ],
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
                                                    "source": [ "obj-40", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-45", 0 ],
                                                    "midpoints": [ 189.5, 300.0, 49.5, 300.0 ],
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
                                                    "midpoints": [ 135.5, 135.0, 157.5, 135.0 ],
                                                    "source": [ "obj-43", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-40", 0 ],
                                                    "midpoints": [ 49.5, 135.0, 134.5, 135.0 ],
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
                                                    "midpoints": [ 49.5, 90.0, 315.5, 90.0 ],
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
                                                    "midpoints": [ 569.5, 428.0, 419.5, 428.0 ],
                                                    "source": [ "obj-8", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "obj-11", 0 ],
                                                    "source": [ "obj-9", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 556.0, 550.0, 124.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p highlight position"
                                }
                            },
                            {
                                "box": {
                                    "id": "voice-track-predef",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 3,
                                    "outlettype": [ "", "", "" ],
                                    "patching_rect": [ 30.0, 640.0, 485.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "savegui": 0,
                                        "verbose": 1
                                    },
                                    "style": "SoundProcess_M1Base",
                                    "text": "mubu.track voiceDB audio @predef 1 @samplerate audio @maxsize 1920000"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-47",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 419.5, 300.847464799881, 55.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s record"
                                }
                            },
                            {
                                "box": {
                                    "id": "test-exp-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 810.0, 300.847464799881, 85.7142807841301, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s experience"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-56",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 760.0, 100.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s duration_num"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-57",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 370.0, 760.0, 88.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s period_num"
                                }
                            },
                            {
                                "box": {
                                    "id": "perf-granular-pack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 810.0, 801.0, 78.0, 26.0 ],
                                    "text": "pack 0. 10"
                                }
                            },
                            {
                                "box": {
                                    "id": "perf-granular-line",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 810.0, 846.0, 45.0, 26.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "perf-granular-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 810.0, 915.0, 210.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s~ granular_gain_adjust"
                                }
                            },
                            {
                                "box": {
                                    "id": "self-mute-invert",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 810.0, 756.0, 42.0, 26.0 ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "pitch-controller",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1455.0, 185.0, 26.0 ],
                                    "saved_object_attributes": {
                                        "filename": "pitch_modulation.js",
                                        "parameter_enable": 0
                                    },
                                    "text": "js pitch_modulation.js"
                                }
                            },
                            {
                                "box": {
                                    "id": "random-pitch-toggle-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 889.0, 189.0, 26.0 ],
                                    "text": "prepend random_enable"
                                }
                            },
                            {
                                "box": {
                                    "id": "random-pitch-depth-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1001.0, 189.0, 26.0 ],
                                    "text": "prepend random_depth"
                                }
                            },
                            {
                                "box": {
                                    "id": "slow-pitch-toggle-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1113.0, 189.0, 26.0 ],
                                    "text": "prepend slow_enable"
                                }
                            },
                            {
                                "box": {
                                    "id": "slow-pitch-depth-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1225.0, 189.0, 26.0 ],
                                    "text": "prepend slow_depth"
                                }
                            },
                            {
                                "box": {
                                    "id": "slow-pitch-rate-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1337.0, 189.0, 26.0 ],
                                    "text": "prepend slow_rate"
                                }
                            },
                            {
                                "box": {
                                    "id": "elevation-settings-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 835.0, 1810.0, 185.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s m1_elevation_settings"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-pitch-enable-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1074.0, 185.0, 26.0 ],
                                    "text": "prepend pitch_enable"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-pitch-range-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1178.0, 185.0, 26.0 ],
                                    "text": "prepend pitch_range"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-pitch-invert-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1282.0, 185.0, 26.0 ],
                                    "text": "prepend pitch_invert"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-period-enable-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1386.0, 185.0, 26.0 ],
                                    "text": "prepend period_enable"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-period-min-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1490.0, 185.0, 26.0 ],
                                    "text": "prepend period_min"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-period-max-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1594.0, 185.0, 26.0 ],
                                    "text": "prepend period_max"
                                }
                            },
                            {
                                "box": {
                                    "id": "elev-period-invert-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1698.0, 185.0, 26.0 ],
                                    "text": "prepend period_invert"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Microphone",
                                    "id": "mic-in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 92.0, 28.0, 26.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "pack",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 30.0, 553.0, 290.0, 26.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.pack~ 2"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Six interaction sources",
                                    "id": "audio-out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30.0, 587.0, 28.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 420.0, 26.0, 197.0, 26.0 ],
                                    "style": "M1_Base",
                                    "text": "r experience_mode_select"
                                }
                            },
                            {
                                "box": {
                                    "id": "interactive",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 420.0, 75.0, 54.0, 26.0 ],
                                    "style": "M1_Base",
                                    "text": "== 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "reset-on-leave",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "" ],
                                    "patching_rect": [ 1240.0, 130.0, 54.0, 26.0 ],
                                    "style": "M1_Base",
                                    "text": "sel 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "end-take",
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1240.0, 190.0, 42.0, 26.0 ],
                                    "style": "M1_Base",
                                    "text": "0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-record-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 420.0, 200.0, 99.0, 26.0 ],
                                    "style": "M1_Base",
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-experience-gate",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 810.0, 200.0, 99.0, 26.0 ],
                                    "style": "M1_Base",
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-interaction-record-toggle-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 500.00001192092896, 130.0, 331.3559401035309, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_interaction-record-toggle_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-test-exp-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 890.0, 130.0, 310.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_test-exp_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-perf-granular-mute-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 810.0, 706.0, 360.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_perf-granular-mute_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-obj-60-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 30.0, 710.0, 300.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_obj-60_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-obj-61-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 370.0, 710.0, 300.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_obj-61_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-obj-46-0-send",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 556.0, 612.0, 287.0, 26.0 ],
                                    "style": "S_M1Base",
                                    "text": "s m1_ui_interaction_obj-46_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-random-pitch-toggle-0-receive",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 840.0, 261.0, 43.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_random-pitch-toggle_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-random-pitch-depth-0-receive",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 952.0, 259.0, 43.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_random-pitch-depth_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-slow-pitch-toggle-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1064.0, 387.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_slow-pitch-toggle_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-slow-pitch-depth-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1176.0, 387.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_slow-pitch-depth_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-slow-pitch-rate-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 141.0, 1288.0, 387.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_slow-pitch-rate_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-pitch-enable-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1030.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-pitch-enable_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-pitch-range-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1134.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-pitch-range_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-pitch-invert-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1238.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-pitch-invert_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-period-enable-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1342.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-period-enable_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-period-min-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1446.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-period-min_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-period-max-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1550.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-period-max_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-interaction-elev-period-invert-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 835.0, 1654.0, 385.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_interaction_elev-period-invert_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "unpack-voice",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 466.0, 115.0, 26.0 ],
                                    "text": "mc.unpack~ 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "open-fx",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 350.0, 422.0, 166.0, 26.0 ],
                                    "text": "r m1_interaction_open_fx"
                                }
                            },
                            {
                                "box": {
                                    "id": "fx-window",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 350.0, 470.0, 70.0, 26.0 ],
                                    "text": "pcontrol"
                                }
                            },
                            {
                                "box": {
                                    "id": "fx",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 511.0, 190.0, 26.0 ],
                                    "text": "performance_fx Interaction",
                                    "varname": "voice_fx"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1427.0, 780.5, 1427.0, 780.5, 1771.0, 844.5, 1771.0 ],
                                    "source": [ "elev-period-enable-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1739.0, 828.5, 1739.0, 828.5, 1744.0, 844.5, 1744.0 ],
                                    "source": [ "elev-period-invert-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1635.0, 812.5, 1635.0, 812.5, 1753.0, 844.5, 1753.0 ],
                                    "source": [ "elev-period-max-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1531.0, 796.5, 1531.0, 796.5, 1762.0, 844.5, 1762.0 ],
                                    "source": [ "elev-period-min-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1115.0, 732.5, 1115.0, 732.5, 1798.0, 844.5, 1798.0 ],
                                    "source": [ "elev-pitch-enable-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1323.0, 764.5, 1323.0, 764.5, 1780.0, 844.5, 1780.0 ],
                                    "source": [ "elev-pitch-invert-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elevation-settings-send", 0 ],
                                    "midpoints": [ 844.5, 1219.0, 748.5, 1219.0, 748.5, 1789.0, 844.5, 1789.0 ],
                                    "source": [ "elev-pitch-range-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-47", 0 ],
                                    "midpoints": [ 1249.5, 232.0, 429.8305082321167, 232.0, 429.8305082321167, 253.0, 429.0, 253.0 ],
                                    "order": 1,
                                    "source": [ "end-take", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test-exp-send", 0 ],
                                    "midpoints": [ 1249.5, 253.0, 819.5, 253.0 ],
                                    "order": 0,
                                    "source": [ "end-take", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pack", 0 ],
                                    "source": [ "fx", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fx", 0 ],
                                    "source": [ "fx-window", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reset-on-leave", 0 ],
                                    "midpoints": [ 429.5, 104.0, 1249.5, 104.0 ],
                                    "order": 0,
                                    "source": [ "interactive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-experience-gate", 0 ],
                                    "midpoints": [ 429.5, 107.0, 464.0, 107.0, 464.0, 190.0, 819.5, 190.0 ],
                                    "order": 1,
                                    "source": [ "interactive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-record-gate", 0 ],
                                    "order": 2,
                                    "source": [ "interactive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-21", 0 ],
                                    "source": [ "mic-in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "interactive", 0 ],
                                    "source": [ "mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 0 ],
                                    "source": [ "obj-21", 0 ]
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
                                    "destination": [ "voice-speech-analysis", 1 ],
                                    "midpoints": [ 39.5, 270.0, 209.5, 270.0 ],
                                    "source": [ "obj-41", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-interaction-obj-46-0-send", 0 ],
                                    "source": [ "obj-46", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "voice-record-state", 0 ],
                                    "source": [ "obj-48", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fx-window", 0 ],
                                    "source": [ "open-fx", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "audio-out", 0 ],
                                    "source": [ "pack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "perf-granular-send", 0 ],
                                    "source": [ "perf-granular-line", 0 ]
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
                                    "destination": [ "pitch-controller", 0 ],
                                    "midpoints": [ 150.5, 1042.0, 86.5, 1042.0, 86.5, 1434.0, 150.5, 1434.0 ],
                                    "source": [ "random-pitch-depth-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pitch-controller", 0 ],
                                    "midpoints": [ 150.5, 930.0, 70.5, 930.0, 70.5, 1443.0, 150.5, 1443.0 ],
                                    "source": [ "random-pitch-toggle-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "end-take", 0 ],
                                    "source": [ "reset-on-leave", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "perf-granular-pack", 0 ],
                                    "source": [ "self-mute-invert", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pitch-controller", 0 ],
                                    "midpoints": [ 150.5, 1266.0, 118.5, 1266.0, 118.5, 1416.0, 150.5, 1416.0 ],
                                    "source": [ "slow-pitch-depth-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pitch-controller", 0 ],
                                    "midpoints": [ 150.5, 1378.0, 134.5, 1378.0, 134.5, 1407.0, 150.5, 1407.0 ],
                                    "source": [ "slow-pitch-rate-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pitch-controller", 0 ],
                                    "midpoints": [ 150.5, 1154.0, 102.5, 1154.0, 102.5, 1425.0, 150.5, 1425.0 ],
                                    "source": [ "slow-pitch-toggle-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "test-exp-send", 0 ],
                                    "source": [ "ui-experience-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-period-enable-message", 0 ],
                                    "source": [ "ui-interaction-elev-period-enable-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-period-invert-message", 0 ],
                                    "source": [ "ui-interaction-elev-period-invert-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-period-max-message", 0 ],
                                    "source": [ "ui-interaction-elev-period-max-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-period-min-message", 0 ],
                                    "source": [ "ui-interaction-elev-period-min-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-pitch-enable-message", 0 ],
                                    "source": [ "ui-interaction-elev-pitch-enable-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-pitch-invert-message", 0 ],
                                    "source": [ "ui-interaction-elev-pitch-invert-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "elev-pitch-range-message", 0 ],
                                    "source": [ "ui-interaction-elev-pitch-range-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-record-gate", 1 ],
                                    "source": [ "ui-interaction-interaction-record-toggle-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-56", 0 ],
                                    "source": [ "ui-interaction-obj-60-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-57", 0 ],
                                    "source": [ "ui-interaction-obj-61-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "self-mute-invert", 0 ],
                                    "source": [ "ui-interaction-perf-granular-mute-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "random-pitch-depth-message", 0 ],
                                    "source": [ "ui-interaction-random-pitch-depth-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "random-pitch-toggle-message", 0 ],
                                    "source": [ "ui-interaction-random-pitch-toggle-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "slow-pitch-depth-message", 0 ],
                                    "source": [ "ui-interaction-slow-pitch-depth-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "slow-pitch-rate-message", 0 ],
                                    "source": [ "ui-interaction-slow-pitch-rate-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "slow-pitch-toggle-message", 0 ],
                                    "source": [ "ui-interaction-slow-pitch-toggle-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "ui-experience-gate", 1 ],
                                    "source": [ "ui-interaction-test-exp-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-47", 0 ],
                                    "source": [ "ui-record-gate", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fx", 0 ],
                                    "source": [ "unpack-voice", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "pack", 1 ],
                                    "source": [ "voice-playback", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "unpack-voice", 0 ],
                                    "source": [ "voice-playback", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-41", 1 ],
                                    "order": 0,
                                    "source": [ "voice-record-state", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "voice-speech-analysis", 0 ],
                                    "midpoints": [ 209.5, 184.0, 20.0, 184.0, 20.0, 270.0, 39.5, 270.0 ],
                                    "order": 1,
                                    "source": [ "voice-record-state", 0 ]
                                }
                            }
                        ],
                        "styles": [
                            {
                                "name": "M1_Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                    "bgfillcolor": {
                                        "angle": 270.0,
                                        "autogradient": 0.0,
                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "proportion": 0.5,
                                        "type": "gradient"
                                    },
                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "fontface": [ 0 ],
                                    "fontname": [ "Noto Sans JP Medium" ],
                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                    "textjustification": [ 0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SoundProcess_M1Base",
                                "default": {
                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "Spat_M1Base",
                                "default": {
                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SubP_M1Base",
                                "default": {
                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ],
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                    },
                    "patching_rect": [ 30.0, 158.0, 205.0, 26.0 ],
                    "saved_object_attributes": {
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p interaction",
                    "varname": "mode_interaction"
                }
            },
            {
                "box": {
                    "id": "mode_performance",
                    "maxclass": "newobj",
                    "numinlets": 2,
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
                        "rect": [ 100.0, 100.0, 1020, 675 ],
                        "style": "M1_Base",
                        "boxes": [
                            {
                                "box": {
                                    "comment": "Shared microphone",
                                    "id": "mic-in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 30.0, 28.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "manual",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 115.0, 30.0, 166.0, 24.0 ],
                                    "text": "r m1_performance_record"
                                }
                            },
                            {
                                "box": {
                                    "id": "mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 317.0, 30.0, 174.0, 24.0 ],
                                    "text": "r experience_mode_select"
                                }
                            },
                            {
                                "box": {
                                    "id": "active",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 480.0, 140.0, 45.0, 24.0 ],
                                    "text": "== 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "take-input",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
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
                                        "rect": [ 110.0, 110.0, 470.0, 280.0 ],
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "test",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 159.0, 30.0, 168.0, 24.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r performance_test_mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "live-body",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 30.0, 105.0, 24.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r bodyactive1"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "values",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 90.0, 280.0, 24.0 ],
                                                    "style": "M1_Base",
                                                    "text": "pak 0 0 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "play-valid",
                                                    "maxclass": "newobj",
                                                    "numinlets": 3,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 30.0, 133.0, 185.0, 24.0 ],
                                                    "style": "M1_Base",
                                                    "text": "expr $i1 && (!$i2 || $i3)"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Allow take playback",
                                                    "id": "valid-out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 30.0, 220.0, 28.0, 24.0 ],
                                                    "style": "M1_Base"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "play-change",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 30.0, 176.0, 70.0, 24.0 ],
                                                    "style": "M1_Base",
                                                    "text": "change 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "tracked-left",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 345.0, 30.0, 88.0, 24.0 ],
                                                    "text": "r LazValid1"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "values", 0 ],
                                                    "source": [ "live-body", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "valid-out", 0 ],
                                                    "source": [ "play-change", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "play-change", 0 ],
                                                    "source": [ "play-valid", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "values", 1 ],
                                                    "source": [ "test", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "values", 2 ],
                                                    "source": [ "tracked-left", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "play-valid", 0 ],
                                                    "midpoints": [ 39.5, 176.0, 39.5, 176.0 ],
                                                    "source": [ "values", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 548.0, 140.0, 112.0, 24.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "text": "p take_input"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Pre-recorded material",
                                    "id": "files",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 900.0, 30.0, 28.0, 24.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "recording",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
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
                                        "rect": [ 120.0, 120.0, 865.0, 420.0 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "Shared microphone",
                                                    "id": "mic",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 30.0, 30.0, 28.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "1 start, 0 stop",
                                                    "id": "command",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 155.0, 30.0, 28.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Experience mode",
                                                    "id": "mode",
                                                    "index": 3,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 275.0, 30.0, 28.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dsp",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "int", "float", "int", "int" ],
                                                    "patching_rect": [ 390.0, 30.0, 75.0, 24.0 ],
                                                    "text": "dspstate~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dsp-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 390.0, 75.0, 85.0, 24.0 ],
                                                    "text": "prepend dsp"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "record-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 155.0, 75.0, 102.0, 24.0 ],
                                                    "text": "prepend record"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "mode-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 275.0, 75.0, 100.0, 24.0 ],
                                                    "text": "prepend mode"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "controller",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 6,
                                                    "outlettype": [ "", "", "", "", "", "" ],
                                                    "patching_rect": [ 155.0, 132.0, 560.0, 24.0 ],
                                                    "saved_object_attributes": {
                                                        "filename": "performance_record.js",
                                                        "parameter_enable": 0
                                                    },
                                                    "text": "js performance_record.js"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "write",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "", "" ],
                                                    "patching_rect": [ 30.0, 209.0, 558.0, 24.0 ],
                                                    "saved_object_attributes": {
                                                        "verbose": 1
                                                    },
                                                    "text": "mubu.record~ 1 performanceDB audio @append 0 @progressoutput off @maxsize 60s"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "track",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "", "" ],
                                                    "patching_rect": [ 30.0, 287.0, 510.0, 24.0 ],
                                                    "saved_object_attributes": {
                                                        "savegui": 0,
                                                        "verbose": 1
                                                    },
                                                    "text": "mubu.track performanceDB audio @predef 1 @samplerate audio @maxsize 60s"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "db",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 495.0, 30.0, 345.0, 24.0 ],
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
                                                    "text": "mubu performanceDB @numbuffers 2 @embed 0 @externalfiles 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Committed buffer index and duration (ms)",
                                                    "id": "take",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 425.0, 370.0, 28.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Recording state",
                                                    "id": "status",
                                                    "index": 2,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 565.0, 370.0, 28.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Fade granular playback for take switch",
                                                    "id": "hold",
                                                    "index": 3,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 655.0, 370.0, 28.0, 24.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "samplerate",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 495.0, 75.0, 111.0, 24.0 ],
                                                    "text": "prepend samplerate"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "vectorsize",
                                                    "linecount": 2,
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 620.0, 75.0, 104.0, 24.0 ],
                                                    "text": "prepend vectorsize"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Record toggle state",
                                                    "id": "button",
                                                    "index": 4,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 755.0, 370.0, 28.0, 24.0 ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "record-msg", 0 ],
                                                    "source": [ "command", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "button", 0 ],
                                                    "source": [ "controller", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "hold", 0 ],
                                                    "source": [ "controller", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "status", 0 ],
                                                    "source": [ "controller", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "take", 0 ],
                                                    "source": [ "controller", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "track", 0 ],
                                                    "source": [ "controller", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "write", 0 ],
                                                    "source": [ "controller", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "dsp-msg", 0 ],
                                                    "source": [ "dsp", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "samplerate", 0 ],
                                                    "source": [ "dsp", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "vectorsize", 0 ],
                                                    "source": [ "dsp", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "controller", 0 ],
                                                    "source": [ "dsp-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "write", 0 ],
                                                    "source": [ "mic", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "mode-msg", 0 ],
                                                    "source": [ "mode", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "controller", 0 ],
                                                    "source": [ "mode-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "controller", 0 ],
                                                    "source": [ "record-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "controller", 0 ],
                                                    "source": [ "samplerate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "controller", 0 ],
                                                    "source": [ "track", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "controller", 0 ],
                                                    "source": [ "vectorsize", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "patching_rect": [ 30.0, 95.0, 340.0, 24.0 ],
                                    "text": "p recording"
                                }
                            },
                            {
                                "box": {
                                    "id": "commit",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "int", "float" ],
                                    "patching_rect": [ 30.0, 171.0, 90.0, 24.0 ],
                                    "text": "unpack i f"
                                }
                            },
                            {
                                "box": {
                                    "id": "length",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "float" ],
                                    "patching_rect": [ 120.0, 221.0, 36.0, 24.0 ],
                                    "text": "f"
                                }
                            },
                            {
                                "box": {
                                    "id": "slot-first",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "bang", "int" ],
                                    "patching_rect": [ 30.0, 221.0, 62.0, 24.0 ],
                                    "text": "t b i"
                                }
                            },
                            {
                                "box": {
                                    "id": "status",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 199.0, 171.0, 211.0, 24.0 ],
                                    "text": "s m1_performance_record_status"
                                }
                            },
                            {
                                "box": {
                                    "id": "play-values",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 480.0, 202.0, 143.0, 24.0 ],
                                    "text": "pak 0 0 0 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "play-enabled",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 425, 248, 231, 24 ],
                                    "text": "expr $i1 && $i2 && !$i3 && !$i4"
                                }
                            },
                            {
                                "box": {
                                    "id": "duration",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 667.0, 85.0, 260.0, 24.0 ],
                                    "text": "r m1_ui_performance_performance-grain-duration_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "period",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 667.0, 136.0, 260.0, 24.0 ],
                                    "text": "r m1_ui_performance_performance-grain-period_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "pitch",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 667.0, 187.0, 260.0, 24.0 ],
                                    "text": "r m1_ui_performance_performance-grain-pitch_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "random",
                                    "linecount": 3,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 667.0, 238.0, 260.0, 24.0 ],
                                    "text": "r m1_ui_performance_performance-grain-random_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "granular",
                                    "maxclass": "newobj",
                                    "numinlets": 8,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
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
                                        "rect": [ 134.0, 134.0, 995.0, 535.0 ],
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "comment": "Recorded end ms",
                                                    "id": "end",
                                                    "index": 1,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "float" ],
                                                    "patching_rect": [ 26.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "MuBu buffer index",
                                                    "id": "slot",
                                                    "index": 2,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "int" ],
                                                    "patching_rect": [ 92.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Playback and mode enable",
                                                    "id": "on",
                                                    "index": 3,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 645.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Custom Duration ms",
                                                    "id": "dur",
                                                    "index": 4,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 704.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Custom Period ms",
                                                    "id": "period",
                                                    "index": 5,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 861.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Custom Pitch cents",
                                                    "id": "pitch",
                                                    "index": 6,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1018.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Custom Pitch range cents",
                                                    "id": "random",
                                                    "index": 7,
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1175.0, 26.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "angle",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 258.0, 26.0, 230.0, 26.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r p1_left_azimuth"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "mapping",
                                                    "maxclass": "newobj",
                                                    "numinlets": 6,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "", "", "", "" ],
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
                                                        "rect": [ 75.0, 75.0, 775.0, 460.0 ],
                                                        "style": "M1_Base",
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "comment": "Azimuth degrees",
                                                                    "id": "angle",
                                                                    "index": 1,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 25.0, 31.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Recorded end ms",
                                                                    "id": "end",
                                                                    "index": 2,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "float" ],
                                                                    "patching_rect": [ 185.0, 31.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Grain duration ms",
                                                                    "id": "duration",
                                                                    "index": 3,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 345.0, 31.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Pitch cents",
                                                                    "id": "pitch",
                                                                    "index": 4,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 505.0, 31.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Pitch range cents",
                                                                    "id": "random",
                                                                    "index": 5,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 665.0, 31.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 6,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 25.0, 90.0, 659.0, 24.0 ],
                                                                    "style": "M1_Base",
                                                                    "text": "pak 0. 0. 100. 0. 0. 0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "order",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 4,
                                                                    "outlettype": [ "list", "list", "list", "list" ],
                                                                    "patching_rect": [ 25.0, 140.0, 659.0, 24.0 ],
                                                                    "style": "M1_Base",
                                                                    "text": "t l l l l"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "playable",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 5,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 25.0, 242.0, 310.0, 24.0 ],
                                                                    "style": "M1_Base",
                                                                    "text": "expr $f2 >= 1. + pow(2.\\,($f4 + abs($f5))/1200.)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 6,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 365, 339, 715, 49 ],
                                                                    "style": "M1_Base",
                                                                    "text": "expr min($f6\\,0.5 * max(0.\\,$f2 - 1. - $f3 * pow(2.\\,($f4 + abs($f5))/1200.))) + (max(0.\\,$f2 - 1. - $f3 * pow(2.\\,($f4 + abs($f5))/1200.)) - 2. * min($f6\\,0.5 * max(0.\\,$f2 - 1. - $f3 * pow(2.\\,($f4 + abs($f5))/1200.)))) * (min(360.\\,max(0.\\,$f1))/360.)",
                                                                    "linecount": 3
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "duration-outms",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 5,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 650.0, 206.0, 473.0, 24.0 ],
                                                                    "style": "M1_Base",
                                                                    "text": "expr max(1.\\,min($f3\\,($f2 - 1.) / pow(2.\\,($f4 + abs($f5))/1200.)))"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Bounded duration",
                                                                    "id": "duration-out",
                                                                    "index": 1,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 135.0, 465.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Position ms",
                                                                    "id": "position-out",
                                                                    "index": 2,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 365.0, 465.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "Playable",
                                                                    "id": "ready",
                                                                    "index": 3,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 1100.0, 465.0, 28.0, 26.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var",
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 825, 31, 28, 24 ],
                                                                    "index": 6,
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "bounded-position-var",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 6,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 25, 397, 583, 24 ],
                                                                    "text": "expr min($f6\\,0.5 * max(0.\\,$f2 - 1. - $f3 * pow(2.\\,($f4 + abs($f5))/1200.)))",
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-out",
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 1150, 465, 28, 24 ],
                                                                    "index": 4
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "values", 0 ],
                                                                    "source": [ "angle", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "values", 2 ],
                                                                    "source": [ "duration", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-out", 0 ],
                                                                    "midpoints": [ 659.5, 328.0, 144.5, 328.0 ],
                                                                    "source": [ "duration-outms", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "values", 1 ],
                                                                    "source": [ "end", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-outms", 0 ],
                                                                    "midpoints": [ 674.5, 196.0, 659.5, 196.0 ],
                                                                    "source": [ "order", 3 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "playable", 0 ],
                                                                    "source": [ "order", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "position", 0 ],
                                                                    "midpoints": [ 354.5, 329.0, 374.5, 329.0 ],
                                                                    "source": [ "order", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "values", 3 ],
                                                                    "source": [ "pitch", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "ready", 0 ],
                                                                    "midpoints": [ 34.5, 448.0, 1109.5, 448.0 ],
                                                                    "source": [ "playable", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "position-out", 0 ],
                                                                    "source": [ "position", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "values", 4 ],
                                                                    "source": [ "random", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "order", 0 ],
                                                                    "source": [ "values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "position-var", 0 ],
                                                                    "destination": [ "values", 5 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "order", 1 ],
                                                                    "destination": [ "bounded-position-var", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "bounded-position-var", 0 ],
                                                                    "destination": [ "position-var-out", 0 ]
                                                                }
                                                            }
                                                        ],
                                                        "styles": [
                                                            {
                                                                "name": "M1_Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                                    "bgfillcolor": {
                                                                        "angle": 270.0,
                                                                        "autogradient": 0.0,
                                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "proportion": 0.5,
                                                                        "type": "gradient"
                                                                    },
                                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "fontface": [ 0 ],
                                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                                    "textjustification": [ 0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "R_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "S_M1Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SoundProcess_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "Spat_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SubP_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            }
                                                        ],
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                                    },
                                                    "patching_rect": [ 258.0, 220.0, 392.0, 26.0 ],
                                                    "saved_object_attributes": {
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                        "style": "M1_Base"
                                                    },
                                                    "style": "SubP_M1Base",
                                                    "text": "p position_mapping"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dur-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 258.0, 339.0, 125.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend duration"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pos-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 444.0, 339.0, 135.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend position"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "ready",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 627.0, 339.0, 90.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "pak 0 0"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "gate",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 627.0, 391.0, 119.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "expr $i1 && $i2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "changed",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "outlettype": [ "", "int", "int" ],
                                                    "patching_rect": [ 627.0, 439.0, 67.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "change"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "play-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 627.0, 491.0, 99.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend play"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "slot-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 92.0, 339.0, 151.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend bufferindex"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "period-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 768.0, 491.0, 120.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend period"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "pitch-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 913.0, 491.0, 130.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend resampling"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "random-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1075.0, 491.0, 150.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "prepend resamplingvar"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "voice",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "" ],
                                                    "patching_rect": [ 92.0, 671.0, 1100.0, 26.0 ],
                                                    "saved_object_attributes": {
                                                        "resampleaudioinput": 0,
                                                        "verbose": 1
                                                    },
                                                    "style": "SoundProcess_M1Base",
                                                    "text": "mubu.granular~ 1 performanceDB @audio audio @play 0 @centered 0 @positionvar 0 @durationvar 0 @periodvar 0 @maxresampling 3600"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "comment": "Mono granular take",
                                                    "id": "out",
                                                    "index": 1,
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 92.0, 791.0, 28.0, 26.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fade-time",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1242.0, 494.0, 92.0, 26.0 ],
                                                    "style": "M1_Base",
                                                    "text": "pack 0 25"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fade",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "bang" ],
                                                    "patching_rect": [ 1242.0, 557.0, 92.0, 26.0 ],
                                                    "style": "SoundProcess_M1Base",
                                                    "text": "line~ 0."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "gain",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 92.0, 738.0, 130.0, 26.0 ],
                                                    "style": "SoundProcess_M1Base",
                                                    "text": "*~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "grain-settings",
                                                    "maxclass": "newobj",
                                                    "numinlets": 5,
                                                    "numoutlets": 6,
                                                    "outlettype": [ "", "", "", "", "", "" ],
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
                                                        "rect": [ 110.0, 110.0, 1162, 560.0 ],
                                                        "style": "M1_Base",
                                                        "boxes": [
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "duration-custom",
                                                                    "index": 1,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 150.0, 30.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "duration-values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 30.0, 113.0, 149.0, 24.0 ],
                                                                    "text": "pak 0 100. 100."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "duration-select",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 30.0, 155.0, 195.0, 24.0 ],
                                                                    "text": "expr $f2 + $i1 * ($f3 - $f2)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "duration-shared",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 30.0, 70.0, 133.0, 24.0 ],
                                                                    "text": "r granu_dur"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "duration-message",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 30.0, 200.0, 152.0, 24.0 ],
                                                                    "text": "prepend duration"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "duration-change",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [ "", "int", "int" ],
                                                                    "patching_rect": [ 30.0, 455.0, 66.0, 24.0 ],
                                                                    "text": "change"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "duration-out",
                                                                    "index": 1,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 30.0, 502.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "period-custom",
                                                                    "index": 2,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 364.0, 30.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "period-values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 244.0, 113.0, 149.0, 24.0 ],
                                                                    "text": "pak 0 50. 50."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "period-select",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 244.0, 155.0, 195.0, 24.0 ],
                                                                    "text": "expr $f2 + $i1 * ($f3 - $f2)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "period-shared",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 244.0, 70.0, 133.0, 24.0 ],
                                                                    "text": "r granu_period"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "period-message",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 244.0, 200.0, 152.0, 24.0 ],
                                                                    "text": "prepend manual_period"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "period-change",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [ "", "int", "int" ],
                                                                    "patching_rect": [ 244.0, 455.0, 66.0, 24.0 ],
                                                                    "text": "change"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "period-out",
                                                                    "index": 2,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 244.0, 502.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "pitch-custom",
                                                                    "index": 3,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 578.0, 30.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "pitch-values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 458.0, 113.0, 149.0, 24.0 ],
                                                                    "text": "pak 0 0. 0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "pitch-select",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 458.0, 155.0, 195.0, 24.0 ],
                                                                    "text": "expr $f2 + $i1 * ($f3 - $f2)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "pitch-message",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 458.0, 200.0, 152.0, 24.0 ],
                                                                    "text": "prepend pitch_offset"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "pitch-change",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [ "", "int", "int" ],
                                                                    "patching_rect": [ 458.0, 455.0, 66.0, 24.0 ],
                                                                    "text": "change"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "pitch-out",
                                                                    "index": 3,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 458.0, 502.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "random-custom",
                                                                    "index": 4,
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 792.0, 30.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "random-values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 672.0, 113.0, 149.0, 24.0 ],
                                                                    "text": "pak 0 0. 0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "random-select",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 672.0, 155.0, 195.0, 24.0 ],
                                                                    "text": "expr $f2 + $i1 * ($f3 - $f2)"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "random-shared",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 672.0, 70.0, 133.0, 24.0 ],
                                                                    "text": "r m1_pitch_random"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "random-value",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 672.0, 200.0, 140.0, 24.0 ],
                                                                    "text": "route resamplingvar"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "random-change",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [ "", "int", "int" ],
                                                                    "patching_rect": [ 672.0, 455.0, 66.0, 24.0 ],
                                                                    "text": "change"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "random-out",
                                                                    "index": 4,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 672.0, 502.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "source",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 30.0, 30.0, 205.0, 24.0 ],
                                                                    "text": "r m1_performance_grain_source"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "left",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 30.0, 275.0, 135.0, 24.0 ],
                                                                    "text": "r m1_left_elevation"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "right",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 181.0, 240.0, 138.0, 24.0 ],
                                                                    "text": "r m1_right_elevation"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "grain-elevation",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 181.0, 275.0, 158.0, 24.0 ],
                                                                    "text": "prepend grain_elevation"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "controls",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 353.0, 275.0, 156.0, 24.0 ],
                                                                    "text": "r m1_elevation_settings"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "slow",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 522.0, 240.0, 142.0, 24.0 ],
                                                                    "text": "r m1_pitch_slow_cents"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "slow-values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 522.0, 275.0, 82.0, 24.0 ],
                                                                    "text": "pak 0 0."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "slow-select",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 522.0, 310.0, 142.0, 24.0 ],
                                                                    "text": "expr (1 - $i1) * $f2"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "slow-message",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 522.0, 345.0, 93.0, 24.0 ],
                                                                    "text": "prepend slow"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "mapper",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [ "", "", "" ],
                                                                    "patching_rect": [ 30.0, 345.0, 445.0, 24.0 ],
                                                                    "saved_object_attributes": {
                                                                        "filename": "elevation_mapping.js",
                                                                        "parameter_enable": 0
                                                                    },
                                                                    "text": "js elevation_mapping.js performance"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "mapped",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 3,
                                                                    "outlettype": [ "", "", "" ],
                                                                    "patching_rect": [ 244.0, 383.0, 256.0, 24.0 ],
                                                                    "text": "route period resampling"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "period-value",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "float" ],
                                                                    "patching_rect": [ 244.0, 418.0, 65.0, 24.0 ],
                                                                    "text": "unpack f"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "pitch-limits",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "outlettype": [ "" ],
                                                                    "patching_rect": [ 458.0, 418.0, 130.0, 24.0 ],
                                                                    "text": "clip -2400. 2400."
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "comment": "",
                                                                    "id": "overlap-out",
                                                                    "index": 5,
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 886.0, 502.0, 28.0, 24.0 ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "slow-value",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 2,
                                                                    "numoutlets": 2,
                                                                    "outlettype": [ "", "" ],
                                                                    "patching_rect": [ 670.0, 240.0, 115.0, 24.0 ],
                                                                    "text": "route slow"
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-custom",
                                                                    "maxclass": "inlet",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 1006, 30, 28, 24 ],
                                                                    "index": 5,
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-shared",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 0,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 954, 70, 161, 24 ],
                                                                    "text": "r m1_grain_position_var",
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-values",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 950, 113, 147, 24 ],
                                                                    "text": "pak 0 0. 0.",
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-select",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 3,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 950, 155, 195, 24 ],
                                                                    "text": "expr $f2 + $i1 * ($f3 - $f2)",
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-change",
                                                                    "maxclass": "newobj",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 1,
                                                                    "patching_rect": [ 950, 455, 66, 24 ],
                                                                    "text": "change 0.",
                                                                    "outlettype": [ "" ]
                                                                }
                                                            },
                                                            {
                                                                "box": {
                                                                    "id": "position-var-out",
                                                                    "maxclass": "outlet",
                                                                    "numinlets": 1,
                                                                    "numoutlets": 0,
                                                                    "patching_rect": [ 950, 502, 28, 24 ],
                                                                    "index": 6
                                                                }
                                                            }
                                                        ],
                                                        "lines": [
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 1 ],
                                                                    "source": [ "controls", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-out", 0 ],
                                                                    "source": [ "duration-change", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-values", 2 ],
                                                                    "source": [ "duration-custom", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 1 ],
                                                                    "source": [ "duration-message", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-message", 0 ],
                                                                    "source": [ "duration-select", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-values", 1 ],
                                                                    "source": [ "duration-shared", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-select", 0 ],
                                                                    "source": [ "duration-values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 1 ],
                                                                    "source": [ "grain-elevation", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 0 ],
                                                                    "source": [ "left", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-value", 0 ],
                                                                    "source": [ "mapped", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-limits", 0 ],
                                                                    "source": [ "mapped", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-change", 0 ],
                                                                    "source": [ "mapper", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapped", 0 ],
                                                                    "source": [ "mapper", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "overlap-out", 0 ],
                                                                    "source": [ "mapper", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-out", 0 ],
                                                                    "source": [ "period-change", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-values", 2 ],
                                                                    "source": [ "period-custom", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 1 ],
                                                                    "source": [ "period-message", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-message", 0 ],
                                                                    "source": [ "period-select", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-values", 1 ],
                                                                    "source": [ "period-shared", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-change", 0 ],
                                                                    "source": [ "period-value", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-select", 0 ],
                                                                    "source": [ "period-values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-out", 0 ],
                                                                    "source": [ "pitch-change", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-values", 2 ],
                                                                    "source": [ "pitch-custom", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-change", 0 ],
                                                                    "source": [ "pitch-limits", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 1 ],
                                                                    "source": [ "pitch-message", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-message", 0 ],
                                                                    "source": [ "pitch-select", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-select", 0 ],
                                                                    "source": [ "pitch-values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-out", 0 ],
                                                                    "source": [ "random-change", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-values", 2 ],
                                                                    "source": [ "random-custom", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-change", 0 ],
                                                                    "source": [ "random-select", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-value", 0 ],
                                                                    "source": [ "random-shared", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-values", 1 ],
                                                                    "source": [ "random-value", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-select", 0 ],
                                                                    "source": [ "random-values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "grain-elevation", 0 ],
                                                                    "source": [ "right", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "slow-value", 0 ],
                                                                    "source": [ "slow", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "mapper", 1 ],
                                                                    "source": [ "slow-message", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "slow-message", 0 ],
                                                                    "source": [ "slow-select", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "slow-values", 1 ],
                                                                    "source": [ "slow-value", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "slow-select", 0 ],
                                                                    "source": [ "slow-values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "duration-values", 0 ],
                                                                    "order": 4,
                                                                    "source": [ "source", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "period-values", 0 ],
                                                                    "order": 3,
                                                                    "source": [ "source", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "pitch-values", 0 ],
                                                                    "order": 2,
                                                                    "source": [ "source", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "random-values", 0 ],
                                                                    "order": 0,
                                                                    "source": [ "source", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "destination": [ "slow-values", 0 ],
                                                                    "order": 1,
                                                                    "source": [ "source", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "source", 0 ],
                                                                    "destination": [ "position-var-values", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "position-var-shared", 0 ],
                                                                    "destination": [ "position-var-values", 1 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "position-var-custom", 0 ],
                                                                    "destination": [ "position-var-values", 2 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "position-var-values", 0 ],
                                                                    "destination": [ "position-var-select", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "position-var-select", 0 ],
                                                                    "destination": [ "position-var-change", 0 ]
                                                                }
                                                            },
                                                            {
                                                                "patchline": {
                                                                    "source": [ "position-var-change", 0 ],
                                                                    "destination": [ "position-var-out", 0 ]
                                                                }
                                                            }
                                                        ],
                                                        "styles": [
                                                            {
                                                                "name": "M1_Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                                    "bgfillcolor": {
                                                                        "angle": 270.0,
                                                                        "autogradient": 0.0,
                                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                        "proportion": 0.5,
                                                                        "type": "gradient"
                                                                    },
                                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "fontface": [ 0 ],
                                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                                    "textjustification": [ 0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "R_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "S_M1Base",
                                                                "default": {
                                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SoundProcess_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "Spat_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            },
                                                            {
                                                                "name": "SubP_M1Base",
                                                                "default": {
                                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                                },
                                                                "parentstyle": "",
                                                                "multi": 0
                                                            }
                                                        ],
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                                    },
                                                    "patching_rect": [ 704.0, 100.0, 490.0, 26.0 ],
                                                    "saved_object_attributes": {
                                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                        "style": "M1_Base"
                                                    },
                                                    "style": "SubP_M1Base",
                                                    "text": "p grain_settings"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "overlap-time",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 1250.0, 171.0, 78.0, 24.0 ],
                                                    "text": "pack 1. 40"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "overlap-line",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "outlettype": [ "signal", "bang" ],
                                                    "patching_rect": [ 1250.0, 216.0, 78.0, 24.0 ],
                                                    "text": "line~ 1."
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "overlap-gain",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 92.0, 710.0, 70.0, 24.0 ],
                                                    "text": "*~"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "position-var",
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 1370, 26, 28, 24 ],
                                                    "index": 8,
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "position-var-msg",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 1080, 340, 129, 26 ],
                                                    "text": "prepend positionvar",
                                                    "outlettype": [ "" ]
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "destination": [ "mapping", 0 ],
                                                    "source": [ "angle", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "fade-time", 0 ],
                                                    "midpoints": [ 636.5, 472.0, 1251.5, 472.0 ],
                                                    "order": 0,
                                                    "source": [ "changed", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "play-msg", 0 ],
                                                    "order": 1,
                                                    "source": [ "changed", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "grain-settings", 0 ],
                                                    "source": [ "dur", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "midpoints": [ 267.5, 586.0, 101.5, 586.0 ],
                                                    "source": [ "dur-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "mapping", 1 ],
                                                    "midpoints": [ 35.5, 210.0, 360.75, 210.0 ],
                                                    "source": [ "end", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "gain", 1 ],
                                                    "midpoints": [ 1251.5, 728.0, 212.5, 728.0 ],
                                                    "source": [ "fade", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "fade", 0 ],
                                                    "source": [ "fade-time", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "out", 0 ],
                                                    "source": [ "gain", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "changed", 0 ],
                                                    "source": [ "gate", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "mapping", 4 ],
                                                    "midpoints": [ 1066.75, 144.0, 640.5, 144.0 ],
                                                    "order": 1,
                                                    "source": [ "grain-settings", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "mapping", 3 ],
                                                    "midpoints": [ 949.0, 136.0, 547.25, 136.0 ],
                                                    "order": 1,
                                                    "source": [ "grain-settings", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "mapping", 2 ],
                                                    "midpoints": [ 713.5, 210.0, 454.0, 210.0 ],
                                                    "source": [ "grain-settings", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "overlap-time", 0 ],
                                                    "source": [ "grain-settings", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "period-msg", 0 ],
                                                    "midpoints": [ 831.25, 481.0, 777.5, 481.0 ],
                                                    "source": [ "grain-settings", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pitch-msg", 0 ],
                                                    "midpoints": [ 949.0, 481.0, 922.5, 481.0 ],
                                                    "order": 0,
                                                    "source": [ "grain-settings", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "random-msg", 0 ],
                                                    "midpoints": [ 1066.75, 481.0, 1084.5, 481.0 ],
                                                    "order": 0,
                                                    "source": [ "grain-settings", 3 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "dur-msg", 0 ],
                                                    "source": [ "mapping", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "pos-msg", 0 ],
                                                    "source": [ "mapping", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ready", 0 ],
                                                    "midpoints": [ 640.5, 329.0, 636.5, 329.0 ],
                                                    "source": [ "mapping", 2 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "ready", 1 ],
                                                    "midpoints": [ 654.5, 208.0, 707.5, 208.0 ],
                                                    "source": [ "on", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "gain", 0 ],
                                                    "source": [ "overlap-gain", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "overlap-gain", 1 ],
                                                    "source": [ "overlap-line", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "overlap-line", 0 ],
                                                    "source": [ "overlap-time", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "grain-settings", 1 ],
                                                    "source": [ "period", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "midpoints": [ 777.5, 622.0, 101.5, 622.0 ],
                                                    "source": [ "period-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "grain-settings", 2 ],
                                                    "source": [ "pitch", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "midpoints": [ 922.5, 634.0, 101.5, 634.0 ],
                                                    "source": [ "pitch-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "midpoints": [ 636.5, 610.0, 101.5, 610.0 ],
                                                    "source": [ "play-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "midpoints": [ 453.5, 598.0, 101.5, 598.0 ],
                                                    "source": [ "pos-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "grain-settings", 3 ],
                                                    "source": [ "random", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "midpoints": [ 1084.5, 646.0, 101.5, 646.0 ],
                                                    "source": [ "random-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "gate", 0 ],
                                                    "source": [ "ready", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "slot-msg", 0 ],
                                                    "source": [ "slot", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "voice", 0 ],
                                                    "source": [ "slot-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "overlap-gain", 0 ],
                                                    "source": [ "voice", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "position-var", 0 ],
                                                    "destination": [ "grain-settings", 4 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "grain-settings", 5 ],
                                                    "destination": [ "mapping", 5 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "mapping", 3 ],
                                                    "destination": [ "position-var-msg", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "position-var-msg", 0 ],
                                                    "destination": [ "voice", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 335.0, 770.0, 24.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p granular_playback"
                                }
                            },
                            {
                                "box": {
                                    "id": "open-fx",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 222.0, 385.0, 166.0, 24.0 ],
                                    "text": "r m1_performance_open_fx"
                                }
                            },
                            {
                                "box": {
                                    "id": "fx-window",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 222.0, 427.0, 62.0, 24.0 ],
                                    "text": "pcontrol"
                                }
                            },
                            {
                                "box": {
                                    "id": "fx",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 30.0, 435.0, 188.0, 24.0 ],
                                    "text": "performance_fx Performance",
                                    "varname": "voice_fx"
                                }
                            },
                            {
                                "box": {
                                    "id": "sources",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 30, 578, 870, 24 ],
                                    "text": "mc.pack~ 2"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Granular and file sources",
                                    "id": "out",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 30, 624, 28, 24 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "record-state",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 199.0, 202.0, 211.0, 24.0 ],
                                    "text": "s m1_performance_record_button"
                                }
                            },
                            {
                                "box": {
                                    "id": "position-var",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "patching_rect": [ 667, 289, 328, 24 ],
                                    "text": "r m1_ui_performance_performance-grain-position-var_0",
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "playback-mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "patching_rect": [ 425, 84, 219, 24 ],
                                    "text": "r m1_performance_playback_mode",
                                    "outlettype": [ "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "selector-index",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "patching_rect": [ 437, 435, 42, 24 ],
                                    "text": "+ 1",
                                    "outlettype": [ "int" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "take-route",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "patching_rect": [ 30, 520, 522, 24 ],
                                    "text": "selector~ 2 1 @ramptime 25",
                                    "outlettype": [ "signal" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "direct",
                                    "maxclass": "newobj",
                                    "numinlets": 4,
                                    "numoutlets": 2,
                                    "patching_rect": [ 477, 432, 343, 24 ],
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
                                        "rect": [ 115, 100, 745, 415 ],
                                        "boxes": [
                                            {
                                                "box": {
                                                    "id": "take",
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 40, 30, 28, 24 ],
                                                    "index": 1,
                                                    "comment": "Committed buffer and duration",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "take-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 40, 100, 99, 24 ],
                                                    "text": "prepend take",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "active",
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 158, 30, 28, 24 ],
                                                    "index": 2,
                                                    "comment": "Performance active",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "active-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 158, 100, 99, 24 ],
                                                    "text": "prepend active",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "direct",
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 276, 30, 28, 24 ],
                                                    "index": 3,
                                                    "comment": "Direct selected",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "direct-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 276, 100, 99, 24 ],
                                                    "text": "prepend direct",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "hold",
                                                    "maxclass": "inlet",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 394, 30, 28, 24 ],
                                                    "index": 4,
                                                    "comment": "Take switch in progress",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "hold-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 394, 100, 99, 24 ],
                                                    "text": "prepend hold",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "transport",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 40, 145, 214, 24 ],
                                                    "text": "r m1_performance_direct_transport",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "transport-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 40, 183, 127, 24 ],
                                                    "text": "prepend transport",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "load",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 534, 30, 73, 24 ],
                                                    "text": "loadbang",
                                                    "outlettype": [ "bang" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dsp-state",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "patching_rect": [ 534, 64, 72, 24 ],
                                                    "text": "dspstate~",
                                                    "outlettype": [ "int", "float", "int", "int" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "dsp-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 534, 100, 91, 24 ],
                                                    "text": "prepend dsp",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "control",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "patching_rect": [ 238, 179, 447, 24 ],
                                                    "text": "js performance_direct.js",
                                                    "outlettype": [ "", "", "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "voice",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 3,
                                                    "patching_rect": [ 238, 232, 378, 24 ],
                                                    "text": "mubu.play~ performanceDB audio @channels 1 @loop 0 @play 0",
                                                    "outlettype": [ "signal", "float", "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "fade",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 2,
                                                    "patching_rect": [ 445, 268, 114, 24 ],
                                                    "text": "line~ 0.",
                                                    "outlettype": [ "signal", "bang" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "envelope-done",
                                                    "maxclass": "message",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 571, 304, 102, 24 ],
                                                    "text": "envelope_done",
                                                    "outlettype": [ "" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "gain",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "patching_rect": [ 238, 321, 176, 24 ],
                                                    "text": "*~",
                                                    "outlettype": [ "signal" ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "audio",
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 238, 366, 28, 24 ],
                                                    "index": 1,
                                                    "comment": "Mono direct take"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "button",
                                                    "maxclass": "outlet",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 681, 366, 28, 24 ],
                                                    "index": 2,
                                                    "comment": "Transport button state"
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "source": [ "take", 0 ],
                                                    "destination": [ "take-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "take-message", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "active", 0 ],
                                                    "destination": [ "active-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "active-message", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "direct", 0 ],
                                                    "destination": [ "direct-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "direct-message", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "hold", 0 ],
                                                    "destination": [ "hold-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "hold-message", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "transport", 0 ],
                                                    "destination": [ "transport-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "transport-message", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "load", 0 ],
                                                    "destination": [ "dsp-state", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "dsp-state", 0 ],
                                                    "destination": [ "dsp-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "dsp-message", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "control", 0 ],
                                                    "destination": [ "voice", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "control", 1 ],
                                                    "destination": [ "fade", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "control", 2 ],
                                                    "destination": [ "button", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "fade", 1 ],
                                                    "destination": [ "envelope-done", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "envelope-done", 0 ],
                                                    "destination": [ "control", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "voice", 0 ],
                                                    "destination": [ "gain", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "fade", 0 ],
                                                    "destination": [ "gain", 1 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "source": [ "gain", 0 ],
                                                    "destination": [ "audio", 0 ]
                                                }
                                            }
                                        ]
                                    },
                                    "text": "p direct_playback",
                                    "outlettype": [ "signal", "" ]
                                }
                            },
                            {
                                "box": {
                                    "id": "direct-button-state",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 721, 485, 203, 24 ],
                                    "text": "s m1_performance_direct_button"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "play-values", 0 ],
                                    "source": [ "active", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "length", 1 ],
                                    "source": [ "commit", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "slot-first", 0 ],
                                    "source": [ "commit", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 3 ],
                                    "midpoints": [ 676.5, 278.0, 415.0, 278.0 ],
                                    "source": [ "duration", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "sources", 1 ],
                                    "source": [ "files", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fx", 0 ],
                                    "source": [ "fx-window", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fx", 0 ],
                                    "source": [ "granular", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 0 ],
                                    "source": [ "length", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "recording", 1 ],
                                    "source": [ "manual", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "recording", 0 ],
                                    "source": [ "mic-in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "active", 0 ],
                                    "order": 0,
                                    "source": [ "mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "recording", 2 ],
                                    "order": 1,
                                    "source": [ "mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "fx-window", 0 ],
                                    "source": [ "open-fx", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 4 ],
                                    "midpoints": [ 676.5, 288.0, 540.1666666666667, 288.0 ],
                                    "source": [ "period", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 5 ],
                                    "midpoints": [ 676.5, 298.0, 665.3333333333334, 298.0 ],
                                    "source": [ "pitch", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 2 ],
                                    "source": [ "play-enabled", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "play-enabled", 0 ],
                                    "source": [ "play-values", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 6 ],
                                    "midpoints": [ 676.5, 308.0, 790.5, 308.0 ],
                                    "source": [ "random", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "commit", 0 ],
                                    "source": [ "recording", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "play-values", 2 ],
                                    "source": [ "recording", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "record-state", 0 ],
                                    "source": [ "recording", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "status", 0 ],
                                    "source": [ "recording", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "granular", 1 ],
                                    "source": [ "slot-first", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "length", 0 ],
                                    "source": [ "slot-first", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "out", 0 ],
                                    "source": [ "sources", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "play-values", 1 ],
                                    "source": [ "take-input", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "position-var", 0 ],
                                    "destination": [ "granular", 7 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "playback-mode", 0 ],
                                    "destination": [ "play-values", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "playback-mode", 0 ],
                                    "destination": [ "selector-index", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "playback-mode", 0 ],
                                    "destination": [ "direct", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "active", 0 ],
                                    "destination": [ "direct", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "recording", 0 ],
                                    "destination": [ "direct", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "recording", 2 ],
                                    "destination": [ "direct", 3 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "selector-index", 0 ],
                                    "destination": [ "take-route", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "fx", 0 ],
                                    "destination": [ "take-route", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "direct", 0 ],
                                    "destination": [ "take-route", 2 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "direct", 1 ],
                                    "destination": [ "direct-button-state", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "take-route", 0 ],
                                    "destination": [ "sources", 0 ]
                                }
                            }
                        ],
                        "styles": [
                            {
                                "name": "M1_Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                    "bgfillcolor": {
                                        "angle": 270.0,
                                        "autogradient": 0.0,
                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "proportion": 0.5,
                                        "type": "gradient"
                                    },
                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "fontface": [ 0 ],
                                    "fontname": [ "Noto Sans JP Medium" ],
                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                    "textjustification": [ 0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SoundProcess_M1Base",
                                "default": {
                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "Spat_M1Base",
                                "default": {
                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SubP_M1Base",
                                "default": {
                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ],
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                    },
                    "patching_rect": [ 275.0, 158.0, 220.0, 26.0 ],
                    "saved_object_attributes": {
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p performance",
                    "varname": "mode_performance"
                }
            },
            {
                "box": {
                    "id": "shared_output",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 2,
                    "outlettype": [ "multichannelsignal", "multichannelsignal" ],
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
                        "rect": [ 75.0, 75.0, 1250.0, 900.0 ],
                        "style": "M1_Base",
                        "boxes": [
                            {
                                "box": {
                                    "id": "output-fade-time",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 705.0, 891.0, 83.0, 22.0 ],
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
                                    "patching_rect": [ 705.0, 945.0, 65.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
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
                                    "patching_rect": [ 705.0, 1000.0, 65.0, 22.0 ],
                                    "text": "!-~ 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "output-eight-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 374.0, 1124.0, 350.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 374.0, 1264.0, 654.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 705.0, 1057.0, 95.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal", "multichannelsignal", "multichannelsignal" ],
                                    "patching_rect": [ 374.0, 1326.0, 259.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.separate~ 2 6"
                                }
                            },
                            {
                                "box": {
                                    "id": "output-rejoin",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 494.0, 1474.0, 371.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1009.0, 1010.0, 312.0, 50.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1009.0, 1086.0, 216.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1009.0, 1138.0, 208.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1240.0, 1138.0, 105.0, 22.0 ],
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
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1009.0, 1194.0, 250.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.*~ @chans 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-mute-invert",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 735.0, 87.0, 40.0, 22.0 ],
                                    "text": "== 0"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-mute-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 735.0, 157.0, 274.0, 22.0 ],
                                    "text": "prepend /source/*/reverb/mute"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-time-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1065.0, 272.0, 204.0, 22.0 ],
                                    "text": "prepend /room/1/tr0"
                                }
                            },
                            {
                                "box": {
                                    "id": "session-mc-gain",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 30.0, 818.0, 414.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.*~"
                                }
                            },
                            {
                                "box": {
                                    "id": "session-line",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "bang" ],
                                    "patching_rect": [ 488.0, 673.0, 55.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "line~"
                                }
                            },
                            {
                                "box": {
                                    "id": "session-controller",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "", "" ],
                                    "patching_rect": [ 488.0, 616.0, 164.0, 22.0 ],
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
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 488.0, 510.0, 120.0, 22.0 ],
                                    "style": "R_M1Base",
                                    "text": "r experience"
                                }
                            },
                            {
                                "box": {
                                    "id": "session-experience-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 488.0, 560.0, 150.0, 22.0 ],
                                    "text": "prepend experience"
                                }
                            },
                            {
                                "box": {
                                    "id": "session-record",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 671.0, 510.0, 100.0, 22.0 ],
                                    "style": "R_M1Base",
                                    "text": "r record"
                                }
                            },
                            {
                                "box": {
                                    "id": "session-record-message",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 671.0, 560.0, 125.0, 22.0 ],
                                    "text": "prepend record"
                                }
                            },
                            {
                                "box": {
                                    "id": "reverb-mix-controller",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 735.0, 272.0, 172.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "filename": "reverb_mix.js",
                                        "parameter_enable": 0
                                    },
                                    "text": "js reverb_mix.js"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-3",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "multichannelsignal", "" ],
                                    "patching_rect": [ 30.0, 422.0, 349.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "parameter_enable": 0
                                    },
                                    "style": "Spat_M1Base",
                                    "text": "spat5.spat~ @inputs 2 @outputs 8 @mc 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-5",
                                    "linecount": 2,
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 4,
                                    "outlettype": [ "", "", "", "" ],
                                    "patching_rect": [ 301.0, 310.0, 477.0, 44.0 ],
                                    "saved_object_attributes": {
                                        "parameter_enable": 0
                                    },
                                    "style": "Spat_M1Base",
                                    "text": "spat5.oper @internals 2 @initwith \"/source/number 2, /room/number 1, /speaker/number 8\""
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-7",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 374.0, 921.0, 184.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.limi~ 1 @chans 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-10",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 374.0, 971.0, 184.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.clip~ -0.1 0.1 @chans 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-26",
                                    "linecount": 3,
                                    "maxclass": "message",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 435.0, 86.0, 276.0, 61.0 ],
                                    "text": "/source/*/direct/mute 0, /source/*/early/mute 1, /source/*/cluster/mute 1, /source/*/reverb/mute 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-52",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "bang" ],
                                    "patching_rect": [ 435.0, 30.0, 100.5, 22.0 ],
                                    "text": "loadbang"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-58",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 435.0, 172.0, 281.0, 22.0 ],
                                    "text": "loadmess /source/*/aperture 10"
                                }
                            },
                            {
                                "box": {
                                    "id": "obj-9",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 494.0, 1538.0, 226.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.dac~ 1 2 3 4 5 6 7 8"
                                }
                            },
                            {
                                "box": {
                                    "id": "voice-spatial-mix",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 2,
                                    "outlettype": [ "multichannelsignal", "" ],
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
                                        "rect": [ 45.0, 85.0, 1270.0, 620.0 ],
                                        "style": "M1_Base",
                                        "boxes": [
                                            {
                                                "box": {
                                                    "fontface": 1,
                                                    "fontsize": 14.0,
                                                    "id": "heading",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 40.0, 28.0, 650.0, 23.0 ],
                                                    "text": "SPAT5 AUDIO INPUTS"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-left-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 40.0, 89.0, 135.0, 22.0 ],
                                                    "text": "1  VOICE / LIVE"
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
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 40.0, 121.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-left-azimuth",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 244.0, 478.0, 160.0, 22.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r p1_left_azimuth"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-left-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 40.0, 637.0, 175.0, 22.0 ],
                                                    "text": "prepend /source/1/azim"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-right-label",
                                                    "maxclass": "comment",
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 210.0, 89.0, 206.0, 22.0 ],
                                                    "text": "2  FILE (PERFORMANCE)"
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
                                                    "outlettype": [ "signal" ],
                                                    "patching_rect": [ 210.0, 121.0, 30.0, 30.0 ]
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-right-azimuth",
                                                    "maxclass": "newobj",
                                                    "numinlets": 0,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 410.0, 578.0, 174.0, 22.0 ],
                                                    "style": "R_M1Base",
                                                    "text": "r p1_right_azimuth"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "p1-right-message",
                                                    "maxclass": "newobj",
                                                    "numinlets": 1,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "" ],
                                                    "patching_rect": [ 410.0, 637.0, 177.0, 22.0 ],
                                                    "text": "prepend /source/2/azim"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "id": "combine",
                                                    "maxclass": "newobj",
                                                    "numinlets": 2,
                                                    "numoutlets": 1,
                                                    "outlettype": [ "multichannelsignal" ],
                                                    "patching_rect": [ 40.0, 177.0, 190.0, 22.0 ],
                                                    "style": "SoundProcess_M1Base",
                                                    "text": "mc.pack~ 2"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "channels": 2,
                                                    "id": "obj-157",
                                                    "lastchannelcount": 2,
                                                    "maxclass": "mc.live.gain~",
                                                    "numinlets": 1,
                                                    "numoutlets": 4,
                                                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                                                    "parameter_enable": 1,
                                                    "patching_rect": [ 40.0, 217.0, 130.0, 111.0 ],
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
                                                    "patching_rect": [ 40.0, 351.0, 30.0, 30.0 ]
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
                                                    "patching_rect": [ 410.0, 726.0, 30.0, 30.0 ]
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
                                                    "patching_rect": [ 186.0, 219.0, 195.0, 23.0 ],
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
                                                    "patching_rect": [ 78.0, 355.0, 302.0, 23.0 ],
                                                    "text": "2-CHANNEL AUDIO TO spat5.spat~"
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
                                                    "patching_rect": [ 40.0, 427.0, 410.0, 23.0 ],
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
                                                    "patching_rect": [ 458.0, 730.0, 200.0, 23.0 ],
                                                    "text": "TO spat5.oper"
                                                }
                                            },
                                            {
                                                "box": {
                                                    "angle": 270.0,
                                                    "background": 1,
                                                    "bgcolor": [ 0.16, 0.5, 0.41, 0.1 ],
                                                    "border": 1,
                                                    "bordercolor": [ 0.16, 0.5, 0.41, 0.45 ],
                                                    "id": "layout-source-audio",
                                                    "maxclass": "panel",
                                                    "mode": 0,
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 20.0, 13.0, 680.0, 385.0 ],
                                                    "proportion": 0.5,
                                                    "rounded": 10
                                                }
                                            },
                                            {
                                                "box": {
                                                    "angle": 270.0,
                                                    "background": 1,
                                                    "bgcolor": [ 0.18, 0.43, 0.66, 0.1 ],
                                                    "border": 1,
                                                    "bordercolor": [ 0.18, 0.43, 0.66, 0.45 ],
                                                    "id": "layout-source-messages",
                                                    "maxclass": "panel",
                                                    "mode": 0,
                                                    "numinlets": 1,
                                                    "numoutlets": 0,
                                                    "patching_rect": [ 20.0, 413.0, 680.0, 368.0 ],
                                                    "proportion": 0.5,
                                                    "rounded": 10
                                                }
                                            }
                                        ],
                                        "lines": [
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "obj-157", 0 ],
                                                    "source": [ "combine", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "audio-out", 0 ],
                                                    "source": [ "obj-157", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "combine", 0 ],
                                                    "source": [ "p1-left-audio", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-left-message", 0 ],
                                                    "source": [ "p1-left-azimuth", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.18, 0.43, 0.66, 0.92 ],
                                                    "destination": [ "positions-out", 0 ],
                                                    "source": [ "p1-left-message", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.16, 0.5, 0.41, 0.92 ],
                                                    "destination": [ "combine", 1 ],
                                                    "source": [ "p1-right-audio", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "destination": [ "p1-right-message", 0 ],
                                                    "source": [ "p1-right-azimuth", 0 ]
                                                }
                                            },
                                            {
                                                "patchline": {
                                                    "color": [ 0.18, 0.43, 0.66, 0.92 ],
                                                    "destination": [ "positions-out", 0 ],
                                                    "source": [ "p1-right-message", 0 ]
                                                }
                                            }
                                        ],
                                        "styles": [
                                            {
                                                "name": "M1_Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                                    "bgfillcolor": {
                                                        "angle": 270.0,
                                                        "autogradient": 0.0,
                                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                        "proportion": 0.5,
                                                        "type": "gradient"
                                                    },
                                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "fontface": [ 0 ],
                                                    "fontname": [ "Noto Sans JP Medium" ],
                                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                                    "textjustification": [ 0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "R_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "S_M1Base",
                                                "default": {
                                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SoundProcess_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "Spat_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            },
                                            {
                                                "name": "SubP_M1Base",
                                                "default": {
                                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                                },
                                                "parentstyle": "",
                                                "multi": 0
                                            }
                                        ],
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                                    },
                                    "patching_rect": [ 30.0, 137.0, 273.0, 22.0 ],
                                    "saved_object_attributes": {
                                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                        "style": "M1_Base"
                                    },
                                    "style": "SubP_M1Base",
                                    "text": "p spat_sources"
                                }
                            },
                            {
                                "box": {
                                    "comment": "Selected two sources",
                                    "id": "six-in",
                                    "index": 1,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 30.0, 30.0, 28.0, 26.0 ]
                                }
                            },
                            {
                                "box": {
                                    "id": "unpack",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 2,
                                    "outlettype": [ "signal", "signal" ],
                                    "patching_rect": [ 30.0, 83.0, 273.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "mc.unpack~ 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "mode",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 922.0, 510.0, 173.0, 22.0 ],
                                    "style": "M1_Base",
                                    "text": "r experience_mode_select"
                                }
                            },
                            {
                                "box": {
                                    "id": "tail-clear-open",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "int" ],
                                    "patching_rect": [ 922.0, 560.0, 54.0, 22.0 ],
                                    "style": "M1_Base",
                                    "text": "== 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "tail-clear",
                                    "maxclass": "newobj",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 805.0, 678.0, 137.0, 22.0 ],
                                    "style": "M1_Base",
                                    "text": "gate 1 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "unity",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 1100.0, 673.0, 69.0, 22.0 ],
                                    "style": "M1_Base",
                                    "text": "sig~ 1."
                                }
                            },
                            {
                                "box": {
                                    "id": "session-select",
                                    "maxclass": "newobj",
                                    "numinlets": 3,
                                    "numoutlets": 1,
                                    "outlettype": [ "signal" ],
                                    "patching_rect": [ 425.0, 750.0, 348.0, 22.0 ],
                                    "style": "SoundProcess_M1Base",
                                    "text": "selector~ 2 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-output-output-mode-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 705.0, 838.0, 306.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_output_output-mode_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-output-reverb-toggle-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 735.0, 30.0, 320.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_output_reverb-toggle_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-output-reverb-amount-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 735.0, 216.0, 310.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_output_reverb-amount_0"
                                }
                            },
                            {
                                "box": {
                                    "id": "ui-output-reverb-time-0-receive",
                                    "maxclass": "newobj",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 1065.0, 216.0, 316.0, 26.0 ],
                                    "style": "R_M1Base",
                                    "text": "r m1_ui_output_reverb-time_0"
                                }
                            },
                            {
                                "box": {
                                    "comment": "obj-19",
                                    "id": "panel-signal-obj-19-0",
                                    "index": 2,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 374.0, 30.0, 28.0, 26.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "output-final-lr",
                                    "id": "panel-signal-output-final-lr-0",
                                    "index": 1,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 374.0, 1390.0, 28.0, 26.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "output-lr-gain",
                                    "id": "panel-signal-output-lr-gain-0",
                                    "index": 3,
                                    "maxclass": "inlet",
                                    "numinlets": 0,
                                    "numoutlets": 1,
                                    "outlettype": [ "multichannelsignal" ],
                                    "patching_rect": [ 1470.0, 30.0, 28.0, 26.0 ]
                                }
                            },
                            {
                                "box": {
                                    "comment": "session-mc-gain",
                                    "id": "panel-signal-session-mc-gain-0",
                                    "index": 2,
                                    "maxclass": "outlet",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "patching_rect": [ 445.0, 887.0, 28.0, 26.0 ]
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "destination": [ "session-select", 0 ],
                                    "midpoints": [ 931.5, 544.0, 434.5, 544.0 ],
                                    "order": 1,
                                    "source": [ "mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "tail-clear-open", 0 ],
                                    "order": 0,
                                    "source": [ "mode", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output-downmix", 0 ],
                                    "midpoints": [ 383.5, 1003.0, 572.0, 1003.0, 572.0, 992.0, 1018.5, 992.0 ],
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
                                    "destination": [ "obj-5", 0 ],
                                    "midpoints": [ 444.5, 160.0, 310.5, 160.0 ],
                                    "source": [ "obj-26", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-mc-gain", 0 ],
                                    "source": [ "obj-3", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 310.5, 412.0, 39.5, 412.0 ],
                                    "source": [ "obj-5", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-26", 0 ],
                                    "source": [ "obj-52", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "midpoints": [ 444.5, 296.0, 310.5, 296.0 ],
                                    "source": [ "obj-58", 0 ]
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
                                    "midpoints": [ 714.5, 977.0, 812.0, 977.0, 812.0, 1128.0, 1249.5, 1128.0 ],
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
                                    "destination": [ "output-rejoin", 1 ],
                                    "midpoints": [ 503.5, 1464.0, 855.5, 1464.0 ],
                                    "source": [ "output-final-lr", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "panel-signal-output-final-lr-0", 0 ],
                                    "source": [ "output-final-lr", 0 ]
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
                                    "destination": [ "obj-7", 0 ],
                                    "midpoints": [ 383.5, 304.0, 293.5, 304.0, 293.5, 360.0, 416.0, 360.0, 416.0, 808.0, 452.0, 808.0, 452.0, 880.0, 383.5, 880.0 ],
                                    "source": [ "panel-signal-obj-19-0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output-rejoin", 0 ],
                                    "midpoints": [ 1479.5, 1456.0, 503.5, 1456.0 ],
                                    "source": [ "panel-signal-output-lr-gain-0", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 744.5, 304.0, 788.0, 304.0, 788.0, 416.0, 39.5, 416.0 ],
                                    "source": [ "reverb-mix-controller", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-mute-message", 0 ],
                                    "source": [ "reverb-mute-invert", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "midpoints": [ 744.5, 208.0, 452.0, 208.0, 452.0, 300.0, 310.5, 300.0 ],
                                    "source": [ "reverb-mute-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 1074.5, 408.0, 39.5, 408.0 ],
                                    "source": [ "reverb-time-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-line", 0 ],
                                    "source": [ "session-controller", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "tail-clear", 1 ],
                                    "midpoints": [ 642.5, 664.0, 932.5, 664.0 ],
                                    "source": [ "session-controller", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-experience-message", 0 ],
                                    "source": [ "session-experience", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-controller", 0 ],
                                    "source": [ "session-experience-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-select", 1 ],
                                    "midpoints": [ 497.5, 740.0, 599.0, 740.0 ],
                                    "source": [ "session-line", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "panel-signal-session-mc-gain-0", 0 ],
                                    "midpoints": [ 39.5, 877.0, 454.5, 877.0 ],
                                    "source": [ "session-mc-gain", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-record-message", 0 ],
                                    "source": [ "session-record", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-controller", 0 ],
                                    "midpoints": [ 680.5, 606.0, 497.5, 606.0 ],
                                    "source": [ "session-record-message", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-mc-gain", 1 ],
                                    "source": [ "session-select", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "unpack", 0 ],
                                    "source": [ "six-in", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "midpoints": [ 814.5, 712.0, 20.0, 712.0, 20.0, 412.0, 39.5, 412.0 ],
                                    "source": [ "tail-clear", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "tail-clear", 0 ],
                                    "midpoints": [ 931.5, 668.0, 814.5, 668.0 ],
                                    "source": [ "tail-clear-open", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "output-fade-time", 0 ],
                                    "source": [ "ui-output-output-mode-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-mix-controller", 0 ],
                                    "source": [ "ui-output-reverb-amount-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-time-message", 0 ],
                                    "source": [ "ui-output-reverb-time-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "reverb-mute-invert", 0 ],
                                    "source": [ "ui-output-reverb-toggle-0-receive", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "session-select", 2 ],
                                    "midpoints": [ 1109.5, 740.0, 763.5, 740.0 ],
                                    "source": [ "unity", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "voice-spatial-mix", 1 ],
                                    "source": [ "unpack", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "voice-spatial-mix", 0 ],
                                    "source": [ "unpack", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-3", 0 ],
                                    "source": [ "voice-spatial-mix", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "destination": [ "obj-5", 0 ],
                                    "source": [ "voice-spatial-mix", 1 ]
                                }
                            }
                        ],
                        "styles": [
                            {
                                "name": "M1_Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                                    "bgfillcolor": {
                                        "angle": 270.0,
                                        "autogradient": 0.0,
                                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                        "proportion": 0.5,
                                        "type": "gradient"
                                    },
                                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "fontface": [ 0 ],
                                    "fontname": [ "Noto Sans JP Medium" ],
                                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                                    "textjustification": [ 0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "R_M1Base",
                                "default": {
                                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "S_M1Base",
                                "default": {
                                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SoundProcess_M1Base",
                                "default": {
                                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "Spat_M1Base",
                                "default": {
                                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            },
                            {
                                "name": "SubP_M1Base",
                                "default": {
                                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                                },
                                "parentstyle": "",
                                "multi": 0
                            }
                        ],
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ]
                    },
                    "patching_rect": [ 174.07406836748123, 294.81480515003204, 280.0, 26.0 ],
                    "saved_object_attributes": {
                        "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                        "style": "M1_Base"
                    },
                    "style": "SubP_M1Base",
                    "text": "p spat5_and_output",
                    "varname": "shared_output"
                }
            },
            {
                "box": {
                    "id": "experience-mode",
                    "items": [ "Interaction", ",", "Performance" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 550.0, 155.0, 160.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 598.0, 12.0, 211.0, 26.0 ],
                    "style": "M1_Base",
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "mode-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 550.0, 126.0, 120.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 489.0, 14.0, 102.0, 24.0 ],
                    "text": "ACTIVE MODE",
                    "textcolor": [ 0.27, 0.35, 0.43, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "mode-default",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 550.0, 90.0, 100.0, 26.0 ],
                    "style": "M1_Base",
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "mode-index",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 550.0, 229.0, 58.0, 26.0 ],
                    "style": "M1_Base",
                    "text": "+ 1"
                }
            },
            {
                "box": {
                    "id": "mode-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 550.0, 267.0, 174.0, 26.0 ],
                    "style": "M1_Base",
                    "text": "s experience_mode_select"
                }
            },
            {
                "box": {
                    "id": "route",
                    "maxclass": "newobj",
                    "numinlets": 3,
                    "numoutlets": 1,
                    "outlettype": [ "multichannelsignal" ],
                    "patching_rect": [ 61.403506100177765, 256.7251350283623, 280.0, 26.0 ],
                    "style": "M1_Base",
                    "text": "mc.selector~ 2 1 @ramptime 25"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "bgoncolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "fontsize": 12.0,
                    "id": "settings-save-button",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 959.0, 345.0, 110.0, 25.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 509.0, 83.0, 26.0 ],
                    "rounded": 5.0,
                    "text": "SAVE",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "textoncolor": [ 1.0, 1.0, 1.0, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "settings-save-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 959.0, 419.0, 111.0, 26.0 ],
                    "text": "save_settings"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "bgoncolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "fontsize": 12.0,
                    "id": "settings-load-button",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 828.0, 345.0, 110.0, 25.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 109.0, 509.0, 84.0, 26.0 ],
                    "rounded": 5.0,
                    "text": "LOAD",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "textoncolor": [ 1.0, 1.0, 1.0, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "settings-load-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 828.0, 419.0, 111.0, 26.0 ],
                    "text": "load_settings"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "bgoncolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "fontsize": 12.0,
                    "id": "settings-reset-button",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 1090.0, 345.0, 110.0, 25.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 541.0, 176.0, 26.0 ],
                    "rounded": 5.0,
                    "text": "RESET DEFAULTS",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "textoncolor": [ 1.0, 1.0, 1.0, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "settings-reset-message",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 1090.0, 419.0, 111.0, 26.0 ],
                    "text": "reset_defaults"
                }
            },
            {
                "box": {
                    "id": "settings-loadbang",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "bang" ],
                    "patching_rect": [ 720.0, 345.0, 69.0, 26.0 ],
                    "text": "loadbang"
                }
            },
            {
                "box": {
                    "id": "settings-defer",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 720.0, 382.0, 69.0, 26.0 ],
                    "text": "deferlow"
                }
            },
            {
                "box": {
                    "id": "settings-controller",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 828.0, 461.0, 215.0, 26.0 ],
                    "saved_object_attributes": {
                        "filename": "presentation_settings.js",
                        "parameter_enable": 0
                    },
                    "text": "js presentation_settings.js"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "id": "settings-status",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 828.0, 503.0, 258.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 572.0, 176.0, 22.0 ],
                    "style": "M1_Base",
                    "text": "Saved local.json",
                    "textcolor": [ 0.27, 0.35, 0.43, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "ui-mic-obj-8",
                    "lastchannelcount": 0,
                    "maxclass": "live.gain~",
                    "numinlets": 2,
                    "numoutlets": 5,
                    "outlettype": [ "signal", "signal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 30.0, 100.0, 48.0, 50.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 94.0, 60.0, 66.0 ],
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
                    "fontsize": 15.0,
                    "id": "ui-mic-cap",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 90.0, 110.0, 390.0, 28.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 67.0, 152.0, 28.0 ],
                    "text": "MIC INPUT",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "ui-tracking-perf-mode",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 2004.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 465.0, 67.0, 21.0, 21.0 ]
                }
            },
            {
                "box": {
                    "id": "ui-tracking-test-p1-on",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 2055.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 600.0, 67.0, 21.0, 21.0 ]
                }
            },
            {
                "box": {
                    "border": 0,
                    "filename": "test_arm_pad.js",
                    "id": "ui-tracking-test-p1-xy",
                    "jsarguments": [ 1 ],
                    "maxclass": "jsui",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 2208.0, 214.0, 170.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 96.0, 570.0, 107.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-tracking-test-p1-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 2033.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 504.0, 66.0, 87.0, 24.0 ],
                    "text": "Enable pad",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 15.0,
                    "id": "ui-tracking-tracking-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1955.0, 390.0, 28.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 65.0, 146.0, 28.0 ],
                    "text": "TRACKING TEST",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-tracking-test-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1982.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 387.0, 66.0, 76.0, 24.0 ],
                    "text": "Test mode",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 10.0,
                    "id": "ui-tracking-test-help",
                    "linecount": 2,
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 2838.0, 110.0, 35.0 ],
                    "presentation": 1,
                    "presentation_linecount": 2,
                    "presentation_rect": [ 635.0, 64.0, 110.0, 35.0 ],
                    "text": "L: WASD / drag\nR: arrows / Shift-drag",
                    "textcolor": [ 0.27, 0.35, 0.43, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "ui-interaction-interaction-record-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 618.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 268.0, 23.0, 23.0 ],
                    "varname": "interaction_ui_ui-interaction-interaction-record-toggle"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-test-exp",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 669.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 401.0, 268.0, 23.0, 23.0 ],
                    "varname": "interaction_ui_ui-interaction-test-exp"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-perf-granular-mute",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 771.0, 24.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 589.0, 268.0, 23.0, 23.0 ],
                    "varname": "interaction_ui_settings_granular_mute"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-60",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 822.0, 50.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 432.0, 412.0, 71.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_near_duration_ms"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-61",
                    "maxclass": "number",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 873.0, 50.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 722.0, 412.0, 70.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_near_period_ms"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-59",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 924.0, 94.95412051677704, 22.018346786499023 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 416.0, 202.0, 17.0 ],
                    "size": 1000.0,
                    "varname": "interaction_ui_ui-interaction-obj-59"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-62",
                    "maxclass": "slider",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 975.0, 94.95412051677704, 22.018346786499023 ],
                    "presentation": 1,
                    "presentation_rect": [ 513.0, 416.0, 201.0, 17.0 ],
                    "size": 1000.0,
                    "varname": "interaction_ui_ui-interaction-obj-62"
                }
            },
            {
                "box": {
                    "alignviewbounds": 0,
                    "autobounds": 0,
                    "autorefreshrate": 0,
                    "autoupdate": 120.0,
                    "bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                    "bgcolordefault": 0,
                    "bufferchooser_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                    "bufferchooser_bgcolordefault": 0,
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
                    "cursor_position": [ 0.0, -0.79646017699115 ],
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
                    "domain_bounds": [ -0.21480464856859124, 0.6128464432074894 ],
                    "domainruler_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                    "domainruler_bgcolordefault": 0,
                    "domainruler_fgcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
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
                    "externalfiles": 0,
                    "filename": "",
                    "foremost": 1,
                    "freeze": 0,
                    "id": "ui-interaction-obj-77",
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
                    "patching_rect": [ 46.0, 1026.0, 311.0, 174.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 836.0, 228.0, 508.0, 211.0 ],
                    "rangeruler_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                    "rangeruler_bgcolordefault": 0,
                    "rangeruler_fgcolor": [ 0.85, 0.85, 0.85, 1.0 ],
                    "rangeruler_fgcolordefault": 0,
                    "rangeruler_grid": 0,
                    "rangeruler_size": 30,
                    "rangeruler_visible": 1,
                    "refreshrate": 120.0,
                    "region_color": [ 1.0, 0.6470588445663452, 0.0, 1.0 ],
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
                    "tabsbgcolordefault": 0,
                    "tabsfgcolordefault": 1,
                    "tool": "cursor",
                    "toolbar_bgcolor": [ 0.235, 0.235, 0.235, 1.0 ],
                    "toolbar_position": 1,
                    "toolbar_size": 30,
                    "toolbar_transposition": 0,
                    "toolbar_visible": 1,
                    "toolbarbgcolordefault": 0,
                    "useplaceholders": 1,
                    "varname": "interaction_ui_ui-interaction-obj-77",
                    "verbose": 1,
                    "vieworder": [ "default" ],
                    "windresize": 0
                }
            },
            {
                "box": {
                    "id": "ui-interaction-random-pitch-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1234.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222, 482.0, 22.0, 23.0 ],
                    "varname": "interaction_ui_settings_random_pitch_enable"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-interaction-random-pitch-depth",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1285.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 317, 482.0, 74.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_random_pitch_semitones"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-slow-pitch-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1336.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 412, 482.0, 22.0, 23.0 ],
                    "varname": "interaction_ui_settings_slow_pitch_enable"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-interaction-slow-pitch-depth",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1387.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 507, 482.0, 74.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_slow_pitch_semitones"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-interaction-slow-pitch-rate",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1438.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 602, 482.0, 74.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_slow_pitch_hz"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-pitch-enable",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1489.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 575.0, 557.0, 22.0, 24.0 ],
                    "varname": "interaction_ui_settings_elev_pitch_enable"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-interaction-elev-pitch-range",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1540.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 640.0, 557.0, 76.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_elev_pitch_range"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-pitch-invert",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1591.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 729.0, 557.0, 22.0, 24.0 ],
                    "varname": "interaction_ui_settings_elev_pitch_invert"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-period-enable",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1642.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 557.0, 22.0, 24.0 ],
                    "varname": "interaction_ui_settings_elev_period_enable"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-interaction-elev-period-min",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1693.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 321.0, 557.0, 64.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_elev_period_min"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-interaction-elev-period-max",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1744.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 400.0, 557.0, 64.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "interaction_ui_settings_elev_period_max"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-period-invert",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 46.0, 1795.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 478.0, 557.0, 22.0, 24.0 ],
                    "varname": "interaction_ui_settings_elev_period_invert"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-random-pitch-toggle-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1212.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222, 460, 91, 22 ],
                    "text": "Random",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-random-pitch-toggle-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-random-pitch-depth-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1263.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 317, 460, 91, 22 ],
                    "text": "Range (st)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-random-pitch-depth-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-slow-pitch-toggle-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1314.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 412, 460, 91, 22 ],
                    "text": "Slow",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-slow-pitch-toggle-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-slow-pitch-depth-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1365.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 507, 460, 91, 22 ],
                    "text": "Range (st)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-slow-pitch-depth-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-slow-pitch-rate-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1416.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 602, 460, 91, 22 ],
                    "text": "Rate (Hz)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-slow-pitch-rate-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-pitch-enable-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1467.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 575.0, 535.0, 62.0, 24.0 ],
                    "text": "Pitch on",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-pitch-enable-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-pitch-range-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1518.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 640.0, 535.0, 83.0, 24.0 ],
                    "text": "Range (st)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-pitch-range-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-pitch-invert-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1569.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 729.0, 535.0, 61.0, 24.0 ],
                    "text": "Invert",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-pitch-invert-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-period-enable-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1620.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 535.0, 94.0, 24.0 ],
                    "text": "Use bounds",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-period-enable-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-period-min-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1671.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 321.0, 535.0, 72.0, 24.0 ],
                    "text": "Min (ms)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-period-min-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-period-max-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1722.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 400.0, 535.0, 71.0, 24.0 ],
                    "text": "Max (ms)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-period-max-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-elev-period-invert-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1773.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 478.0, 535.0, 81.0, 24.0 ],
                    "text": "Invert",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-elev-period-invert-label"
                }
            },
            {
                "box": {
                    "fontsize": 23.0,
                    "id": "ui-interaction-interaction-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 569.0, 390.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 227.0, 207.0, 40.0 ],
                    "text": "Interaction",
                    "textcolor": [ 0.09, 0.34, 0.52, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-interaction-title"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "ui-interaction-rec-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 647.0, 390.0, 25.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 252.0, 268.0, 126.0, 25.0 ],
                    "text": "Record",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-rec-label"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "ui-interaction-exp-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 1864.0, 390.0, 25.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 431.0, 268.0, 126.0, 25.0 ],
                    "text": "Experience",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-exp-label"
                }
            },
            {
                "box": {
                    "fontsize": 13.0,
                    "id": "ui-interaction-mute-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 749.0, 390.0, 25.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 619.0, 268.0, 126.0, 25.0 ],
                    "text": "Mute grains",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-mute-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-dur-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 902.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 390.0, 160.0, 24.0 ],
                    "text": "Duration (ms)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-dur-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-interaction-per-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 42.0, 953.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 513.0, 390.0, 160.0, 24.0 ],
                    "text": "Period (ms)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "interaction_ui_ui-interaction-per-label"
                }
            },
            {
                "box": {
                    "format": 6,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-duration",
                    "maxclass": "flonum",
                    "maximum": 1000.0,
                    "minimum": 10.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1128.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222, 416, 99, 26 ],
                    "style": "M1_Base",
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "performance_ui_performance-grain-duration"
                }
            },
            {
                "box": {
                    "format": 6,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-period",
                    "maxclass": "flonum",
                    "maximum": 1000.0,
                    "minimum": 10.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1179.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 336, 416, 99, 26 ],
                    "style": "M1_Base",
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "performance_ui_performance-grain-period"
                }
            },
            {
                "box": {
                    "format": 6,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-pitch",
                    "maxclass": "flonum",
                    "maximum": 2400.0,
                    "minimum": -2400.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1230.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 450, 416, 99, 26 ],
                    "style": "M1_Base",
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "performance_ui_performance-grain-pitch"
                }
            },
            {
                "box": {
                    "format": 6,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-random",
                    "maxclass": "flonum",
                    "maximum": 1200.0,
                    "minimum": 0.0,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1281.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 564, 416, 99, 26 ],
                    "style": "M1_Base",
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "performance_ui_performance-grain-random"
                }
            },
            {
                "box": {
                    "basictuning": 0,
                    "data": {
                        "clips": []
                    },
                    "hidden": 1,
                    "id": "ui-performance-performance-files",
                    "maxclass": "playlist~",
                    "mode": "basic",
                    "numinlets": 1,
                    "numoutlets": 5,
                    "originallength": [ 0 ],
                    "originaltempo": 0,
                    "outlettype": [ "signal", "signal", "signal", "", "dictionary" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1332.0, 350.0, 180.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 476.0, 570.0, 102.0 ],
                    "quality": "basic",
                    "saved_attribute_attributes": {
                        "candicane2": {
                            "expression": ""
                        },
                        "candicane3": {
                            "expression": ""
                        },
                        "candicane4": {
                            "expression": ""
                        },
                        "candicane5": {
                            "expression": ""
                        },
                        "candicane6": {
                            "expression": ""
                        },
                        "candicane7": {
                            "expression": ""
                        },
                        "candicane8": {
                            "expression": ""
                        }
                    },
                    "varname": "performance_ui_ui-performance-performance-files"
                }
            },
            {
                "box": {
                    "fontsize": 23.0,
                    "hidden": 1,
                    "id": "ui-performance-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 569.0, 390.0, 40.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 227.0, 207.0, 40.0 ],
                    "text": "Performance",
                    "textcolor": [ 0.06, 0.37, 0.35, 1.0 ],
                    "varname": "performance_ui_ui-performance-title"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-duration-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1106.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222, 393, 111, 21 ],
                    "text": "Length (ms)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_ui-performance-performance-grain-duration-label"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-period-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1157.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 336, 393, 111, 21 ],
                    "text": "Period (ms)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_ui-performance-performance-grain-period-label"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-pitch-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1208.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 450, 393, 111, 21 ],
                    "text": "Pitch (cents)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_ui-performance-performance-grain-pitch-label"
                }
            },
            {
                "box": {
                    "fontsize": 11.0,
                    "hidden": 1,
                    "id": "ui-performance-performance-grain-random-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1259.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 564, 393, 111, 21 ],
                    "text": "Pitch rand (cents)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_ui-performance-performance-grain-random-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "ui-performance-file-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1310.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 451.0, 240.0, 24.0 ],
                    "text": "PRE-RECORDED MATERIAL",
                    "textcolor": [ 0.06, 0.37, 0.35, 1.0 ],
                    "varname": "performance_ui_ui-performance-file-label"
                }
            },
            {
                "box": {
                    "id": "ui-output-output-mode",
                    "items": [ "8CH", ",", "STEREO" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1704.0, 116.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 93.0, 212.0, 83.0, 26.0 ],
                    "style": "M1_Base",
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "settings_output_mode"
                }
            },
            {
                "box": {
                    "id": "ui-output-obj-19",
                    "lastchannelcount": 8,
                    "maxclass": "mc.live.gain~",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 30.0, 389.0, 106.0, 100.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 266.0, 68.0, 80.0 ],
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
                    "channels": 2,
                    "id": "ui-output-output-lr-gain",
                    "lastchannelcount": 2,
                    "maxclass": "mc.live.gain~",
                    "numinlets": 1,
                    "numoutlets": 4,
                    "outlettype": [ "multichannelsignal", "", "float", "list" ],
                    "parameter_enable": 1,
                    "patching_rect": [ 286.8931999504566, 389.0, 104.0, 100.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 111.0, 266.0, 66.0, 80.0 ],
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
                    "id": "ui-output-obj-6",
                    "maxclass": "gain~",
                    "multichannelvariant": 1,
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "multichannelsignal", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 435.07406836748123, 333.49514105916023, 132.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 353.0, 146.0, 18.0 ]
                }
            },
            {
                "box": {
                    "id": "ui-output-reverb-toggle",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 2137.0, 70.0, 22.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 131.0, 381.0, 46.0, 23.0 ],
                    "varname": "settings_reverb_enable"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-output-reverb-amount",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 2188.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 131.0, 412.0, 46.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "settings_reverb_amount"
                }
            },
            {
                "box": {
                    "format": 6,
                    "id": "ui-output-reverb-time",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "bang" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 2239.0, 70.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 131.0, 441.0, 46.0, 26.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "varname": "settings_reverb_time_s"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-output-reverb-toggle-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 2115.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 381.0, 98.0, 24.0 ],
                    "text": "Spat5 reverb",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-output-reverb-amount-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 2166.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 412.0, 98.0, 24.0 ],
                    "text": "Reverb mix",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-output-reverb-time-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 2217.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 441.0, 98.0, 24.0 ],
                    "text": "Decay (s)",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 15.0,
                    "id": "ui-output-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1655.0, 390.0, 28.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 186.0, 147.0, 28.0 ],
                    "text": "SPAT5 OUTPUT",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-output-format",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1682.0, 390.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 215.0, 58.0, 24.0 ],
                    "text": "Format",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-output-spat",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 364.0, 100.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 31.0, 244.0, 78.0, 24.0 ],
                    "text": "8CH gain",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "id": "ui-output-lr",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 286.8931999504566, 364.2427187860012, 100.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 111.0, 244.0, 68.0, 24.0 ],
                    "text": "L/R gain",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "id": "ui-tracking-perf-mode-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 2004.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_tracking_perf-mode_0"
                }
            },
            {
                "box": {
                    "id": "ui-tracking-test-arm-focus-0-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 445.0, 2208.0, 259.0, 26.0 ],
                    "style": "R_M1Base",
                    "text": "r m1_ui_tracking_test-arm-focus_0"
                }
            },
            {
                "box": {
                    "id": "ui-tracking-test-arm-keydown-0-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 445.0, 2237.0, 259.0, 26.0 ],
                    "style": "R_M1Base",
                    "text": "r m1_ui_tracking_test-arm-keydown_0"
                }
            },
            {
                "box": {
                    "id": "ui-tracking-test-arm-keyrelease-0-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 445.0, 2266.0, 259.0, 26.0 ],
                    "style": "R_M1Base",
                    "text": "r m1_ui_tracking_test-arm-keyrelease_0"
                }
            },
            {
                "box": {
                    "id": "ui-tracking-test-arm-mode-0-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 445.0, 2295.0, 259.0, 26.0 ],
                    "style": "R_M1Base",
                    "text": "r m1_ui_tracking_test-arm-mode_0"
                }
            },
            {
                "box": {
                    "id": "ui-tracking-test-p1-xy-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 2353.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_tracking_test-p1-xy_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-interaction-record-toggle-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 618.0, 290.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_interaction-record-toggle_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-test-exp-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 669.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_test-exp_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-perf-granular-mute-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 778.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_perf-granular-mute_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-60-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 822.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_obj-60_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-61-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 873.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_obj-61_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-obj-46-0-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 445.0, 1055.0, 259.0, 26.0 ],
                    "style": "R_M1Base",
                    "text": "r m1_ui_interaction_obj-46_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-random-pitch-toggle-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1234.0, 263.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_random-pitch-toggle_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-random-pitch-depth-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1285.0, 261.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_random-pitch-depth_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-slow-pitch-toggle-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1336.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_slow-pitch-toggle_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-slow-pitch-depth-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1387.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_slow-pitch-depth_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-slow-pitch-rate-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1438.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_slow-pitch-rate_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-pitch-enable-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1489.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-pitch-enable_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-pitch-range-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1540.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-pitch-range_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-pitch-invert-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1591.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-pitch-invert_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-period-enable-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1642.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-period-enable_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-period-min-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1693.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-period-min_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-period-max-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1744.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-period-max_0"
                }
            },
            {
                "box": {
                    "id": "ui-interaction-elev-period-invert-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445.0, 1795.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_interaction_elev-period-invert_0"
                }
            },
            {
                "box": {
                    "id": "ui-performance-performance-grain-duration-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 1198.0, 317.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_performance_performance-grain-duration_0"
                }
            },
            {
                "box": {
                    "id": "ui-performance-performance-grain-period-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 1256.0, 305.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_performance_performance-grain-period_0"
                }
            },
            {
                "box": {
                    "id": "ui-performance-performance-grain-pitch-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 1314.0, 296.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_performance_performance-grain-pitch_0"
                }
            },
            {
                "box": {
                    "id": "ui-performance-performance-grain-random-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 1372.0, 312.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_performance_performance-grain-random_0"
                }
            },
            {
                "box": {
                    "id": "ui-output-output-mode-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 1704.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_output_output-mode_0"
                }
            },
            {
                "box": {
                    "id": "ui-output-reverb-toggle-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 2137.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_output_reverb-toggle_0"
                }
            },
            {
                "box": {
                    "id": "ui-output-reverb-amount-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 2188.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_output_reverb-amount_0"
                }
            },
            {
                "box": {
                    "id": "ui-output-reverb-time-0-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165.0, 2239.0, 259.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_ui_output_reverb-time_0"
                }
            },
            {
                "box": {
                    "id": "test-arm-active",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 1220.0, 180.0, 66.0, 26.0 ],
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
                    "outlettype": [ "" ],
                    "patching_rect": [ 1220.0, 220.0, 126.0, 43.0 ],
                    "text": "prepend windowactive"
                }
            },
            {
                "box": {
                    "hidden": 1,
                    "id": "ui-performance-grain-source",
                    "items": [ "From Interaction", ",", "Performance custom" ],
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 1078.0, 168.0, 26.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 507.0, 360.0, 285.0, 26.0 ],
                    "style": "M1_Base",
                    "varname": "performance_ui_performance-grain-source"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "ui-performance-grain-source-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 762.0, 1053.0, 151.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 410.0, 363.0, 91.0, 24.0 ],
                    "style": "M1_Base",
                    "text": "Base values",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_ui-performance-grain-source-label"
                }
            },
            {
                "box": {
                    "id": "performance-grain-source-init",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 965.0, 1053.0, 85.0, 26.0 ],
                    "style": "M1_Base",
                    "text": "loadmess 0"
                }
            },
            {
                "box": {
                    "id": "performance-grain-source-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 950.0, 1080.0, 203.0, 26.0 ],
                    "style": "S_M1Base",
                    "text": "s m1_performance_grain_source"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [ 0.96, 0.98, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.69, 0.77, 0.82, 1.0 ],
                    "id": "panel-mic",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 15.0, 32.0, 234.0, 118.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 59.0, 176.0, 111.0 ],
                    "proportion": 0.5
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [ 0.96, 0.98, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.69, 0.77, 0.82, 1.0 ],
                    "id": "panel-tracking",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 1941.0, 695.0, 942.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 206.0, 59.0, 603.0, 151.0 ],
                    "proportion": 0.5
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [ 0.94, 0.97, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.69, 0.77, 0.82, 1.0 ],
                    "id": "panel-interaction",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 30.0, 555.0, 695.0, 1354.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 206.0, 221.0, 603.0, 370.0 ],
                    "proportion": 0.5,
                    "varname": "interaction_ui_panel-interaction"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [ 0.94, 0.98, 0.96, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.69, 0.77, 0.82, 1.0 ],
                    "hidden": 1,
                    "id": "panel-performance",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750.0, 555.0, 695.0, 1054.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 206.0, 221.0, 603.0, 370.0 ],
                    "proportion": 0.5,
                    "varname": "performance_ui_panel-performance"
                }
            },
            {
                "box": {
                    "angle": 270.0,
                    "background": 1,
                    "bgcolor": [ 0.96, 0.98, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.69, 0.77, 0.82, 1.0 ],
                    "id": "panel-output",
                    "maxclass": "panel",
                    "mode": 0,
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750.0, 1641.0, 695.0, 687.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 179.0, 176.0, 294.0 ],
                    "proportion": 0.5
                }
            },
            {
                "box": {
                    "id": "performance-record-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 766.0, 703.0, 173.0, 26.0 ],
                    "text": "s m1_performance_record"
                }
            },
            {
                "box": {
                    "id": "performance-record-status",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 985.0, 635.0, 208.0, 26.0 ],
                    "text": "r m1_performance_record_status"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 13.0,
                    "hidden": 1,
                    "id": "performance-status",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 985.0, 669.0, 248.0, 21.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 332.0, 185.0, 21.0 ],
                    "text": "Ready",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_performance-status"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "performance-record-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 766.0, 603.0, 120.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 264.0, 156.0, 24.0 ],
                    "text": "LIVE TAKE",
                    "textcolor": [ 0.06, 0.37, 0.35, 1.0 ],
                    "varname": "performance_ui_performance-record-label"
                }
            },
            {
                "box": {
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "performance-granular-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 766.0, 1048.0, 160.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 363.0, 184.0, 24.0 ],
                    "text": "GRAIN SETTINGS",
                    "textcolor": [ 0.06, 0.37, 0.35, 1.0 ],
                    "varname": "performance_ui_performance-granular-label"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.06, 0.37, 0.35, 1.0 ],
                    "bgoncolor": [ 0.06, 0.37, 0.35, 1.0 ],
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "performance-open-fx",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 970.0, 1459.0, 155.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 663.0, 228.0, 129.0, 29.0 ],
                    "rounded": 5.0,
                    "text": "GRAIN EFFECTS",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "textoncolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "varname": "performance_ui_performance-open-fx"
                }
            },
            {
                "box": {
                    "id": "performance-open-msg",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 970.0, 1493.0, 45.0, 26.0 ],
                    "text": "open"
                }
            },
            {
                "box": {
                    "id": "performance-open-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 970.0, 1527.0, 176.0, 26.0 ],
                    "text": "s m1_performance_open_fx"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 21.0,
                    "id": "ui-main-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 21.0, 405.0, 31.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 14.0, 412.0, 31.0 ],
                    "text": "VOICE  /  SPATIAL PERFORMANCE",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 15.0,
                    "id": "ui-settings-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 590.0, 170.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 17.0, 483.0, 176.0, 24.0 ],
                    "text": "SETTINGS",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ]
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "interaction-grain-heading",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 494.0, 140.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 369.0, 172.0, 20.0 ],
                    "text": "BASE GRAINS",
                    "textcolor": [ 0.09, 0.34, 0.52, 1.0 ],
                    "varname": "interaction_ui_interaction-grain-heading"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "interaction-pitch-heading",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 576.0, 185.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 440.0, 220.0, 20.0 ],
                    "text": "GRAIN VARIATION",
                    "textcolor": [ 0.09, 0.34, 0.52, 1.0 ],
                    "varname": "interaction_ui_interaction-pitch-heading"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "interaction-right-heading",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 655.0, 290.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 513.0, 322.0, 20.0 ],
                    "text": "RIGHT HAND  /  GRAIN DENSITY",
                    "textcolor": [ 0.09, 0.34, 0.52, 1.0 ],
                    "varname": "interaction_ui_interaction-right-heading"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "id": "interaction-left-heading",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 734.0, 280.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 575.0, 513.0, 220.0, 20.0 ],
                    "text": "LEFT HAND  /  PITCH",
                    "textcolor": [ 0.09, 0.34, 0.52, 1.0 ],
                    "varname": "interaction_ui_interaction-left-heading"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "bgoncolor": [ 0.64, 0.12, 0.18, 1.0 ],
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "performance-record-button",
                    "maxclass": "textbutton",
                    "mode": 1,
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 766.0, 635.0, 153.0, 31.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 222.0, 289.0, 164.0, 37.0 ],
                    "rounded": 5.0,
                    "text": "RECORD",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "texton": "STOP RECORDING",
                    "textoncolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "varname": "performance_ui_performance-record-button"
                }
            },
            {
                "box": {
                    "id": "performance-record-button-state",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 989.0, 703.0, 215.0, 26.0 ],
                    "text": "r m1_performance_record_button"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "performance-left-role",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 407.0, 350.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 416.0, 275.0, 376.0, 20.0 ],
                    "text": "Left hand   |   Spatial position / Grain position",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_performance-left-role"
                }
            },
            {
                "box": {
                    "fontname": "Arial",
                    "fontsize": 12.0,
                    "hidden": 1,
                    "id": "performance-right-role",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1515.0, 431.0, 350.0, 20.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 416.0, 301.0, 376.0, 20.0 ],
                    "text": "Right hand   |   Grain length / density",
                    "textcolor": [ 0.09, 0.15, 0.23, 1.0 ],
                    "varname": "performance_ui_performance-right-role"
                }
            },
            {
                "box": {
                    "bgcolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "bgoncolor": [ 0.16, 0.35, 0.49, 1.0 ],
                    "fontsize": 12.0,
                    "id": "interaction-open-fx",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "", "", "int" ],
                    "parameter_enable": 0,
                    "patching_rect": [ 520.0, 1939.0, 143.0, 24.0 ],
                    "presentation": 1,
                    "presentation_rect": [ 663.0, 228.0, 129.0, 29.0 ],
                    "rounded": 5.0,
                    "text": "GRAIN EFFECTS",
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "textoncolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "varname": "interaction_ui_interaction-open-fx"
                }
            },
            {
                "box": {
                    "id": "interaction-open-msg",
                    "maxclass": "message",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 520.0, 1973.0, 62.0, 26.0 ],
                    "text": "open"
                }
            },
            {
                "box": {
                    "id": "interaction-open-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 520.0, 2007.0, 166.0, 26.0 ],
                    "text": "s m1_interaction_open_fx"
                }
            },
            {
                "box": {
                    "id": "ui-mode-view-receive",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 828.0, 234.0, 190.0, 26.0 ],
                    "text": "r experience_mode_select"
                }
            },
            {
                "box": {
                    "id": "ui-mode-view",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 828.0, 267.0, 185.0, 26.0 ],
                    "saved_object_attributes": {
                        "filename": "mode_presentation.js",
                        "parameter_enable": 0
                    },
                    "text": "js mode_presentation.js"
                }
            },
            {
                "box": {
                    "id": "interaction-position-var",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [ 46, 1520, 79, 26 ],
                    "format": 6,
                    "minimum": 0.0,
                    "maximum": 500.0,
                    "parameter_enable": 0,
                    "presentation": 1,
                    "hidden": 0,
                    "presentation_rect": [ 697, 482, 80, 26 ],
                    "varname": "interaction_ui_settings_position_var_ms",
                    "outlettype": [ "", "bang" ]
                }
            },
            {
                "box": {
                    "id": "interaction-position-var-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 46, 1494, 126, 24 ],
                    "fontsize": 11.0,
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "presentation": 1,
                    "hidden": 0,
                    "presentation_rect": [ 697, 460, 96, 21 ],
                    "varname": "interaction_ui_position-var-label",
                    "text": "Pos. rand (ms)"
                }
            },
            {
                "box": {
                    "id": "interaction-position-var-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 445, 1555, 315, 26 ],
                    "text": "s m1_grain_position_var"
                }
            },
            {
                "box": {
                    "id": "performance-position-var",
                    "maxclass": "flonum",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "patching_rect": [ 940, 1281, 79, 26 ],
                    "format": 6,
                    "minimum": 0.0,
                    "maximum": 500.0,
                    "parameter_enable": 0,
                    "presentation": 1,
                    "hidden": 1,
                    "presentation_rect": [ 678, 416, 80, 26 ],
                    "varname": "performance_ui_performance-grain-position-var",
                    "outlettype": [ "", "bang" ]
                }
            },
            {
                "box": {
                    "id": "performance-position-var-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 940, 1255, 126, 24 ],
                    "fontsize": 11.0,
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "presentation": 1,
                    "hidden": 1,
                    "presentation_rect": [ 678, 393, 111, 21 ],
                    "varname": "performance_ui_position-var-label",
                    "text": "Pos. rand (ms)"
                }
            },
            {
                "box": {
                    "id": "performance-position-var-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1165, 1316, 315, 26 ],
                    "text": "s m1_ui_performance_performance-grain-position-var_0"
                }
            },
            {
                "box": {
                    "id": "performance-playback-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 904, 780, 97, 24 ],
                    "fontsize": 12.0,
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "presentation": 1,
                    "presentation_rect": [ 416, 329, 80, 24 ],
                    "hidden": 1,
                    "varname": "performance_ui_playback-label",
                    "text": "Playback"
                }
            },
            {
                "box": {
                    "id": "performance-playback-mode",
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "patching_rect": [ 904, 813, 149, 26 ],
                    "items": [ "Granular", ",", "Direct" ],
                    "parameter_enable": 0,
                    "style": "M1_Base",
                    "presentation": 1,
                    "presentation_rect": [ 500, 326, 151, 27 ],
                    "hidden": 1,
                    "varname": "performance_ui_playback-mode",
                    "outlettype": [ "int", "", "" ]
                }
            },
            {
                "box": {
                    "id": "performance-playback-mode-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1070, 813, 218, 26 ],
                    "text": "s m1_performance_playback_mode"
                }
            },
            {
                "box": {
                    "id": "performance-direct-transport",
                    "maxclass": "textbutton",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "patching_rect": [ 904, 861, 120, 26 ],
                    "texton": "STOP",
                    "mode": 1,
                    "active": 0,
                    "parameter_enable": 0,
                    "fontsize": 12.0,
                    "rounded": 5.0,
                    "bgcolor": [ 0.06, 0.37, 0.35, 1 ],
                    "bgoncolor": [ 0.13, 0.29, 0.4, 1 ],
                    "textcolor": [ 1, 1, 1, 1 ],
                    "textoncolor": [ 1, 1, 1, 1 ],
                    "presentation": 1,
                    "presentation_rect": [ 667, 326, 125, 27 ],
                    "hidden": 1,
                    "varname": "performance_ui_direct-transport",
                    "text": "PLAY",
                    "outlettype": [ "", "", "int" ]
                }
            },
            {
                "box": {
                    "id": "performance-direct-transport-send",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 1070, 861, 218, 26 ],
                    "text": "s m1_performance_direct_transport"
                }
            },
            {
                "box": {
                    "id": "performance-direct-state",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [ 904, 900, 219, 26 ],
                    "text": "r m1_performance_direct_button",
                    "outlettype": [ "" ]
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "destination": [ "mode-index", 0 ],
                    "source": [ "experience-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "interaction-open-msg", 0 ],
                    "hidden": 1,
                    "source": [ "interaction-open-fx", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "interaction-open-send", 0 ],
                    "hidden": 1,
                    "source": [ "interaction-open-msg", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "experience-mode", 0 ],
                    "source": [ "mode-default", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "mode-send", 0 ],
                    "order": 0,
                    "source": [ "mode-index", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "route", 0 ],
                    "order": 1,
                    "source": [ "mode-index", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "route", 1 ],
                    "source": [ "mode_interaction", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "route", 2 ],
                    "source": [ "mode_performance", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-performance-grain-source", 0 ],
                    "source": [ "performance-grain-source-init", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "performance-open-msg", 0 ],
                    "hidden": 1,
                    "source": [ "performance-open-fx", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "performance-open-send", 0 ],
                    "hidden": 1,
                    "source": [ "performance-open-msg", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "performance-record-send", 0 ],
                    "hidden": 1,
                    "source": [ "performance-record-button", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "performance-record-button", 0 ],
                    "hidden": 1,
                    "source": [ "performance-record-button-state", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "performance-status", 0 ],
                    "hidden": 1,
                    "source": [ "performance-record-status", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "shared_output", 0 ],
                    "source": [ "route", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-status", 0 ],
                    "source": [ "settings-controller", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-load-message", 0 ],
                    "source": [ "settings-defer", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-load-message", 0 ],
                    "source": [ "settings-load-button", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-controller", 0 ],
                    "source": [ "settings-load-message", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-defer", 0 ],
                    "source": [ "settings-loadbang", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-reset-message", 0 ],
                    "source": [ "settings-reset-button", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-controller", 0 ],
                    "source": [ "settings-reset-message", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-save-message", 0 ],
                    "source": [ "settings-save-button", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "settings-controller", 0 ],
                    "source": [ "settings-save-message", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-mic-obj-8", 0 ],
                    "source": [ "shared_microphone", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-obj-6", 0 ],
                    "source": [ "shared_output", 1 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-output-lr-gain", 0 ],
                    "source": [ "shared_output", 0 ]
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
                    "destination": [ "ui-tracking-test-p1-xy", 0 ],
                    "hidden": 1,
                    "source": [ "test-arm-window", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-period-enable-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-period-enable", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-period-invert-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-period-invert", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-period-max-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-period-max", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-period-min-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-period-min", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-pitch-enable-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-pitch-enable", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-pitch-invert-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-pitch-invert", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-elev-pitch-range-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-elev-pitch-range", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-interaction-record-toggle-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-interaction-record-toggle", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-obj-77", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-obj-46-0-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-obj-60", 0 ],
                    "source": [ "ui-interaction-obj-59", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-obj-60-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-obj-60", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-obj-61-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-obj-61", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-obj-61", 0 ],
                    "source": [ "ui-interaction-obj-62", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-perf-granular-mute-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-perf-granular-mute", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-random-pitch-depth-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-random-pitch-depth", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-random-pitch-toggle-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-random-pitch-toggle", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-slow-pitch-depth-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-slow-pitch-depth", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-slow-pitch-rate-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-slow-pitch-rate", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-slow-pitch-toggle-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-slow-pitch-toggle", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-interaction-test-exp-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-interaction-test-exp", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "mode_interaction", 0 ],
                    "order": 1,
                    "source": [ "ui-mic-obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "mode_performance", 0 ],
                    "order": 0,
                    "source": [ "ui-mic-obj-8", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-mode-view", 0 ],
                    "source": [ "ui-mode-view-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "shared_output", 1 ],
                    "source": [ "ui-output-obj-19", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-obj-19", 0 ],
                    "source": [ "ui-output-obj-6", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "shared_output", 2 ],
                    "source": [ "ui-output-output-lr-gain", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-output-mode-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-output-output-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-reverb-amount-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-output-reverb-amount", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-reverb-time-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-output-reverb-time", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-output-reverb-toggle-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-output-reverb-toggle", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "performance-grain-source-send", 0 ],
                    "source": [ "ui-performance-grain-source", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "mode_performance", 1 ],
                    "source": [ "ui-performance-performance-files", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-performance-performance-grain-duration-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-performance-performance-grain-duration", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-performance-performance-grain-period-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-performance-performance-grain-period", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-performance-performance-grain-pitch-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-performance-performance-grain-pitch", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-performance-performance-grain-random-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-performance-performance-grain-random", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-perf-mode-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-tracking-perf-mode", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-test-p1-xy", 0 ],
                    "hidden": 1,
                    "source": [ "ui-tracking-test-arm-focus-0-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-test-p1-xy", 0 ],
                    "hidden": 1,
                    "source": [ "ui-tracking-test-arm-keydown-0-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-test-p1-xy", 0 ],
                    "hidden": 1,
                    "source": [ "ui-tracking-test-arm-keyrelease-0-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-test-p1-xy", 0 ],
                    "hidden": 1,
                    "source": [ "ui-tracking-test-arm-mode-0-receive", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-test-p1-xy", 0 ],
                    "source": [ "ui-tracking-test-p1-on", 0 ]
                }
            },
            {
                "patchline": {
                    "destination": [ "ui-tracking-test-p1-xy-0-send", 0 ],
                    "hidden": 1,
                    "source": [ "ui-tracking-test-p1-xy", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "interaction-position-var", 0 ],
                    "destination": [ "interaction-position-var-send", 0 ],
                    "hidden": 1
                }
            },
            {
                "patchline": {
                    "source": [ "performance-position-var", 0 ],
                    "destination": [ "performance-position-var-send", 0 ],
                    "hidden": 1
                }
            },
            {
                "patchline": {
                    "source": [ "performance-playback-mode", 0 ],
                    "destination": [ "performance-playback-mode-send", 0 ],
                    "hidden": 1
                }
            },
            {
                "patchline": {
                    "source": [ "performance-direct-transport", 0 ],
                    "destination": [ "performance-direct-transport-send", 0 ],
                    "hidden": 1
                }
            },
            {
                "patchline": {
                    "source": [ "performance-direct-state", 0 ],
                    "destination": [ "performance-direct-transport", 0 ],
                    "hidden": 1
                }
            }
        ],
        "parameters": {
            "mode_interaction::fx::performance_fx_chorus_depth_ms": [ "performance_fx_chorus_depth_ms[1]", "Depth (ms)", 0 ],
            "mode_interaction::fx::performance_fx_chorus_mix_amount": [ "performance_fx_chorus_mix_amount[1]", "Mix", 0 ],
            "mode_interaction::fx::performance_fx_chorus_rate_hz": [ "performance_fx_chorus_rate_hz[1]", "Rate (Hz)", 0 ],
            "mode_interaction::fx::performance_fx_delay_feedback": [ "performance_fx_delay_feedback[1]", "Feedback", 0 ],
            "mode_interaction::fx::performance_fx_delay_mix_amount": [ "performance_fx_delay_mix_amount[1]", "Mix", 0 ],
            "mode_interaction::fx::performance_fx_delay_time_ms": [ "performance_fx_delay_time_ms[1]", "Time (ms)", 0 ],
            "mode_interaction::fx::performance_fx_filter_cutoff_hz": [ "performance_fx_filter_cutoff_hz[1]", "Cutoff (Hz)", 0 ],
            "mode_interaction::fx::performance_fx_filter_resonance": [ "performance_fx_filter_resonance[1]", "Resonance (Q)", 0 ],
            "mode_interaction::fx::performance_fx_resonator_decay_s": [ "performance_fx_resonator_decay_s[1]", "Decay T60 (s)", 0 ],
            "mode_interaction::fx::performance_fx_resonator_frequency_hz": [ "performance_fx_resonator_frequency_hz[1]", "Frequency (Hz)", 0 ],
            "mode_interaction::fx::performance_fx_resonator_strength": [ "performance_fx_resonator_strength[1]", "Strength", 0 ],
            "mode_interaction::fx::performance_fx_reverb_damping": [ "performance_fx_reverb_damping[1]", "Damping", 0 ],
            "mode_interaction::fx::performance_fx_reverb_decay_s": [ "performance_fx_reverb_decay_s[1]", "Decay T60 (s)", 0 ],
            "mode_interaction::fx::performance_fx_reverb_mix_amount": [ "performance_fx_reverb_mix_amount[1]", "Mix", 0 ],
            "mode_interaction::fx::performance_fx_ring_frequency_hz": [ "performance_fx_ring_frequency_hz[1]", "Frequency (Hz)", 0 ],
            "mode_interaction::fx::performance_fx_ring_mix_amount": [ "performance_fx_ring_mix_amount[1]", "Mix", 0 ],
            "mode_interaction::voice-playback::obj-146": [ "mc.live.gain~", "mc.live.gain~", 0 ],
            "mode_interaction::voice-playback::p1-left-voice::obj-3": [ "mc.live.gain~[6]", "mc.live.gain~", 0 ],
            "mode_performance::fx::performance_fx_chorus_depth_ms": [ "performance_fx_chorus_depth_ms", "Depth (ms)", 0 ],
            "mode_performance::fx::performance_fx_chorus_mix_amount": [ "performance_fx_chorus_mix_amount", "Mix", 0 ],
            "mode_performance::fx::performance_fx_chorus_rate_hz": [ "performance_fx_chorus_rate_hz", "Rate (Hz)", 0 ],
            "mode_performance::fx::performance_fx_delay_feedback": [ "performance_fx_delay_feedback", "Feedback", 0 ],
            "mode_performance::fx::performance_fx_delay_mix_amount": [ "performance_fx_delay_mix_amount", "Mix", 0 ],
            "mode_performance::fx::performance_fx_delay_time_ms": [ "performance_fx_delay_time_ms", "Time (ms)", 0 ],
            "mode_performance::fx::performance_fx_filter_cutoff_hz": [ "performance_fx_filter_cutoff_hz", "Cutoff (Hz)", 0 ],
            "mode_performance::fx::performance_fx_filter_resonance": [ "performance_fx_filter_resonance", "Resonance (Q)", 0 ],
            "mode_performance::fx::performance_fx_resonator_decay_s": [ "performance_fx_resonator_decay_s", "Decay T60 (s)", 0 ],
            "mode_performance::fx::performance_fx_resonator_frequency_hz": [ "performance_fx_resonator_frequency_hz", "Frequency (Hz)", 0 ],
            "mode_performance::fx::performance_fx_resonator_strength": [ "performance_fx_resonator_strength", "Strength", 0 ],
            "mode_performance::fx::performance_fx_reverb_damping": [ "performance_fx_reverb_damping", "Damping", 0 ],
            "mode_performance::fx::performance_fx_reverb_decay_s": [ "performance_fx_reverb_decay_s", "Decay T60 (s)", 0 ],
            "mode_performance::fx::performance_fx_reverb_mix_amount": [ "performance_fx_reverb_mix_amount", "Mix", 0 ],
            "mode_performance::fx::performance_fx_ring_frequency_hz": [ "performance_fx_ring_frequency_hz", "Frequency (Hz)", 0 ],
            "mode_performance::fx::performance_fx_ring_mix_amount": [ "performance_fx_ring_mix_amount", "Mix", 0 ],
            "shared_output::voice-spatial-mix::obj-157": [ "mc.live.gain~[4]", "mc.live.gain~[4]", 0 ],
            "ui-mic-obj-8": [ "live.gain~", "live.gain~", 0 ],
            "ui-output-obj-19": [ "mc.live.gain~[1]", "mc.live.gain~[1]", 0 ],
            "ui-output-output-lr-gain": [ "Output 1-2", "L/R", 0 ],
            "parameterbanks": {
                "0": {
                    "index": 0,
                    "name": "",
                    "parameters": [ "-", "-", "-", "-", "-", "-", "-", "-" ],
                    "buttons": [ "-", "-", "-", "-", "-", "-", "-", "-" ]
                }
            },
            "parameter_overrides": {
                "mode_interaction::fx::performance_fx_chorus_depth_ms": {
                    "parameter_longname": "performance_fx_chorus_depth_ms[1]"
                },
                "mode_interaction::fx::performance_fx_chorus_mix_amount": {
                    "parameter_longname": "performance_fx_chorus_mix_amount[1]"
                },
                "mode_interaction::fx::performance_fx_chorus_rate_hz": {
                    "parameter_longname": "performance_fx_chorus_rate_hz[1]"
                },
                "mode_interaction::fx::performance_fx_delay_feedback": {
                    "parameter_longname": "performance_fx_delay_feedback[1]"
                },
                "mode_interaction::fx::performance_fx_delay_mix_amount": {
                    "parameter_longname": "performance_fx_delay_mix_amount[1]"
                },
                "mode_interaction::fx::performance_fx_delay_time_ms": {
                    "parameter_longname": "performance_fx_delay_time_ms[1]"
                },
                "mode_interaction::fx::performance_fx_filter_cutoff_hz": {
                    "parameter_longname": "performance_fx_filter_cutoff_hz[1]"
                },
                "mode_interaction::fx::performance_fx_filter_resonance": {
                    "parameter_longname": "performance_fx_filter_resonance[1]"
                },
                "mode_interaction::fx::performance_fx_resonator_decay_s": {
                    "parameter_longname": "performance_fx_resonator_decay_s[1]"
                },
                "mode_interaction::fx::performance_fx_resonator_frequency_hz": {
                    "parameter_longname": "performance_fx_resonator_frequency_hz[1]"
                },
                "mode_interaction::fx::performance_fx_resonator_strength": {
                    "parameter_longname": "performance_fx_resonator_strength[1]"
                },
                "mode_interaction::fx::performance_fx_reverb_damping": {
                    "parameter_longname": "performance_fx_reverb_damping[1]"
                },
                "mode_interaction::fx::performance_fx_reverb_decay_s": {
                    "parameter_longname": "performance_fx_reverb_decay_s[1]"
                },
                "mode_interaction::fx::performance_fx_reverb_mix_amount": {
                    "parameter_longname": "performance_fx_reverb_mix_amount[1]"
                },
                "mode_interaction::fx::performance_fx_ring_frequency_hz": {
                    "parameter_longname": "performance_fx_ring_frequency_hz[1]"
                },
                "mode_interaction::fx::performance_fx_ring_mix_amount": {
                    "parameter_longname": "performance_fx_ring_mix_amount[1]"
                },
                "mode_interaction::voice-playback::p1-left-voice::obj-3": {
                    "parameter_longname": "mc.live.gain~[6]"
                }
            },
            "inherited_shortname": 1
        },
        "autosave": 0,
        "styles": [
            {
                "name": "M1_Base",
                "default": {
                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                    "bgcolor": [ 1.0, 0.988235294117647, 0.964705882352941, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                        "color1": [ 1.0, 0.956862745098039, 0.850980392156863, 1.0 ],
                        "color2": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                        "proportion": 0.5,
                        "type": "gradient"
                    },
                    "bubble_outlinecolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "editing_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                    "fontface": [ 0 ],
                    "fontname": [ "Noto Sans JP Medium" ],
                    "locked_bgcolor": [ 0.945098039215686, 0.929411764705882, 0.890196078431372, 1.0 ],
                    "patchlinecolor": [ 0.498039215686275, 0.498039215686275, 0.470588235294118, 1.0 ],
                    "selectioncolor": [ 0.922234290352602, 0.71007200526417, 0.329758341965716, 1.0 ],
                    "stripecolor": [ 0.556862745098039, 0.556862745098039, 0.556862745098039, 1.0 ],
                    "syntax_objargcolor": [ 0.050980392156863, 0.050980392156863, 0.074509803921569, 1.0 ],
                    "syntax_objectcolor": [ 0.831372549019608, 0.580392156862745, 0.168627450980392, 1.0 ],
                    "textcolor": [ 0.337254901960784, 0.337254901960784, 0.337254901960784, 1.0 ],
                    "textcolor_inverse": [ 0.207843137254902, 0.231372549019608, 0.207843137254902, 1.0 ],
                    "textjustification": [ 0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "R_M1Base",
                "default": {
                    "bgcolor": [ 0.654901960784314, 0.866666666666667, 0.788235294117647, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "S_M1Base",
                "default": {
                    "accentcolor": [ 0.709803921568627, 0.694117647058824, 0.643137254901961, 1.0 ],
                    "bgcolor": [ 0.952941176470588, 0.717647058823529, 0.552941176470588, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "SoundProcess_M1Base",
                "default": {
                    "bgcolor": [ 0.701960784313725, 0.847058823529412, 0.682352941176471, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "Spat_M1Base",
                "default": {
                    "bgcolor": [ 0.619607843137255, 0.83921568627451, 0.874509803921569, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "SubP_M1Base",
                "default": {
                    "bgcolor": [ 0.674509803921569, 0.643137254901961, 0.772549019607843, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbodefault",
                "default": {
                    "accentcolor": [ 0.343034118413925, 0.506230533123016, 0.86220508813858, 1.0 ],
                    "bgcolor": [ 0.031372549019608, 0.125490196078431, 0.211764705882353, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [ 0.031372549019608, 0.125490196078431, 0.211764705882353, 1.0 ],
                        "color1": [ 0.031372549019608, 0.125490196078431, 0.211764705882353, 1.0 ],
                        "color2": [ 0.263682, 0.004541, 0.038797, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "color": [ 0.929412, 0.929412, 0.352941, 1.0 ],
                    "elementcolor": [ 0.357540726661682, 0.515565991401672, 0.861786782741547, 1.0 ],
                    "fontname": [ "Lato" ],
                    "fontsize": [ 12.0 ],
                    "stripecolor": [ 0.258338063955307, 0.352425158023834, 0.511919498443604, 1.0 ],
                    "textcolor_inverse": [ 0.968627, 0.968627, 0.968627, 1 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbohighcontrast",
                "default": {
                    "accentcolor": [ 0.666666666666667, 0.666666666666667, 0.666666666666667, 1.0 ],
                    "bgcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [ 0.0, 0.0, 0.0, 1.0 ],
                        "color1": [ 0.090196078431373, 0.090196078431373, 0.090196078431373, 1.0 ],
                        "color2": [ 0.156862745098039, 0.168627450980392, 0.164705882352941, 1.0 ],
                        "proportion": 0.5,
                        "type": "color"
                    },
                    "clearcolor": [ 1.0, 1.0, 1.0, 0.0 ],
                    "color": [ 1.0, 0.874509803921569, 0.141176470588235, 1.0 ],
                    "editing_bgcolor": [ 0.258823529411765, 0.258823529411765, 0.258823529411765, 1.0 ],
                    "elementcolor": [ 0.223386004567146, 0.254748553037643, 0.998085916042328, 1.0 ],
                    "fontsize": [ 13.0 ],
                    "locked_bgcolor": [ 0.258823529411765, 0.258823529411765, 0.258823529411765, 1.0 ],
                    "selectioncolor": [ 0.301960784313725, 0.694117647058824, 0.949019607843137, 1.0 ],
                    "stripecolor": [ 0.258823529411765, 0.258823529411765, 0.258823529411765, 1.0 ],
                    "textcolor": [ 1.0, 1.0, 1.0, 1.0 ],
                    "textcolor_inverse": [ 1.0, 1.0, 1.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbolight",
                "default": {
                    "accentcolor": [ 0.443137254901961, 0.505882352941176, 0.556862745098039, 1.0 ],
                    "bgcolor": [ 0.796078431372549, 0.862745098039216, 0.925490196078431, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [ 0.835294117647059, 0.901960784313726, 0.964705882352941, 1.0 ],
                        "color1": [ 0.031372549019608, 0.125490196078431, 0.211764705882353, 1.0 ],
                        "color2": [ 0.263682, 0.004541, 0.038797, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "clearcolor": [ 0.898039, 0.898039, 0.898039, 1.0 ],
                    "color": [ 0.815686274509804, 0.509803921568627, 0.262745098039216, 1.0 ],
                    "editing_bgcolor": [ 0.898039, 0.898039, 0.898039, 1.0 ],
                    "elementcolor": [ 0.337254901960784, 0.384313725490196, 0.462745098039216, 1.0 ],
                    "fontname": [ "Lato" ],
                    "locked_bgcolor": [ 0.898039, 0.898039, 0.898039, 1.0 ],
                    "stripecolor": [ 0.309803921568627, 0.698039215686274, 0.764705882352941, 1.0 ],
                    "textcolor_inverse": [ 0.0, 0.0, 0.0, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            },
            {
                "name": "rnbomonokai",
                "default": {
                    "accentcolor": [ 0.501960784313725, 0.501960784313725, 0.501960784313725, 1.0 ],
                    "bgcolor": [ 0.0, 0.0, 0.0, 1.0 ],
                    "bgfillcolor": {
                        "angle": 270.0,
                        "autogradient": 0.0,
                        "color": [ 0.0, 0.0, 0.0, 1.0 ],
                        "color1": [ 0.031372549019608, 0.125490196078431, 0.211764705882353, 1.0 ],
                        "color2": [ 0.263682, 0.004541, 0.038797, 1.0 ],
                        "proportion": 0.39,
                        "type": "color"
                    },
                    "clearcolor": [ 0.976470588235294, 0.96078431372549, 0.917647058823529, 1.0 ],
                    "color": [ 0.611764705882353, 0.125490196078431, 0.776470588235294, 1.0 ],
                    "editing_bgcolor": [ 0.976470588235294, 0.96078431372549, 0.917647058823529, 1.0 ],
                    "elementcolor": [ 0.749019607843137, 0.83921568627451, 1.0, 1.0 ],
                    "fontname": [ "Lato" ],
                    "locked_bgcolor": [ 0.976470588235294, 0.96078431372549, 0.917647058823529, 1.0 ],
                    "stripecolor": [ 0.796078431372549, 0.207843137254902, 1.0, 1.0 ],
                    "textcolor": [ 0.129412, 0.129412, 0.129412, 1.0 ]
                },
                "parentstyle": "",
                "multi": 0
            }
        ]
    }
}
