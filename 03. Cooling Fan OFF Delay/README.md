# 03 — Cooling Fan Off-Delay Control

## Problem Statement & Safety Requirements
A thermal management cooling fan controller with post-cooling run-on and an immediate emergency-stop override:

1. **Immediate Start:** Starts `FanRun` immediately when the temperature exceeds 60°C (`StartOnTempOver60 = TRUE`).
2. **5-Second Off-Delay:** Continues running `FanRun` for **5 seconds** (`T#5s`) after `StartOnTempOver60` drops back to `FALSE` to dissipate residual heat.
3. **Immediate E-Stop Cutoff:** Stops `FanRun` immediately if `EStopHealthy` becomes `FALSE`, even mid-countdown.

## Variables & Function Blocks

| Name | Data Type | Class | Purpose |
| :--- | :--- | :--- | :--- |
| `StartOnTempOver60` | `BOOL` | Local | `TRUE` when process temperature $> 60^\circ\text{C}$ |
| `EStopHealthy` | `BOOL` | Local | `TRUE` when Emergency-Stop circuit is healthy |
| `FanRun` | `BOOL` | Local | Cooling fan output coil |
| `FanOffDelay` | `TOF` | Local | Off-delay timer (`PT = T#5s`) holding `Q` active after `IN` falls |

## Boolean Logic & Truth Table

$$FanRun = FanOffDelay.Q \land EStopHealthy$$

| `StartOnTempOver60` | `EStopHealthy` | `FanOffDelay.Q` | `FanRun` | Behavior |
| :---: | :---: | :---: | :---: | :--- |
| `0` | `1` | `0` | **`0`** | Idle (Temp $\le 60^\circ\text{C}$ and $>5\text{s}$ elapsed) |
| `1` | `1` | `1` | **`1`** | Temp $> 60^\circ\text{C}$ — fan starts immediately |
| `0` | `1` | `1` | **`1`** | Temp $\le 60^\circ\text{C}$ — fan continues running for $5\text{s}$ |
| `0` or `1` | `0` | `0` or `1` | **`0`** | E-Stop unhealthy — immediate cutoff |

## Ladder Diagram
![Fan Off Delay Control Ladder](docs/Fan%20Off%20Delay%20Control%20Ladder.png)