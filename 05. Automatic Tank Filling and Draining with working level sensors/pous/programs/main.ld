PROGRAM main
  VAR
    SystemState : INT := 0;
    StartPB : BOOL;
    StopHealthy : BOOL := True;
    EStopHealthy : BOOL := True;
    InletValve : BOOL;
    DrainValve : BOOL;
    ResetPB : BOOL;
    HighLevel : BOOL;
    LowLevel : BOOL;
    RequestInlet : BOOL;
    RequestDrain : BOOL;
    DrainToInlet : BOOL;
    RequestReset : BOOL;
    IdleState : BOOL;
    RequestIdle : BOOL;
    TankLevel : INT := 0;
    OneSecPulse : BOOL := False;
    SimTimer : TON;
  END_VAR

{
  "name": "main",
  "rungs": [
    {
      "id": "rung_main_811068bb-bea3-48e4-8b0a-6844b2621565",
      "comment": "AnyState to Fault State (ANY - 90)",
      "defaultBounds": [
        350.2,
        130
      ],
      "reactFlowViewport": [
        350.2,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_811068bb-bea3-48e4-8b0a-6844b2621565",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "3687862",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73",
          "type": "parallel",
          "position": {
            "x": 0,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-top",
                "position": "top",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 0,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-down",
                "position": "bottom",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "10306866",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input-top",
              "position": "top",
              "type": "target",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 0,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-down",
              "position": "bottom",
              "type": "source",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelCloseReference": "PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55",
            "type": "open",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 0,
          "measured": {
            "width": 0,
            "height": 0
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_7a4d0e83-22a6-48a6-a235-1faf0cd35c28",
          "type": "contact",
          "position": {
            "x": 48.599999999999994,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 48.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 70.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 48.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 70.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 48.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 70.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5486796",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_db71eda3-e650-41da-b4ef-7d9d719136f1",
          "type": "contact",
          "position": {
            "x": 52.199999999999996,
            "y": 101
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 52.199999999999996,
                  "y": 108
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 74.19999999999999,
                  "y": 108
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 52.199999999999996,
                  "y": 108
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 74.19999999999999,
                  "y": 108
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 52.199999999999996,
                "y": 108
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 74.19999999999999,
                "y": 108
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3136378",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55",
          "type": "parallel",
          "position": {
            "x": 118.39999999999999,
            "y": 47
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              },
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "left": 3
                }
              },
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "input-down",
                "position": "bottom",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "bottom": 1
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-right",
                "position": "right",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "visibility": "hidden",
                  "right": 3
                }
              },
              {
                "glbPosition": {
                  "x": 118.39999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 0
                },
                "id": "output-top",
                "position": "top",
                "type": "source",
                "isConnectable": false,
                "style": {
                  "top": 1
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 118.39999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input",
              "position": "left",
              "type": "target",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "left": 3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 118.39999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-right",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "visibility": "hidden",
                "right": 3
              }
            },
            "numericId": "6973097",
            "parallelInputConnector": {
              "glbPosition": {
                "x": 118.39999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "input-down",
              "position": "bottom",
              "type": "target",
              "isConnectable": false,
              "style": {
                "bottom": 1
              }
            },
            "parallelOutputConnector": {
              "glbPosition": {
                "x": 118.39999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 0
              },
              "id": "output-top",
              "position": "top",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 1
              }
            },
            "parallelOpenReference": "PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73",
            "type": "close",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "draggable": false,
            "selectable": false,
            "deletable": false
          },
          "width": 0,
          "height": 0,
          "measured": {
            "width": 0,
            "height": 0
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
          "type": "block",
          "position": {
            "x": 170.99999999999997,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 170.99999999999997,
                  "y": 47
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
                  "x": 170.99999999999997,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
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
                  "x": 239.99999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 239.99999999999997,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 170.99999999999997,
                  "y": 47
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
                  "x": 170.99999999999997,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 239.99999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 239.99999999999997,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                "x": 170.99999999999997,
                "y": 47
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
                "x": 239.99999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 69,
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
            "numericId": "1413769",
            "variant": {
              "name": "MOVE",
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
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "90"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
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
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_811068bb-bea3-48e4-8b0a-6844b2621565",
          "type": "powerRail",
          "position": {
            "x": 350.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 350.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 350.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 350.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "7141994",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_1e99981e-86e9-4aaa-8857-d1a54059ac43",
          "type": "variable",
          "position": {
            "x": 132.39999999999998,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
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
                  "x": 158.99999999999997,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                  "x": 158.99999999999997,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                "x": 158.99999999999997,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "2209267",
            "variable": {
              "name": "90"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "VARIABLE_cd144be5-59e4-4ecf-ad5c-5ce90987afa9",
          "type": "variable",
          "position": {
            "x": 251.99999999999997,
            "y": 56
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
                  "x": 251.99999999999997,
                  "y": 65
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
                  "x": 251.99999999999997,
                  "y": 65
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
                "x": 251.99999999999997,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "5445767",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "e_left-rail-rung_main_811068bb-bea3-48e4-8b0a-6844b2621565_PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73__left-rail_input",
          "source": "left-rail-rung_main_811068bb-bea3-48e4-8b0a-6844b2621565",
          "target": "PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73_CONTACT_7a4d0e83-22a6-48a6-a235-1faf0cd35c28__output-right_input",
          "source": "PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73",
          "target": "CONTACT_7a4d0e83-22a6-48a6-a235-1faf0cd35c28",
          "sourceHandle": "output-right",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_7a4d0e83-22a6-48a6-a235-1faf0cd35c28_PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55__output_input",
          "source": "CONTACT_7a4d0e83-22a6-48a6-a235-1faf0cd35c28",
          "target": "PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73_CONTACT_db71eda3-e650-41da-b4ef-7d9d719136f1__output-down_input",
          "source": "PARALLEL_OPEN_aaa243db-1770-45fe-9968-19c3696bbb73",
          "target": "CONTACT_db71eda3-e650-41da-b4ef-7d9d719136f1",
          "sourceHandle": "output-down",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_db71eda3-e650-41da-b4ef-7d9d719136f1_PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55__output_input-down",
          "source": "CONTACT_db71eda3-e650-41da-b4ef-7d9d719136f1",
          "target": "PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55",
          "sourceHandle": "output",
          "targetHandle": "input-down"
        },
        {
          "id": "e_PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55_BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58__output-right_EN",
          "source": "PARALLEL_CLOSE_a35d1cf3-31ea-49a0-bb5b-69310bfe1b55",
          "target": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
          "sourceHandle": "output-right",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58_right-rail-rung_main_811068bb-bea3-48e4-8b0a-6844b2621565__ENO_right-rail",
          "source": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
          "target": "right-rail-rung_main_811068bb-bea3-48e4-8b0a-6844b2621565",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_1e99981e-86e9-4aaa-8857-d1a54059ac43_BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58__output_IN",
          "source": "VARIABLE_1e99981e-86e9-4aaa-8857-d1a54059ac43",
          "target": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58_VARIABLE_cd144be5-59e4-4ecf-ad5c-5ce90987afa9__OUT_input",
          "source": "BLOCK_239f44b6-1631-4eb9-ae60-1dd4ef4ddd58",
          "target": "VARIABLE_cd144be5-59e4-4ecf-ad5c-5ce90987afa9",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_0de31e5e-70e3-403a-9628-b475ecda2938",
      "comment": "",
      "defaultBounds": [
        381.2,
        95.2
      ],
      "reactFlowViewport": [
        381.2,
        95.2
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_0de31e5e-70e3-403a-9628-b475ecda2938",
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
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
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
            "numericId": "9493552",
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
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_b00d71fa-5ce9-492c-bc1d-7b57d3f7036e",
          "type": "contact",
          "position": {
            "x": 40.599999999999994,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "negated",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 40.599999999999994,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 62.599999999999994,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8134614",
            "variable": {
              "id": "56dd8df7-aa14-4132-b85e-36db388ea787",
              "name": "OneSecPulse",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
          "type": "block",
          "position": {
            "x": 163,
            "y": 24.200000000000003
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 163,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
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
                  "x": 163,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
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
                  "x": 225.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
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
                  "x": 225.4,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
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
                  "x": 163,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 28
                },
                "id": "IN",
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
                  "x": 163,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "PT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 225.4,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 28
                },
                "id": "Q",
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
                  "x": 225.4,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 62.400000000000006,
                  "y": 46
                },
                "id": "ET",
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
                "x": 163,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 28
              },
              "id": "IN",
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
                "x": 225.4,
                "y": 52.2
              },
              "relPosition": {
                "x": 62.400000000000006,
                "y": 28
              },
              "id": "Q",
              "position": "right",
              "type": "source",
              "isConnectable": false,
              "style": {
                "top": 36,
                "right": 0
              }
            },
            "numericId": "2675267",
            "variant": {
              "name": "TON",
              "type": "function-block",
              "variables": [
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "PT",
                  "class": "input",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                },
                {
                  "name": "Q",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "ET",
                  "class": "output",
                  "type": {
                    "definition": "base-type",
                    "value": "TIME"
                  }
                }
              ],
              "documentation": "The on-delay timer can be used to delay setting an output true, for fixed period after an input becomes true.",
              "extensible": false
            },
            "variable": {
              "id": "6b87dad2-a030-472f-9b10-0d12c1b1b4ad",
              "name": "SimTimer",
              "type": {
                "definition": "derived",
                "value": "TON"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "executionControl": false,
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "PT",
                "type": "input",
                "variable": {
                  "name": "T#1s"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 62.400000000000006,
          "height": 59,
          "measured": {
            "width": 62.400000000000006,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_1a98cae8-ca7b-43a5-8ba4-a9d2c3dc2954",
          "type": "coil",
          "position": {
            "x": 318.6,
            "y": 45.2
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 318.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 340.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 318.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 340.6,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 318.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 340.6,
                "y": 52.2
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9776665",
            "variable": {
              "id": "",
              "name": "OneSecPulse",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_0de31e5e-70e3-403a-9628-b475ecda2938",
          "type": "powerRail",
          "position": {
            "x": 381.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 381.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                  "x": 381.2,
                  "y": 52.2
                },
                "relPosition": {
                  "x": 0,
                  "y": 52.2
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
                "x": 381.2,
                "y": 52.2
              },
              "relPosition": {
                "x": 0,
                "y": 52.2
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
            "numericId": "9151816",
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
          "height": 95.2,
          "measured": {
            "width": 0,
            "height": 95.2
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_56653f28-e15b-4157-ad65-2cd0b1f61c5d",
          "type": "variable",
          "position": {
            "x": 117.2,
            "y": 61.2
          },
          "width": 33.8,
          "height": 18,
          "measured": {
            "width": 33.8,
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
                  "x": 151,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 33.8,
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
                  "x": 151,
                  "y": 70.2
                },
                "relPosition": {
                  "x": 33.8,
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
                "x": 151,
                "y": 70.2
              },
              "relPosition": {
                "x": 33.8,
                "y": 9
              }
            },
            "numericId": "3567892",
            "variable": {
              "name": "T#1s"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
              "handleId": "PT",
              "variableType": {
                "name": "PT",
                "class": "input",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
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
          "id": "VARIABLE_c1137272-7b8c-492a-8991-e674c9a02cb5",
          "type": "variable",
          "position": {
            "x": 237.4,
            "y": 61.2
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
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
                  "x": 237.4,
                  "y": 70.2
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
                  "x": 237.4,
                  "y": 70.2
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
                "x": 237.4,
                "y": 70.2
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "5033303",
            "variable": {
              "name": ""
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
              "handleId": "ET",
              "variableType": {
                "name": "ET",
                "class": "output",
                "type": {
                  "definition": "base-type",
                  "value": "TIME"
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
          "id": "e_left-rail-rung_main_0de31e5e-70e3-403a-9628-b475ecda2938_CONTACT_b00d71fa-5ce9-492c-bc1d-7b57d3f7036e__left-rail_input",
          "source": "left-rail-rung_main_0de31e5e-70e3-403a-9628-b475ecda2938",
          "target": "CONTACT_b00d71fa-5ce9-492c-bc1d-7b57d3f7036e",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_b00d71fa-5ce9-492c-bc1d-7b57d3f7036e_BLOCK_909972de-4f5b-4304-b530-53fc84e99e56__output_IN",
          "source": "CONTACT_b00d71fa-5ce9-492c-bc1d-7b57d3f7036e",
          "target": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_909972de-4f5b-4304-b530-53fc84e99e56_COIL_1a98cae8-ca7b-43a5-8ba4-a9d2c3dc2954__Q_input",
          "source": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
          "target": "COIL_1a98cae8-ca7b-43a5-8ba4-a9d2c3dc2954",
          "sourceHandle": "Q",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_1a98cae8-ca7b-43a5-8ba4-a9d2c3dc2954_right-rail-rung_main_0de31e5e-70e3-403a-9628-b475ecda2938__output_right-rail",
          "source": "COIL_1a98cae8-ca7b-43a5-8ba4-a9d2c3dc2954",
          "target": "right-rail-rung_main_0de31e5e-70e3-403a-9628-b475ecda2938",
          "sourceHandle": "output",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_56653f28-e15b-4157-ad65-2cd0b1f61c5d_BLOCK_909972de-4f5b-4304-b530-53fc84e99e56__output_PT",
          "source": "VARIABLE_56653f28-e15b-4157-ad65-2cd0b1f61c5d",
          "target": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
          "sourceHandle": "output",
          "targetHandle": "PT"
        },
        {
          "id": "e_BLOCK_909972de-4f5b-4304-b530-53fc84e99e56_VARIABLE_c1137272-7b8c-492a-8991-e674c9a02cb5__ET_input",
          "source": "BLOCK_909972de-4f5b-4304-b530-53fc84e99e56",
          "target": "VARIABLE_c1137272-7b8c-492a-8991-e674c9a02cb5",
          "sourceHandle": "ET",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74",
      "comment": "Check Idle, RequestInlet",
      "defaultBounds": [
        322.2,
        130
      ],
      "reactFlowViewport": [
        322.2,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74",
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
            "numericId": "7008909",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
            "numericId": "4636143",
            "variant": {
              "name": "EQ",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "0"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74",
          "type": "powerRail",
          "position": {
            "x": 322.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 322.2,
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
              {
                "glbPosition": {
                  "x": 322.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 322.2,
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
              {
                "glbPosition": {
                  "x": 322.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 322.2,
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
            "numericId": "8834165",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_cbd1b963-b259-4912-ba21-95ac86e8bad4",
          "type": "coil",
          "position": {
            "x": 255.99999999999997,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 255.99999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 278,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 255.99999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 278,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 255.99999999999997,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 278,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5777604",
            "variable": {
              "id": "",
              "name": "RequestInlet",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_e3ed2ebb-2499-4462-bfd5-bb4b593b5804",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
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
                  "y": 87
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
                  "y": 87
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
                "y": 87
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "1025222",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_d20f3a75-dc2b-4de4-b969-ccc07cdc7997",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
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
                  "y": 105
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
                  "y": 105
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
                "y": 105
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "4283662",
            "variable": {
              "name": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b__left-rail_EN",
          "source": "left-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74",
          "target": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b_right-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74__ENO_right-rail",
          "source": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
          "target": "right-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b_COIL_cbd1b963-b259-4912-ba21-95ac86e8bad4__OUT_input",
          "source": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
          "target": "COIL_cbd1b963-b259-4912-ba21-95ac86e8bad4",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_cbd1b963-b259-4912-ba21-95ac86e8bad4_right-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74__output_branch_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b_OUT",
          "source": "COIL_cbd1b963-b259-4912-ba21-95ac86e8bad4",
          "target": "right-rail-rung_main_2a281e63-d861-4b8f-94dd-8c80a5ef0a74",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b_OUT"
        },
        {
          "id": "e_VARIABLE_e3ed2ebb-2499-4462-bfd5-bb4b593b5804_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b__output_IN1",
          "source": "VARIABLE_e3ed2ebb-2499-4462-bfd5-bb4b593b5804",
          "target": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_d20f3a75-dc2b-4de4-b969-ccc07cdc7997_BLOCK_a1f81f01-b760-4209-9805-be99154cf17b__output_IN2",
          "source": "VARIABLE_d20f3a75-dc2b-4de4-b969-ccc07cdc7997",
          "target": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_a1f81f01-b760-4209-9805-be99154cf17b",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "COIL_cbd1b963-b259-4912-ba21-95ac86e8bad4"
          ]
        }
      ]
    },
    {
      "id": "rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467",
      "comment": "Idle to Filling",
      "defaultBounds": [
        630.1999999999999,
        90
      ],
      "reactFlowViewport": [
        630.1999999999999,
        90
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "1103812",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_494c7922-d81c-48df-918d-f7e71d4bd794",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8245438",
            "variable": {
              "id": "",
              "name": "RequestInlet",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_ed18e68d-ef04-4ffb-9ae5-0abada78959f",
          "type": "contact",
          "position": {
            "x": 136.6,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 136.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 158.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "4436554",
            "variable": {
              "id": "",
              "name": "StartPB",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_9dddbcf6-120b-45eb-9c44-e8140e718153",
          "type": "contact",
          "position": {
            "x": 225.4,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 225.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 247.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 225.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 247.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 225.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 247.4,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6969671",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_052309ff-de60-4ed2-96fd-be824ec2cabe",
          "type": "contact",
          "position": {
            "x": 332.2,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 332.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 354.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 332.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 354.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 332.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 354.2,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3136582",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
          "type": "block",
          "position": {
            "x": 451,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 451,
                  "y": 47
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
                  "x": 451,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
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
                  "x": 520,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 520,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 451,
                  "y": 47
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
                  "x": 451,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 520,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 520,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                "x": 451,
                "y": 47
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
                "x": 520,
                "y": 47
              },
              "relPosition": {
                "x": 69,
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
            "numericId": "9707634",
            "variant": {
              "name": "MOVE",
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
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "10"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": "SystemState",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467",
          "type": "powerRail",
          "position": {
            "x": 630.1999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 630.1999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 630.1999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 630.1999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "749774",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_604a13df-e5f8-4336-865a-793ef61e9a89",
          "type": "variable",
          "position": {
            "x": 412.4,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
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
                  "x": 439,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                  "x": 439,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                "x": 439,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "3476724",
            "variable": {
              "name": "10"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "VARIABLE_96f8ed96-2d8b-41ae-bc5f-99fa6d64af0d",
          "type": "variable",
          "position": {
            "x": 532,
            "y": 56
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
                  "x": 532,
                  "y": 65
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
                  "x": 532,
                  "y": 65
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
                "x": 532,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "3145874",
            "variable": {
              "id": "",
              "name": "SystemState",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "e_CONTACT_ed18e68d-ef04-4ffb-9ae5-0abada78959f_CONTACT_9dddbcf6-120b-45eb-9c44-e8140e718153__output_input",
          "source": "CONTACT_ed18e68d-ef04-4ffb-9ae5-0abada78959f",
          "target": "CONTACT_9dddbcf6-120b-45eb-9c44-e8140e718153",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_9dddbcf6-120b-45eb-9c44-e8140e718153_CONTACT_052309ff-de60-4ed2-96fd-be824ec2cabe__output_input",
          "source": "CONTACT_9dddbcf6-120b-45eb-9c44-e8140e718153",
          "target": "CONTACT_052309ff-de60-4ed2-96fd-be824ec2cabe",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_left-rail-rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467_CONTACT_494c7922-d81c-48df-918d-f7e71d4bd794__left-rail_input",
          "source": "left-rail-rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467",
          "target": "CONTACT_494c7922-d81c-48df-918d-f7e71d4bd794",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_494c7922-d81c-48df-918d-f7e71d4bd794_CONTACT_ed18e68d-ef04-4ffb-9ae5-0abada78959f__output_input",
          "source": "CONTACT_494c7922-d81c-48df-918d-f7e71d4bd794",
          "target": "CONTACT_ed18e68d-ef04-4ffb-9ae5-0abada78959f",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_052309ff-de60-4ed2-96fd-be824ec2cabe_BLOCK_44a1de58-8519-4145-89f1-1f56225602b2__output_EN",
          "source": "CONTACT_052309ff-de60-4ed2-96fd-be824ec2cabe",
          "target": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_44a1de58-8519-4145-89f1-1f56225602b2_right-rail-rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467__ENO_right-rail",
          "source": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
          "target": "right-rail-rung_main_d4f92dda-0739-443b-be5b-edf70c9cc467",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_604a13df-e5f8-4336-865a-793ef61e9a89_BLOCK_44a1de58-8519-4145-89f1-1f56225602b2__output_IN",
          "source": "VARIABLE_604a13df-e5f8-4336-865a-793ef61e9a89",
          "target": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_44a1de58-8519-4145-89f1-1f56225602b2_VARIABLE_96f8ed96-2d8b-41ae-bc5f-99fa6d64af0d__OUT_input",
          "source": "BLOCK_44a1de58-8519-4145-89f1-1f56225602b2",
          "target": "VARIABLE_96f8ed96-2d8b-41ae-bc5f-99fa6d64af0d",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee",
      "comment": "Filling State, Open InletValve",
      "defaultBounds": [
        307.79999999999995,
        130
      ],
      "reactFlowViewport": [
        307.79999999999995,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee",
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
            "numericId": "5548134",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
            "numericId": "1785734",
            "variant": {
              "name": "EQ",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "10"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee",
          "type": "powerRail",
          "position": {
            "x": 307.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 307.79999999999995,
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
              {
                "glbPosition": {
                  "x": 307.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 65,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 307.79999999999995,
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
              {
                "glbPosition": {
                  "x": 307.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 65,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 307.79999999999995,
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
            "numericId": "5500417",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_c3886e00-f73a-4eb3-9c4c-9f0762849061",
          "type": "coil",
          "position": {
            "x": 248.79999999999998,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 248.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 270.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 248.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 270.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 248.79999999999998,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 270.79999999999995,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7269795",
            "variable": {
              "id": "",
              "name": "InletValve",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ffc066ee-7a06-4c71-8286-4eaed3b0c90c",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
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
                  "y": 87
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
                  "y": 87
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
                "y": 87
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "9793383",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_e5243733-452b-4b63-b1ba-326e25f0fd7b",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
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
                  "y": 105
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
                  "y": 105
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
                "y": 105
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "9443911",
            "variable": {
              "name": "10"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72__left-rail_EN",
          "source": "left-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee",
          "target": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72_right-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee__ENO_right-rail",
          "source": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
          "target": "right-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72_COIL_c3886e00-f73a-4eb3-9c4c-9f0762849061__OUT_input",
          "source": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
          "target": "COIL_c3886e00-f73a-4eb3-9c4c-9f0762849061",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_c3886e00-f73a-4eb3-9c4c-9f0762849061_right-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee__output_branch_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72_OUT",
          "source": "COIL_c3886e00-f73a-4eb3-9c4c-9f0762849061",
          "target": "right-rail-rung_main_652ab38a-f854-4e42-82a2-e3d412e792ee",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72_OUT"
        },
        {
          "id": "e_VARIABLE_ffc066ee-7a06-4c71-8286-4eaed3b0c90c_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72__output_IN1",
          "source": "VARIABLE_ffc066ee-7a06-4c71-8286-4eaed3b0c90c",
          "target": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_e5243733-452b-4b63-b1ba-326e25f0fd7b_BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72__output_IN2",
          "source": "VARIABLE_e5243733-452b-4b63-b1ba-326e25f0fd7b",
          "target": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_d1d0b93f-95d0-46bb-bb24-0c43a4acec72",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "COIL_c3886e00-f73a-4eb3-9c4c-9f0762849061"
          ]
        }
      ]
    },
    {
      "id": "rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42",
      "comment": "",
      "defaultBounds": [
        466.4,
        108
      ],
      "reactFlowViewport": [
        466.4,
        108
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "387019",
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
          "height": 108,
          "measured": {
            "width": 0,
            "height": 108
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_b218ccc4-9ebf-4afb-a244-d8429b513ef1",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7821960",
            "variable": {
              "id": "",
              "name": "InletValve",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_1cc09baa-38bf-4518-b2bc-9049285ec910",
          "type": "contact",
          "position": {
            "x": 136.6,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 136.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 158.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1081355",
            "variable": {
              "id": "",
              "name": "OneSecPulse",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
          "type": "block",
          "position": {
            "x": 295,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 295,
                  "y": 47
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
                  "x": 295,
                  "y": 65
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
                  "x": 295,
                  "y": 83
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
                  "x": 370.6,
                  "y": 47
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
                  "x": 370.6,
                  "y": 65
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
                  "x": 295,
                  "y": 47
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
                  "x": 295,
                  "y": 65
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
                  "x": 295,
                  "y": 83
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
                  "x": 370.6,
                  "y": 47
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
                  "x": 370.6,
                  "y": 65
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
                "x": 295,
                "y": 47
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
                "x": 370.6,
                "y": 47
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
            "numericId": "8292023",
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
                  "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
                  "name": "TankLevel",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "0"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "2"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
                  "name": "TankLevel",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "0"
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
          "id": "right-rail-rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42",
          "type": "powerRail",
          "position": {
            "x": 466.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 466.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 466.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 466.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "5060874",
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
          "height": 108,
          "measured": {
            "width": 0,
            "height": 108
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ae4935e6-468c-4766-911e-4111ef0fd8fd",
          "type": "variable",
          "position": {
            "x": 213.2,
            "y": 56
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 283,
                  "y": 65
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 283,
                  "y": 65
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 283,
                "y": 65
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "4964339",
            "variable": {
              "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
              "name": "TankLevel",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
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
          "id": "VARIABLE_1d9d2ac9-5a71-40f7-8b08-b92aedad91b3",
          "type": "variable",
          "position": {
            "x": 213.2,
            "y": 74
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 283,
                  "y": 83
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 283,
                  "y": 83
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 283,
                "y": 83
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "569989",
            "variable": {
              "name": "2"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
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
          "id": "VARIABLE_dc242f07-68bf-4f63-809b-29fc0c080def",
          "type": "variable",
          "position": {
            "x": 382.6,
            "y": 56
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 382.6,
                  "y": 65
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
                  "x": 382.6,
                  "y": 65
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
                "x": 382.6,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "7538097",
            "variable": {
              "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
              "name": "TankLevel",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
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
          "id": "e_left-rail-rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42_CONTACT_b218ccc4-9ebf-4afb-a244-d8429b513ef1__left-rail_input",
          "source": "left-rail-rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42",
          "target": "CONTACT_b218ccc4-9ebf-4afb-a244-d8429b513ef1",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_b218ccc4-9ebf-4afb-a244-d8429b513ef1_CONTACT_1cc09baa-38bf-4518-b2bc-9049285ec910__output_input",
          "source": "CONTACT_b218ccc4-9ebf-4afb-a244-d8429b513ef1",
          "target": "CONTACT_1cc09baa-38bf-4518-b2bc-9049285ec910",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_1cc09baa-38bf-4518-b2bc-9049285ec910_BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10__output_EN",
          "source": "CONTACT_1cc09baa-38bf-4518-b2bc-9049285ec910",
          "target": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10_right-rail-rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42__ENO_right-rail",
          "source": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
          "target": "right-rail-rung_main_93d4e6bf-4a85-477e-956f-64f7297c8f42",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_ae4935e6-468c-4766-911e-4111ef0fd8fd_BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10__output_IN1",
          "source": "VARIABLE_ae4935e6-468c-4766-911e-4111ef0fd8fd",
          "target": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_1d9d2ac9-5a71-40f7-8b08-b92aedad91b3_BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10__output_IN2",
          "source": "VARIABLE_1d9d2ac9-5a71-40f7-8b08-b92aedad91b3",
          "target": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10_VARIABLE_dc242f07-68bf-4f63-809b-29fc0c080def__OUT_input",
          "source": "BLOCK_8ef0599f-3ca8-431b-9a5f-704b199a2d10",
          "target": "VARIABLE_dc242f07-68bf-4f63-809b-29fc0c080def",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2",
      "comment": "",
      "defaultBounds": [
        286.2,
        130
      ],
      "reactFlowViewport": [
        286.2,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2",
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
            "numericId": "3737958",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "type": "block",
          "position": {
            "x": 95.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 95.8,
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
                  "x": 95.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "x": 95.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "x": 171.39999999999998,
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
                  "x": 171.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "x": 95.8,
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
                  "x": 95.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "x": 95.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "x": 171.39999999999998,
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
                  "x": 171.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                "x": 95.8,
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
                "x": 171.39999999999998,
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
            "numericId": "9897363",
            "variant": {
              "name": "GT",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
                  "name": "TankLevel",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "0"
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "90"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": ""
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2",
          "type": "powerRail",
          "position": {
            "x": 286.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 286.2,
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
              {
                "glbPosition": {
                  "x": 286.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 286.2,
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
              {
                "glbPosition": {
                  "x": 286.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 286.2,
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
            "numericId": "1919927",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_ab9a3e86-c989-405c-b20e-128368e83b0d",
          "type": "coil",
          "position": {
            "x": 230.79999999999998,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 230.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 252.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 230.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 252.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 230.79999999999998,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 252.79999999999998,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8438626",
            "variable": {
              "id": "",
              "name": "HighLevel",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_90c8a5a9-44ab-4d78-9e8a-4410e1f52bce",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 83.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 83.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 83.8,
                "y": 87
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "7566843",
            "variable": {
              "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
              "name": "TankLevel",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_beda98f7-de65-4fe2-a134-91f8b894d687",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 83.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 83.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 83.8,
                "y": 105
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "5212216",
            "variable": {
              "name": "90"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf__left-rail_EN",
          "source": "left-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2",
          "target": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf_right-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2__ENO_right-rail",
          "source": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "target": "right-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf_COIL_ab9a3e86-c989-405c-b20e-128368e83b0d__OUT_input",
          "source": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "target": "COIL_ab9a3e86-c989-405c-b20e-128368e83b0d",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_ab9a3e86-c989-405c-b20e-128368e83b0d_right-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2__output_branch_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf_OUT",
          "source": "COIL_ab9a3e86-c989-405c-b20e-128368e83b0d",
          "target": "right-rail-rung_main_f2fbd26d-cb0a-49f3-b90f-77b6e9a20ce2",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf_OUT"
        },
        {
          "id": "e_VARIABLE_90c8a5a9-44ab-4d78-9e8a-4410e1f52bce_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf__output_IN1",
          "source": "VARIABLE_90c8a5a9-44ab-4d78-9e8a-4410e1f52bce",
          "target": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_beda98f7-de65-4fe2-a134-91f8b894d687_BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf__output_IN2",
          "source": "VARIABLE_beda98f7-de65-4fe2-a134-91f8b894d687",
          "target": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_17ac351e-bff0-424f-8bdd-9032ac45b0bf",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "COIL_ab9a3e86-c989-405c-b20e-128368e83b0d"
          ]
        }
      ]
    },
    {
      "id": "rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315",
      "comment": "Filling Done, RequestDrain",
      "defaultBounds": [
        624.5999999999999,
        130
      ],
      "reactFlowViewport": [
        624.5999999999999,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315",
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
            "numericId": "7440360",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
            "numericId": "111687",
            "variant": {
              "name": "EQ",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "10"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": ""
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315",
          "type": "powerRail",
          "position": {
            "x": 624.5999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 624.5999999999999,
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
              {
                "glbPosition": {
                  "x": 624.5999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_919b24d9-9965-4569-b83f-adb6822368db_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 624.5999999999999,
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
              {
                "glbPosition": {
                  "x": 624.5999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_919b24d9-9965-4569-b83f-adb6822368db_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 624.5999999999999,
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
            "numericId": "10337976",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_5e055d2e-ba38-4cd2-a78a-cdf2283a10f1",
          "type": "contact",
          "position": {
            "x": 231.2,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 231.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 253.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 231.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 253.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 231.2,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 253.2,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "10003393",
            "variable": {
              "id": "",
              "name": "HighLevel",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_1b822b9c-d7d2-4db7-9aa7-0913d6fe822c",
          "type": "contact",
          "position": {
            "x": 327.19999999999993,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 327.19999999999993,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 349.19999999999993,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 327.19999999999993,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 349.19999999999993,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 327.19999999999993,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 349.19999999999993,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3361820",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_68f976eb-c7b2-462e-bde7-9d50803cf76e",
          "type": "contact",
          "position": {
            "x": 433.99999999999994,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 433.99999999999994,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 455.99999999999994,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 433.99999999999994,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 455.99999999999994,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 433.99999999999994,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 455.99999999999994,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1347986",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_572a7f74-5fe4-4121-93e9-6f6a3ba19473",
          "type": "coil",
          "position": {
            "x": 558.4,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 558.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 580.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 558.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 580.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 558.4,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 580.4,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3828940",
            "variable": {
              "id": "",
              "name": "RequestDrain",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_a6fa7588-a0a8-4de6-9756-fb8d0a7a7cfc",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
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
                  "y": 87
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
                  "y": 87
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
                "y": 87
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "6947921",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_0b6e8b61-0d35-4ff6-a00d-68a5cac2cd48",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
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
                  "y": 105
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
                  "y": 105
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
                "y": 105
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "3086672",
            "variable": {
              "name": "10"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315_BLOCK_919b24d9-9965-4569-b83f-adb6822368db__left-rail_EN",
          "source": "left-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315",
          "target": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_919b24d9-9965-4569-b83f-adb6822368db_right-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315__ENO_right-rail",
          "source": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
          "target": "right-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_919b24d9-9965-4569-b83f-adb6822368db_CONTACT_5e055d2e-ba38-4cd2-a78a-cdf2283a10f1__OUT_input",
          "source": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
          "target": "CONTACT_5e055d2e-ba38-4cd2-a78a-cdf2283a10f1",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_5e055d2e-ba38-4cd2-a78a-cdf2283a10f1_CONTACT_1b822b9c-d7d2-4db7-9aa7-0913d6fe822c__output_input",
          "source": "CONTACT_5e055d2e-ba38-4cd2-a78a-cdf2283a10f1",
          "target": "CONTACT_1b822b9c-d7d2-4db7-9aa7-0913d6fe822c",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_1b822b9c-d7d2-4db7-9aa7-0913d6fe822c_CONTACT_68f976eb-c7b2-462e-bde7-9d50803cf76e__output_input",
          "source": "CONTACT_1b822b9c-d7d2-4db7-9aa7-0913d6fe822c",
          "target": "CONTACT_68f976eb-c7b2-462e-bde7-9d50803cf76e",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_68f976eb-c7b2-462e-bde7-9d50803cf76e_COIL_572a7f74-5fe4-4121-93e9-6f6a3ba19473__output_input",
          "source": "CONTACT_68f976eb-c7b2-462e-bde7-9d50803cf76e",
          "target": "COIL_572a7f74-5fe4-4121-93e9-6f6a3ba19473",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_572a7f74-5fe4-4121-93e9-6f6a3ba19473_right-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315__output_branch_BLOCK_919b24d9-9965-4569-b83f-adb6822368db_OUT",
          "source": "COIL_572a7f74-5fe4-4121-93e9-6f6a3ba19473",
          "target": "right-rail-rung_main_945c830a-17f1-4bd2-a6d6-6c38d8b9d315",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_919b24d9-9965-4569-b83f-adb6822368db_OUT"
        },
        {
          "id": "e_VARIABLE_a6fa7588-a0a8-4de6-9756-fb8d0a7a7cfc_BLOCK_919b24d9-9965-4569-b83f-adb6822368db__output_IN1",
          "source": "VARIABLE_a6fa7588-a0a8-4de6-9756-fb8d0a7a7cfc",
          "target": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_0b6e8b61-0d35-4ff6-a00d-68a5cac2cd48_BLOCK_919b24d9-9965-4569-b83f-adb6822368db__output_IN2",
          "source": "VARIABLE_0b6e8b61-0d35-4ff6-a00d-68a5cac2cd48",
          "target": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_919b24d9-9965-4569-b83f-adb6822368db",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "CONTACT_5e055d2e-ba38-4cd2-a78a-cdf2283a10f1",
            "CONTACT_1b822b9c-d7d2-4db7-9aa7-0913d6fe822c",
            "CONTACT_68f976eb-c7b2-462e-bde7-9d50803cf76e",
            "COIL_572a7f74-5fe4-4121-93e9-6f6a3ba19473"
          ]
        }
      ]
    },
    {
      "id": "rung_main_1b0e341a-c288-457a-8978-13d33f87a121",
      "comment": "Filling to Draining",
      "defaultBounds": [
        555.8,
        90
      ],
      "reactFlowViewport": [
        555.8,
        90
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_1b0e341a-c288-457a-8978-13d33f87a121",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "3661534",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_c4651b3c-236a-450e-95a2-71e917572e57",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2134063",
            "variable": {
              "id": "",
              "name": "RequestDrain",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_fefba2bc-c7f0-46df-8a62-961f3db450ea",
          "type": "contact",
          "position": {
            "x": 151,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 151,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 173,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 151,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 173,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 151,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 173,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9548831",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_474e66a1-da33-4e11-af7f-babfe9909cae",
          "type": "contact",
          "position": {
            "x": 257.79999999999995,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 257.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 279.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 257.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 279.79999999999995,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 257.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 279.79999999999995,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9530206",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
          "type": "block",
          "position": {
            "x": 376.5999999999999,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 376.5999999999999,
                  "y": 47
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
                  "x": 376.5999999999999,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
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
                  "x": 445.5999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 445.5999999999999,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 376.5999999999999,
                  "y": 47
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
                  "x": 376.5999999999999,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 445.5999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 445.5999999999999,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                "x": 376.5999999999999,
                "y": 47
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
                "x": 445.5999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 69,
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
            "numericId": "4470331",
            "variant": {
              "name": "MOVE",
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
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "20"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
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
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_1b0e341a-c288-457a-8978-13d33f87a121",
          "type": "powerRail",
          "position": {
            "x": 555.8,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 555.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 555.8,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 555.8,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "4393822",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_a2f53356-8170-4f86-9e31-4d6215505033",
          "type": "variable",
          "position": {
            "x": 337.9999999999999,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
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
                  "x": 364.5999999999999,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                  "x": 364.5999999999999,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                "x": 364.5999999999999,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "7010247",
            "variable": {
              "name": "20"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "VARIABLE_3163fbd3-2105-4f69-8ae3-fc44ccef4e5c",
          "type": "variable",
          "position": {
            "x": 457.5999999999999,
            "y": 56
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
                  "x": 457.5999999999999,
                  "y": 65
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
                  "x": 457.5999999999999,
                  "y": 65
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
                "x": 457.5999999999999,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "2649387",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "e_left-rail-rung_main_1b0e341a-c288-457a-8978-13d33f87a121_CONTACT_c4651b3c-236a-450e-95a2-71e917572e57__left-rail_input",
          "source": "left-rail-rung_main_1b0e341a-c288-457a-8978-13d33f87a121",
          "target": "CONTACT_c4651b3c-236a-450e-95a2-71e917572e57",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_BLOCK_e7498160-4b83-4995-bb93-2624581fc40e_right-rail-rung_main_1b0e341a-c288-457a-8978-13d33f87a121__ENO_right-rail",
          "source": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
          "target": "right-rail-rung_main_1b0e341a-c288-457a-8978-13d33f87a121",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_CONTACT_c4651b3c-236a-450e-95a2-71e917572e57_CONTACT_fefba2bc-c7f0-46df-8a62-961f3db450ea__output_input",
          "source": "CONTACT_c4651b3c-236a-450e-95a2-71e917572e57",
          "target": "CONTACT_fefba2bc-c7f0-46df-8a62-961f3db450ea",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_fefba2bc-c7f0-46df-8a62-961f3db450ea_CONTACT_474e66a1-da33-4e11-af7f-babfe9909cae__output_input",
          "source": "CONTACT_fefba2bc-c7f0-46df-8a62-961f3db450ea",
          "target": "CONTACT_474e66a1-da33-4e11-af7f-babfe9909cae",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_474e66a1-da33-4e11-af7f-babfe9909cae_BLOCK_e7498160-4b83-4995-bb93-2624581fc40e__output_EN",
          "source": "CONTACT_474e66a1-da33-4e11-af7f-babfe9909cae",
          "target": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_VARIABLE_a2f53356-8170-4f86-9e31-4d6215505033_BLOCK_e7498160-4b83-4995-bb93-2624581fc40e__output_IN",
          "source": "VARIABLE_a2f53356-8170-4f86-9e31-4d6215505033",
          "target": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_e7498160-4b83-4995-bb93-2624581fc40e_VARIABLE_3163fbd3-2105-4f69-8ae3-fc44ccef4e5c__OUT_input",
          "source": "BLOCK_e7498160-4b83-4995-bb93-2624581fc40e",
          "target": "VARIABLE_3163fbd3-2105-4f69-8ae3-fc44ccef4e5c",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    },
    {
      "id": "rung_main_0928cb28-e289-4c16-8478-bfda470afa41",
      "comment": "Open DrainValve",
      "defaultBounds": [
        307.79999999999995,
        130
      ],
      "reactFlowViewport": [
        307.79999999999995,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41",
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
            "numericId": "1996158",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
            "numericId": "5886129",
            "variant": {
              "name": "EQ",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "20"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41",
          "type": "powerRail",
          "position": {
            "x": 307.79999999999995,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 307.79999999999995,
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
              {
                "glbPosition": {
                  "x": 307.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 307.79999999999995,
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
              {
                "glbPosition": {
                  "x": 307.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 307.79999999999995,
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
            "numericId": "1985145",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_055ad781-ccd3-4a47-82e8-86fc5fd91654",
          "type": "coil",
          "position": {
            "x": 248.79999999999998,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 248.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 270.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 248.79999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 270.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 248.79999999999998,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 270.79999999999995,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "4894427",
            "variable": {
              "id": "",
              "name": "DrainValve",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_40dc639e-aef3-4f58-9c01-16448df94a04",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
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
                  "y": 87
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
                  "y": 87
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
                "y": 87
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "946034",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_a0ab6647-b779-49fd-9544-df95f4d08c7b",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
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
                  "y": 105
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
                  "y": 105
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
                "y": 105
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "9070306",
            "variable": {
              "name": "20"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33__left-rail_EN",
          "source": "left-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41",
          "target": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33_right-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41__ENO_right-rail",
          "source": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
          "target": "right-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_COIL_055ad781-ccd3-4a47-82e8-86fc5fd91654_right-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41__output_branch_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33_OUT",
          "source": "COIL_055ad781-ccd3-4a47-82e8-86fc5fd91654",
          "target": "right-rail-rung_main_0928cb28-e289-4c16-8478-bfda470afa41",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33_OUT"
        },
        {
          "id": "e_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33_COIL_055ad781-ccd3-4a47-82e8-86fc5fd91654__OUT_input",
          "source": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
          "target": "COIL_055ad781-ccd3-4a47-82e8-86fc5fd91654",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_VARIABLE_40dc639e-aef3-4f58-9c01-16448df94a04_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33__output_IN1",
          "source": "VARIABLE_40dc639e-aef3-4f58-9c01-16448df94a04",
          "target": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_a0ab6647-b779-49fd-9544-df95f4d08c7b_BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33__output_IN2",
          "source": "VARIABLE_a0ab6647-b779-49fd-9544-df95f4d08c7b",
          "target": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_6840c075-24e1-4f7b-b2b3-a73db151ec33",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "COIL_055ad781-ccd3-4a47-82e8-86fc5fd91654"
          ]
        }
      ]
    },
    {
      "id": "rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8",
      "comment": "",
      "defaultBounds": [
        466.4,
        108
      ],
      "reactFlowViewport": [
        466.4,
        108
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "4970854",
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
          "height": 108,
          "measured": {
            "width": 0,
            "height": 108
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_e62fa8d5-d4cc-4503-b852-df4b5081f256",
          "type": "contact",
          "position": {
            "x": 37,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 37,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 59,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 37,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 59,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "3458427",
            "variable": {
              "id": "",
              "name": "DrainValve",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a9b0c622-af54-4e93-bf9a-aeb47b697828",
          "type": "contact",
          "position": {
            "x": 136.6,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 136.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 158.6,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 136.6,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 158.6,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8533664",
            "variable": {
              "id": "",
              "name": "OneSecPulse",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
          "type": "block",
          "position": {
            "x": 295,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 295,
                  "y": 47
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
                  "x": 295,
                  "y": 65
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
                  "x": 295,
                  "y": 83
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
                  "x": 370.6,
                  "y": 47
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
                  "x": 370.6,
                  "y": 65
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
                  "x": 295,
                  "y": 47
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
                  "x": 295,
                  "y": 65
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
                  "x": 295,
                  "y": 83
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
                  "x": 370.6,
                  "y": 47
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
                  "x": 370.6,
                  "y": 65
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
                "x": 295,
                "y": 47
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
                "x": 370.6,
                "y": 47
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
            "numericId": "3875558",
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
                  "name": "TankLevel",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
                  "name": "3"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
                  "name": "TankLevel",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "class": "local",
                  "location": "",
                  "documentation": "",
                  "debug": false,
                  "initialValue": "0"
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
          "id": "right-rail-rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8",
          "type": "powerRail",
          "position": {
            "x": 466.4,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 466.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 466.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 466.4,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "9677393",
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
          "height": 108,
          "measured": {
            "width": 0,
            "height": 108
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_6dad1312-2470-4880-80c0-69e643753694",
          "type": "variable",
          "position": {
            "x": 213.2,
            "y": 56
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 283,
                  "y": 65
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 283,
                  "y": 65
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 283,
                "y": 65
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "3679868",
            "variable": {
              "id": "",
              "name": "TankLevel",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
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
          "id": "VARIABLE_fe3e5d6f-f087-444e-b35e-9bf06a87bbe9",
          "type": "variable",
          "position": {
            "x": 213.2,
            "y": 74
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 283,
                  "y": 83
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 283,
                  "y": 83
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 283,
                "y": 83
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "5482317",
            "variable": {
              "name": "3"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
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
          "id": "VARIABLE_e548486c-ae2c-426c-9582-de4d2cd01ffe",
          "type": "variable",
          "position": {
            "x": 382.6,
            "y": 56
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 382.6,
                  "y": 65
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
                  "x": 382.6,
                  "y": 65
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
                "x": 382.6,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "723871",
            "variable": {
              "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
              "name": "TankLevel",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false,
              "initialValue": "0"
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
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
          "id": "e_left-rail-rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8_CONTACT_e62fa8d5-d4cc-4503-b852-df4b5081f256__left-rail_input",
          "source": "left-rail-rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8",
          "target": "CONTACT_e62fa8d5-d4cc-4503-b852-df4b5081f256",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_e62fa8d5-d4cc-4503-b852-df4b5081f256_CONTACT_a9b0c622-af54-4e93-bf9a-aeb47b697828__output_input",
          "source": "CONTACT_e62fa8d5-d4cc-4503-b852-df4b5081f256",
          "target": "CONTACT_a9b0c622-af54-4e93-bf9a-aeb47b697828",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_a9b0c622-af54-4e93-bf9a-aeb47b697828_BLOCK_59d2653d-c246-45ac-af00-2efca26af558__output_EN",
          "source": "CONTACT_a9b0c622-af54-4e93-bf9a-aeb47b697828",
          "target": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_59d2653d-c246-45ac-af00-2efca26af558_right-rail-rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8__ENO_right-rail",
          "source": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
          "target": "right-rail-rung_main_8a479a38-e1db-45dc-b262-afe5c3582cc8",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_6dad1312-2470-4880-80c0-69e643753694_BLOCK_59d2653d-c246-45ac-af00-2efca26af558__output_IN1",
          "source": "VARIABLE_6dad1312-2470-4880-80c0-69e643753694",
          "target": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_fe3e5d6f-f087-444e-b35e-9bf06a87bbe9_BLOCK_59d2653d-c246-45ac-af00-2efca26af558__output_IN2",
          "source": "VARIABLE_fe3e5d6f-f087-444e-b35e-9bf06a87bbe9",
          "target": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        },
        {
          "id": "e_BLOCK_59d2653d-c246-45ac-af00-2efca26af558_VARIABLE_e548486c-ae2c-426c-9582-de4d2cd01ffe__OUT_input",
          "source": "BLOCK_59d2653d-c246-45ac-af00-2efca26af558",
          "target": "VARIABLE_e548486c-ae2c-426c-9582-de4d2cd01ffe",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0",
      "comment": "",
      "defaultBounds": [
        279,
        130
      ],
      "reactFlowViewport": [
        279,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0",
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
            "numericId": "4084597",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "type": "block",
          "position": {
            "x": 95.8,
            "y": 8
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 95.8,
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
                  "x": 95.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "x": 95.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "x": 171.39999999999998,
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
                  "x": 171.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "x": 95.8,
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
                  "x": 95.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "x": 95.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "x": 171.39999999999998,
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
                  "x": 171.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                "x": 95.8,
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
                "x": 171.39999999999998,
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
            "numericId": "9145050",
            "variant": {
              "name": "LE",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "id": "",
                  "name": "TankLevel",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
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
                  "name": "10"
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0",
          "type": "powerRail",
          "position": {
            "x": 279,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 279,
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
              {
                "glbPosition": {
                  "x": 279,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 279,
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
              {
                "glbPosition": {
                  "x": 279,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 279,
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
            "numericId": "7494299",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_372ef6da-e072-4227-adf0-ee34a5339fe4",
          "type": "coil",
          "position": {
            "x": 227.2,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 227.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 249.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 227.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 249.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 227.2,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 249.2,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "1283632",
            "variable": {
              "id": "",
              "name": "LowLevel",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_557e3283-194c-42c4-ae48-5d0e7838944c",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 83.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 83.8,
                  "y": 87
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 83.8,
                "y": 87
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "879068",
            "variable": {
              "id": "",
              "name": "TankLevel",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_dd5ff037-48f4-4599-aaec-2088e733d346",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
          },
          "width": 69.8,
          "height": 18,
          "measured": {
            "width": 69.8,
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
                  "x": 83.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 69.8,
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
                  "x": 83.8,
                  "y": 105
                },
                "relPosition": {
                  "x": 69.8,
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
                "x": 83.8,
                "y": 105
              },
              "relPosition": {
                "x": 69.8,
                "y": 9
              }
            },
            "numericId": "7015052",
            "variable": {
              "name": "10"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b__left-rail_EN",
          "source": "left-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0",
          "target": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b_right-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0__ENO_right-rail",
          "source": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "target": "right-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b_COIL_372ef6da-e072-4227-adf0-ee34a5339fe4__OUT_input",
          "source": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "target": "COIL_372ef6da-e072-4227-adf0-ee34a5339fe4",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_372ef6da-e072-4227-adf0-ee34a5339fe4_right-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0__output_branch_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b_OUT",
          "source": "COIL_372ef6da-e072-4227-adf0-ee34a5339fe4",
          "target": "right-rail-rung_main_725ee953-4ec4-4528-8c7b-62383bbfaee0",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b_OUT"
        },
        {
          "id": "e_VARIABLE_557e3283-194c-42c4-ae48-5d0e7838944c_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b__output_IN1",
          "source": "VARIABLE_557e3283-194c-42c4-ae48-5d0e7838944c",
          "target": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_dd5ff037-48f4-4599-aaec-2088e733d346_BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b__output_IN2",
          "source": "VARIABLE_dd5ff037-48f4-4599-aaec-2088e733d346",
          "target": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_89341f3c-4d19-4988-86d4-d12acebfe67b",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "COIL_372ef6da-e072-4227-adf0-ee34a5339fe4"
          ]
        }
      ]
    },
    {
      "id": "rung_main_90531a77-9f76-4680-b74c-2f40e17f7866",
      "comment": "Draining done, RequestIdle",
      "defaultBounds": [
        610.1999999999999,
        130
      ],
      "reactFlowViewport": [
        610.1999999999999,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866",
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
            "numericId": "6865660",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
            "numericId": "5564244",
            "variant": {
              "name": "EQ",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "20"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": ""
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866",
          "type": "powerRail",
          "position": {
            "x": 610.1999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 610.1999999999999,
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
              {
                "glbPosition": {
                  "x": 610.1999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 610.1999999999999,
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
              {
                "glbPosition": {
                  "x": 610.1999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 610.1999999999999,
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
            "numericId": "6428459",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_f0ec5fe3-b96c-47be-9dc4-e2162d35d5b8",
          "type": "contact",
          "position": {
            "x": 227.59999999999997,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 227.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 249.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 227.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 249.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 227.59999999999997,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 249.59999999999997,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "9309157",
            "variable": {
              "id": "",
              "name": "LowLevel",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_2da816cd-4738-4b86-8ad4-f625b1ef5dd6",
          "type": "contact",
          "position": {
            "x": 320,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 320,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 342,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 320,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 342,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 320,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 342,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5865663",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_777e7ce6-a336-42cd-8fde-9b07f6c2d4be",
          "type": "contact",
          "position": {
            "x": 426.79999999999995,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 426.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 448.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 426.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 448.79999999999995,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 426.79999999999995,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 448.79999999999995,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "6410711",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_3558e68a-0cfa-4363-8e6e-0fd30c9457f4",
          "type": "coil",
          "position": {
            "x": 547.5999999999999,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 547.5999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 569.5999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 547.5999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 569.5999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 547.5999999999999,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 569.5999999999999,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "8829555",
            "variable": {
              "id": "2dc0d504-1317-4d1d-bccf-92589be097ec",
              "name": "RequestIdle",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ce2c3d3c-068a-41cb-ab95-ae882ce8834e",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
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
                  "y": 87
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
                  "y": 87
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
                "y": 87
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "1268915",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_34b23d79-64fa-48e6-9d8f-8b761c9d32d6",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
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
                  "y": 105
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
                  "y": 105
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
                "y": 105
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "607054",
            "variable": {
              "name": "20"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203__left-rail_EN",
          "source": "left-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866",
          "target": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203_right-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866__ENO_right-rail",
          "source": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
          "target": "right-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203_CONTACT_f0ec5fe3-b96c-47be-9dc4-e2162d35d5b8__OUT_input",
          "source": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
          "target": "CONTACT_f0ec5fe3-b96c-47be-9dc4-e2162d35d5b8",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_f0ec5fe3-b96c-47be-9dc4-e2162d35d5b8_CONTACT_2da816cd-4738-4b86-8ad4-f625b1ef5dd6__output_input",
          "source": "CONTACT_f0ec5fe3-b96c-47be-9dc4-e2162d35d5b8",
          "target": "CONTACT_2da816cd-4738-4b86-8ad4-f625b1ef5dd6",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_2da816cd-4738-4b86-8ad4-f625b1ef5dd6_CONTACT_777e7ce6-a336-42cd-8fde-9b07f6c2d4be__output_input",
          "source": "CONTACT_2da816cd-4738-4b86-8ad4-f625b1ef5dd6",
          "target": "CONTACT_777e7ce6-a336-42cd-8fde-9b07f6c2d4be",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_777e7ce6-a336-42cd-8fde-9b07f6c2d4be_COIL_3558e68a-0cfa-4363-8e6e-0fd30c9457f4__output_input",
          "source": "CONTACT_777e7ce6-a336-42cd-8fde-9b07f6c2d4be",
          "target": "COIL_3558e68a-0cfa-4363-8e6e-0fd30c9457f4",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_3558e68a-0cfa-4363-8e6e-0fd30c9457f4_right-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866__output_branch_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203_OUT",
          "source": "COIL_3558e68a-0cfa-4363-8e6e-0fd30c9457f4",
          "target": "right-rail-rung_main_90531a77-9f76-4680-b74c-2f40e17f7866",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203_OUT"
        },
        {
          "id": "e_VARIABLE_ce2c3d3c-068a-41cb-ab95-ae882ce8834e_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203__output_IN1",
          "source": "VARIABLE_ce2c3d3c-068a-41cb-ab95-ae882ce8834e",
          "target": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_34b23d79-64fa-48e6-9d8f-8b761c9d32d6_BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203__output_IN2",
          "source": "VARIABLE_34b23d79-64fa-48e6-9d8f-8b761c9d32d6",
          "target": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_1dec785d-a4f1-4acb-97fa-e5dc74920203",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "CONTACT_f0ec5fe3-b96c-47be-9dc4-e2162d35d5b8",
            "CONTACT_2da816cd-4738-4b86-8ad4-f625b1ef5dd6",
            "CONTACT_777e7ce6-a336-42cd-8fde-9b07f6c2d4be",
            "COIL_3558e68a-0cfa-4363-8e6e-0fd30c9457f4"
          ]
        }
      ]
    },
    {
      "id": "rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c",
      "comment": "Draining to Idle",
      "defaultBounds": [
        548.5999999999999,
        90
      ],
      "reactFlowViewport": [
        548.5999999999999,
        90
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "2708459",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_bd0a1871-af1d-4dd2-9145-49d28c7cf5db",
          "type": "contact",
          "position": {
            "x": 40.599999999999994,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 40.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 62.599999999999994,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 40.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 62.599999999999994,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7697018",
            "variable": {
              "id": "",
              "name": "RequestIdle",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_7aae9b6e-1121-4504-b4a4-9ae8590d40f2",
          "type": "contact",
          "position": {
            "x": 143.79999999999998,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 143.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 165.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 143.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 165.79999999999998,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 143.79999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 165.79999999999998,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2130841",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_a35d8827-b335-4d07-a24c-932b2fae4190",
          "type": "contact",
          "position": {
            "x": 250.59999999999997,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 250.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 272.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 250.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 272.59999999999997,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 250.59999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 272.59999999999997,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "2295729",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
          "type": "block",
          "position": {
            "x": 369.4,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 369.4,
                  "y": 47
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
                  "x": 369.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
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
                  "x": 438.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 438.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 369.4,
                  "y": 47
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
                  "x": 369.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 438.4,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 438.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                "x": 369.4,
                "y": 47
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
                "x": 438.4,
                "y": 47
              },
              "relPosition": {
                "x": 69,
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
            "numericId": "1820019",
            "variant": {
              "name": "MOVE",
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
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "INT"
                  },
                  "location": "",
                  "initialValue": "0",
                  "documentation": "",
                  "debug": false
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c",
          "type": "powerRail",
          "position": {
            "x": 548.5999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 548.5999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 548.5999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 548.5999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "2395392",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_ed46d62a-6e82-408a-a4e5-d4b3211a162b",
          "type": "variable",
          "position": {
            "x": 330.79999999999995,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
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
                  "x": 357.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                  "x": 357.4,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                "x": 357.4,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "3175233",
            "variable": {
              "name": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "VARIABLE_19bdee55-2eb2-4762-bb7b-8c25578231c4",
          "type": "variable",
          "position": {
            "x": 450.4,
            "y": 56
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
                  "x": 450.4,
                  "y": 65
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
                  "x": 450.4,
                  "y": 65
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
                "x": 450.4,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "7824159",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "INT"
              },
              "location": "",
              "initialValue": "0",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "e_left-rail-rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c_CONTACT_bd0a1871-af1d-4dd2-9145-49d28c7cf5db__left-rail_input",
          "source": "left-rail-rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c",
          "target": "CONTACT_bd0a1871-af1d-4dd2-9145-49d28c7cf5db",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_bd0a1871-af1d-4dd2-9145-49d28c7cf5db_CONTACT_7aae9b6e-1121-4504-b4a4-9ae8590d40f2__output_input",
          "source": "CONTACT_bd0a1871-af1d-4dd2-9145-49d28c7cf5db",
          "target": "CONTACT_7aae9b6e-1121-4504-b4a4-9ae8590d40f2",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_7aae9b6e-1121-4504-b4a4-9ae8590d40f2_CONTACT_a35d8827-b335-4d07-a24c-932b2fae4190__output_input",
          "source": "CONTACT_7aae9b6e-1121-4504-b4a4-9ae8590d40f2",
          "target": "CONTACT_a35d8827-b335-4d07-a24c-932b2fae4190",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_a35d8827-b335-4d07-a24c-932b2fae4190_BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0__output_EN",
          "source": "CONTACT_a35d8827-b335-4d07-a24c-932b2fae4190",
          "target": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0_right-rail-rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c__ENO_right-rail",
          "source": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
          "target": "right-rail-rung_main_72356a6b-5ad2-405e-a910-d75bcfe68e3c",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_ed46d62a-6e82-408a-a4e5-d4b3211a162b_BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0__output_IN",
          "source": "VARIABLE_ed46d62a-6e82-408a-a4e5-d4b3211a162b",
          "target": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0_VARIABLE_19bdee55-2eb2-4762-bb7b-8c25578231c4__OUT_input",
          "source": "BLOCK_b8062e5f-8127-4f0f-9f2a-605bcba9dce0",
          "target": "VARIABLE_19bdee55-2eb2-4762-bb7b-8c25578231c4",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": []
    },
    {
      "id": "rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1",
      "comment": "Fault checked, RequestReset",
      "defaultBounds": [
        610.1999999999999,
        130
      ],
      "reactFlowViewport": [
        610.1999999999999,
        130
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1",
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
            "numericId": "9740738",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 79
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
                  "y": 105
                },
                "relPosition": {
                  "x": 0,
                  "y": 97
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
                  "y": 87
                },
                "relPosition": {
                  "x": 75.6,
                  "y": 79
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
            "numericId": "4656511",
            "variant": {
              "name": "EQ",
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
                    "definition": "base-type",
                    "value": "BOOL"
                  }
                },
                {
                  "name": "IN1",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
                  }
                },
                {
                  "name": "IN2",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY_ELEMENTARY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN1",
                "type": "input",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
                  "location": "",
                  "documentation": "",
                  "debug": false
                }
              },
              {
                "handleId": "IN2",
                "type": "input",
                "variable": {
                  "name": "90"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "id": "",
                  "name": ""
                }
              }
            ],
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 75.6,
          "height": 110,
          "measured": {
            "width": 75.6,
            "height": 110
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1",
          "type": "powerRail",
          "position": {
            "x": 610.1999999999999,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 610.1999999999999,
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
              {
                "glbPosition": {
                  "x": 610.1999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 610.1999999999999,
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
              {
                "glbPosition": {
                  "x": 610.1999999999999,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 87
                },
                "id": "branch_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f_OUT",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 54,
                  "left": -3
                }
              }
            ],
            "outputHandles": [],
            "inputConnector": {
              "glbPosition": {
                "x": 610.1999999999999,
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
            "numericId": "9924300",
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
          "height": 130,
          "measured": {
            "width": 0,
            "height": 130
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_21d7a7a7-76d1-41db-97e6-f048a8f47be2",
          "type": "contact",
          "position": {
            "x": 238.39999999999998,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 238.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 260.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 238.39999999999998,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 260.4,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 238.39999999999998,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 260.4,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "896567",
            "variable": {
              "id": "",
              "name": "StopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_bb5d135a-694f-44af-ac99-504aa9230e13",
          "type": "contact",
          "position": {
            "x": 345.2,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 345.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 367.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 345.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 367.2,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 345.2,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 367.2,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "4455594",
            "variable": {
              "id": "",
              "name": "EStopHealthy",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "COIL_3f61d148-70be-4034-8dce-54a443aba1d9",
          "type": "coil",
          "position": {
            "x": 544,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 544,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 566,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 544,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 566,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 544,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 566,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5224562",
            "variable": {
              "id": "a00b6ae7-e249-4944-86be-68f2604ae982",
              "name": "RequestReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_6b39db4b-a184-46d7-83d8-dde656cd6d72",
          "type": "contact",
          "position": {
            "x": 437.59999999999997,
            "y": 80
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 437.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 459.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 437.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 459.59999999999997,
                  "y": 87
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 437.59999999999997,
                "y": 87
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 459.59999999999997,
                "y": 87
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "5542622",
            "variable": {
              "id": "",
              "name": "ResetPB",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true,
            "branchContext": {
              "blockId": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
              "handleId": "OUT",
              "direction": "output"
            }
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_cd4f0525-dc58-487c-ac73-d9c174eebc21",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 78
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
                  "y": 87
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
                  "y": 87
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
                "y": 87
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "3560949",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
              "handleId": "IN1",
              "variableType": {
                "name": "IN1",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "VARIABLE_8370a515-b332-440f-afc2-6ca28bf6dc04",
          "type": "variable",
          "position": {
            "x": 14,
            "y": 96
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
                  "y": 105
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
                  "y": 105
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
                "y": 105
              },
              "relPosition": {
                "x": 84.19999999999999,
                "y": 9
              }
            },
            "numericId": "3588092",
            "variable": {
              "name": "90"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
              "handleId": "IN2",
              "variableType": {
                "name": "IN2",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY_ELEMENTARY"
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
          "id": "e_left-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f__left-rail_EN",
          "source": "left-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1",
          "target": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
          "sourceHandle": "left-rail",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f_right-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1__ENO_right-rail",
          "source": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
          "target": "right-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f_CONTACT_21d7a7a7-76d1-41db-97e6-f048a8f47be2__OUT_input",
          "source": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
          "target": "CONTACT_21d7a7a7-76d1-41db-97e6-f048a8f47be2",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_21d7a7a7-76d1-41db-97e6-f048a8f47be2_CONTACT_bb5d135a-694f-44af-ac99-504aa9230e13__output_input",
          "source": "CONTACT_21d7a7a7-76d1-41db-97e6-f048a8f47be2",
          "target": "CONTACT_bb5d135a-694f-44af-ac99-504aa9230e13",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_COIL_3f61d148-70be-4034-8dce-54a443aba1d9_right-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1__output_branch_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f_OUT",
          "source": "COIL_3f61d148-70be-4034-8dce-54a443aba1d9",
          "target": "right-rail-rung_main_c5d39a0c-9d26-4d27-9a70-524aef7fb0d1",
          "sourceHandle": "output",
          "targetHandle": "branch_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f_OUT"
        },
        {
          "id": "e_CONTACT_bb5d135a-694f-44af-ac99-504aa9230e13_CONTACT_6b39db4b-a184-46d7-83d8-dde656cd6d72__output_input",
          "source": "CONTACT_bb5d135a-694f-44af-ac99-504aa9230e13",
          "target": "CONTACT_6b39db4b-a184-46d7-83d8-dde656cd6d72",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_6b39db4b-a184-46d7-83d8-dde656cd6d72_COIL_3f61d148-70be-4034-8dce-54a443aba1d9__output_input",
          "source": "CONTACT_6b39db4b-a184-46d7-83d8-dde656cd6d72",
          "target": "COIL_3f61d148-70be-4034-8dce-54a443aba1d9",
          "sourceHandle": "output",
          "targetHandle": "input"
        },
        {
          "id": "e_VARIABLE_cd4f0525-dc58-487c-ac73-d9c174eebc21_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f__output_IN1",
          "source": "VARIABLE_cd4f0525-dc58-487c-ac73-d9c174eebc21",
          "target": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
          "sourceHandle": "output",
          "targetHandle": "IN1"
        },
        {
          "id": "e_VARIABLE_8370a515-b332-440f-afc2-6ca28bf6dc04_BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f__output_IN2",
          "source": "VARIABLE_8370a515-b332-440f-afc2-6ca28bf6dc04",
          "target": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
          "sourceHandle": "output",
          "targetHandle": "IN2"
        }
      ],
      "selectedNodes": [],
      "handleBranches": [
        {
          "blockId": "BLOCK_6fec67f4-5550-4c4e-9e8f-a110a1e1657f",
          "handleId": "OUT",
          "direction": "output",
          "nodeIds": [
            "CONTACT_21d7a7a7-76d1-41db-97e6-f048a8f47be2",
            "CONTACT_bb5d135a-694f-44af-ac99-504aa9230e13",
            "CONTACT_6b39db4b-a184-46d7-83d8-dde656cd6d72",
            "COIL_3f61d148-70be-4034-8dce-54a443aba1d9"
          ]
        }
      ]
    },
    {
      "id": "rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73",
      "comment": "Fault to Idle",
      "defaultBounds": [
        342.2,
        90
      ],
      "reactFlowViewport": [
        342.2,
        90
      ],
      "nodes": [
        {
          "id": "left-rail-rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73",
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "4249253",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "CONTACT_cae47018-1740-4976-9e24-755ff3237f5e",
          "type": "contact",
          "position": {
            "x": 44.199999999999996,
            "y": 40
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              },
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "variant": "default",
            "inputHandles": [
              {
                "glbPosition": {
                  "x": 44.199999999999996,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 7
                },
                "id": "input",
                "position": "left",
                "isConnectable": false,
                "type": "target",
                "style": {
                  "left": -3
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 66.19999999999999,
                  "y": 47
                },
                "relPosition": {
                  "x": 22,
                  "y": 7
                },
                "id": "output",
                "position": "right",
                "isConnectable": false,
                "type": "source",
                "style": {
                  "right": -3
                }
              }
            ],
            "inputConnector": {
              "glbPosition": {
                "x": 44.199999999999996,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 7
              },
              "id": "input",
              "position": "left",
              "isConnectable": false,
              "type": "target",
              "style": {
                "left": -3
              }
            },
            "outputConnector": {
              "glbPosition": {
                "x": 66.19999999999999,
                "y": 47
              },
              "relPosition": {
                "x": 22,
                "y": 7
              },
              "id": "output",
              "position": "right",
              "isConnectable": false,
              "type": "source",
              "style": {
                "right": -3
              }
            },
            "numericId": "7076560",
            "variable": {
              "id": "",
              "name": "RequestReset",
              "type": {
                "definition": "base-type",
                "value": "BOOL"
              },
              "class": "local",
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "draggable": true,
            "selectable": true,
            "deletable": true
          },
          "width": 22,
          "height": 14,
          "measured": {
            "width": 22,
            "height": 14
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
          "type": "block",
          "position": {
            "x": 163,
            "y": 19
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 163,
                  "y": 47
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
                  "x": 163,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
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
                  "x": 232,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 232,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 163,
                  "y": 47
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
                  "x": 163,
                  "y": 65
                },
                "relPosition": {
                  "x": 0,
                  "y": 46
                },
                "id": "IN",
                "position": "left",
                "type": "target",
                "isConnectable": false,
                "style": {
                  "top": 76,
                  "left": 0
                }
              }
            ],
            "outputHandles": [
              {
                "glbPosition": {
                  "x": 232,
                  "y": 47
                },
                "relPosition": {
                  "x": 69,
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
                  "x": 232,
                  "y": 65
                },
                "relPosition": {
                  "x": 69,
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
                "x": 163,
                "y": 47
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
                "x": 232,
                "y": 47
              },
              "relPosition": {
                "x": 69,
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
            "numericId": "3743556",
            "variant": {
              "name": "MOVE",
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
                    "value": "ANY"
                  }
                },
                {
                  "name": "IN",
                  "class": "input",
                  "type": {
                    "definition": "generic-type",
                    "value": "ANY"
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
            "lockExecutionControl": false,
            "connectedVariables": [
              {
                "handleId": "IN",
                "type": "input",
                "variable": {
                  "name": "0"
                }
              },
              {
                "handleId": "OUT",
                "type": "output",
                "variable": {
                  "name": "SystemState",
                  "class": "local",
                  "type": {
                    "definition": "base-type",
                    "value": "DINT"
                  },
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
          "width": 69,
          "height": 59,
          "measured": {
            "width": 69,
            "height": 59
          },
          "draggable": true,
          "selectable": true,
          "selected": false,
          "dragging": false
        },
        {
          "id": "right-rail-rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73",
          "type": "powerRail",
          "position": {
            "x": 342.2,
            "y": 0
          },
          "data": {
            "handles": [
              {
                "glbPosition": {
                  "x": 342.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                  "x": 342.2,
                  "y": 47
                },
                "relPosition": {
                  "x": 0,
                  "y": 47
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
                "x": 342.2,
                "y": 47
              },
              "relPosition": {
                "x": 0,
                "y": 47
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
            "numericId": "9562180",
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
          "height": 90,
          "measured": {
            "width": 0,
            "height": 90
          },
          "draggable": false,
          "selectable": false,
          "selected": false,
          "dragging": false
        },
        {
          "id": "VARIABLE_bb4a2e4c-3e7e-4196-ba15-71e994061545",
          "type": "variable",
          "position": {
            "x": 124.4,
            "y": 56
          },
          "width": 26.599999999999994,
          "height": 18,
          "measured": {
            "width": 26.599999999999994,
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
                  "x": 151,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                  "x": 151,
                  "y": 65
                },
                "relPosition": {
                  "x": 26.599999999999994,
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
                "x": 151,
                "y": 65
              },
              "relPosition": {
                "x": 26.599999999999994,
                "y": 9
              }
            },
            "numericId": "9729745",
            "variable": {
              "name": "0"
            },
            "executionOrder": 0,
            "variant": "input",
            "block": {
              "id": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
              "handleId": "IN",
              "variableType": {
                "name": "IN",
                "class": "input",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "VARIABLE_97b4be77-0e77-42c2-a9af-0f5e0982970c",
          "type": "variable",
          "position": {
            "x": 244,
            "y": 56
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
                  "x": 244,
                  "y": 65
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
                  "x": 244,
                  "y": 65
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
                "x": 244,
                "y": 65
              },
              "relPosition": {
                "x": 0,
                "y": 9
              }
            },
            "numericId": "10575680",
            "variable": {
              "name": "SystemState",
              "class": "local",
              "type": {
                "definition": "base-type",
                "value": "DINT"
              },
              "location": "",
              "documentation": "",
              "debug": false
            },
            "executionOrder": 0,
            "variant": "output",
            "block": {
              "id": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
              "handleId": "OUT",
              "variableType": {
                "name": "OUT",
                "class": "output",
                "type": {
                  "definition": "generic-type",
                  "value": "ANY"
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
          "id": "e_left-rail-rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73_CONTACT_cae47018-1740-4976-9e24-755ff3237f5e__left-rail_input",
          "source": "left-rail-rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73",
          "target": "CONTACT_cae47018-1740-4976-9e24-755ff3237f5e",
          "sourceHandle": "left-rail",
          "targetHandle": "input"
        },
        {
          "id": "e_CONTACT_cae47018-1740-4976-9e24-755ff3237f5e_BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e__output_EN",
          "source": "CONTACT_cae47018-1740-4976-9e24-755ff3237f5e",
          "target": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
          "sourceHandle": "output",
          "targetHandle": "EN"
        },
        {
          "id": "e_BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e_right-rail-rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73__ENO_right-rail",
          "source": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
          "target": "right-rail-rung_main_ec2ea439-97bc-42c3-8467-2282e035dd73",
          "sourceHandle": "ENO",
          "targetHandle": "right-rail"
        },
        {
          "id": "e_VARIABLE_bb4a2e4c-3e7e-4196-ba15-71e994061545_BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e__output_IN",
          "source": "VARIABLE_bb4a2e4c-3e7e-4196-ba15-71e994061545",
          "target": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
          "sourceHandle": "output",
          "targetHandle": "IN"
        },
        {
          "id": "e_BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e_VARIABLE_97b4be77-0e77-42c2-a9af-0f5e0982970c__OUT_input",
          "source": "BLOCK_42ae73f3-0c24-4c98-b195-8b508b1b770e",
          "target": "VARIABLE_97b4be77-0e77-42c2-a9af-0f5e0982970c",
          "sourceHandle": "OUT",
          "targetHandle": "input"
        }
      ],
      "selectedNodes": [],
      "handleBranches": []
    }
  ]
}
END_PROGRAM