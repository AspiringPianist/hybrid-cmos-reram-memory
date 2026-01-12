# Hybrid CMOS-ReRAM Memory Controller

**Team:** Memgrid Architects
**Focus:** AI Inference Edge Storage / General Purpose Ultra Low Power Storage

## Project Overview

We are designing a **Hybrid CMOS-ReRAM Memory Controller** utilizing the **SkyWater 130nm Open PDK**. Our goal is to replace leakage-heavy SRAM with high-density, non-volatile ReRAM (Resistive RAM) for edge AI applications.

### The Concept: "The Water Pipe"

To understand how ReRAM works, think of the memory cell as a water pipe with an adjustable valve:

* **Writing (Programming):** We apply high-pressure pulses to either "clog" the pipe (High Resistance = `0`) or "clear" it (Low Resistance = `1`).
* **Reading:** We trickle a tiny amount of water (current) through. If it flows fast, it's a `1`. If it barely flows, it's a `0`.
* **The Controller:** A Digital "Brain" that manages these valves, checking them constantly to ensure the data is stored correctly.

---

## System Architecture

The system bridges the gap between the "Smart but Weak" digital logic (1.8V) and the "Strong but Dumb" analog array (3.3V).

* **Digital Core:** Standard RTL FSM handling the "Program & Verify" algorithm.
* **Interface:** Level Shifters converting 1.8V logic signals to 3.3V analog drive signals.
* **Analog PHY:** The ReRAM array (1T1R) and Transimpedance Amplifiers (TIA) for reading current.

---

## 🔌 Memory Interface Specification

We expose a standard **Ready/Valid** handshake interface (similar to AXI-Lite) to ensure compatibility with future parallel computing consumers.

### System Signals

| Port Name | Width | Direction | Description |
| --- | --- | --- | --- |
| `clk` | 1 | Input | System Clock (Digital Domain) |
| `rst_n` | 1 | Input | Active Low Reset |

### Write Channel (Consumer → Controller)

| Port Name | Width | Direction | Description |
| --- | --- | --- | --- |
| `write_addr` | 32 | Input | Target Address |
| `write_data` | 32 | Input | Data to be written |
| `write_valid` | 1 | Input | **Handshake:** Valid data is on the bus |
| `write_ready` | 1 | Output | **Handshake:** Controller ready to accept |

### Read Channel (Controller → Consumer)

| Port Name | Width | Direction | Description |
| --- | --- | --- | --- |
| `read_addr` | 32 | Input | Target Address |
| `read_valid` | 1 | Input | **Handshake:** Valid read address on bus |
| `read_ready` | 1 | Output | **Handshake:** Controller ready to accept |
| `read_data` | 32 | Output | Data retrieved from ReRAM |
| `data_valid` | 1 | Output | Read Complete (Data Valid) |


<img width="638" height="226" alt="image" src="https://github.com/user-attachments/assets/be4d8046-33c0-4cba-b8f8-3b3d5c2f051f" />

---

## Technical Specifications

We utilize a ** (Bitline) Tuning Strategy** for fine-grained writing, as it offers better precision than Wordline modulation.

**Operating Voltages (Source: SkyWater PDK)**

| Operation | Word Line (WL) | Bit Line (BL) | Source Line (SL) | Pulse Width |
| --- | --- | --- | --- | --- |
| **FORM** (Init) | 1.4V - 2.0V | 2.6V - 3.1V | 0V | ~1 µs |
| **SET** (Write 1) | ~1.7V | ~2.4V | 0V | 100ns - 1µs |
| **RESET** (Write 0) | ~2.5V | 0V | ~2.6V | 100ns - 1µs |

---

## PDK Visuals

### Resistance Tuning Curves

We utilize the shallower slope of the  curve (Green/Blue) for precise multi-bit storage control.

<img width="599" height="449" alt="image" src="https://github.com/user-attachments/assets/f9fc2fe2-4278-4b52-b118-6543b6f9ae06" />


### Array Architecture

Our design supports standard 1T1R and high-density 1T4R extensions.

<img width="722" height="536" alt="image" src="https://github.com/user-attachments/assets/fb4cc6e4-44e6-4ba5-af41-5416d7aa3929" />

---

## Implementation Plan & Tool Flow

We follow an industry-standard Cadence RTL-to-GDSII flow.

* [ ] **Phase 1: Analog Characterization**
* **Tools:** `ADE Explorer`, `Spectre`
* **Goal:** Sweep 1T1R cell to verify I-V hysteresis and "Compensating SET" timing.


* [ ] **Phase 2: Analog PHY Layout**
* **Tools:** `Virtuoso Layout XL`
* **Goal:** Custom layout of Array, TIA, and Level Shifters (BEOL compliant).


* [ ] **Phase 3: Digital Implementation**
* **Tools:** `Innovus`, `OpenLane`
* **Goal:** Synthesize Verilog FSM to standard cell macro; perform PnR.


* [ ] **Phase 4: Top-Level Integration**
* **Tools:** `Virtuoso Assembly`, `Calibre/PVS`
* **Goal:** Import digital macro, connect power rings, run DRC/LVS, export **Final GDSII**.



---

## Weekly Updates (Week 01)

### Progress

* **Interface:** Defined standard Ready/Valid handshake for future scalability.
* **PDK Analysis:** Extracted Voltage parameters for 1T1R/1TnR topologies.
* **Strategy:** Validated Bitline Modulation () as the primary write tuning method.

### Challenges

* **Voltage Domain Crossing:** Bridging 1.8V (Digital)  3.3V (Analog) requires robust level shifter design.
* **Stochastic Writing:** Variable write latency requires a complex "Verify & Retry" loop in the FSM.

---

## 🔗 References

* [SkyWater ReRAM PDK Documentation](https://sky130-fd-pr-reram.readthedocs.io/en/latest/index.html)
* [Google SkyWater ReRAM Libraries (GitHub)](https://github.com/google/skywater-pdk-libs-sky130_fd_pr_reram)
* [Project Repository](https://github.com/AspiringPianist/hybrid-cmos-reram-memory)
