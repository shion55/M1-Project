{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 9,
			"minor" : 0,
			"revision" : 8,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 35.0, 85.0, 890.0, 905.0 ],
		"openinpresentation" : 1,
		"gridsize" : [ 10.0, 10.0 ],
		"description" : "音声断片の類似検索と MuBu グラニュラー再生",
		"boxes" : [ 			{
				"box" : 				{
					"background" : 1,
					"bgcolor" : [ 0.15, 0.18, 0.23, 1 ],
					"id" : "assets-panel",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 625.0, 180.0, 36.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 78.0, 1089.0, 155.0 ],
					"rounded" : 6
				}

			}
, 			{
				"box" : 				{
					"background" : 1,
					"bgcolor" : [ 0.15, 0.18, 0.23, 1 ],
					"id" : "search-panel",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 669.0, 180.0, 36.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 245.0, 535.0, 168.0 ],
					"rounded" : 6
				}

			}
, 			{
				"box" : 				{
					"background" : 1,
					"bgcolor" : [ 0.15, 0.18, 0.23, 1 ],
					"id" : "grain-panel",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 713.0, 180.0, 36.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 566.0, 245.0, 541.0, 168.0 ],
					"rounded" : 6
				}

			}
, 			{
				"box" : 				{
					"background" : 1,
					"bgcolor" : [ 0.15, 0.18, 0.23, 1 ],
					"id" : "ranks-panel",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 757.0, 180.0, 36.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 426.0, 535.0, 318.0 ],
					"rounded" : 6
				}

			}
, 			{
				"box" : 				{
					"background" : 1,
					"bgcolor" : [ 0.15, 0.18, 0.23, 1 ],
					"id" : "plot-panel",
					"maxclass" : "panel",
					"mode" : 0,
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 801.0, 180.0, 36.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 566.0, 426.0, 541.0, 318.0 ],
					"rounded" : 6
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 25.0,
					"id" : "title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 178.0, 740.0, 40.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 18.0, 12.0, 740.0, 40.0 ],
					"text" : "音声の類似検索とグラニュラー再生",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "status",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 440.0, 660.0, 355.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 20.0, 49.0, 925.0, 22.0 ],
					"text" : "処理中…",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ],
					"varname" : "status"
				}

			}
, 			{
				"box" : 				{
					"id" : "dac",
					"maxclass" : "ezdac~",
					"numinlets" : 2,
					"numoutlets" : 0,
					"patching_rect" : [ 1020.0, 715.0, 45.0, 45.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1048.0, 18.0, 42.0, 42.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "dac-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 206.0, 40.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1010.0, 30.0, 40.0, 20.0 ],
					"text" : "DSP",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 15.0,
					"id" : "decor-0",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 234.0, 153.0, 26.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 87.0, 153.0, 26.0 ],
					"text" : "音声素材",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.22, 0.36, 0.53, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "q-open",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 22.0, 34.0, 111.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 113.0, 111.0, 25.0 ],
					"rounded" : 4.0,
					"text" : "Query WAV…",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "Query WAV…",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.22, 0.36, 0.53, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "q-record",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 162.0, 34.0, 106.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 151.0, 113.0, 106.0, 25.0 ],
					"rounded" : 4.0,
					"text" : "マイク録音",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "マイク録音",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "seconds-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 262.0, 73.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 266.0, 91.0, 73.0, 22.0 ],
					"text" : "録音秒数",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "seconds",
					"maxclass" : "flonum",
					"maximum" : 60.0,
					"minimum" : 0.2,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 290.0, 36.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 266.0, 113.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "seconds-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 290.0, 6.0, 89.0, 22.0 ],
					"text" : "loadmess set 5"
				}

			}
, 			{
				"box" : 				{
					"id" : "record-seconds",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "float" ],
					"patching_rect" : [ 162.0, 108.0, 63.0, 22.0 ],
					"text" : "f 5."
				}

			}
, 			{
				"box" : 				{
					"id" : "capture",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 162.0, 143.0, 104.0, 22.0 ],
					"text" : "prepend capture"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.22, 0.36, 0.53, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "c-open",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 400.0, 34.0, 143.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 348.0, 113.0, 143.0, 25.0 ],
					"rounded" : 4.0,
					"text" : "Corpus フォルダ…",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "Corpus フォルダ…",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "q-name",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 440.0, 690.0, 342.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 143.0, 503.0, 22.0 ],
					"text" : "query-1797005793244-play-vaYMhS.wav  /  5.00 秒",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ],
					"varname" : "q-name"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "c-count",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 440.0, 720.0, 330.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 707.0, 115.0, 380.0, 22.0 ],
					"text" : "0 ファイル  /  0 断片",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ],
					"varname" : "c-count"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.16, 0.38, 0.34, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "q-original",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 566.0, 34.0, 111.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 509.0, 113.0, 111.0, 25.0 ],
					"rounded" : 4.0,
					"text" : "Query 元音声",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "Query 元音声",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "q-original-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 566.0, 68.0, 96.0, 22.0 ],
					"text" : "original"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "position-name",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 290.0, 174.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 742.0, 145.0, 174.0, 22.0 ],
					"text" : "水平・Query 再生位置",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "position-readout",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 440.0, 750.0, 190.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 940.0, 145.0, 140.0, 20.0 ],
					"text" : "0 ms",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ],
					"varname" : "position-readout"
				}

			}
, 			{
				"box" : 				{
					"border" : 0,
					"filename" : "voice_display.js",
					"id" : "wave",
					"jsarguments" : [ "wave" ],
					"maxclass" : "jsui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1150.0, 654.0, 300.0, 55.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 168.0, 697.0, 52.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.095, 0.12, 0.16, 1.0 ],
					"elementcolor" : [ 0.35, 0.65, 0.9, 1.0 ],
					"id" : "position",
					"knobcolor" : [ 0.35, 0.65, 0.9, 1.0 ],
					"knobshape" : 4,
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"orientation" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 700.0, 34.0, 118.0, 23.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 744.0, 177.0, 346.0, 28.0 ],
					"size" : 1001.0
				}

			}
, 			{
				"box" : 				{
					"id" : "position-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 700.0, 65.0, 111.0, 22.0 ],
					"text" : "prepend position"
				}

			}
, 			{
				"box" : 				{
					"id" : "q-dialog",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"patching_rect" : [ 22.0, 74.0, 110.0, 22.0 ],
					"text" : "opendialog .wav"
				}

			}
, 			{
				"box" : 				{
					"id" : "q-path",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "int" ],
					"patching_rect" : [ 22.0, 108.0, 155.0, 22.0 ],
					"text" : "conformpath slash absolute"
				}

			}
, 			{
				"box" : 				{
					"id" : "q-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 143.0, 130.0, 22.0 ],
					"text" : "prepend queryfile"
				}

			}
, 			{
				"box" : 				{
					"id" : "c-dialog",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"patching_rect" : [ 400.0, 74.0, 110.0, 22.0 ],
					"text" : "opendialog fold"
				}

			}
, 			{
				"box" : 				{
					"id" : "c-path",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "int" ],
					"patching_rect" : [ 400.0, 108.0, 155.0, 22.0 ],
					"text" : "conformpath slash absolute"
				}

			}
, 			{
				"box" : 				{
					"id" : "c-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 400.0, 143.0, 130.0, 22.0 ],
					"text" : "prepend corpusfolder"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 15.0,
					"id" : "decor-1",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 318.0, 191.0, 26.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 253.0, 191.0, 26.0 ],
					"text" : "分析・検索",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "mode-menu",
					"items" : [ "A ランダム", ",", "B 静的な音色", ",", "C 周期性・ノイズ性", ",", "D 時間変化", ",", "E 組み合わせ" ],
					"maxclass" : "umenu",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "", "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 22.0, 233.0, 144.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 279.0, 141.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "mode-default",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 200.0, 94.0, 22.0 ],
					"text" : "loadmess set 4"
				}

			}
, 			{
				"box" : 				{
					"id" : "mode-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 265.0, 115.0, 22.0 ],
					"text" : "prepend mode"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "span-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 346.0, 82.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 182.0, 260.0, 82.0, 22.0 ],
					"text" : "断片長 ms",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "span",
					"maxclass" : "number",
					"maximum" : 2000,
					"minimum" : 40,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 175.0, 233.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 182.0, 282.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "span-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 175.0, 203.0, 103.0, 22.0 ],
					"text" : "loadmess set 200"
				}

			}
, 			{
				"box" : 				{
					"id" : "span-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 175.0, 264.0, 111.0, 22.0 ],
					"text" : "prepend span"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "step-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 374.0, 75.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 271.0, 260.0, 75.0, 22.0 ],
					"text" : "間隔 ms",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "step",
					"maxclass" : "number",
					"maximum" : 2000,
					"minimum" : 10,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 297.0, 233.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 271.0, 282.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "step-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 297.0, 203.0, 103.0, 22.0 ],
					"text" : "loadmess set 100"
				}

			}
, 			{
				"box" : 				{
					"id" : "step-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 297.0, 264.0, 111.0, 22.0 ],
					"text" : "prepend step"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "count-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 402.0, 71.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 353.0, 260.0, 71.0, 22.0 ],
					"text" : "候補数",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "count",
					"maxclass" : "number",
					"maximum" : 100,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 418.0, 233.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 353.0, 282.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "count-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 418.0, 203.0, 96.0, 22.0 ],
					"text" : "loadmess set 12"
				}

			}
, 			{
				"box" : 				{
					"id" : "count-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 418.0, 264.0, 111.0, 22.0 ],
					"text" : "prepend count"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.3, 0.26, 0.46, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "reanalyse",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 537.0, 233.0, 99.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 438.0, 279.0, 99.0, 24.0 ],
					"rounded" : 4.0,
					"text" : "再分析",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "再分析",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "reanalyse-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 537.0, 267.0, 96.0, 22.0 ],
					"text" : "reanalyse"
				}

			}
, 			{
				"box" : 				{
					"checkedcolor" : [ 0.68, 0.54, 0.94, 1.0 ],
					"id" : "diverse",
					"maxclass" : "toggle",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 653.0, 233.0, 24.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 316.0, 19.0, 19.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "diverse-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 653.0, 265.0, 111.0, 22.0 ],
					"text" : "prepend diverse"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "diverse-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 430.0, 168.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 54.0, 314.0, 168.0, 22.0 ],
					"text" : "録音ごとに 1 候補",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.3, 0.26, 0.46, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "rerank",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 777.0, 233.0, 99.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 438.0, 313.0, 99.0, 24.0 ],
					"rounded" : 4.0,
					"text" : "候補を更新",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "候補を更新",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "rerank-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 777.0, 267.0, 96.0, 22.0 ],
					"text" : "rerank"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-0-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 458.0, 71.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 353.0, 71.0, 20.0 ],
					"text" : "MFCC",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-0",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 22.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-0-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-0-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 0 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-1-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 486.0, 71.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 104.0, 353.0, 71.0, 20.0 ],
					"text" : "Δ MFCC",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-1",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 125.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 104.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-1-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 125.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-1-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 125.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 1 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-2-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 514.0, 71.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 177.0, 353.0, 71.0, 22.0 ],
					"text" : "重心",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-2",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 228.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 177.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-2-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 228.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-2-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 228.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 2 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-3-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 542.0, 71.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 250.0, 353.0, 71.0, 22.0 ],
					"text" : "平坦度",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-3",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 331.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 250.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-3-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 331.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-3-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 331.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 3 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-4-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1500.0, 570.0, 71.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 323.0, 353.0, 71.0, 20.0 ],
					"text" : "Flux",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-4",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 434.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 323.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-4-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 434.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-4-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 434.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 4 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-5-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 38.0, 71.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 396.0, 353.0, 71.0, 20.0 ],
					"text" : "Tilt",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-5",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 537.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 396.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-5-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 537.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-5-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 537.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 5 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "weight-6-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 66.0, 71.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 469.0, 353.0, 71.0, 22.0 ],
					"text" : "周期性",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "weight-6",
					"maxclass" : "flonum",
					"maximum" : 5.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 640.0, 361.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 469.0, 375.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-6-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 640.0, 331.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "weight-6-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 640.0, 392.0, 88.0, 22.0 ],
					"text" : "weight 6 $1"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 15.0,
					"id" : "decor-2",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 94.0, 211.0, 26.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 253.0, 211.0, 26.0 ],
					"text" : "グラニュラー再生",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.16, 0.38, 0.34, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "p-query",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 22.0, 461.0, 87.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 279.0, 87.0, 24.0 ],
					"rounded" : 4.0,
					"text" : "Query",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "Query",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "p-query-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 495.0, 96.0, 22.0 ],
					"text" : "setplay 1"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.16, 0.38, 0.34, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "p-corpus",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 135.0, 461.0, 87.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 674.0, 279.0, 87.0, 24.0 ],
					"rounded" : 4.0,
					"text" : "Corpus",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "Corpus",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "p-corpus-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 135.0, 495.0, 96.0, 22.0 ],
					"text" : "setplay 2"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.16, 0.38, 0.34, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "p-mix",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 248.0, 461.0, 87.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 770.0, 279.0, 87.0, 24.0 ],
					"rounded" : 4.0,
					"text" : "混合",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "混合",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "p-mix-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 248.0, 495.0, 96.0, 22.0 ],
					"text" : "setplay 3"
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.16, 0.38, 0.34, 1.0 ],
					"bgoncolor" : [ 0.29, 0.47, 0.6, 1.0 ],
					"fontsize" : 12.0,
					"id" : "p-stop",
					"maxclass" : "textbutton",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "int" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 361.0, 461.0, 82.0, 24.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 866.0, 279.0, 82.0, 24.0 ],
					"rounded" : 4.0,
					"text" : "停止",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ],
					"texton" : "停止",
					"textoncolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "p-stop-command",
					"maxclass" : "message",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 361.0, 495.0, 96.0, 22.0 ],
					"text" : "setplay 0"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "play-status",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 440.0, 780.0, 230.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 953.0, 281.0, 143.0, 22.0 ],
					"text" : "停止",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ],
					"varname" : "play-status"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "period-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 122.0, 84.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 313.0, 84.0, 20.0 ],
					"text" : "period ms",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "period",
					"maxclass" : "number",
					"maximum" : 1000,
					"minimum" : 15,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 493.0, 461.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 335.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "period-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 493.0, 431.0, 96.0, 22.0 ],
					"text" : "loadmess set 65"
				}

			}
, 			{
				"box" : 				{
					"id" : "period-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 493.0, 492.0, 111.0, 22.0 ],
					"text" : "prepend period"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "duration-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 150.0, 87.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 669.0, 313.0, 87.0, 20.0 ],
					"text" : "duration ms",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "duration",
					"maxclass" : "number",
					"maximum" : 1000,
					"minimum" : 10,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 610.0, 461.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 669.0, 335.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "duration-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 610.0, 431.0, 103.0, 22.0 ],
					"text" : "loadmess set 130"
				}

			}
, 			{
				"box" : 				{
					"id" : "duration-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 610.0, 492.0, 111.0, 22.0 ],
					"text" : "prepend duration"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "qgain-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 178.0, 85.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 760.0, 313.0, 85.0, 22.0 ],
					"text" : "Query 音量",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "qgain",
					"maxclass" : "flonum",
					"maximum" : 1.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 727.0, 461.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 760.0, 335.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "qgain-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 727.0, 431.0, 99.0, 22.0 ],
					"text" : "loadmess set 0.7"
				}

			}
, 			{
				"box" : 				{
					"id" : "qgain-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 727.0, 492.0, 111.0, 22.0 ],
					"text" : "prepend qgain"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "cgain-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 206.0, 86.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 850.0, 313.0, 86.0, 22.0 ],
					"text" : "Corpus 音量",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"format" : 6,
					"id" : "cgain",
					"maxclass" : "flonum",
					"maximum" : 1.0,
					"minimum" : 0.0,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 844.0, 461.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 850.0, 335.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "cgain-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 844.0, 431.0, 99.0, 22.0 ],
					"text" : "loadmess set 0.7"
				}

			}
, 			{
				"box" : 				{
					"id" : "cgain-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 844.0, 492.0, 111.0, 22.0 ],
					"text" : "prepend cgain"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "rank-from-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 234.0, 72.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 940.0, 313.0, 72.0, 22.0 ],
					"text" : "順位 下限",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "rank-from",
					"maxclass" : "number",
					"maximum" : 100,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 961.0, 461.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 940.0, 335.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "rank-from-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 961.0, 431.0, 89.0, 22.0 ],
					"text" : "loadmess set 1"
				}

			}
, 			{
				"box" : 				{
					"id" : "rank-from-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 961.0, 492.0, 111.0, 22.0 ],
					"text" : "prepend rankfrom"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "rank-to-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 262.0, 76.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1021.0, 313.0, 76.0, 22.0 ],
					"text" : "順位 上限",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "rank-to",
					"maxclass" : "number",
					"maximum" : 100,
					"minimum" : 1,
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "bang" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1081.0, 461.0, 61.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1021.0, 335.0, 64.0, 22.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "rank-to-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1081.0, 431.0, 89.0, 22.0 ],
					"text" : "loadmess set 5"
				}

			}
, 			{
				"box" : 				{
					"id" : "rank-to-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 1081.0, 492.0, 111.0, 22.0 ],
					"text" : "prepend rankto"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "blend-name",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 290.0, 120.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 376.0, 120.0, 22.0 ],
					"text" : "帯からの距離",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "blend-q",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 318.0, 77.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 687.0, 376.0, 77.0, 20.0 ],
					"text" : "0  Query",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"bgcolor" : [ 0.095, 0.12, 0.16, 1.0 ],
					"elementcolor" : [ 0.42, 0.78, 0.66, 1.0 ],
					"id" : "blend",
					"knobcolor" : [ 0.42, 0.78, 0.66, 1.0 ],
					"knobshape" : 4,
					"maxclass" : "slider",
					"numinlets" : 1,
					"numoutlets" : 1,
					"orientation" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 848.0, 361.0, 118.0, 23.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 765.0, 375.0, 242.0, 22.0 ],
					"size" : 1001.0
				}

			}
, 			{
				"box" : 				{
					"id" : "blend-initial",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 848.0, 331.0, 106.0, 22.0 ],
					"text" : "loadmess set 500"
				}

			}
, 			{
				"box" : 				{
					"id" : "blend-command",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 848.0, 392.0, 111.0, 22.0 ],
					"text" : "prepend blend"
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "blend-c",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 346.0, 82.0, 20.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 1015.0, 376.0, 82.0, 20.0 ],
					"text" : "1  Corpus",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 15.0,
					"id" : "decor-3",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 374.0, 119.0, 26.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 31.0, 436.0, 119.0, 26.0 ],
					"text" : "類似候補",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "audition-help",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 402.0, 251.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 283.0, 437.0, 251.0, 22.0 ],
					"text" : "行をクリックして試聴",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 1,
					"fontsize" : 15.0,
					"id" : "decor-4",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 430.0, 172.0, 26.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 436.0, 172.0, 26.0 ],
					"text" : "Corpus の散布図",
					"textcolor" : [ 0.9, 0.93, 0.97, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"fontface" : 0,
					"fontsize" : 12.0,
					"id" : "plot-key",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 1820.0, 458.0, 322.0, 22.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 774.0, 437.0, 322.0, 22.0 ],
					"text" : "緑 Query　紫 候補　橙 グレイン　青 試聴",
					"textcolor" : [ 0.65, 0.72, 0.81, 1.0 ]
				}

			}
, 			{
				"box" : 				{
					"border" : 0,
					"filename" : "voice_display.js",
					"id" : "ranks",
					"jsarguments" : [ "ranks" ],
					"maxclass" : "jsui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1150.0, 725.0, 300.0, 105.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 30.0, 462.0, 511.0, 268.0 ]
				}

			}
, 			{
				"box" : 				{
					"border" : 0,
					"filename" : "voice_display.js",
					"id" : "plot",
					"jsarguments" : [ "plot" ],
					"maxclass" : "jsui",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"parameter_enable" : 0,
					"patching_rect" : [ 1150.0, 840.0, 300.0, 105.0 ],
					"presentation" : 1,
					"presentation_rect" : [ 578.0, 462.0, 517.0, 268.0 ]
				}

			}
, 			{
				"box" : 				{
					"id" : "controller",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 22.0, 554.0, 149.0, 22.0 ],
					"saved_object_attributes" : 					{
						"filename" : "voice_control.js",
						"parameter_enable" : 0
					}
,
					"text" : "js voice_control.js"
				}

			}
, 			{
				"box" : 				{
					"id" : "node",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 22.0, 662.0, 267.0, 22.0 ],
					"saved_object_attributes" : 					{
						"autostart" : 1,
						"defer" : 0,
						"node_bin_path" : "",
						"npm_bin_path" : "",
						"watch" : 0
					}
,
					"text" : "node.script voice_search.js @autostart 1",
					"textfile" : 					{
						"filename" : "voice_search.js",
						"flags" : 0,
						"embed" : 0,
						"autowatch" : 1
					}

				}

			}
, 			{
				"box" : 				{
					"id" : "audio-engine",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "signal" ],
					"patching_rect" : [ 972.0, 662.0, 156.0, 22.0 ],
					"text" : "voice_similarity_audio"
				}

			}
, 			{
				"box" : 				{
					"id" : "routing",
					"maxclass" : "newobj",
					"numinlets" : 9,
					"numoutlets" : 9,
					"outlettype" : [ "", "", "", "", "", "", "", "", "" ],
					"patching_rect" : [ 22.0, 608.0, 978.0, 22.0 ],
					"text" : "route node view statusfield queryfield countfield wherefield playfield positionui"
				}

			}
, 			{
				"box" : 				{
					"id" : "dsp-state",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 4,
					"outlettype" : [ "int", "float", "int", "int" ],
					"patching_rect" : [ 939.0, 546.0, 79.0, 22.0 ],
					"text" : "dspstate~"
				}

			}
, 			{
				"box" : 				{
					"id" : "dsp-change",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 939.0, 578.0, 106.0, 22.0 ],
					"text" : "prepend audio"
				}

			}
, 			{
				"box" : 				{
					"id" : "check-dsp",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "bang" ],
					"patching_rect" : [ 939.0, 516.0, 79.0, 22.0 ],
					"text" : "loadbang"
				}

			}
 ],
		"lines" : [ 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "audio-engine", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "dac", 1 ],
					"order" : 0,
					"source" : [ "audio-engine", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "dac", 0 ],
					"order" : 1,
					"source" : [ "audio-engine", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "blend-command", 0 ],
					"source" : [ "blend", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "blend-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "blend", 0 ],
					"source" : [ "blend-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "c-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "c-path", 0 ],
					"source" : [ "c-dialog", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "c-dialog", 0 ],
					"source" : [ "c-open", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "c-command", 0 ],
					"source" : [ "c-path", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "capture", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "cgain-command", 0 ],
					"source" : [ "cgain", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "cgain-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "cgain", 0 ],
					"source" : [ "cgain-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "dsp-state", 0 ],
					"source" : [ "check-dsp", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "routing", 0 ],
					"source" : [ "controller", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "count-command", 0 ],
					"source" : [ "count", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "count-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "count", 0 ],
					"source" : [ "count-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "diverse-command", 0 ],
					"source" : [ "diverse", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "diverse-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "dsp-change", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "dsp-change", 0 ],
					"source" : [ "dsp-state", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "duration-command", 0 ],
					"source" : [ "duration", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "duration-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "duration", 0 ],
					"source" : [ "duration-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "mode-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mode-menu", 0 ],
					"source" : [ "mode-default", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "mode-command", 0 ],
					"source" : [ "mode-menu", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "node", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "p-corpus-command", 0 ],
					"source" : [ "p-corpus", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "p-corpus-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "p-mix-command", 0 ],
					"source" : [ "p-mix", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "p-mix-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "p-query-command", 0 ],
					"source" : [ "p-query", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "p-query-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "p-stop-command", 0 ],
					"source" : [ "p-stop", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "p-stop-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "period-command", 0 ],
					"source" : [ "period", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "period-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "period", 0 ],
					"source" : [ "period-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "plot", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "position-command", 0 ],
					"source" : [ "position", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "position-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "q-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "q-path", 0 ],
					"source" : [ "q-dialog", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "q-dialog", 0 ],
					"source" : [ "q-open", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "q-original-command", 0 ],
					"source" : [ "q-original", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "q-original-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "q-command", 0 ],
					"source" : [ "q-path", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "record-seconds", 0 ],
					"source" : [ "q-record", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "qgain-command", 0 ],
					"source" : [ "qgain", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "qgain-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "qgain", 0 ],
					"source" : [ "qgain-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rank-from-command", 0 ],
					"source" : [ "rank-from", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "rank-from-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rank-from", 0 ],
					"source" : [ "rank-from-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rank-to-command", 0 ],
					"source" : [ "rank-to", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "rank-to-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rank-to", 0 ],
					"source" : [ "rank-to-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "ranks", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "reanalyse-command", 0 ],
					"source" : [ "reanalyse", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "reanalyse-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "capture", 0 ],
					"source" : [ "record-seconds", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "rerank-command", 0 ],
					"source" : [ "rerank", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "rerank-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "audio-engine", 0 ],
					"source" : [ "routing", 8 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "c-count", 0 ],
					"source" : [ "routing", 4 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "node", 0 ],
					"source" : [ "routing", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "play-status", 0 ],
					"source" : [ "routing", 6 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "plot", 0 ],
					"order" : 0,
					"source" : [ "routing", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "position", 0 ],
					"source" : [ "routing", 7 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "position-readout", 0 ],
					"source" : [ "routing", 5 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "q-name", 0 ],
					"source" : [ "routing", 3 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "ranks", 0 ],
					"order" : 1,
					"source" : [ "routing", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "status", 0 ],
					"source" : [ "routing", 2 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "wave", 0 ],
					"order" : 2,
					"source" : [ "routing", 1 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "record-seconds", 1 ],
					"source" : [ "seconds", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "seconds", 0 ],
					"source" : [ "seconds-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "span-command", 0 ],
					"source" : [ "span", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "span-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "span", 0 ],
					"source" : [ "span-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "step-command", 0 ],
					"source" : [ "step", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "step-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "step", 0 ],
					"source" : [ "step-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-0-command", 0 ],
					"source" : [ "weight-0", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-0-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-0", 0 ],
					"source" : [ "weight-0-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-1-command", 0 ],
					"source" : [ "weight-1", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-1-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-1", 0 ],
					"source" : [ "weight-1-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-2-command", 0 ],
					"source" : [ "weight-2", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-2-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-2", 0 ],
					"source" : [ "weight-2-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-3-command", 0 ],
					"source" : [ "weight-3", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-3-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-3", 0 ],
					"source" : [ "weight-3-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-4-command", 0 ],
					"source" : [ "weight-4", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-4-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-4", 0 ],
					"source" : [ "weight-4-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-5-command", 0 ],
					"source" : [ "weight-5", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-5-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-5", 0 ],
					"source" : [ "weight-5-initial", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-6-command", 0 ],
					"source" : [ "weight-6", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "controller", 0 ],
					"source" : [ "weight-6-command", 0 ]
				}

			}
, 			{
				"patchline" : 				{
					"destination" : [ "weight-6", 0 ],
					"source" : [ "weight-6-initial", 0 ]
				}

			}
 ],
		"dependency_cache" : [ 			{
				"name" : "mubu.granular~.mxe64",
				"type" : "mx64"
			}
, 			{
				"name" : "mubu.mxe64",
				"type" : "mx64"
			}
, 			{
				"name" : "voice_control.js",
				"bootpath" : "~/Desktop/M1-Project/experiments/voice_similarity",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "voice_display.js",
				"bootpath" : "~/Desktop/M1-Project/experiments/voice_similarity",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "voice_search.js",
				"bootpath" : "~/Desktop/M1-Project/experiments/voice_similarity",
				"patcherrelativepath" : ".",
				"type" : "TEXT",
				"implicit" : 1
			}
, 			{
				"name" : "voice_similarity_audio.maxpat",
				"bootpath" : "~/Desktop/M1-Project/experiments/voice_similarity",
				"patcherrelativepath" : ".",
				"type" : "JSON",
				"implicit" : 1
			}
 ],
		"autosave" : 0,
		"bgcolor" : [ 0.105, 0.125, 0.164, 1.0 ],
		"editing_bgcolor" : [ 0.94, 0.95, 0.97, 1.0 ]
	}

}
