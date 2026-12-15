# 04. Automatic Tank Filling System

## Problem Statement
Design an IEC 61131-3 Ladder Diagram (LD) control program for an automated industrial tank filling process. The system must latch into a **Filling** state upon a momentary start command, open an inlet valve until a high-level sensor triggers, and immediately halt operation if a stop command or emergency stop (E-Stop) fault occurs.

---

## Variable Definitions

| Variable Name | Data Type | Initial Value | Description |
| :--- | :--- | :--- | :--- |
| `StartPB` | `BOOL` | `FALSE` | Momentary normally-open (NO) start push button |
| `StopHealthy` | `BOOL` | `TRUE` | Normally-closed (NC) stop push button health signal (`FALSE` = pressed) |
| `EStopHealthy` | `BOOL` | `TRUE` | Normally-closed (NC) emergency stop loop health (`FALSE` = tripped) |
| `HighLevel` | `BOOL` | `FALSE` | High-level float/capacitive sensor (`TRUE` = tank full) |
| `SystemState` | `INT` | `0` | Finite State Machine register (`0` = Idle, `10` = Filling, `99` = Fault) |
| `RequestFill` | `BOOL` | `FALSE` | Transition flag to enter Filling state |
| `RequestIdle` | `BOOL` | `FALSE` | Transition flag to return to Idle state |
| `RequestFault` | `BOOL` | `FALSE` | Transition flag to enter Fault state |
| `InletValve` | `BOOL` | `FALSE` | Solenoid actuator controlling tank inlet flow |

---

## Control & State Logic

1. **State Transition Requests:**
   * **Idle $\rightarrow$ Filling (`RequestFill`):**
     $$\text{RequestFill} = (\text{SystemState} == 0) \land \text{StartPB} \land \text{StopHealthy} \land \text{EStopHealthy} \land \neg\text{HighLevel}$$
   * **Filling $\rightarrow$ Idle (`RequestIdle`):**
     $$\text{RequestIdle} = (\text{SystemState} == 10) \land \text{HighLevel} \land \text{StopHealthy} \land \text{EStopHealthy}$$
   * **Fault Detection (`RequestFault`):**
     $$\text{RequestFault} = \neg\text{StopHealthy} \lor \neg\text{EStopHealthy}$$

2. **State Execution & Output Mapping:**
   * `MOVE` blocks update `SystemState` based on active transition flags (`10` for Filling, `0` for Idle, `99` for Fault).
   * **Inlet Valve Actuation:**
     $$\text{InletValve} = (\text{SystemState} == 10) \land \text{StopHealthy} \land \text{EStopHealthy}$$

---

## Ladder Logic & Simulation Screenshots

### Ladder Diagram Overview
![Tank Filling System 1](docs/Tank%20Filling%20System%20(1).png)

![Tank Filling System 2](docs/Tank%20Filling%20System%20(2).png)