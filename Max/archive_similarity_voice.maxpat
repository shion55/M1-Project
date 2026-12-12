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
    "gridsize": [
      15,
      15
    ],
    "style": "M1_Base",
    "rect": [
      120,
      100,
      1340,
      675
    ],
    "boxes": [
      {
        "box": {
          "id": "title",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            25,
            7,
            260,
            24
          ],
          "text": "過去音声  |  片手",
          "fontface": 1
        }
      },
      {
        "box": {
          "id": "position",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            26,
            34,
            28,
            24
          ],
          "comment": "自分の声の再生位置 (ms)",
          "index": 1,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "band",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            235,
            34,
            28,
            24
          ],
          "comment": "帯からの補間値",
          "index": 2,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "hand",
          "maxclass": "inlet",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            430,
            34,
            28,
            24
          ],
          "comment": "既存の片手発音条件",
          "index": 3,
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "ready",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            590,
            36,
            170,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "r m1_similarity_ready"
        }
      },
      {
        "box": {
          "id": "az-valid",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            775,
            36,
            170,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "r #2"
        }
      },
      {
        "box": {
          "id": "experience",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            958,
            36,
            170,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "r experience"
        }
      },
      {
        "box": {
          "id": "state",
          "maxclass": "newobj",
          "numinlets": 5,
          "numoutlets": 1,
          "patching_rect": [
            235,
            83,
            385,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "pak 0. 0 0 0 0"
        }
      },
      {
        "box": {
          "id": "gate",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            235,
            118,
            325,
            24
          ],
          "outlettype": [
            "int"
          ],
          "text": "expr ($f1 > 0.) && $i2 && $i3 && $i4 && $i5"
        }
      },
      {
        "box": {
          "id": "defer",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            235,
            150,
            74,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "deferlow"
        }
      },
      {
        "box": {
          "id": "change",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            235,
            179,
            75,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "change"
        }
      },
      {
        "box": {
          "id": "rank-min",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            26,
            98,
            170,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "r m1_similarity_rank_min"
        }
      },
      {
        "box": {
          "id": "rank-max",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            26,
            128,
            170,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "r m1_similarity_rank_max"
        }
      },
      {
        "box": {
          "id": "lookup",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            26,
            164,
            132,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "pak 0. 1 5"
        }
      },
      {
        "box": {
          "id": "latch",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            26,
            246,
            160,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "zl reg"
        }
      },
      {
        "box": {
          "id": "pick",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            26,
            279,
            146,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "prepend pick #1"
        }
      },
      {
        "box": {
          "id": "request",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            26,
            313,
            170,
            24
          ],
          "outlettype": [],
          "text": "s m1_similarity_input"
        }
      },
      {
        "box": {
          "id": "selection",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            26,
            340,
            190,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "r m1_similarity_selected"
        }
      },
      {
        "box": {
          "id": "route",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            26,
            368,
            135,
            24
          ],
          "outlettype": [
            "",
            ""
          ],
          "text": "route #1"
        }
      },
      {
        "box": {
          "id": "unpack",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            26,
            438,
            191,
            24
          ],
          "outlettype": [
            "int",
            "float",
            "float"
          ],
          "text": "unpack i f f"
        }
      },
      {
        "box": {
          "id": "clamp",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            230,
            475,
            174,
            24
          ],
          "outlettype": [
            "float"
          ],
          "text": "expr min($f1\\,$f2)"
        }
      },
      {
        "box": {
          "id": "params",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 1,
          "patching_rect": [
            26,
            510,
            171,
            24
          ],
          "outlettype": [
            ""
          ],
          "text": "pack i f f"
        }
      },
      {
        "box": {
          "id": "grain",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            26,
            545,
            384,
            24
          ],
          "text": "bufferindex $1, duration $3, position $2, bang",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "synth",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            26,
            582,
            600,
            24
          ],
          "outlettype": [
            "signal",
            ""
          ],
          "text": "mubu.granular~ 1 m1_archive_similarity @audio audio @play 0 @centered 0 @positionvar 0 @durationvar 0 @resampling 0 @resamplingvar 0 @resampleaudioinput 1 @maxduration 2000 @outputposition 1"
        }
      },
      {
          "box": {
              "id": "volume",
              "maxclass": "newobj",
              "numinlets": 0,
              "numoutlets": 1,
              "patching_rect": [ 610, 185, 170, 24 ],
              "outlettype": [ "" ],
              "text": "r m1_similarity_gain"
          }
      },
      {
          "box": {
              "id": "gain-values",
              "maxclass": "newobj",
              "numinlets": 6,
              "numoutlets": 1,
              "patching_rect": [ 725, 253, 500, 24 ],
              "outlettype": [ "" ],
              "text": "pak 0. 0 0.15 160. 55. 1."
          }
      },
      {
          "box": {
              "id": "curve",
              "maxclass": "newobj",
              "numinlets": 1,
              "numoutlets": 1,
              "patching_rect": [ 725, 286, 508, 24 ],
              "outlettype": [ "float" ],
              "text": "expr $f1*$i2*$f3 / pow(max(1.\\,$f4/$f5)\\,$f6)"
          }
      },
      {
          "box": {
              "id": "fade",
              "maxclass": "newobj",
              "numinlets": 2,
              "numoutlets": 1,
              "patching_rect": [ 725, 321, 144, 24 ],
              "outlettype": [ "" ],
              "text": "pack 0. 80"
          }
      },
      {
          "box": {
              "id": "line",
              "maxclass": "newobj",
              "numinlets": 2,
              "numoutlets": 1,
              "patching_rect": [ 725, 357, 85, 24 ],
              "outlettype": [ "signal" ],
              "text": "line~ 0."
          }
      },
      {
          "box": {
              "id": "performance",
              "maxclass": "newobj",
              "numinlets": 0,
              "numoutlets": 1,
              "patching_rect": [ 930, 357, 165, 24 ],
              "outlettype": [ "signal" ],
              "text": "r~ archive_gain_adjust"
          }
      },
      {
          "box": {
              "id": "gain-product",
              "maxclass": "newobj",
              "numinlets": 2,
              "numoutlets": 1,
              "patching_rect": [ 725, 406, 190, 24 ],
              "outlettype": [ "signal" ],
              "text": "*~"
          }
      },
      {
        "box": {
          "id": "multiply",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            630,
            582,
            72,
            24
          ],
          "outlettype": [
            "signal"
          ],
          "text": "*~"
        }
      },
      {
        "box": {
          "id": "out",
          "maxclass": "outlet",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            630,
            623,
            28,
            24
          ],
          "comment": "過去音声の独立信号",
          "index": 1
        }
      },
      {
        "box": {
          "id": "gate-note",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            632,
            83,
            540,
            24
          ],
          "text": "発音条件  帯の外・既存の手の許可・素材準備・方位有効・体験中"
        }
      },
      {
          "box": {
              "id": "curve-note",
              "maxclass": "comment",
              "numinlets": 1,
              "numoutlets": 0,
              "patching_rect": [ 702, 443, 530, 24 ],
              "text": "Overlap compensation: 1 = full, 0 = off. Duration max / period min."
          }
      },
      {
        "box": {
          "id": "grain-note",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            446,
            516,
            390,
            24
          ],
          "text": "発音ごとに候補を選択。長さは録音の末尾まで。"
        }
      },
      {
        "box": {
          "id": "clock-enable",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            235,
            215,
            70,
            24
          ],
          "text": "sel 0 1",
          "outlettype": [
            "bang",
            "bang",
            ""
          ]
        }
      },
      {
        "box": {
          "id": "clock-stop",
          "maxclass": "message",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            225,
            252,
            43,
            24
          ],
          "text": "stop",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "tick",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 3,
          "patching_rect": [
            288,
            251,
            73,
            24
          ],
          "text": "t b b b",
          "outlettype": [
            "bang",
            "bang",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "next-tick",
          "maxclass": "newobj",
          "numinlets": 2,
          "numoutlets": 1,
          "patching_rect": [
            227,
            287,
            143,
            24
          ],
          "text": "delay 65",
          "outlettype": [
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "period-draw",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 3,
          "patching_rect": [
            405,
            246,
            184,
            24
          ],
          "text": "archive_grain_range 55 80",
          "outlettype": [
            "int",
            "int",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "period-low",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            398,
            176,
            186,
            24
          ],
          "text": "r m1_similarity_period_min",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "period-high",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            413,
            208,
            186,
            24
          ],
          "text": "r m1_similarity_period_max",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "duration-low",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            490,
            374,
            198,
            24
          ],
          "text": "r m1_similarity_duration_min",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "duration-high",
          "maxclass": "newobj",
          "numinlets": 0,
          "numoutlets": 1,
          "patching_rect": [
            493,
            406,
            198,
            24
          ],
          "text": "r m1_similarity_duration_max",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "duration-draw",
          "maxclass": "newobj",
          "numinlets": 3,
          "numoutlets": 3,
          "patching_rect": [
            420,
            460,
            193,
            24
          ],
          "text": "archive_grain_range 100 160",
          "outlettype": [
            "int",
            "int",
            "int"
          ]
        }
      },
      {
        "box": {
          "id": "draw-then-play",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 2,
          "patching_rect": [
            26,
            410,
            67,
            24
          ],
          "text": "t l b",
          "outlettype": [
            "list",
            "bang"
          ]
        }
      },
      {
        "box": {
          "id": "pose",
          "maxclass": "newobj",
          "numinlets": 4,
          "numoutlets": 1,
          "patching_rect": [
            990,
            160,
            220,
            24
          ],
          "text": "pak 0. 0 0 0",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "plot-monitor",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            990,
            194,
            174,
            24
          ],
          "text": "prepend monitor #1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "plot-past",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 1,
          "patching_rect": [
            782,
            581,
            173,
            24
          ],
          "text": "prepend past_grain #1",
          "outlettype": [
            ""
          ]
        }
      },
      {
        "box": {
          "id": "plot-send",
          "maxclass": "newobj",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [1000, 224, 174, 24],
          "text": "s m1_similarity_input",
          "outlettype": []
        }
      },
      {
        "box": {
          "id": "visual-note",
          "maxclass": "comment",
          "numinlets": 1,
          "numoutlets": 0,
          "patching_rect": [
            772,
            622,
            468,
            24
          ],
          "text": "散布図は帯の内側でも現在の位置を表示。橙は MuBu の発音通知。"
        }
      },
      {
          "box": {
              "id": "overlap-compensation",
              "maxclass": "newobj",
              "numinlets": 0,
              "numoutlets": 1,
              "patching_rect": [ 745, 218, 215, 24 ],
              "text": "r m1_similarity_overlap_compensation",
              "outlettype": [ "" ]
          }
      }
    ],
    "lines": [
      {
        "patchline": {
          "destination": [
            "state",
            0
          ],
          "source": [
            "band",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "state",
            1
          ],
          "source": [
            "hand",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "state",
            2
          ],
          "source": [
            "ready",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "state",
            3
          ],
          "source": [
            "az-valid",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "state",
            4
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
            "gate",
            0
          ],
          "source": [
            "state",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "defer",
            0
          ],
          "source": [
            "gate",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "change",
            0
          ],
          "source": [
            "defer",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "lookup",
            0
          ],
          "source": [
            "position",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "lookup",
            1
          ],
          "source": [
            "rank-min",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "lookup",
            2
          ],
          "source": [
            "rank-max",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "latch",
            1
          ],
          "source": [
            "lookup",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "pick",
            0
          ],
          "source": [
            "latch",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "request",
            0
          ],
          "source": [
            "pick",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "route",
            0
          ],
          "source": [
            "selection",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "params",
            0
          ],
          "source": [
            "unpack",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "params",
            1
          ],
          "source": [
            "unpack",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "clamp",
            0
          ],
          "source": [
            "unpack",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "params",
            2
          ],
          "source": [
            "clamp",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "grain",
            0
          ],
          "source": [
            "params",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "synth",
            0
          ],
          "source": [
            "grain",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "multiply",
            0
          ],
          "source": [
            "synth",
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
            "multiply",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-values",
            0
          ],
          "source": [
            "band",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-values",
            1
          ],
          "source": [
            "change",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-values",
            2
          ],
          "source": [
            "volume",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "curve",
            0
          ],
          "source": [
            "gain-values",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "fade",
            0
          ],
          "source": [
            "curve",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "line",
            0
          ],
          "source": [
            "fade",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-product",
            0
          ],
          "source": [
            "line",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-product",
            1
          ],
          "source": [
            "performance",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "multiply",
            1
          ],
          "source": [
            "gain-product",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "clock-enable",
            0
          ],
          "source": [
            "change",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "clock-stop",
            0
          ],
          "source": [
            "clock-enable",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "next-tick",
            0
          ],
          "source": [
            "clock-stop",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "tick",
            0
          ],
          "source": [
            "clock-enable",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "tick",
            0
          ],
          "source": [
            "next-tick",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "period-draw",
            0
          ],
          "source": [
            "tick",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "latch",
            0
          ],
          "source": [
            "tick",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "next-tick",
            0
          ],
          "source": [
            "tick",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "next-tick",
            1
          ],
          "source": [
            "period-draw",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-values",
            4
          ],
          "source": [
            "period-draw",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "period-draw",
            1
          ],
          "source": [
            "period-low",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "period-draw",
            2
          ],
          "source": [
            "period-high",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "draw-then-play",
            0
          ],
          "source": [
            "route",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "duration-draw",
            0
          ],
          "source": [
            "draw-then-play",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "unpack",
            0
          ],
          "source": [
            "draw-then-play",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "duration-draw",
            1
          ],
          "source": [
            "duration-low",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "duration-draw",
            2
          ],
          "source": [
            "duration-high",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "clamp",
            1
          ],
          "source": [
            "duration-draw",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "gain-values",
            3
          ],
          "source": [
            "duration-draw",
            2
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "pose",
            0
          ],
          "source": [
            "position",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "pose",
            1
          ],
          "source": [
            "hand",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "pose",
            2
          ],
          "source": [
            "az-valid",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "pose",
            3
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
            "plot-monitor",
            0
          ],
          "source": [
            "pose",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "plot-send",
            0
          ],
          "source": [
            "plot-monitor",
            0
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "plot-past",
            0
          ],
          "source": [
            "synth",
            1
          ]
        }
      },
      {
        "patchline": {
          "destination": [
            "plot-send",
            0
          ],
          "source": [
            "plot-past",
            0
          ]
        }
      },
      {
          "patchline": {
              "source": [ "overlap-compensation", 0 ],
              "destination": [ "gain-values", 5 ]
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
            1
          ],
          "bgcolor": [
            1,
            0.988235294117647,
            0.964705882352941,
            1
          ],
          "bgfillcolor": {
            "angle": 270,
            "autogradient": 0,
            "color": [
              0.709803921568627,
              0.694117647058824,
              0.643137254901961,
              1
            ],
            "color1": [
              1,
              0.956862745098039,
              0.850980392156863,
              1
            ],
            "color2": [
              0.709803921568627,
              0.694117647058824,
              0.643137254901961,
              1
            ],
            "proportion": 0.5,
            "type": "gradient"
          },
          "bubble_outlinecolor": [
            1,
            1,
            1,
            1
          ],
          "editing_bgcolor": [
            0.945098039215686,
            0.929411764705882,
            0.890196078431372,
            1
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
            1
          ],
          "patchlinecolor": [
            0.498039215686275,
            0.498039215686275,
            0.470588235294118,
            1
          ],
          "selectioncolor": [
            0.922234290352602,
            0.71007200526417,
            0.329758341965716,
            1
          ],
          "stripecolor": [
            0.556862745098039,
            0.556862745098039,
            0.556862745098039,
            1
          ],
          "syntax_objargcolor": [
            0.050980392156863,
            0.050980392156863,
            0.074509803921569,
            1
          ],
          "syntax_objectcolor": [
            0.831372549019608,
            0.580392156862745,
            0.168627450980392,
            1
          ],
          "textcolor": [
            0.337254901960784,
            0.337254901960784,
            0.337254901960784,
            1
          ],
          "textcolor_inverse": [
            0.207843137254902,
            0.231372549019608,
            0.207843137254902,
            1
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
            1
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
            1
          ],
          "bgcolor": [
            0.952941176470588,
            0.717647058823529,
            0.552941176470588,
            1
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
            1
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
            1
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
            1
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
            1
          ],
          "bgcolor": [
            0.031372549019608,
            0.125490196078431,
            0.211764705882353,
            1
          ],
          "bgfillcolor": {
            "angle": 270,
            "autogradient": 0,
            "color": [
              0.031372549019608,
              0.125490196078431,
              0.211764705882353,
              1
            ],
            "color1": [
              0.031372549019608,
              0.125490196078431,
              0.211764705882353,
              1
            ],
            "color2": [
              0.263682,
              0.004541,
              0.038797,
              1
            ],
            "proportion": 0.39,
            "type": "color"
          },
          "color": [
            0.929412,
            0.929412,
            0.352941,
            1
          ],
          "elementcolor": [
            0.357540726661682,
            0.515565991401672,
            0.861786782741547,
            1
          ],
          "fontname": [
            "Lato"
          ],
          "fontsize": [
            12
          ],
          "stripecolor": [
            0.258338063955307,
            0.352425158023834,
            0.511919498443604,
            1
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
            1
          ],
          "bgcolor": [
            0,
            0,
            0,
            1
          ],
          "bgfillcolor": {
            "angle": 270,
            "autogradient": 0,
            "color": [
              0,
              0,
              0,
              1
            ],
            "color1": [
              0.090196078431373,
              0.090196078431373,
              0.090196078431373,
              1
            ],
            "color2": [
              0.156862745098039,
              0.168627450980392,
              0.164705882352941,
              1
            ],
            "proportion": 0.5,
            "type": "color"
          },
          "clearcolor": [
            1,
            1,
            1,
            0
          ],
          "color": [
            1,
            0.874509803921569,
            0.141176470588235,
            1
          ],
          "editing_bgcolor": [
            0.258823529411765,
            0.258823529411765,
            0.258823529411765,
            1
          ],
          "elementcolor": [
            0.223386004567146,
            0.254748553037643,
            0.998085916042328,
            1
          ],
          "fontsize": [
            13
          ],
          "locked_bgcolor": [
            0.258823529411765,
            0.258823529411765,
            0.258823529411765,
            1
          ],
          "selectioncolor": [
            0.301960784313725,
            0.694117647058824,
            0.949019607843137,
            1
          ],
          "stripecolor": [
            0.258823529411765,
            0.258823529411765,
            0.258823529411765,
            1
          ],
          "textcolor": [
            1,
            1,
            1,
            1
          ],
          "textcolor_inverse": [
            1,
            1,
            1,
            1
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
            1
          ],
          "bgcolor": [
            0.796078431372549,
            0.862745098039216,
            0.925490196078431,
            1
          ],
          "bgfillcolor": {
            "angle": 270,
            "autogradient": 0,
            "color": [
              0.835294117647059,
              0.901960784313726,
              0.964705882352941,
              1
            ],
            "color1": [
              0.031372549019608,
              0.125490196078431,
              0.211764705882353,
              1
            ],
            "color2": [
              0.263682,
              0.004541,
              0.038797,
              1
            ],
            "proportion": 0.39,
            "type": "color"
          },
          "clearcolor": [
            0.898039,
            0.898039,
            0.898039,
            1
          ],
          "color": [
            0.815686274509804,
            0.509803921568627,
            0.262745098039216,
            1
          ],
          "editing_bgcolor": [
            0.898039,
            0.898039,
            0.898039,
            1
          ],
          "elementcolor": [
            0.337254901960784,
            0.384313725490196,
            0.462745098039216,
            1
          ],
          "fontname": [
            "Lato"
          ],
          "locked_bgcolor": [
            0.898039,
            0.898039,
            0.898039,
            1
          ],
          "stripecolor": [
            0.309803921568627,
            0.698039215686274,
            0.764705882352941,
            1
          ],
          "textcolor_inverse": [
            0,
            0,
            0,
            1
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
            1
          ],
          "bgcolor": [
            0,
            0,
            0,
            1
          ],
          "bgfillcolor": {
            "angle": 270,
            "autogradient": 0,
            "color": [
              0,
              0,
              0,
              1
            ],
            "color1": [
              0.031372549019608,
              0.125490196078431,
              0.211764705882353,
              1
            ],
            "color2": [
              0.263682,
              0.004541,
              0.038797,
              1
            ],
            "proportion": 0.39,
            "type": "color"
          },
          "clearcolor": [
            0.976470588235294,
            0.96078431372549,
            0.917647058823529,
            1
          ],
          "color": [
            0.611764705882353,
            0.125490196078431,
            0.776470588235294,
            1
          ],
          "editing_bgcolor": [
            0.976470588235294,
            0.96078431372549,
            0.917647058823529,
            1
          ],
          "elementcolor": [
            0.749019607843137,
            0.83921568627451,
            1,
            1
          ],
          "fontname": [
            "Lato"
          ],
          "locked_bgcolor": [
            0.976470588235294,
            0.96078431372549,
            0.917647058823529,
            1
          ],
          "stripecolor": [
            0.796078431372549,
            0.207843137254902,
            1,
            1
          ],
          "textcolor": [
            0.129412,
            0.129412,
            0.129412,
            1
          ]
        },
        "parentstyle": "",
        "multi": 0
      }
    ]
  }
}
