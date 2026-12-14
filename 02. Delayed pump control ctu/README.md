# 02 — Delayed Pump Control with Automatic Cycle Counter

## Problem Statement & Safety Requirements
An industrial water-transfer pump system with a pre-start warning delay, full safety unlatching, and automatic cycle counting.

1. Pressing `StartPB` latches an operating request (`PumpRequest`) only if all four safety permissives (`StopHealthy`, `LevelOk`, `OverloadHealthy`, `EStopHealthy`) are healthy.
2. Once `PumpRequest` and all permissives are satisfied, `StartUpTimer` (`TON`) runs a **5-second startup delay** (`T#5s`) before energizing `PumpRun`.
3. Any stop, low-level, overload, or emergency-stop trip immediately de-energizes `PumpRun` **and unlatches `PumpRequest`**, preventing unintended automatic restarts upon fault recovery.
4. Each completed pump cycle triggers a falling-edge pulse (`]N[` on `PumpRun`) into `CycleComplete`, incrementing `CycleCounter` (`CTU`, `PV = 10`). `ResetCounter` zeroes the accumulated count.

## Variables & Function Blocks

| Name | Data Type | Class | Purpose |
| :--- | :--- | :--- | :--- |
| `StartPB` | `BOOL` | Local | Momentary Start pushbutton input |
| `StopHealthy` | `BOOL` | Local | Stop circuit healthy (`TRUE` = healthy) |
| `LevelOk` | `BOOL` | Local | Source tank level sufficient (`TRUE` = OK) |
| `OverloadHealthy` | `BOOL` | Local | Motor thermal overload healthy (`TRUE` = no fault) |
| `EStopHealthy` | `BOOL` | Local | Emergency-stop circuit healthy (`TRUE` = healthy) |
| `PumpRequest` | `BOOL` | Local | Latched pump operating request |
| `PumpRun` | `BOOL` | Local | Physical pump motor output |
| `CycleComplete` | `BOOL` | Local | One-scan pulse generated on `PumpRun` falling edge |
| `ResetCounter` | `BOOL` | Local | Resets `CycleCounter.CV` to `0` |
| `StartUpTimer` | `TON` | Local | On-delay timer (`PT = T#5s`) for startup delay |
| `CycleCounter` | `CTU` | Local | Up-counter (`PV = 10`) tracking completed pump cycles |

## Boolean Logic Equations

$$\text{Permissives} = StopHealthy \land LevelOk \land OverloadHealthy \land EStopHealthy$$

$$PumpRequest = (StartPB \lor PumpRequest) \land \text{Permissives}$$

$$StartUpTimer.IN = PumpRequest \land \text{Permissives}$$

$$PumpRun = StartUpTimer.Q$$

## Ladder Diagram
![Pump Control System Ladder](docs/Pump%20Control%20System%20Ladder.png)