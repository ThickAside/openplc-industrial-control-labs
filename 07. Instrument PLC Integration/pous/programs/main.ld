PROGRAM main
  VAR
    Level_mA : REAL := 8.0;
    Temperature_mA : REAL := 12.0;
    Level_percent : REAL := 0.0;
    Temperature_C : REAL := 0.0;
    Level_Offset : REAL;
    Level_Fraction : REAL;
    Temp_Offset : REAL;
    Temp_Fraction : REAL;
    ValvePositionCmd : REAL := 25.0;
    Valve_mA : REAL := 0.0;
    Valve_Fraction : REAL := 0.0;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10",
      "comment": "",
      "defaultBounds": [
        281.59999999999997,
        97
      ],
      "reactFlowViewport": [
        281.59999999999997,
        97
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "831250",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
          "type": "block",
          "position": {
            "x": 88.6,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 88.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 88.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 88.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 164.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 164.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 88.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 88.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 88.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 164.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 164.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 88.6,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 164.2,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "9451243",
            "variant": {
              "name": "SUB",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Level_mA",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "4"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Level_Offset",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10",
          "type": "powerRail",
          "position": {
            "x": 281.59999999999997,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 281.59999999999997,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 281.59999999999997,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 281.59999999999997,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "1403248",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_018d2fce-1aad-491c-9f95-6468c46c7452",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 76.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 76.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 76.6,
                "y": 54
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "9756665",
            "variable": {
              "id": "",
              "name": "Level_mA",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_58ceeb88-311a-4359-aaff-4a9a43e49bbe",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 76.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 76.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 62.599999999999994,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 76.6,
                "y": 72
              },
              "relPosition": {
                "x": 62.599999999999994,
                "y": 9
              }
            },
            "numericId": "4946284",
            "variable": {
              "name": "4"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_14c1d270-3247-46d6-adb0-769032487bfa",
          "type": "variable",
          "position": {
            "x": 176.2,
            "y": 45
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 176.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 176.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 176.2,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "6993107",
            "variable": {
              "id": "",
              "name": "Level_Offset",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10_BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880__left-rail_EN",
          "source": "left-rail-rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10",
          "target": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880_right-rail-rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10__ENO_right-rail",
          "source": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
          "target": "right-rail-rung_main_f526d70d-e3e2-4f9e-a266-e275183e8c10",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_018d2fce-1aad-491c-9f95-6468c46c7452_BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880__output_IN1",
          "source": "VARIABLE_018d2fce-1aad-491c-9f95-6468c46c7452",
          "target": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_58ceeb88-311a-4359-aaff-4a9a43e49bbe_BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880__output_IN2",
          "source": "VARIABLE_58ceeb88-311a-4359-aaff-4a9a43e49bbe",
          "target": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880_VARIABLE_14c1d270-3247-46d6-adb0-769032487bfa__OUT_input",
          "source": "BLOCK_8ee950d1-aeb1-4fde-8650-bdaa0a030880",
          "target": "VARIABLE_14c1d270-3247-46d6-adb0-769032487bfa",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
      "comment": "",
      "defaultBounds": [
        324.79999999999995,
        97
      ],
      "reactFlowViewport": [
        324.79999999999995,
        97
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "5943615",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
          "type": "block",
          "position": {
            "x": 117.39999999999999,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 193,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 193,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 117.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 193,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 193,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 117.39999999999999,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 193,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "4283498",
            "variant": {
              "name": "DIV",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Level_Offset",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "16"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Level_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "type": "powerRail",
          "position": {
            "x": 324.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 324.79999999999995,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 324.79999999999995,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 324.79999999999995,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5958997",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_315120b5-ded5-4f4c-a462-d02d5760794a",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 105.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 91.39999999999999,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 105.39999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 91.39999999999999,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 105.39999999999999,
                "y": 54
              },
              "relPosition": {
                "x": 91.39999999999999,
                "y": 9
              }
            },
            "numericId": "8365542",
            "variable": {
              "id": "",
              "name": "Level_Offset",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_08e4605d-c1e5-415d-a2e5-7b7e2b06e9c4",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 91.39999999999999,
          "height": 18,
          "measured": {
            "width": 91.39999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 105.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 91.39999999999999,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 105.39999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 91.39999999999999,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 105.39999999999999,
                "y": 72
              },
              "relPosition": {
                "x": 91.39999999999999,
                "y": 9
              }
            },
            "numericId": "4828225",
            "variable": {
              "name": "16"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ea01f277-0d6c-4ff3-a949-2983ff5f00e4",
          "type": "variable",
          "position": {
            "x": 205,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 205,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 205,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 205,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9763393",
            "variable": {
              "id": "",
              "name": "Level_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c_BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1__left-rail_EN",
          "source": "left-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "target": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1_right-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c__ENO_right-rail",
          "source": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
          "target": "right-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_315120b5-ded5-4f4c-a462-d02d5760794a_BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1__output_IN1",
          "source": "VARIABLE_315120b5-ded5-4f4c-a462-d02d5760794a",
          "target": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_08e4605d-c1e5-415d-a2e5-7b7e2b06e9c4_BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1__output_IN2",
          "source": "VARIABLE_08e4605d-c1e5-415d-a2e5-7b7e2b06e9c4",
          "target": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1_VARIABLE_ea01f277-0d6c-4ff3-a949-2983ff5f00e4__OUT_input",
          "source": "BLOCK_f6a6133f-1250-4ff2-99ee-d3c86660b6d1",
          "target": "VARIABLE_ea01f277-0d6c-4ff3-a949-2983ff5f00e4",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
      "comment": "",
      "defaultBounds": [
        332,
        97
      ],
      "reactFlowViewport": [
        332,
        97
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "6769061",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
          "type": "block",
          "position": {
            "x": 131.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 131.8,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 207.4,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "7152145",
            "variant": {
              "name": "MUL",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Level_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "100"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Level_percent",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "type": "powerRail",
          "position": {
            "x": 332,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 332,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 332,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 332,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "1167782",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_c8111c3e-fd18-4651-90e6-a0578c907ba3",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 54
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "1339475",
            "variable": {
              "id": "",
              "name": "Level_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_812a5cb5-34e2-4b5c-9f45-0a3dd8d890a8",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 72
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "9189459",
            "variable": {
              "name": "100"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_83e03d84-dc68-4bad-842c-f65c13076e6f",
          "type": "variable",
          "position": {
            "x": 219.4,
            "y": 45
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 219.4,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9677371",
            "variable": {
              "id": "",
              "name": "Level_percent",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23_BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577__left-rail_EN",
          "source": "left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "target": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577_right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23__ENO_right-rail",
          "source": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
          "target": "right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_c8111c3e-fd18-4651-90e6-a0578c907ba3_BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577__output_IN1",
          "source": "VARIABLE_c8111c3e-fd18-4651-90e6-a0578c907ba3",
          "target": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_812a5cb5-34e2-4b5c-9f45-0a3dd8d890a8_BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577__output_IN2",
          "source": "VARIABLE_812a5cb5-34e2-4b5c-9f45-0a3dd8d890a8",
          "target": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577_VARIABLE_83e03d84-dc68-4bad-842c-f65c13076e6f__OUT_input",
          "source": "BLOCK_1d14567d-d697-474f-8aa4-4cd223e85577",
          "target": "VARIABLE_83e03d84-dc68-4bad-842c-f65c13076e6f",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93",
      "comment": "",
      "defaultBounds": [
        317.6,
        97
      ],
      "reactFlowViewport": [
        317.6,
        97
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "9174895",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
          "type": "block",
          "position": {
            "x": 131.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 131.8,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 207.4,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "2314908",
            "variant": {
              "name": "SUB",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Temperature_mA",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "4"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Temp_Offset",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93",
          "type": "powerRail",
          "position": {
            "x": 317.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 317.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 317.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 317.6,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "5927464",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_092e68fb-22e9-41c1-b227-453be744f665",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 54
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "3427646",
            "variable": {
              "id": "",
              "name": "Temperature_mA",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_cf3e7d7c-14be-41e5-a9b3-ba8fe0d719cf",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 72
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "2055205",
            "variable": {
              "name": "4"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_076162e2-9b05-4a7f-a32c-56460bfb4e22",
          "type": "variable",
          "position": {
            "x": 219.4,
            "y": 45
          },
          "width": 84.19999999999999,
          "height": 18,
          "measured": {
            "width": 84.19999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 219.4,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "8972262",
            "variable": {
              "id": "",
              "name": "Temp_Offset",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93_BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d__left-rail_EN",
          "source": "left-rail-rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93",
          "target": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d_right-rail-rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93__ENO_right-rail",
          "source": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
          "target": "right-rail-rung_main_30ef15b6-6da3-4e0f-ae8e-aec2b45dff93",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_092e68fb-22e9-41c1-b227-453be744f665_BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d__output_IN1",
          "source": "VARIABLE_092e68fb-22e9-41c1-b227-453be744f665",
          "target": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_cf3e7d7c-14be-41e5-a9b3-ba8fe0d719cf_BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d__output_IN2",
          "source": "VARIABLE_cf3e7d7c-14be-41e5-a9b3-ba8fe0d719cf",
          "target": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d_VARIABLE_076162e2-9b05-4a7f-a32c-56460bfb4e22__OUT_input",
          "source": "BLOCK_17b9fb44-9674-4d2a-87d3-7e001db1cf9d",
          "target": "VARIABLE_076162e2-9b05-4a7f-a32c-56460bfb4e22",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_c97fd3c4-c65a-434b-bebf-31da1ebd4036",
      "comment": "",
      "defaultBounds": [
        310.4,
        97
      ],
      "reactFlowViewport": [
        310.4,
        97
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "7158177",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
          "type": "block",
          "position": {
            "x": 110.19999999999999,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 110.19999999999999,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 110.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 110.19999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 185.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 185.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 110.19999999999999,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 110.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 110.19999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 185.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 185.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 110.19999999999999,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 185.79999999999998,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "9922851",
            "variant": {
              "name": "DIV",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "16"
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Temp_Offset",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Temp_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "type": "powerRail",
          "position": {
            "x": 310.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 310.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 310.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 310.4,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "7435243",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_b54a0598-dbf9-49b8-9638-f161003bfebd",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 84.19999999999999,
          "height": 18,
          "measured": {
            "width": 84.19999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 98.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 84.19999999999999,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 98.19999999999999,
                  "y": 54
                },
                "relPosition": {
                  "x": 84.19999999999999,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 98.19999999999999,
                "y": 54
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "7398177",
            "variable": {
              "id": "",
              "name": "Temp_Offset",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_b6c181f3-639c-4493-8573-e6ec92593154",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 84.19999999999999,
          "height": 18,
          "measured": {
            "width": 84.19999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 98.19999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 84.19999999999999,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 98.19999999999999,
                  "y": 72
                },
                "relPosition": {
                  "x": 84.19999999999999,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 98.19999999999999,
                "y": 72
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "3380495",
            "variable": {
              "name": "16"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_6ce72b79-7dc9-48ea-a35e-61018525d757",
          "type": "variable",
          "position": {
            "x": 197.79999999999998,
            "y": 45
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 197.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 197.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 197.79999999999998,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4397026",
            "variable": {
              "id": "",
              "name": "Temp_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c_BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4__left-rail_EN",
          "source": "left-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "target": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4_right-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c__ENO_right-rail",
          "source": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
          "target": "right-rail-rung_main_1eff910c-76df-4b48-8aab-e34ef6e57d2c",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_b54a0598-dbf9-49b8-9638-f161003bfebd_BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4__output_IN1",
          "source": "VARIABLE_b54a0598-dbf9-49b8-9638-f161003bfebd",
          "target": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_b6c181f3-639c-4493-8573-e6ec92593154_BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4__output_IN2",
          "source": "VARIABLE_b6c181f3-639c-4493-8573-e6ec92593154",
          "target": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4_VARIABLE_6ce72b79-7dc9-48ea-a35e-61018525d757__OUT_input",
          "source": "BLOCK_b3e3a384-ee4c-4304-9878-3ee8582d36f4",
          "target": "VARIABLE_6ce72b79-7dc9-48ea-a35e-61018525d757",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_b19351da-fcd4-4c02-8437-c812d7b2a734",
      "comment": "",
      "defaultBounds": [
        324.79999999999995,
        97
      ],
      "reactFlowViewport": [
        324.79999999999995,
        97
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "2920374",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
          "type": "block",
          "position": {
            "x": 124.6,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 200.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 200.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 124.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 200.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 200.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 124.6,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 200.2,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "8720596",
            "variant": {
              "name": "MUL",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "100"
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Temp_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Temperature_C",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "type": "powerRail",
          "position": {
            "x": 324.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 324.79999999999995,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 324.79999999999995,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 324.79999999999995,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "4895134",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_2121e5fb-a34a-4fc7-ad95-9eb1a2156a60",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 54
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 112.6,
                "y": 54
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "4991063",
            "variable": {
              "id": "",
              "name": "Temp_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_32e67ee5-4431-41c9-8ecf-584646a1e800",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 112.6,
                  "y": 72
                },
                "relPosition": {
                  "x": 98.6,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 112.6,
                "y": 72
              },
              "relPosition": {
                "x": 98.6,
                "y": 9
              }
            },
            "numericId": "3772231",
            "variable": {
              "name": "100"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_3d51e9ce-f977-48ec-955c-01e9ffede2ee",
          "type": "variable",
          "position": {
            "x": 212.2,
            "y": 45
          },
          "width": 98.6,
          "height": 18,
          "measured": {
            "width": 98.6,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 212.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 212.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 212.2,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10549408",
            "variable": {
              "id": "",
              "name": "Temperature_C",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23_BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6__left-rail_EN",
          "source": "left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "target": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6_right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23__ENO_right-rail",
          "source": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
          "target": "right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_2121e5fb-a34a-4fc7-ad95-9eb1a2156a60_BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6__output_IN1",
          "source": "VARIABLE_2121e5fb-a34a-4fc7-ad95-9eb1a2156a60",
          "target": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_32e67ee5-4431-41c9-8ecf-584646a1e800_BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6__output_IN2",
          "source": "VARIABLE_32e67ee5-4431-41c9-8ecf-584646a1e800",
          "target": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6_VARIABLE_3d51e9ce-f977-48ec-955c-01e9ffede2ee__OUT_input",
          "source": "BLOCK_31d7cb2e-0407-44f4-a3e7-423b777e5aa6",
          "target": "VARIABLE_3d51e9ce-f977-48ec-955c-01e9ffede2ee",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4",
      "comment": "",
      "defaultBounds": [
        353.6,
        97
      ],
      "reactFlowViewport": [
        353.6,
        97
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "4588212",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
          "type": "block",
          "position": {
            "x": 146.2,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 146.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 146.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 146.2,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 221.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 221.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 146.2,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 146.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 146.2,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 221.79999999999998,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 221.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 146.2,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 221.79999999999998,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "1714857",
            "variant": {
              "name": "DIV",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": false
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "ValvePositionCmd",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": true,
                  "initialValue": "25.0"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "100"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "Valve_Fraction",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": true,
                  "initialValue": "0.0"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4",
          "type": "powerRail",
          "position": {
            "x": 353.6,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 353.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 353.6,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 353.6,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "10510799",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_a9c9bb76-34d6-47f9-bad4-211fe1ea0ff6",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 120.19999999999999,
          "height": 18,
          "measured": {
            "width": 120.19999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 134.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 120.19999999999999,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 134.2,
                  "y": 54
                },
                "relPosition": {
                  "x": 120.19999999999999,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 134.2,
                "y": 54
              },
              "relPosition": {
                "x": 120.19999999999999,
                "y": 9
              }
            },
            "numericId": "2476332",
            "variable": {
              "name": "ValvePositionCmd",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": true,
              "initialValue": "25.0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_dce25602-cc87-4eca-9f6e-ece3ca0934f4",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 120.19999999999999,
          "height": 18,
          "measured": {
            "width": 120.19999999999999,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 134.2,
                  "y": 72
                },
                "relPosition": {
                  "x": 120.19999999999999,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 134.2,
                  "y": 72
                },
                "relPosition": {
                  "x": 120.19999999999999,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 134.2,
                "y": 72
              },
              "relPosition": {
                "x": 120.19999999999999,
                "y": 9
              }
            },
            "numericId": "8862416",
            "variable": {
              "name": "100"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_fc1b06b8-884c-411a-8d4d-d01303042e2b",
          "type": "variable",
          "position": {
            "x": 233.79999999999998,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 233.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 233.79999999999998,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 233.79999999999998,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "9090627",
            "variable": {
              "name": "Valve_Fraction",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "location": "",
              "documentation": "",
              "debug": true,
              "initialValue": "0.0"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4_BLOCK_863658f8-2999-4245-9e0e-297058629a3e__left-rail_EN",
          "source": "left-rail-rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4",
          "target": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_863658f8-2999-4245-9e0e-297058629a3e_right-rail-rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4__ENO_right-rail",
          "source": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
          "target": "right-rail-rung_main_01ca7fe6-2aef-421f-8018-545224aad7a4",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_a9c9bb76-34d6-47f9-bad4-211fe1ea0ff6_BLOCK_863658f8-2999-4245-9e0e-297058629a3e__output_IN1",
          "source": "VARIABLE_a9c9bb76-34d6-47f9-bad4-211fe1ea0ff6",
          "target": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_dce25602-cc87-4eca-9f6e-ece3ca0934f4_BLOCK_863658f8-2999-4245-9e0e-297058629a3e__output_IN2",
          "source": "VARIABLE_dce25602-cc87-4eca-9f6e-ece3ca0934f4",
          "target": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_863658f8-2999-4245-9e0e-297058629a3e_VARIABLE_fc1b06b8-884c-411a-8d4d-d01303042e2b__OUT_input",
          "source": "BLOCK_863658f8-2999-4245-9e0e-297058629a3e",
          "target": "VARIABLE_fc1b06b8-884c-411a-8d4d-d01303042e2b",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_22919d29-171b-47c0-91ef-47a1ce6bb445",
      "comment": "",
      "defaultBounds": [
        339.20000000000005,
        97
      ],
      "reactFlowViewport": [
        339.20000000000005,
        97
      ],
      "selectedNodes": [],
      "nodes": [
        {
          "id": "left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "8842709",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
          "type": "block",
          "position": {
            "x": 131.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 131.8,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 207.4,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "5751610",
            "variant": {
              "name": "MUL",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Valve_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Valve_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "16"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "type": "powerRail",
          "position": {
            "x": 339.20000000000005,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 339.20000000000005,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 339.20000000000005,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 339.20000000000005,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "4398970",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_4e159355-bec7-4366-b614-448c9c4ac770",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 54
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "2158715",
            "variable": {
              "id": "",
              "name": "Valve_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_718d147f-cbad-449a-8794-e1a51edc3eb4",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 72
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "5364465",
            "variable": {
              "name": "16"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_044eda43-a939-40ba-802e-25519c4678b2",
          "type": "variable",
          "position": {
            "x": 219.4,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 219.4,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "3224822",
            "variable": {
              "id": "",
              "name": "Valve_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23_BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564__left-rail_EN",
          "source": "left-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "target": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564_right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23__ENO_right-rail",
          "source": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
          "target": "right-rail-rung_main_337cfaa4-b149-49d5-b91e-fb18f9330c23",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_4e159355-bec7-4366-b614-448c9c4ac770_BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564__output_IN1",
          "source": "VARIABLE_4e159355-bec7-4366-b614-448c9c4ac770",
          "target": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_718d147f-cbad-449a-8794-e1a51edc3eb4_BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564__output_IN2",
          "source": "VARIABLE_718d147f-cbad-449a-8794-e1a51edc3eb4",
          "target": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564_VARIABLE_044eda43-a939-40ba-802e-25519c4678b2__OUT_input",
          "source": "BLOCK_2ecd101b-8e53-4f70-b22e-794b1aa3c564",
          "target": "VARIABLE_044eda43-a939-40ba-802e-25519c4678b2",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ]
    },
    {
      "id": "rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3",
      "comment": "",
      "defaultBounds": [
        296,
        97
      ],
      "reactFlowViewport": [
        296,
        97
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3",
          "type": "powerRail",
          "position": {
            "x": 0,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "left-rail",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "right": -3
                }
              }
            ],
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "left-rail",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 20,
                "right": -3
              }
            },
            "numericId": "6715611",
            "variant": "left",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
          "type": "block",
          "position": {
            "x": 131.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "EN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN1",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              },
              {
                "glbPosition": {
                  "x": 131.8,
                  "y": 72
                },
                "relPosition": {
                  "x": 0,
                  "y": 64
                },
                "id": "IN2",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 116,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 36
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 28
                },
                "id": "ENO",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 36,
                  "right": 0
                }
              },
              {
                "glbPosition": {
                  "x": 207.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 46
                },
                "id": "OUT",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "right": 0
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 131.8,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "EN",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 36,
                "left": 0
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 207.4,
                "y": 36
              },
              "relPosition": {
                "x": 75.6,
                "y": 28
              },
              "id": "ENO",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "1757004",
            "variant": {
              "name": "ADD",
              "type": "function",
              "variables": [
                {
                  "name": "EN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ENO",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "OUT",
                  "class": "output",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_NUM"
                  }
                }
              ],
              "documentation": "",
              "extensible": true
            },
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "executionControl": true,
            "lockExecutionControl": true,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "Valve_Fraction",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "4"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "Valve_mA",
                  "type": {
                    "definition": "base-type",
                    "value": "REAL"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 77,
          "measured": {
            "width": 75.6,
            "height": 77
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3",
          "type": "powerRail",
          "position": {
            "x": 296,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 296,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 296,
                  "y": 36
                },
                "relPosition": {
                  "x": 0,
                  "y": 36
                },
                "id": "right-rail",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 20,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 296,
                "y": 36
              },
              "relPosition": {
                "x": 0,
                "y": 36
              },
              "id": "right-rail",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 20,
                "left": -3
              }
            },
            "numericId": "4095783",
            "variant": "right",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 97,
          "measured": {
            "width": 0,
            "height": 97
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ecf74398-90ae-4dc8-b21b-963d534b48af",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 45
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 54
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 54
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "10749773",
            "variable": {
              "id": "",
              "name": "Valve_Fraction",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_4bfb737e-0d06-4657-9bc4-bdf1f105d955",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 63
          },
          "width": 105.80000000000001,
          "height": 18,
          "measured": {
            "width": 105.80000000000001,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "inputHandles": [],
            "outputHandles": [
              {
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "glbPosition": {
                  "x": 119.80000000000001,
                  "y": 72
                },
                "relPosition": {
                  "x": 105.80000000000001,
                  "y": 9
                }
              }
            ],
            "outputConnector": {
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "glbPosition": {
                "x": 119.80000000000001,
                "y": 72
              },
              "relPosition": {
                "x": 105.80000000000001,
                "y": 9
              }
            },
            "numericId": "10494720",
            "variable": {
              "name": "4"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_2d587575-5e4e-4478-b88f-3287683ab802",
          "type": "variable",
          "position": {
            "x": 219.4,
            "y": 45
          },
          "width": 62.599999999999994,
          "height": 18,
          "measured": {
            "width": 62.599999999999994,
            "height": 18
          },
          "data": {
            "handles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "inputHandles": [
              {
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "glbPosition": {
                  "x": 219.4,
                  "y": 54
                },
                "relPosition": {
                  "x": 0,
                  "y": 9
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "glbPosition": {
                "x": 219.4,
                "y": 54
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "4136139",
            "variable": {
              "id": "",
              "name": "Valve_mA",
              "type": {
                "definition": "base-type",
                "value": "REAL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_NUM"
                }
              }
            },
            "draggable": false,
            "selectable": true,
            "deletable": false
          },
          "deletable": false,
          "selectable": true,
          "draggable": false,
          "selected": false,
          "dragging": false
        }
      ],
      "edges": [
        {
          "id": "e_left-rail-rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3_BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07__left-rail_EN",
          "source": "left-rail-rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3",
          "target": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07_right-rail-rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3__ENO_right-rail",
          "source": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
          "target": "right-rail-rung_main_5bc7a49c-a45d-4dc1-947c-c3b7e193f4b3",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_ecf74398-90ae-4dc8-b21b-963d534b48af_BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07__output_IN1",
          "source": "VARIABLE_ecf74398-90ae-4dc8-b21b-963d534b48af",
          "target": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_4bfb737e-0d06-4657-9bc4-bdf1f105d955_BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07__output_IN2",
          "source": "VARIABLE_4bfb737e-0d06-4657-9bc4-bdf1f105d955",
          "target": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07_VARIABLE_2d587575-5e4e-4478-b88f-3287683ab802__OUT_input",
          "source": "BLOCK_cd05ff73-8a5b-4c73-9cac-d8daf2444f07",
          "target": "VARIABLE_2d587575-5e4e-4478-b88f-3287683ab802",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    }
  ]
}
END_PROGRAM