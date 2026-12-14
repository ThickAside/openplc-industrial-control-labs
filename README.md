# OpenPLC Industrial Control Labs (IEC 61131-3 Ladder Logic)

A collection of industrial control and automation modules designed, simulated, and verified in **OpenPLC Editor v4.4.1** using **Ladder Diagram (LD)** programming. Each module implements fail-safe interlocks, deterministic state latching, IEC timers (`TON`/`TOF`), and up-counters (`CTU`).

## Repository Contents

| Lab | Module | Core Control Concepts |
| :--- | :--- | :--- |
| **[01 - Motor Start/Stop Latch](./01.%20Motor%20Start%20and%20Stop%20Latch/)** | Three-Wire Motor Control | Seal-in latching circuit, Normally Closed (NC) fail-safe stop & overload interlocks |
| **[02 - Delayed Pump Control & Cycle Counter](./02.%20Delayed%20pump%20control%20ctu/)** | Automated Water-Transfer Pump | Fault-unlatching request logic, `TON` startup delay (`T#5s`), falling-edge detection (`]N[`), `CTU` cycle counter |
| **[03 - Cooling Fan Off-Delay Control](./03.%20Cooling%20Fan%20OFF%20Delay/)** | Thermal Post-Cooling Fan | `TOF` off-delay run-on timer (`T#5s`), immediate E-Stop override |

## Tools & Standards
* **IDE & Simulator:** OpenPLC Editor v4.4.1 (Autonomy Edge)
* **Standard:** IEC 61131-3 Ladder Diagram (LD)