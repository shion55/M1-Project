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
        "rect": [ 62, 68, 1010, 805 ],
        "boxes": [
            {
                "box": {
                    "id": "reverb-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 496, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.91, 0.96, 0.96, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 342, 362, 317, 115 ]
                }
            },
            {
                "box": {
                    "id": "delay-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 441, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.96, 0.98, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 15, 362, 317, 115 ]
                }
            },
            {
                "box": {
                    "id": "ring-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 386, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.91, 0.96, 0.96, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 342, 237, 317, 115 ]
                }
            },
            {
                "box": {
                    "id": "chorus-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 331, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.96, 0.98, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 15, 237, 317, 115 ]
                }
            },
            {
                "box": {
                    "id": "resonator-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 276, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.91, 0.96, 0.96, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 342, 112, 317, 115 ]
                }
            },
            {
                "box": {
                    "id": "filter-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 221, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.96, 0.98, 0.99, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 15, 112, 317, 115 ]
                }
            },
            {
                "box": {
                    "id": "bypass-row",
                    "maxclass": "panel",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 750, 166, 110, 32 ],
                    "background": 1,
                    "bgcolor": [ 0.91, 0.96, 0.96, 1 ],
                    "border": 1,
                    "bordercolor": [ 0.77, 0.83, 0.85, 1 ],
                    "rounded": 7,
                    "mode": 0,
                    "presentation": 1,
                    "presentation_rect": [ 15, 60, 644, 43 ]
                }
            },
            {
                "box": {
                    "id": "audio",
                    "maxclass": "inlet",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 33, 28, 24 ],
                    "index": 1
                }
            },
            {
                "box": {
                    "id": "title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 205, 30, 245, 24 ],
                    "text": "GRAIN EFFECTS",
                    "fontsize": 23,
                    "presentation": 1,
                    "presentation_rect": [ 24, 17, 255, 32 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ]
                }
            },
            {
                "box": {
                    "id": "bypass",
                    "maxclass": "newobj",
                    "numinlets": 2,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 895, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 2,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "ramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam bypass(0);\nHistory crossfade(0);\ndry = ramp25(crossfade, bypass != 0);\ncrossfade = dry;\nout1 = mix(in2, in1, dry);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "in2",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 139, 20, 80, 24 ],
                                    "text": "in 2"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "in2", 0 ],
                                    "destination": [ "processor", 1 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "bypass-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 895, 105, 24 ],
                    "text": "Rack output",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_bypass-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 830, 118, 24 ],
                    "text": "BYPASS ALL",
                    "fontsize": 11,
                    "presentation": 1,
                    "presentation_rect": [ 52, 69, 115, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_bypass",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 850, 24, 24 ],
                    "varname": "performance_fx_bypass",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 27, 71, 20, 20 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_bypass-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 879, 120, 24 ],
                    "text": "prepend bypass"
                }
            },
            {
                "box": {
                    "id": "fx-order",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 205, 65, 455, 24 ],
                    "text": "Drag a knob to adjust  |  Shift-drag for fine control",
                    "fontsize": 11,
                    "presentation": 1,
                    "presentation_rect": [ 186, 68, 450, 24 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ]
                }
            },
            {
                "box": {
                    "id": "filter",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 207, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "smooth(previous, target) {\n    return previous + (target - previous) * (1 - exp(-40 / samplerate));\n}\n\nramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam enabled(0);\nParam type(0);\nParam cutoff_hz(2500);\nParam resonance(0.707);\nHistory mixValue(0);\nHistory cutoff(2500);\nHistory q(0.707);\nHistory highWeight(0);\nHistory bandWeight(0);\nHistory state1(0);\nHistory state2(0);\n\n// Topology-preserving state-variable filter. Crossfade the three outputs.\ncutoffNext = smooth(cutoff, clamp(cutoff_hz, 20, min(18000, samplerate * 0.45)));\nqNext = smooth(q, clamp(resonance, 0.5, 8));\ng = tan(PI * cutoffNext / samplerate);\nk = 1 / qNext;\na1 = 1 / (1 + g * (g + k));\nv3 = in1 - state2;\nband = a1 * (state1 + g * v3);\nlow = state2 + g * band;\nhigh = in1 - k * band - low;\nstate1 = fixdenorm(2 * band - state1);\nstate2 = fixdenorm(2 * low - state2);\ncutoff = cutoffNext;\nq = qNext;\nhighNext = smooth(highWeight, type == 1);\nbandNext = smooth(bandWeight, type == 2);\nhighWeight = highNext;\nbandWeight = bandNext;\nwet = low * max(0, 1 - highNext - bandNext) + high * highNext + band * bandNext;\namount = ramp25(mixValue, enabled != 0);\nmixValue = amount;\nout1 = mix(in1, safeWet(wet), amount);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "filter-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 207, 105, 24 ],
                    "text": "Filter",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 127, 118, 24 ],
                    "text": "Filter",
                    "fontsize": 15.0,
                    "presentation": 1,
                    "presentation_rect": [ 27, 117, 228, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 147, 24, 24 ],
                    "varname": "performance_fx_filter_enabled",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 292, 120, 24, 24 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_enabled-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 176, 120, 24 ],
                    "text": "prepend enabled"
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_type-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 347, 127, 118, 24 ],
                    "text": "Type",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 24, 144, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_type",
                    "maxclass": "umenu",
                    "numinlets": 1,
                    "numoutlets": 3,
                    "outlettype": [ "int", "", "" ],
                    "patching_rect": [ 347, 147, 100, 24 ],
                    "items": [ "LPF", ",", "HPF", ",", "BPF" ],
                    "varname": "performance_fx_filter_type",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 30, 171, 84, 26 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_type-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 347, 176, 120, 24 ],
                    "text": "prepend type"
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_cutoff_hz-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 472, 127, 118, 24 ],
                    "text": "Cutoff (Hz)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 127, 144, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_cutoff_hz",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 472, 147, 90, 28 ],
                    "varname": "performance_fx_filter_cutoff_hz",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 135, 163, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 2500 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_filter_cutoff_hz",
                            "parameter_shortname": "Cutoff (Hz)",
                            "parameter_mmax": 18000,
                            "parameter_mmin": 20,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 3.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_cutoff_hz-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 472, 176, 120, 24 ],
                    "text": "prepend cutoff_hz"
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_resonance-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 597, 127, 118, 24 ],
                    "text": "Resonance (Q)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 230, 144, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_resonance",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 597, 147, 90, 28 ],
                    "varname": "performance_fx_filter_resonance",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 238, 163, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.707 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_filter_resonance",
                            "parameter_shortname": "Resonance (Q)",
                            "parameter_mmax": 8,
                            "parameter_mmin": 0.5,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_filter_resonance-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 597, 176, 120, 24 ],
                    "text": "prepend resonance"
                }
            },
            {
                "box": {
                    "id": "resonator",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 325, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "smooth(previous, target) {\n    return previous + (target - previous) * (1 - exp(-40 / samplerate));\n}\n\nramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam enabled(0);\nParam frequency_hz(440);\nParam decay_s(0.4);\nParam strength(0.35);\nHistory mixValue(0);\nHistory freq(440);\nHistory decay(0.4);\nHistory realState(0);\nHistory imaginaryState(0);\n\n// A normalized complex pole pair. The radius sets the time to -60 dB.\nfreqNext = smooth(freq, clamp(frequency_hz, 20, min(10000, samplerate * 0.45)));\ndecayNext = smooth(decay, clamp(decay_s, 0.02, 4));\nangle = TWOPI * freqNext / samplerate;\nradius = exp(-6.90775527898 / (decayNext * samplerate));\nrealNext = radius * (cos(angle) * realState - sin(angle) * imaginaryState);\nimaginaryNext = radius * (sin(angle) * realState + cos(angle) * imaginaryState);\nresonated = realNext + (1 - radius) * clamp(in1, -1, 1);\nrealState = fixdenorm(resonated);\nimaginaryState = fixdenorm(imaginaryNext);\nfreq = freqNext;\ndecay = decayNext;\namount = ramp25(mixValue, (enabled != 0) * clamp(strength, 0, 1));\nmixValue = amount;\nout1 = mix(in1, safeWet(resonated), amount);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "resonator-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 325, 105, 24 ],
                    "text": "Resonator",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 245, 118, 24 ],
                    "text": "Resonator",
                    "fontsize": 15.0,
                    "presentation": 1,
                    "presentation_rect": [ 354, 117, 228, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 265, 24, 24 ],
                    "varname": "performance_fx_resonator_enabled",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 619, 120, 24, 24 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_enabled-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 294, 120, 24 ],
                    "text": "prepend enabled"
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_frequency_hz-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 347, 245, 118, 24 ],
                    "text": "Frequency (Hz)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 351, 144, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_frequency_hz",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 347, 265, 90, 28 ],
                    "varname": "performance_fx_resonator_frequency_hz",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 359, 163, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 440 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_resonator_frequency_hz",
                            "parameter_shortname": "Frequency (Hz)",
                            "parameter_mmax": 10000,
                            "parameter_mmin": 20,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 3.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_frequency_hz-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 347, 294, 120, 24 ],
                    "text": "prepend frequency_hz"
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_decay_s-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 472, 245, 118, 24 ],
                    "text": "Decay T60 (s)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 454, 144, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_decay_s",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 472, 265, 90, 28 ],
                    "varname": "performance_fx_resonator_decay_s",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 462, 163, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.4 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_resonator_decay_s",
                            "parameter_shortname": "Decay T60 (s)",
                            "parameter_mmax": 4,
                            "parameter_mmin": 0.02,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 2.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_decay_s-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 472, 294, 120, 24 ],
                    "text": "prepend decay_s"
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_strength-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 597, 245, 118, 24 ],
                    "text": "Strength",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 557, 144, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_strength",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 597, 265, 90, 28 ],
                    "varname": "performance_fx_resonator_strength",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 565, 163, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.35 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_resonator_strength",
                            "parameter_shortname": "Strength",
                            "parameter_mmax": 1,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_resonator_strength-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 597, 294, 120, 24 ],
                    "text": "prepend strength"
                }
            },
            {
                "box": {
                    "id": "chorus",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 443, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "smooth(previous, target) {\n    return previous + (target - previous) * (1 - exp(-40 / samplerate));\n}\n\nramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam enabled(0);\nParam mix_amount(0.3);\nParam rate_hz(0.35);\nParam depth_ms(4);\nHistory mixValue(0);\nHistory rate(0.35);\nHistory depth(4);\nDelay chorusLine(16384, 2);\nrate = smooth(rate, clamp(rate_hz, 0.05, 5));\ndepth = smooth(depth, clamp(depth_ms, 0, 10));\nphase = TWOPI * phasor(rate);\ntap1, tap2 = chorusLine.read((14 + depth * sin(phase)) * samplerate * 0.001,\n                             (17 + depth * sin(phase + PI)) * samplerate * 0.001);\nchorusLine.write(in1);\namount = ramp25(mixValue, (enabled != 0) * clamp(mix_amount, 0, 1));\nmixValue = amount;\nout1 = mix(in1, safeWet(0.5 * (tap1 + tap2)), amount);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "chorus-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 443, 105, 24 ],
                    "text": "Chorus",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 363, 118, 24 ],
                    "text": "Chorus",
                    "fontsize": 15.0,
                    "presentation": 1,
                    "presentation_rect": [ 27, 242, 228, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 383, 24, 24 ],
                    "varname": "performance_fx_chorus_enabled",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 292, 245, 24, 24 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_enabled-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 412, 120, 24 ],
                    "text": "prepend enabled"
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_mix_amount-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 347, 363, 118, 24 ],
                    "text": "Mix",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 24, 269, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_mix_amount",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 347, 383, 90, 28 ],
                    "varname": "performance_fx_chorus_mix_amount",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 32, 288, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.3 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_chorus_mix_amount",
                            "parameter_shortname": "Mix",
                            "parameter_mmax": 1,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_mix_amount-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 347, 412, 120, 24 ],
                    "text": "prepend mix_amount"
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_rate_hz-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 472, 363, 118, 24 ],
                    "text": "Rate (Hz)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 127, 269, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_rate_hz",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 472, 383, 90, 28 ],
                    "varname": "performance_fx_chorus_rate_hz",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 135, 288, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.35 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_chorus_rate_hz",
                            "parameter_shortname": "Rate (Hz)",
                            "parameter_mmax": 5,
                            "parameter_mmin": 0.05,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 2.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_rate_hz-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 472, 412, 120, 24 ],
                    "text": "prepend rate_hz"
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_depth_ms-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 597, 363, 118, 24 ],
                    "text": "Depth (ms)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 230, 269, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_depth_ms",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 597, 383, 90, 28 ],
                    "varname": "performance_fx_chorus_depth_ms",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 238, 288, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 4 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_chorus_depth_ms",
                            "parameter_shortname": "Depth (ms)",
                            "parameter_mmax": 10,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_chorus_depth_ms-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 597, 412, 120, 24 ],
                    "text": "prepend depth_ms"
                }
            },
            {
                "box": {
                    "id": "ring",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 561, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "smooth(previous, target) {\n    return previous + (target - previous) * (1 - exp(-40 / samplerate));\n}\n\nramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam enabled(0);\nParam mix_amount(0.25);\nParam frequency_hz(80);\nHistory mixValue(0);\nHistory freq(80);\nfreq = smooth(freq, clamp(frequency_hz, 0.1, min(5000, samplerate * 0.4)));\ncarrier = sin(TWOPI * phasor(freq));\namount = ramp25(mixValue, (enabled != 0) * clamp(mix_amount, 0, 1));\nmixValue = amount;\nout1 = mix(in1, safeWet(in1 * carrier), amount);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "ring-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 561, 105, 24 ],
                    "text": "Ring Modulation",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 481, 118, 24 ],
                    "text": "Ring Modulation",
                    "fontsize": 15.0,
                    "presentation": 1,
                    "presentation_rect": [ 354, 242, 228, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 501, 24, 24 ],
                    "varname": "performance_fx_ring_enabled",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 619, 245, 24, 24 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_enabled-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 530, 120, 24 ],
                    "text": "prepend enabled"
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_mix_amount-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 347, 481, 118, 24 ],
                    "text": "Mix",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 351, 269, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_mix_amount",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 347, 501, 90, 28 ],
                    "varname": "performance_fx_ring_mix_amount",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 359, 288, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.25 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_ring_mix_amount",
                            "parameter_shortname": "Mix",
                            "parameter_mmax": 1,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_mix_amount-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 347, 530, 120, 24 ],
                    "text": "prepend mix_amount"
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_frequency_hz-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 472, 481, 118, 24 ],
                    "text": "Frequency (Hz)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 454, 269, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_frequency_hz",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 472, 501, 90, 28 ],
                    "varname": "performance_fx_ring_frequency_hz",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 462, 288, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 80 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_ring_frequency_hz",
                            "parameter_shortname": "Frequency (Hz)",
                            "parameter_mmax": 5000,
                            "parameter_mmin": 0.1,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 4.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_ring_frequency_hz-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 472, 530, 120, 24 ],
                    "text": "prepend frequency_hz"
                }
            },
            {
                "box": {
                    "id": "delay",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 679, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "smooth(previous, target) {\n    return previous + (target - previous) * (1 - exp(-40 / samplerate));\n}\n\nramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam enabled(0);\nParam mix_amount(0.25);\nParam time_ms(280);\nParam feedback(0.32);\nHistory mixValue(0);\nHistory delayTime(280);\nHistory gain(0.32);\nDelay echo(1048576);\ndelayNext = smooth(delayTime, clamp(time_ms, 5, 2000));\ngainNext = smooth(gain, clamp(feedback, 0, 0.8));\ndelayed = echo.read(min(1048575, delayNext * samplerate * 0.001));\necho.write(clamp(clamp(in1, -1, 1) + delayed * gainNext, -1, 1));\ndelayTime = delayNext;\ngain = gainNext;\namount = ramp25(mixValue, (enabled != 0) * clamp(mix_amount, 0, 1));\nmixValue = amount;\nout1 = mix(in1, safeWet(delayed), amount);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "delay-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 679, 105, 24 ],
                    "text": "Delay",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 599, 118, 24 ],
                    "text": "Delay",
                    "fontsize": 15.0,
                    "presentation": 1,
                    "presentation_rect": [ 27, 367, 228, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 619, 24, 24 ],
                    "varname": "performance_fx_delay_enabled",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 292, 370, 24, 24 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_enabled-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 648, 120, 24 ],
                    "text": "prepend enabled"
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_mix_amount-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 347, 599, 118, 24 ],
                    "text": "Mix",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 24, 394, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_mix_amount",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 347, 619, 90, 28 ],
                    "varname": "performance_fx_delay_mix_amount",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 32, 413, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.25 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_delay_mix_amount",
                            "parameter_shortname": "Mix",
                            "parameter_mmax": 1,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_mix_amount-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 347, 648, 120, 24 ],
                    "text": "prepend mix_amount"
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_time_ms-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 472, 599, 118, 24 ],
                    "text": "Time (ms)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 127, 394, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_time_ms",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 472, 619, 90, 28 ],
                    "varname": "performance_fx_delay_time_ms",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 135, 413, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 280 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_delay_time_ms",
                            "parameter_shortname": "Time (ms)",
                            "parameter_mmax": 2000,
                            "parameter_mmin": 5,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 3.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_time_ms-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 472, 648, 120, 24 ],
                    "text": "prepend time_ms"
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_feedback-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 597, 599, 118, 24 ],
                    "text": "Feedback",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 230, 394, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_feedback",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 597, 619, 90, 28 ],
                    "varname": "performance_fx_delay_feedback",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 238, 413, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.32 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_delay_feedback",
                            "parameter_shortname": "Feedback",
                            "parameter_mmax": 0.8,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_delay_feedback-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 597, 648, 120, 24 ],
                    "text": "prepend feedback"
                }
            },
            {
                "box": {
                    "id": "reverb",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "signal" ],
                    "patching_rect": [ 30, 797, 70, 24 ],
                    "text": "gen~",
                    "patcher": {
                        "fileversion": 1,
                        "appversion": {
                            "major": 9,
                            "minor": 1,
                            "revision": 4,
                            "architecture": "x64",
                            "modernui": 1
                        },
                        "classnamespace": "dsp.gen",
                        "rect": [ 100, 100, 800, 660 ],
                        "boxes": [
                            {
                                "box": {
                                    "id": "processor",
                                    "maxclass": "codebox",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 60, 744, 550 ],
                                    "code": "smooth(previous, target) {\n    return previous + (target - previous) * (1 - exp(-40 / samplerate));\n}\n\nramp25(previous, target) {\n    step = 40 / samplerate;\n    return previous + clamp(target - previous, -step, step);\n}\n\nsafeWet(sample) {\n    // Soft knee above 0.8, asymptotically limited to +/- 1.\n    excess = max(0, abs(sample) - 0.8);\n    return sign(sample) * (min(abs(sample), 0.8) + 0.2 * tanh(excess * 5));\n}\n\nParam enabled(0);\nParam mix_amount(0.25);\nParam decay_s(1.4);\nParam damping(0.45);\nHistory mixValue(0);\nHistory decay(1.4);\nHistory damp(0.45);\nHistory lp1(0);\nHistory lp2(0);\nHistory lp3(0);\nHistory lp4(0);\nDelay room1(32768);\nDelay room2(32768);\nDelay room3(32768);\nDelay room4(32768);\n\n// Four feedback delays with a unitary Hadamard matrix and loop damping.\ndecayNext = smooth(decay, clamp(decay_s, 0.15, 8));\ndampNext = smooth(damp, clamp(damping, 0, 1));\npole = exp(-TWOPI * min(14000 * pow(0.05, dampNext), samplerate * 0.45) / samplerate);\nr1 = room1.read(0.0297 * samplerate);\nr2 = room2.read(0.0371 * samplerate);\nr3 = room3.read(0.0411 * samplerate);\nr4 = room4.read(0.0437 * samplerate);\nf1 = fixdenorm(mix(r1, lp1, pole));\nf2 = fixdenorm(mix(r2, lp2, pole));\nf3 = fixdenorm(mix(r3, lp3, pole));\nf4 = fixdenorm(mix(r4, lp4, pole));\nlp1 = f1;\nlp2 = f2;\nlp3 = f3;\nlp4 = f4;\ng1 = pow(0.001, 0.0297 / decayNext);\ng2 = pow(0.001, 0.0371 / decayNext);\ng3 = pow(0.001, 0.0411 / decayNext);\ng4 = pow(0.001, 0.0437 / decayNext);\nsend = clamp(in1, -1, 1) * 0.4;\nroom1.write(clamp(send + 0.5 * g1 * (f1 + f2 + f3 + f4), -1, 1));\nroom2.write(clamp(send + 0.5 * g2 * (f1 - f2 + f3 - f4), -1, 1));\nroom3.write(clamp(send + 0.5 * g3 * (f1 + f2 - f3 - f4), -1, 1));\nroom4.write(clamp(send + 0.5 * g4 * (f1 - f2 - f3 + f4), -1, 1));\ndecay = decayNext;\ndamp = dampNext;\namount = ramp25(mixValue, (enabled != 0) * clamp(mix_amount, 0, 1));\nmixValue = amount;\nout1 = mix(in1, safeWet(0.5 * (r1 - r2 + r3 - r4)), amount);",
                                    "fontname": "<Monospaced>",
                                    "fontsize": 12.0
                                }
                            },
                            {
                                "box": {
                                    "id": "in1",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 1,
                                    "outlettype": [ "" ],
                                    "patching_rect": [ 24, 20, 80, 24 ],
                                    "text": "in 1"
                                }
                            },
                            {
                                "box": {
                                    "id": "out",
                                    "maxclass": "newobj",
                                    "numinlets": 1,
                                    "numoutlets": 0,
                                    "outlettype": [],
                                    "patching_rect": [ 24, 625, 80, 24 ],
                                    "text": "out 1"
                                }
                            }
                        ],
                        "lines": [
                            {
                                "patchline": {
                                    "source": [ "in1", 0 ],
                                    "destination": [ "processor", 0 ]
                                }
                            },
                            {
                                "patchline": {
                                    "source": [ "processor", 0 ],
                                    "destination": [ "out", 0 ]
                                }
                            }
                        ]
                    }
                }
            },
            {
                "box": {
                    "id": "reverb-kernel-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 112, 797, 105, 24 ],
                    "text": "Reverb",
                    "fontsize": 12
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_enabled-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 222, 717, 118, 24 ],
                    "text": "Reverb",
                    "fontsize": 15.0,
                    "presentation": 1,
                    "presentation_rect": [ 354, 367, 228, 24 ],
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_enabled",
                    "maxclass": "toggle",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "int" ],
                    "patching_rect": [ 222, 737, 24, 24 ],
                    "varname": "performance_fx_reverb_enabled",
                    "parameter_enable": 0,
                    "presentation": 1,
                    "presentation_rect": [ 619, 370, 24, 24 ]
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_enabled-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 222, 766, 120, 24 ],
                    "text": "prepend enabled"
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_mix_amount-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 347, 717, 118, 24 ],
                    "text": "Mix",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 351, 394, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_mix_amount",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 347, 737, 90, 28 ],
                    "varname": "performance_fx_reverb_mix_amount",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 359, 413, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.25 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_reverb_mix_amount",
                            "parameter_shortname": "Mix",
                            "parameter_mmax": 1,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_mix_amount-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 347, 766, 120, 24 ],
                    "text": "prepend mix_amount"
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_decay_s-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 472, 717, 118, 24 ],
                    "text": "Decay T60 (s)",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 454, 394, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_decay_s",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 472, 737, 90, 28 ],
                    "varname": "performance_fx_reverb_decay_s",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 462, 413, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 1.4 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_reverb_decay_s",
                            "parameter_shortname": "Decay T60 (s)",
                            "parameter_mmax": 8,
                            "parameter_mmin": 0.15,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2,
                            "parameter_exponent": 2.0
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_decay_s-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 472, 766, 120, 24 ],
                    "text": "prepend decay_s"
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_damping-label",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 597, 717, 118, 24 ],
                    "text": "Damping",
                    "fontsize": 11.0,
                    "presentation": 1,
                    "presentation_rect": [ 557, 394, 96, 18 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "textjustification": 1
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_damping",
                    "maxclass": "live.dial",
                    "numinlets": 1,
                    "numoutlets": 2,
                    "outlettype": [ "", "float" ],
                    "patching_rect": [ 597, 737, 90, 28 ],
                    "varname": "performance_fx_reverb_damping",
                    "parameter_enable": 1,
                    "presentation": 1,
                    "presentation_rect": [ 565, 413, 80, 58 ],
                    "showname": 0,
                    "shownumber": 1,
                    "activedialcolor": [ 0.28, 0.54, 0.57, 1 ],
                    "activeneedlecolor": [ 0.06, 0.37, 0.35, 1 ],
                    "textcolor": [ 0.09, 0.15, 0.23, 1 ],
                    "focusbordercolor": [ 0.36, 0.62, 0.65, 1 ],
                    "saved_attribute_attributes": {
                        "valueof": {
                            "parameter_initial": [ 0.45 ],
                            "parameter_initial_enable": 1,
                            "parameter_longname": "performance_fx_reverb_damping",
                            "parameter_shortname": "Damping",
                            "parameter_mmax": 1,
                            "parameter_mmin": 0,
                            "parameter_type": 0,
                            "parameter_unitstyle": 1,
                            "parameter_invisible": 2
                        }
                    }
                }
            },
            {
                "box": {
                    "id": "performance_fx_reverb_damping-message",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "outlettype": [ "" ],
                    "patching_rect": [ 597, 766, 120, 24 ],
                    "text": "prepend damping"
                }
            },
            {
                "box": {
                    "id": "out",
                    "maxclass": "outlet",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "outlettype": [],
                    "patching_rect": [ 30, 956, 28, 24 ],
                    "index": 1
                }
            },
            {
                "box": {
                    "id": "mode-title",
                    "maxclass": "comment",
                    "numinlets": 1,
                    "numoutlets": 0,
                    "patching_rect": [ 745, 28, 175, 24 ],
                    "text": "",
                    "textcolor": [ 0.06, 0.37, 0.35, 1 ],
                    "fontsize": 16,
                    "presentation": 1,
                    "presentation_rect": [ 474, 23, 187, 26 ]
                }
            },
            {
                "box": {
                    "id": "rack-mode",
                    "maxclass": "newobj",
                    "numinlets": 0,
                    "numoutlets": 1,
                    "patching_rect": [ 745, 70, 110, 24 ],
                    "outlettype": [ "" ],
                    "text": "loadmess #1"
                }
            },
            {
                "box": {
                    "id": "rack-mode-set",
                    "maxclass": "newobj",
                    "numinlets": 1,
                    "numoutlets": 1,
                    "patching_rect": [ 745, 111, 110, 24 ],
                    "outlettype": [ "" ],
                    "text": "prepend set"
                }
            }
        ],
        "lines": [
            {
                "patchline": {
                    "source": [ "performance_fx_bypass", 0 ],
                    "destination": [ "performance_fx_bypass-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_bypass-message", 0 ],
                    "destination": [ "bypass", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "audio", 0 ],
                    "destination": [ "filter", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_enabled", 0 ],
                    "destination": [ "performance_fx_filter_enabled-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_enabled-message", 0 ],
                    "destination": [ "filter", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_type", 0 ],
                    "destination": [ "performance_fx_filter_type-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_type-message", 0 ],
                    "destination": [ "filter", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_cutoff_hz", 0 ],
                    "destination": [ "performance_fx_filter_cutoff_hz-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_cutoff_hz-message", 0 ],
                    "destination": [ "filter", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_resonance", 0 ],
                    "destination": [ "performance_fx_filter_resonance-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_filter_resonance-message", 0 ],
                    "destination": [ "filter", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "filter", 0 ],
                    "destination": [ "resonator", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_enabled", 0 ],
                    "destination": [ "performance_fx_resonator_enabled-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_enabled-message", 0 ],
                    "destination": [ "resonator", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_frequency_hz", 0 ],
                    "destination": [ "performance_fx_resonator_frequency_hz-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_frequency_hz-message", 0 ],
                    "destination": [ "resonator", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_decay_s", 0 ],
                    "destination": [ "performance_fx_resonator_decay_s-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_decay_s-message", 0 ],
                    "destination": [ "resonator", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_strength", 0 ],
                    "destination": [ "performance_fx_resonator_strength-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_resonator_strength-message", 0 ],
                    "destination": [ "resonator", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "resonator", 0 ],
                    "destination": [ "chorus", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_enabled", 0 ],
                    "destination": [ "performance_fx_chorus_enabled-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_enabled-message", 0 ],
                    "destination": [ "chorus", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_mix_amount", 0 ],
                    "destination": [ "performance_fx_chorus_mix_amount-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_mix_amount-message", 0 ],
                    "destination": [ "chorus", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_rate_hz", 0 ],
                    "destination": [ "performance_fx_chorus_rate_hz-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_rate_hz-message", 0 ],
                    "destination": [ "chorus", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_depth_ms", 0 ],
                    "destination": [ "performance_fx_chorus_depth_ms-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_chorus_depth_ms-message", 0 ],
                    "destination": [ "chorus", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "chorus", 0 ],
                    "destination": [ "ring", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_ring_enabled", 0 ],
                    "destination": [ "performance_fx_ring_enabled-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_ring_enabled-message", 0 ],
                    "destination": [ "ring", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_ring_mix_amount", 0 ],
                    "destination": [ "performance_fx_ring_mix_amount-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_ring_mix_amount-message", 0 ],
                    "destination": [ "ring", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_ring_frequency_hz", 0 ],
                    "destination": [ "performance_fx_ring_frequency_hz-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_ring_frequency_hz-message", 0 ],
                    "destination": [ "ring", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "ring", 0 ],
                    "destination": [ "delay", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_enabled", 0 ],
                    "destination": [ "performance_fx_delay_enabled-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_enabled-message", 0 ],
                    "destination": [ "delay", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_mix_amount", 0 ],
                    "destination": [ "performance_fx_delay_mix_amount-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_mix_amount-message", 0 ],
                    "destination": [ "delay", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_time_ms", 0 ],
                    "destination": [ "performance_fx_delay_time_ms-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_time_ms-message", 0 ],
                    "destination": [ "delay", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_feedback", 0 ],
                    "destination": [ "performance_fx_delay_feedback-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_delay_feedback-message", 0 ],
                    "destination": [ "delay", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "delay", 0 ],
                    "destination": [ "reverb", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_enabled", 0 ],
                    "destination": [ "performance_fx_reverb_enabled-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_enabled-message", 0 ],
                    "destination": [ "reverb", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_mix_amount", 0 ],
                    "destination": [ "performance_fx_reverb_mix_amount-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_mix_amount-message", 0 ],
                    "destination": [ "reverb", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_decay_s", 0 ],
                    "destination": [ "performance_fx_reverb_decay_s-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_decay_s-message", 0 ],
                    "destination": [ "reverb", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_damping", 0 ],
                    "destination": [ "performance_fx_reverb_damping-message", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "performance_fx_reverb_damping-message", 0 ],
                    "destination": [ "reverb", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "audio", 0 ],
                    "destination": [ "bypass", 0 ],
                    "midpoints": [ 44, 86, 15, 86, 15, 881, 44, 881 ]
                }
            },
            {
                "patchline": {
                    "source": [ "reverb", 0 ],
                    "destination": [ "bypass", 1 ]
                }
            },
            {
                "patchline": {
                    "source": [ "bypass", 0 ],
                    "destination": [ "out", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "rack-mode", 0 ],
                    "destination": [ "rack-mode-set", 0 ]
                }
            },
            {
                "patchline": {
                    "source": [ "rack-mode-set", 0 ],
                    "destination": [ "mode-title", 0 ]
                }
            }
        ],
        "openinpresentation": 1,
        "style": "M1_Base",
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
            }
        ]
    }
}
