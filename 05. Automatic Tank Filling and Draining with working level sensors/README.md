# 05. Automatic Tank Filling and Draining with Working Level Sensors

## Problem Statement
Extend the automated tank control system into a complete closed-loop fill-and-drain batch cycle with an integrated **internal plant simulation**. Upon receiving a start command, the system fills the tank until a virtual high-level sensor trips, automatically transitions to draining until a virtual low-level sensor clears, and returns to an idle standby state—all while continuously monitoring fail-safe stop and E-Stop interlocks.

---

## Variable Definitions

### Control & State Machine Variables
| Variable Name | Data Type | Initial Value | Description |
| :--- | :--- | :--- | :--- |
| `StartPB` | `BOOL` | `FALSE` | Momentary NO start push button |
| `StopHealthy` | `BOOL` | `TRUE` | NC stop button health signal (`FALSE` = pressed) |
| `EStopHealthy` | `BOOL` | `TRUE` | NC E-Stop safety loop health (`FALSE` = tripped) |
| `HighLevel` | `BOOL` | `FALSE` | Virtual high-level sensor (`TRUE` when `TankLevel > 90`) |
| `LowLevel` | `BOOL` | `FALSE` | Virtual low-level sensor (`TRUE` when `TankLevel <= 10`) |
| `SystemState` | `INT` | `0` | FSM state (`0` = Idle, `10` = Filling, `20` = Draining, `99` = Fault) |
| `RequestFill` | `BOOL` | `FALSE` | Transition flag (`0` $\rightarrow$ `10`) |
| `RequestDrain` | `BOOL` | `FALSE` | Transition flag (`10` $\rightarrow$ `20`) |
| `RequestIdle` | `BOOL` | `FALSE` | Transition flag (`20` $\rightarrow$ `0` or Fault reset) |
| `RequestFault` | `BOOL` | `FALSE` | Transition flag (Any state $\rightarrow$ `99`) |
| `InletValve` | `BOOL` | `FALSE` | Solenoid valve for tank filling |
| `DrainValve` | `BOOL` | `FALSE` | Solenoid valve for tank draining |

### Plant Simulation Variables
| Variable Name | Data Type | Initial Value | Description |
| :--- | :--- | :--- | :--- |
| `TankLevel` | `INT` | `0` | Simulated fluid level (`0` to `100` units) |
| `SimTimer` | `TON` | — | Self-resetting 1-second timer (`PT = T#1s`) |
| `OneSecPulse` | `BOOL` | `FALSE` | 1 Hz single-scan pulse for deterministic simulation math |

---

## Control & Simulation Logic

1. **Finite State Machine (FSM) Transitions:**
   * **Idle (`0`) $\rightarrow$ Filling (`10`):** Triggered by `StartPB` when safety inputs are healthy and `HighLevel` is `FALSE`.
   * **Filling (`10`) $\rightarrow$ Draining (`20`):** Triggered automatically when `HighLevel` becomes `TRUE`.
   * **Draining (`20`) $\rightarrow$ Idle (`0`):** Triggered automatically when `LowLevel` becomes `TRUE`.
   * **Any State $\rightarrow$ Fault (`99`):** Triggered immediately if `StopHealthy` or `EStopHealthy` drops to `FALSE`, de-energizing both valves.

2. **Output Actuation:**
   $$\text{InletValve} = (\text{SystemState} == 10) \land \text{StopHealthy} \land \text{EStopHealthy}$$
   $$\text{DrainValve} = (\text{SystemState} == 20) \land \text{StopHealthy} \land \text{EStopHealthy}$$

3. **Closed-Loop Tank Physics Simulation (1 Hz):**
   * **Clock Pulse:** A negated `OneSecPulse` contact drives `SimTimer` (`T#1s`) to emit a 1-scan pulse every second (preventing 20 ms scan-cycle runaway).
   * **Fill Rate:** When `InletValve` and `OneSecPulse` are `TRUE`, `TankLevel` increments by `+2` units/sec (clamped via `LIMIT` to `0..100`).
   * **Drain Rate:** When `DrainValve` and `OneSecPulse` are `TRUE`, `TankLevel` decrements by `-3` units/sec (clamped via `LIMIT` to `0..100`).
   * **Virtual Sensors:** `GT` (`TankLevel > 90`) drives `HighLevel`, and `LE` (`TankLevel <= 10`) drives `LowLevel`.

---

## Ladder Logic & Simulation Screenshots


![Tank Level System 1](docs/Tank%20Level%20System%20(1).png)

![Tank Level System 2](docs/Tank%20Level%20System%20(2).png)

![Tank Level System 3](docs/Tank%20Level%20System%20(3).png)

![Tank Level System 4](docs/Tank%20Level%20System%20(4).png)