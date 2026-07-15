{
	"patcher" : 	{
		"fileversion" : 1,
		"appversion" : 		{
			"major" : 8,
			"minor" : 6,
			"revision" : 4,
			"architecture" : "x64",
			"modernui" : 1
		}
,
		"classnamespace" : "box",
		"rect" : [ 100.0, 100.0, 900.0, 650.0 ],
		"bglocked" : 0,
		"openinpresentation" : 1,
		"default_fontsize" : 12.0,
		"default_fontface" : 0,
		"default_fontname" : "Arial",
		"gridonopen" : 1,
		"gridsize" : [ 15.0, 15.0 ],
		"gridsnaponopen" : 1,
		"objectsnaponopen" : 1,
		"statusbarvisible" : 2,
		"toolbarvisible" : 1,
		"lefttoolbarpinned" : 0,
		"toptoolbarpinned" : 0,
		"righttoolbarpinned" : 0,
		"bottomtoolbarpinned" : 0,
		"toolbars_unpinned_last_save" : 0,
		"tallnewobj" : 0,
		"boxanimatetime" : 200,
		"enablehscroll" : 1,
		"enablevscroll" : 1,
		"devicewidth" : 0.0,
		"description" : "",
		"digest" : "",
		"tags" : "",
		"style" : "",
		"subpatcher_template" : "",
		"assistshowspatchername" : 0,
		"boxes" : [
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "notein",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "int", "int", "int" ],
					"patching_rect" : [ 50.0, 50.0, 50.0, 22.0 ],
					"id" : "obj-1"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "pack 0 0",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 50.0, 100.0, 60.0, 22.0 ],
					"id" : "obj-2"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "js scaleProcessor.js",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "" ],
					"patching_rect" : [ 50.0, 150.0, 130.0, 22.0 ],
					"id" : "obj-3"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "unpack 0 0",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "int", "int" ],
					"patching_rect" : [ 50.0, 220.0, 70.0, 22.0 ],
					"id" : "obj-4"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "noteout",
					"numinlets" : 3,
					"numoutlets" : 0,
					"patching_rect" : [ 50.0, 270.0, 52.0, 22.0 ],
					"id" : "obj-5"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "live.numbox",
					"annotation" : "Root note: 0=C, 1=C#, ..., 11=B",
					"numinlets" : 1,
					"numoutlets" : 2,
					"outlettype" : [ "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 250.0, 50.0, 44.0, 15.0 ],
					"presentation_rect" : [ 20.0, 20.0, 44.0, 15.0 ],
					"id" : "obj-6"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "prepend setRoot",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 310.0, 50.0, 95.0, 22.0 ],
					"id" : "obj-7"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "live.menu",
					"annotation" : "Select scale",
					"numinlets" : 1,
					"numoutlets" : 3,
					"outlettype" : [ "", "", "float" ],
					"parameter_enable" : 1,
					"patching_rect" : [ 250.0, 100.0, 110.0, 15.0 ],
					"presentation_rect" : [ 80.0, 20.0, 110.0, 15.0 ],
					"items" : [ "major", ",", "minor", ",", "dorian", ",", "phrygian", ",", "lydian", ",", "mixolydian", ",", "minorPentatonic", ",", "majorPentatonic", ",", "blues", ",", "chromatic" ],
					"id" : "obj-8"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "prepend setScale",
					"numinlets" : 1,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 380.0, 100.0, 98.0, 22.0 ],
					"id" : "obj-9"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "newobj",
					"text" : "zl group 12",
					"numinlets" : 2,
					"numoutlets" : 2,
					"outlettype" : [ "", "" ],
					"patching_rect" : [ 450.0, 150.0, 70.0, 22.0 ],
					"id" : "obj-10"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "live.grid",
					"annotation" : "Visual keyboard (one octave)",
					"numinlets" : 2,
					"numoutlets" : 6,
					"outlettype" : [ "", "", "", "", "", "" ],
					"parameter_enable" : 1,
					"rows" : 1,
					"columns" : 12,
					"matrixmode" : 1,
					"patching_rect" : [ 450.0, 200.0, 260.0, 24.0 ],
					"presentation_rect" : [ 20.0, 50.0, 260.0, 24.0 ],
					"id" : "obj-11"
				}

			}
,
			{
				"box" : 				{
					"maxclass" : "message",
					"text" : "set C major",
					"numinlets" : 2,
					"numoutlets" : 1,
					"outlettype" : [ "" ],
					"patching_rect" : [ 450.0, 280.0, 160.0, 22.0 ],
					"presentation_rect" : [ 20.0, 90.0, 160.0, 22.0 ],
					"id" : "obj-12"
				}

			}
		],
		"lines" : [
			{
				"patchline" : 				{
					"source" : [ "obj-1", 0 ],
					"destination" : [ "obj-2", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-1", 1 ],
					"destination" : [ "obj-2", 1 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-2", 0 ],
					"destination" : [ "obj-3", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-3", 0 ],
					"destination" : [ "obj-4", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-4", 0 ],
					"destination" : [ "obj-5", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-4", 1 ],
					"destination" : [ "obj-5", 1 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-6", 0 ],
					"destination" : [ "obj-7", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-7", 0 ],
					"destination" : [ "obj-3", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-8", 1 ],
					"destination" : [ "obj-9", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-9", 0 ],
					"destination" : [ "obj-3", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-3", 2 ],
					"destination" : [ "obj-10", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-10", 0 ],
					"destination" : [ "obj-11", 0 ]
				}

			}
,
			{
				"patchline" : 				{
					"source" : [ "obj-3", 1 ],
					"destination" : [ "obj-12", 0 ]
				}

			}
		]
	}
}
