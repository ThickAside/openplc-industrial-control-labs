# 07. Instrument-to-PLC Integration

## Problem Statement
Design an IEC 61131-3 Ladder Diagram (LD) module in OpenPLC Editor v4.4.1 demonstrating bidirectional **4–20 mA** analog signal integration between field instrumentation and a PLC:
- **Analog Input (AI) Scaling:** Converts simulated 4–20 mA transmitter currents into engineering units for tank level (`0–100%`) and temperature (`0–100 °C`).
- **Analog Output (AO) Inverse Scaling:** Converts a desired control valve position command (`0–100%`) back into a 4–20 mA current output signal.

## System Signal Architecture
- **Input Path (AI):** Water Tank → Sensor → Transmitter (4–20 mA) → AI Module → PLC CPU → Engineering Value (%, °C)
- **Output Path (AO):** PLC CPU → Valve Position Command (0–100%) → AO Module → Control Valve Positioner (4–20 mA) → Control Valve

## Variables (`REAL`)
- **Simulated AI Inputs:** `Level_mA` (initial `8.0`), `Temperature_mA` (initial `12.0`)
- **Scaled AI Outputs:** `Level_percent` (initial `0.0`), `Temperature_C` (initial `0.0`)
- **Intermediate AI Registers:** `Level_Offset`, `Level_Fraction`, `Temp_Offset`, `Temp_Fraction`
- **AO Command & Output:** `ValvePositionCmd` (initial `25.0`), `ValveFraction` (initial `0.0`), `ValveCurrentOffset` (initial `0.0`), `Valve_mA` (initial `0.0`)

## Scaling Mathematics
- **Level Input Scaling (`0–100 %`):** `Level_percent = ((Level_mA - 4.0) / 16.0) * 100.0` (`SUB` → `DIV` → `MUL`)
- **Temperature Input Scaling (`0–100 °C`):** `Temperature_C = ((Temperature_mA - 4.0) / 16.0) * 100.0` (`SUB` → `DIV` → `MUL`)
- **Control Valve Output Scaling (`4–20 mA`):** `Valve_mA = 4.0 + ((ValvePositionCmd / 100.0) * 16.0)` (`DIV` → `MUL` → `ADD`)

## Verification Results
- **Level AI:** `4.0 mA` = `0.0 %`, `8.0 mA` = `25.0 %`, `16.0 mA` = `75.0 %`, `20.0 mA` = `100.0 %`
- **Temperature AI:** `4.0 mA` = `0.0 °C`, `12.0 mA` = `50.0 °C`, `18.0 mA` = `87.5 °C`, `20.0 mA` = `100.0 °C`
- **Valve AO:** `0.0 %` = `4.0 mA`, `25.0 %` = `8.0 mA`, `50.0 %` = `12.0 mA`, `75.0 %` = `16.0 mA`, `100.0 %` = `20.0 mA`

## Key Field Troubleshooting Concepts
- **Open-Loop / Broken Wire:** Drops signal to ~`0 mA`, allowing the PLC to flag a fault instead of misinterpreting it as a valid `0%` (`4 mA`) measurement.
- **Signal Type Mismatch:** Configuring an AI channel for voltage when receiving current causes invalid or missing readings.
- **Signal Instability:** Commonly caused by EMI, poor grounding, loose terminations, damaged cabling, or improper shielding.
- **Signal Isolators:** Electrically isolate field and PLC circuits to eliminate ground loops, attenuate noise, and protect hardware.

## Ladder Logic & Simulation Screenshots

### Ladder Diagram Overview
![Instrument PLC Integration 1](docs/Instrument%20PLC%20Integration%20(1).png)

![Instrument PLC Integration 2](docs/Instrument%20PLC%20Integration%20(2).png)
