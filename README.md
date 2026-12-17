# OpenPLC Industrial Control Labs (IEC 61131-3 Ladder Logic)

A collection of industrial control and automation modules designed, simulated, and verified in **OpenPLC Editor v4.4.1** using **Ladder Diagram (LD)** programming. Each module implements fail-safe interlocks, deterministic state latching, IEC timers (`TON`/`TOF`), up-counters (`CTU`), finite state machines (FSM), and process simulation blocks.

## Repository Contents

| Lab | Module | Core Control Concepts |
| :--- | :--- | :--- |
| **[01 - Motor Start/Stop Latch](./01.%20Motor%20Start%20and%20Stop%20Latch/)** | Three-Wire Motor Control | Seal-in latching circuit, Normally Closed (NC) fail-safe stop & overload interlocks |
| **[02 - Delayed Pump Control & Cycle Counter](./02.%20Delayed%20pump%20control%20ctu/)** | Automated Water-Transfer Pump | Fault-unlatching request logic, `TON` startup delay (`T#5s`), falling-edge detection (`]N[`), `CTU` cycle counter |
| **[03 - Cooling Fan Off-Delay Control](./03.%20Cooling%20Fan%20OFF%20Delay/)** | Thermal Post-Cooling Fan | `TOF` off-delay run-on timer (`T#5s`), immediate E-Stop override |
| **[04 - Automatic Tank Filling System](./04.%20Automatic%20Tank%20Filling%20System/)** | Automated Tank Fill Controller | Integer-based Finite State Machine (`MOVE`), high-level sensor cutoff, NC stop & E-Stop fault state (`99`) |
| **[05 - Automatic Tank Filling and Draining](./05.%20Automatic%20Tank%20Filling%20and%20Draining%20with%20working%20level%20sensors/)** | Closed-Loop Fill & Drain Batch Process | Multi-state FSM (`Idle`/`Fill`/`Drain`/`Fault`), 1 Hz `TON` clock pulse, `ADD`/`SUB`/`LIMIT` plant simulation, `GT`/`LE` virtual level sensors |
| **[06 - Analog Instrumentation Simulator](./06.%20Analog%20Instrumentation%20Simulator/)** | 4–20 mA Signal Scaling & Diagnostics | Floating-point arithmetic (`SUB`, `DIV`, `MUL`), `LT`/`GT` out-of-range fault detection (`< 3.6 mA` / `> 21 mA`) |
| **[07 - Instrument-to-PLC Integration](./07.%20Instrument-to-PLC%20Integration/)** | Bidirectional 4–20 mA AI/AO Integration | AI engineering scaling (`SUB`/`DIV`/`MUL`), AO inverse valve command scaling (`DIV`/`MUL`/`ADD`), signal architecture & troubleshooting |


## Tools & Standards
- **IDE & Simulator:** OpenPLC Editor v4.4.1 (Autonomy Edge)
- **Standard:** IEC 61131-3 Ladder Diagram (LD)