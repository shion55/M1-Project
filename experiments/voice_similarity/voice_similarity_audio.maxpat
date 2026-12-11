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
      120,
      120,
      1220,
      590
    ],
    "default_fontsize": 12,
    "default_fontname": "Arial",
    "gridonopen": 1,
    "gridsize": [
      10,
      10
    ],
    "toolbarvisible": 1,
    "boxes": [
      {
        "box": {
          "id": "input",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            28,
            34,
            30,
            30
          ],
          "index": 1,
          "comment": "素材と再生のメッセージ",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "routes",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 10,
          "patching_rect": [
            28,
            85,
            1020,
            22
          ],
          "text": "route qmubu qgrain qlevel cmubu cgrain clevel qdry cdry recorder",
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
            ""
          ]
        }
      },
      {
        "box": {
          "id": "qmubu",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            28,
            145,
            320,
            22
          ],
          "text": "mubu #0-vsim-q @embed 0 @resamplefiles 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "qreply",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            28,
            195,
            110,
            22
          ],
          "text": "prepend qreply",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "qgrain",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            28,
            248,
            315,
            22
          ],
          "text": "mubu.granular~ 1 #0-vsim-q @audio audio @play 0 @centered 0 @positionvar 0 @durationvar 0 @resampling 0 @resamplingvar 0 @resampleaudioinput 1 @maxduration 2000",
          "outlettype": [
            "signal",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "qlevel",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            246,
            302,
            62,
            22
          ],
          "text": "line~ 0.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "qamp",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            28,
            350,
            54,
            22
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "cmubu",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380,
            145,
            320,
            22
          ],
          "text": "mubu #0-vsim-c @embed 0 @resamplefiles 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "creply",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            380,
            195,
            110,
            22
          ],
          "text": "prepend creply",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cgrain",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            380,
            248,
            315,
            22
          ],
          "text": "mubu.granular~ 1 #0-vsim-c @audio audio @play 0 @centered 0 @positionvar 0 @durationvar 0 @resampling 0 @resamplingvar 0 @resampleaudioinput 1 @maxduration 2000",
          "outlettype": [
            "signal",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "clevel",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            598,
            302,
            62,
            22
          ],
          "text": "line~ 0.",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "camp",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380,
            350,
            54,
            22
          ],
          "text": "*~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "qdry",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            723,
            145,
            92,
            22
          ],
          "text": "sfplay~ 1",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "qdryend",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            743,
            195,
            76,
            22
          ],
          "text": "qdryend",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "cdry",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            858,
            145,
            92,
            22
          ],
          "text": "sfplay~ 1",
          "outlettype": [
            "signal",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "cdryend",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            878,
            195,
            76,
            22
          ],
          "text": "cdryend",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "mic",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1043,
            145,
            62,
            22
          ],
          "text": "adc~ 1",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "recorder",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            1043,
            195,
            155,
            22
          ],
          "text": "sfrecord~ 1 @bitdepth 24",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "grainmix",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            380,
            400,
            55,
            22
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "drymix",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            723,
            298,
            55,
            22
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "dryamp",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            723,
            349,
            72,
            22
          ],
          "text": "*~ 0.38",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "sum",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            514,
            450,
            55,
            22
          ],
          "text": "+~",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "ceiling",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            514,
            495,
            103,
            22
          ],
          "text": "clip~ -0.8 0.8",
          "outlettype": [
            "signal"
          ]
        }
      },
      {
        "box": {
          "id": "feedback",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            28,
            540,
            30,
            30
          ],
          "index": 1,
          "comment": "MuBu 読み込みと試聴の完了"
        }
      },
      {
        "box": {
          "id": "output",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            514,
            540,
            30,
            30
          ],
          "index": 2,
          "comment": "左右に送るモノラル信号"
        }
      },
      {
        "box": {
          "id": "audio-note",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            619,
            496,
            365,
            22
          ],
          "text": "重なりで増える音量を line~ で補正し、最終ピークを制限"
        }
      }
    ],
    "lines": [
      {
        "patchline": {
          "source": [
            "input",
            0
          ],
          "destination": [
            "routes",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            0
          ],
          "destination": [
            "qmubu",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            1
          ],
          "destination": [
            "qgrain",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            2
          ],
          "destination": [
            "qlevel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qmubu",
            0
          ],
          "destination": [
            "qreply",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qgrain",
            0
          ],
          "destination": [
            "qamp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qlevel",
            0
          ],
          "destination": [
            "qamp",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            3
          ],
          "destination": [
            "cmubu",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            4
          ],
          "destination": [
            "cgrain",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            5
          ],
          "destination": [
            "clevel",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "cmubu",
            0
          ],
          "destination": [
            "creply",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "cgrain",
            0
          ],
          "destination": [
            "camp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "clevel",
            0
          ],
          "destination": [
            "camp",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            6
          ],
          "destination": [
            "qdry",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qdry",
            1
          ],
          "destination": [
            "qdryend",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            7
          ],
          "destination": [
            "cdry",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "cdry",
            1
          ],
          "destination": [
            "cdryend",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "mic",
            0
          ],
          "destination": [
            "recorder",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "routes",
            8
          ],
          "destination": [
            "recorder",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qamp",
            0
          ],
          "destination": [
            "grainmix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "camp",
            0
          ],
          "destination": [
            "grainmix",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qdry",
            0
          ],
          "destination": [
            "drymix",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "cdry",
            0
          ],
          "destination": [
            "drymix",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "drymix",
            0
          ],
          "destination": [
            "dryamp",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "grainmix",
            0
          ],
          "destination": [
            "sum",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "dryamp",
            0
          ],
          "destination": [
            "sum",
            1
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "sum",
            0
          ],
          "destination": [
            "ceiling",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qreply",
            0
          ],
          "destination": [
            "feedback",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "creply",
            0
          ],
          "destination": [
            "feedback",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "qdryend",
            0
          ],
          "destination": [
            "feedback",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "cdryend",
            0
          ],
          "destination": [
            "feedback",
            0
          ]
        }
      },
      {
        "patchline": {
          "source": [
            "ceiling",
            0
          ],
          "destination": [
            "output",
            0
          ]
        }
      }
    ]
  }
}
