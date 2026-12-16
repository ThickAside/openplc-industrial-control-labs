# 06. Analog Instrumentation Simulator

## Problem Statement
Design an IEC 61131-3 Ladder Diagram (LD) signal-conditioning and diagnostics module that converts simulated **4–20 mA** analog transmitter currents into scaled engineering units across three independent process channels (**Temperature**, **Pressure**, and **Tank Level**). In addition to linear scaling, the program must perform live out-of-range fault diagnostics (`< 3.6 mA` under-range / open-loop and `> 21.0 mA` over-range / short-circuit) and generate measurement validity flags.

---

## Variable Definitions

### 1. Simulated Transmitter Inputs (`REAL`)
| Variable Name | Data Type | Initial Value | Description |
| :--- | :--- | :--- | :--- |
| `Temp_mA` | `REAL` | `12.0` | Simulated temperature transmitter current (`4.0`–`20.0 mA`) |
| `Pressure_mA` | `REAL` | `16.0` | Simulated pressure transmitter current (`4.0`–`20.0 mA`) |
| `Level_mA` | `REAL` | `8.0` | Simulated level transmitter current (`4.0`–`20.0 mA`) |

### 2. Scaled Engineering Outputs (`REAL`)
| Variable Name | Data Type | Initial Value | Engineering Range |
| :--- | :--- | :--- | :--- |
| `Temperature_C` | `REAL` | `0.0` | `0.0` to `150.0 °C` |
| `Pressure_bar` | `REAL` | `0.0` | `0.0` to `10.0 bar` |
| `Level_percent` | `REAL` | `0.0` | `0.0` to `100.0 %` |

### 3. Intermediate Scaling Registers (`REAL`)
| Variable Name | Data Type | Purpose |
| :--- | :--- | :--- |
| `Temp_Offset` | `REAL` | Live-zero offset (`Temp_mA - 4.0`) |
| `Temp_Fraction` | `REAL` | Normalized span fraction (`Temp_Offset / 16.0`) |
| `Pressure_Offset` | `REAL` | Live-zero offset (`Pressure_mA - 4.0`) |
| `Pressure_Fraction` | `REAL` | Normalized span fraction (`Pressure_Offset / 16.0`) |
| `Level_Offset` | `REAL` | Live-zero offset (`Level_mA - 4.0`) |
| `Level_Fraction` | `REAL` | Normalized span fraction (`Level_Offset / 16.0`) |

### 4. Analog Signal Diagnostics (`BOOL`)
| Variable Name | Data Type | Purpose |
| :--- | :--- | :--- |
| `TempLowFault` / `TempHighFault` | `BOOL` | Temperature under-range (`< 3.6 mA`) / over-range (`> 21.0 mA`) flags |
| `PressureLowFault` / `PressureHighFault` | `BOOL` | Pressure under-range (`< 3.6 mA`) / over-range (`> 21.0 mA`) flags |
| `LevelLowFault` / `LevelHighFault` | `BOOL` | Level under-range (`< 3.6 mA`) / over-range (`> 21.0 mA`) flags |
| `TempSensorFault` | `BOOL` | Composite temperature transmitter fault (`TempLowFault OR TempHighFault`) |
| `PressureSensorFault` | `BOOL` | Composite pressure transmitter fault (`PressureLowFault OR PressureHighFault`) |
| `LevelSensorFault` | `BOOL` | Composite level transmitter fault (`LevelLowFault OR LevelHighFault`) |
| `TempValid` | `BOOL` | Temperature measurement health flag (`NOT TempSensorFault`) |
| `PressureValid` | `BOOL` | Pressure measurement health flag (`NOT PressureSensorFault`) |
| `LevelValid` | `BOOL` | Level measurement health flag (`NOT LevelSensorFault`) |

---

## Scaling Mathematics & Diagnostic Logic

### 1. Linear 4–20 mA Scaling (`SUB` $\rightarrow$ `DIV` $\rightarrow$ `MUL`)
Each channel removes the `4.0 mA` live-zero offset, normalizes against the `16.0 mA` span (`20.0 - 4.0`), and multiplies by the full-scale engineering range:

$$\text{PV} = \left(\frac{I_{\text{mA}} - 4.0}{16.0}\right) \times \text{Range}$$

* **Temperature (`0–150 °C`):** $\text{Temperature\_C} = \frac{\text{Temp\_mA} - 4.0}{16.0} \times 150.0$
* **Pressure (`0–10 bar`):** $\text{Pressure\_bar} = \frac{\text{Pressure\_mA} - 4.0}{16.0} \times 10.0$
* **Tank Level (`0–100 %`):** $\text{Level\_percent} = \frac{\text{Level\_mA} - 4.0}{16.0} \times 100.0$

### 2. NAMUR-Style Out-of-Range Diagnostics (`LT` / `GT` / `OR`)
To distinguish a valid `4.0 mA` zero-scale reading from a broken wire or short circuit, each channel evaluates:

$$\text{SensorFault} = (I_{\text{mA}} < 3.6) \lor (I_{\text{mA}} > 21.0)$$
$$\text{Valid} = \neg \text{SensorFault}$$

---

## Verification Test Cases

| Test Case | `Temp_mA` | `Temperature_C` | `Pressure_mA` | `Pressure_bar` | `Level_mA` | `Level_percent` | Validity Flags |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Zero-Scale** | `4.0 mA` | `0.0 °C` | `4.0 mA` | `0.0 bar` | `4.0 mA` | `0.0 %` | All `TRUE` |
| **Mid-Range** | `12.0 mA` | `75.0 °C` | `16.0 mA` | `7.5 bar` | `8.0 mA` | `25.0 %` | All `TRUE` |
| **Full-Scale** | `20.0 mA` | `150.0 °C` | `20.0 mA` | `10.0 bar` | `20.0 mA` | `100.0 %` | All `TRUE` |
| **Fault Injection** | `3.0 mA` | Out-of-range | `22.0 mA` | Out-of-range | `2.0 mA` | Out-of-range | `FALSE` (Fault `TRUE`) |

---

## Ladder Logic & Simulation Screenshots


![Analog Instrumentation Simulator 1](docs/Analog%20Instrumentation%20(1).png)

![Analog Instrumentation Simulator 1](docs/Analog%20Instrumentation%20(2).png)

![Analog Instrumentation Simulator 1](docs/Analog%20Instrumentation%20(3).png)

![Analog Instrumentation Simulator 1](docs/Analog%20Instrumentation%20(4).png)
