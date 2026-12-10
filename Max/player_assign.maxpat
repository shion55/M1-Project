{
	"patcher" : {
		"fileversion" : 1,
		"appversion" : {
			"major" : 9,
			"minor" : 0,
			"revision" : 8,
			"architecture" : "x64",
			"modernui" : 1
		},
		"classnamespace" : "box",
		"rect" : [ 45.0, 85.0, 1020.0, 520.0 ],
		"boxes" : [
			{
				"box" : {
					"id" : "title",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 34.0, 22.0, 600.0, 23.0 ],
					"text" : "ARM ASSIGNMENT  |  AZIMUTH, PLAYING AND ELEVATION PER HAND",
					"fontsize" : 14.0,
					"fontface" : 1
				}
			},
			{
				"box" : {
					"id" : "arguments",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 34.0, 50.0, 785.0, 22.0 ],
					"text" : "Arguments: body active, left azimuth / valid / elevation / valid, right azimuth / valid / elevation / valid"
				}
			},
			{
				"box" : {
					"id" : "body",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 35.0, 87.0, 50.0, 22.0 ],
					"text" : "r #1"
				}
			},
			{
				"box" : {
					"id" : "threshold",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 175.0, 87.0, 75.0, 22.0 ],
					"text" : "r upoffset"
				}
			},
			{
				"box" : {
					"id" : "left-heading",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 36.0, 150.0, 160.0, 22.0 ],
					"text" : "LEFT ARM",
					"fontsize" : 14.0,
					"fontface" : 1
				}
			},
			{
				"box" : {
					"id" : "left-azimuth",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 36.0, 219.0, 55.0, 22.0 ],
					"text" : "r #2"
				}
			},
			{
				"box" : {
					"id" : "left-azimuth-valid",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 108.0, 219.0, 55.0, 22.0 ],
					"text" : "r #3"
				}
			},
			{
				"box" : {
					"id" : "left-elevation",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 200.0, 219.0, 55.0, 22.0 ],
					"text" : "r #4"
				}
			},
			{
				"box" : {
					"id" : "left-elevation-valid",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 312.0, 219.0, 55.0, 22.0 ],
					"text" : "r #5"
				}
			},
			{
				"box" : {
					"id" : "left-azimuth-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 36.0, 187.0, 140.0, 22.0 ],
					"text" : "Azimuth / valid"
				}
			},
			{
				"box" : {
					"id" : "left-elevation-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 200.0, 187.0, 140.0, 22.0 ],
					"text" : "Elevation / valid"
				}
			},
			{
				"box" : {
					"id" : "left-azimuth-gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 36.0, 287.0, 65.0, 22.0 ],
					"text" : "gate 1 0"
				}
			},
			{
				"box" : {
					"id" : "left-playing-values",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 146.0, 287.0, 288.0, 22.0 ],
					"text" : "pak 0 -90. 0 -82."
				}
			},
			{
				"box" : {
					"id" : "left-playing-condition",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 146.0, 327.0, 231.0, 22.0 ],
					"text" : "expr $i1 && $i3 && $f2 >= $f4"
				}
			},
			{
				"box" : {
					"id" : "left-playing-change",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "int", "int" ],
					"patching_rect" : [ 146.0, 366.0, 55.0, 22.0 ],
					"text" : "change"
				}
			},
			{
				"box" : {
					"id" : "left-azimuth-out",
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 36.0, 432.0, 30.0, 30.0 ],
					"index" : 1,
					"comment" : "left azimuth"
				}
			},
			{
				"box" : {
					"id" : "left-playing-out",
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 146.0, 432.0, 30.0, 30.0 ],
					"index" : 2,
					"comment" : "left playing"
				}
			},
			{
				"box" : {
					"id" : "right-heading",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 527.0, 150.0, 160.0, 22.0 ],
					"text" : "RIGHT ARM",
					"fontsize" : 14.0,
					"fontface" : 1
				}
			},
			{
				"box" : {
					"id" : "right-azimuth",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 527.0, 219.0, 55.0, 22.0 ],
					"text" : "r #6"
				}
			},
			{
				"box" : {
					"id" : "right-azimuth-valid",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 599.0, 219.0, 55.0, 22.0 ],
					"text" : "r #7"
				}
			},
			{
				"box" : {
					"id" : "right-elevation",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 691.0, 219.0, 55.0, 22.0 ],
					"text" : "r #8"
				}
			},
			{
				"box" : {
					"id" : "right-elevation-valid",
					"maxclass" : "newobj",
					"numinlets" : 0,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 803.0, 219.0, 55.0, 22.0 ],
					"text" : "r #9"
				}
			},
			{
				"box" : {
					"id" : "right-azimuth-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 527.0, 187.0, 140.0, 22.0 ],
					"text" : "Azimuth / valid"
				}
			},
			{
				"box" : {
					"id" : "right-elevation-label",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 691.0, 187.0, 140.0, 22.0 ],
					"text" : "Elevation / valid"
				}
			},
			{
				"box" : {
					"id" : "right-azimuth-gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 527.0, 287.0, 65.0, 22.0 ],
					"text" : "gate 1 0"
				}
			},
			{
				"box" : {
					"id" : "right-playing-values",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 637.0, 287.0, 288.0, 22.0 ],
					"text" : "pak 0 -90. 0 -82."
				}
			},
			{
				"box" : {
					"id" : "right-playing-condition",
					"maxclass" : "newobj",
					"numinlets" : 4,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 637.0, 327.0, 231.0, 22.0 ],
					"text" : "expr $i1 && $i3 && $f2 >= $f4"
				}
			},
			{
				"box" : {
					"id" : "right-playing-change",
					"maxclass" : "newobj",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "int", "int" ],
					"patching_rect" : [ 637.0, 366.0, 55.0, 22.0 ],
					"text" : "change"
				}
			},
			{
				"box" : {
					"id" : "right-azimuth-out",
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 527.0, 432.0, 30.0, 30.0 ],
					"index" : 4,
					"comment" : "right azimuth"
				}
			},
			{
				"box" : {
					"id" : "right-playing-out",
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 637.0, 432.0, 30.0, 30.0 ],
					"index" : 5,
					"comment" : "right playing"
				}
			},
			{
				"box" : {
					"id" : "left-elevation-gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 381.0, 366.0, 66.0, 22.0 ],
					"text" : "gate 1 0"
				}
			},
			{
				"box" : {
					"id" : "left-elevation-out",
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 381.0, 432.0, 30.0, 30.0 ],
					"index" : 3,
					"comment" : "left elevation"
				}
			},
			{
				"box" : {
					"id" : "right-elevation-gate",
					"maxclass" : "newobj",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 872.0, 366.0, 66.0, 22.0 ],
					"text" : "gate 1 0"
				}
			},
			{
				"box" : {
					"id" : "right-elevation-out",
					"maxclass" : "outlet",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 872.0, 432.0, 30.0, 30.0 ],
					"index" : 6,
					"comment" : "right elevation"
				}
			},
			{
				"box" : {
					"id" : "layout-shared",
					"maxclass" : "panel",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 18.0, 12.0, 970.0, 112.0 ],
					"background" : 1,
					"ignoreclick" : 1,
					"rounded" : 10,
					"border" : 1,
					"bordercolor" : [ 0.46, 0.47, 0.5, 0.45 ],
					"bgfillcolor" : {
						"type" : "color",
						"color" : [ 0.46, 0.47, 0.5, 0.1 ]
					}
				}
			},
			{
				"box" : {
					"id" : "layout-left",
					"maxclass" : "panel",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 18.0, 140.0, 468.0, 339.0 ],
					"background" : 1,
					"ignoreclick" : 1,
					"rounded" : 10,
					"border" : 1,
					"bordercolor" : [ 0.18, 0.43, 0.66, 0.45 ],
					"bgfillcolor" : {
						"type" : "color",
						"color" : [ 0.18, 0.43, 0.66, 0.1 ]
					}
				}
			},
			{
				"box" : {
					"id" : "layout-left-az-out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 74.0, 438.0, 67.0, 23.0 ],
					"text" : "AZIMUTH",
					"fontsize" : 12.0,
					"fontface" : 0
				}
			},
			{
				"box" : {
					"id" : "layout-left-play-out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 185.0, 438.0, 81.0, 23.0 ],
					"text" : "PLAYING",
					"fontsize" : 12.0,
					"fontface" : 0
				}
			},
			{
				"box" : {
					"id" : "layout-left-el-out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 418.0, 438.0, 81.0, 23.0 ],
					"text" : "ELEVATION",
					"fontsize" : 12.0,
					"fontface" : 0
				}
			},
			{
				"box" : {
					"id" : "layout-right",
					"maxclass" : "panel",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 509.0, 140.0, 468.0, 339.0 ],
					"background" : 1,
					"ignoreclick" : 1,
					"rounded" : 10,
					"border" : 1,
					"bordercolor" : [ 0.16, 0.5, 0.41, 0.45 ],
					"bgfillcolor" : {
						"type" : "color",
						"color" : [ 0.16, 0.5, 0.41, 0.1 ]
					}
				}
			},
			{
				"box" : {
					"id" : "layout-right-az-out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 565.0, 438.0, 67.0, 23.0 ],
					"text" : "AZIMUTH",
					"fontsize" : 12.0,
					"fontface" : 0
				}
			},
			{
				"box" : {
					"id" : "layout-right-play-out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 676.0, 438.0, 81.0, 23.0 ],
					"text" : "PLAYING",
					"fontsize" : 12.0,
					"fontface" : 0
				}
			},
			{
				"box" : {
					"id" : "layout-right-el-out",
					"maxclass" : "comment",
					"numinlets" : 1,
					"numoutlets" : 0,
					"patching_rect" : [ 909.0, 438.0, 81.0, 23.0 ],
					"text" : "ELEVATION",
					"fontsize" : 12.0,
					"fontface" : 0
				}
			}
		],
		"lines" : [
			{
				"patchline" : {
					"source" : [ "left-azimuth", 0 ],
					"destination" : [ "left-azimuth-gate", 1 ],
					"midpoints" : [ 43.0, 262.0, 93.0, 262.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-azimuth-valid", 0 ],
					"destination" : [ "left-azimuth-gate", 0 ],
					"midpoints" : [ 115.0, 254.0, 43.0, 254.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-azimuth-gate", 0 ],
					"destination" : [ "left-azimuth-out", 0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "body", 0 ],
					"destination" : [ "left-playing-values", 0 ],
					"midpoints" : [ 42.0, 133.0, 139.0, 133.0, 139.0, 270.0, 153.0, 270.0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-elevation", 0 ],
					"destination" : [ "left-playing-values", 1 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-elevation-valid", 0 ],
					"destination" : [ "left-playing-values", 2 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "threshold", 0 ],
					"destination" : [ "left-playing-values", 3 ],
					"midpoints" : [ 181.0, 127.0, 441.0, 127.0, 441.0, 270.0, 427.0, 270.0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-playing-values", 0 ],
					"destination" : [ "left-playing-condition", 0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-playing-condition", 0 ],
					"destination" : [ "left-playing-change", 0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-playing-change", 0 ],
					"destination" : [ "left-playing-out", 0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-azimuth", 0 ],
					"destination" : [ "right-azimuth-gate", 1 ],
					"midpoints" : [ 534.0, 262.0, 584.0, 262.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-azimuth-valid", 0 ],
					"destination" : [ "right-azimuth-gate", 0 ],
					"midpoints" : [ 606.0, 254.0, 534.0, 254.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-azimuth-gate", 0 ],
					"destination" : [ "right-azimuth-out", 0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "body", 0 ],
					"destination" : [ "right-playing-values", 0 ],
					"midpoints" : [ 42.0, 133.0, 630.0, 133.0, 630.0, 270.0, 644.0, 270.0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-elevation", 0 ],
					"destination" : [ "right-playing-values", 1 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-elevation-valid", 0 ],
					"destination" : [ "right-playing-values", 2 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "threshold", 0 ],
					"destination" : [ "right-playing-values", 3 ],
					"midpoints" : [ 181.0, 127.0, 932.0, 127.0, 932.0, 270.0, 918.0, 270.0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-playing-values", 0 ],
					"destination" : [ "right-playing-condition", 0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-playing-condition", 0 ],
					"destination" : [ "right-playing-change", 0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-playing-change", 0 ],
					"destination" : [ "right-playing-out", 0 ],
					"color" : [ 0.43, 0.34, 0.6, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-elevation", 0 ],
					"destination" : [ "left-elevation-gate", 1 ],
					"midpoints" : [ 207.0, 248.0, 453.0, 248.0, 453.0, 355.0, 439.0, 355.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-elevation-valid", 0 ],
					"destination" : [ "left-elevation-gate", 0 ],
					"midpoints" : [ 319.0, 253.0, 386.0, 253.0, 386.0, 353.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "left-elevation-gate", 0 ],
					"destination" : [ "left-elevation-out", 0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-elevation", 0 ],
					"destination" : [ "right-elevation-gate", 1 ],
					"midpoints" : [ 698.0, 248.0, 944.0, 248.0, 944.0, 355.0, 930.0, 355.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-elevation-valid", 0 ],
					"destination" : [ "right-elevation-gate", 0 ],
					"midpoints" : [ 810.0, 253.0, 877.0, 253.0, 877.0, 353.0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			},
			{
				"patchline" : {
					"source" : [ "right-elevation-gate", 0 ],
					"destination" : [ "right-elevation-out", 0 ],
					"color" : [ 0.18, 0.43, 0.66, 0.92 ]
				}
			}
		]
	}
}
