# 01 — Motor Start/Stop Latching Control

## Problem Statement & Safety Requirements
A standard three-wire industrial motor control circuit that starts a motor on a momentary pushbutton press, maintains operation after the button is released, and immediately drops out if a stop command or thermal overload occurs.

* **Momentary Start:** Pressing `StartPB` energizes `MotorRun` and seals in a parallel holding path.
* **Fail-Safe Interlocks:** `StopHealthy` and `OverloadHealthy` represent Normally Closed (NC) field contacts—loss of signal (`FALSE`) immediately de-energizes the motor and breaks the latch so the motor cannot restart automatically when the fault clears.

## Variables & Function Blocks

| Variable | Data Type | Class | Purpose |
| :--- | :--- | :--- | :--- |
| `StartPB` | `BOOL` | Local | Momentary Start pushbutton input |
| `StopHealthy` | `BOOL` | Local | `TRUE` when Stop circuit is healthy (NC) |
| `OverloadHealthy` | `BOOL` | Local | `TRUE` when no thermal overload fault exists (NC) |
| `MotorRun` | `BOOL` | Local | Motor contactor output coil and parallel seal-in contact |

## Boolean Logic & Truth Table

$$MotorRun = (StartPB \lor MotorRun) \land StopHealthy \land OverloadHealthy$$

| State | `StartPB` | `StopHealthy` | `OverloadHealthy` | `MotorRun` | Behavior |
| :--- | :---: | :---: | :---: | :---: | :--- |
| Initial Idle | `0` | `1` | `1` | **`0`** | Ready; waiting for start command |
| Press Start | `1` | `1` | `1` | **`1`** | Energizes output and closes parallel latch |
| Release Start | `0` | `1` | `1` | **`1`** | Remains latched via parallel `MotorRun` contact |
| Press Stop | `0` | `0` | `1` | **`0`** | Breaks circuit and unlatches `MotorRun` |
| Overload Fault | `0` | `1` | `0` | **`0`** | Breaks circuit and unlatches `MotorRun` |

## Ladder Diagram
![Motor Start and Stop Ladder](docs/Motor%20Start%20and%20Stop%20Ladder.png)