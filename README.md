# MIPS32 5-Stage Pipelined Processor with Hazard Handling

A 32-bit 5-stage pipelined MIPS processor featuring hardware **Hazard Detection** and **Data Forwarding** mechanisms, designed and verified in **Intel Quartus II** using Schematic Block Diagrams (`.bdf`) and Verilog HDL (`.v`).

> **Course Project:** CE118 — Digital Logic Design / Computer Architecture (UIT - VNUHCM)

---

## 🏗️ Processor Architecture

The processor implements the classic 5-stage MIPS pipeline architecture (`IF` → `ID` → `EX` → `MEM` → `WB`) separated by inter-stage pipeline registers (`IF/ID`, `ID/EX`, `EX/MEM`, `MEM/WB`):

1. **Instruction Fetch (`IF`):** Fetches 32-bit instructions from Instruction Memory (`IMEM.v`) and updates the Program Counter (`PC`).
2. **Instruction Decode (`ID`):** Decodes opcodes via `ControlUnit.bdf`, reads source registers (`Rs`, `Rt`), and performs sign-extension.
3. **Execute (`EX`):** Performs ALU operations, resolves branch targets, and handles destination register selection (`RegDst.bdf`).
4. **Memory Access (`MEM`):** Handles data memory read/write operations (`M.bdf`).
5. **Write Back (`WB`):** Writes ALU results or loaded memory data back to the Register File (`WB.bdf`).

### ⚡ Hazard Handling Mechanisms
* **Data Hazards (RAW):** Resolved through **Data Forwarding** paths from `EX/MEM` and `MEM/WB` pipeline buffers directly to the `EX` stage inputs.
* **Load-Use Data Hazards:** Detected by `HazardDetectionUnit.bdf`, which stalls the pipeline for one clock cycle (inserting a `NOP` bubble into `ID/EX` and freezing `PC` and `IF/ID`).
* **Control Hazards:** Handled via branch hazard detection and pipeline flushing when branch conditions are met.

---

## 📂 Repository Structure

| File / Module | Description |
| :--- | :--- |
| `pipline5level.qpf` / `.qsf` | Top-level Quartus II project and settings files |
| `block1.bdf` | Top-level datapath and control integration schematic |
| `IMEM.v` | Instruction Memory module (Verilog HDL) |
| `ControlUnit.bdf` | Main instruction decoder & control signal generator |
| `HazardDetectionUnit.bdf` | Stall & bubble insertion logic for Load-Use/Control hazards |
| `ID-EX-*.bdf` / `.bsf` | Pipeline buffer registers (`Rs`, `Rt`, `Rd`, `ReadData1`, `ReadData2`, control signals) |
| `EX.bdf`, `M.bdf`, `WB.bdf` | Execution, Memory, and Write-Back stage modules & symbols |
| `reg_1bit.bdf` ~ `reg_32bit.bdf` | Parameterized D flip-flop register building blocks |
| `Waveform.vwf` | Vector Waveform File for functional timing simulation |

---

## 🚀 How to Run & Simulate

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/Phat-nguyenn/MIPS-5Stage-Pipelined-CPU.git](https://github.com/Phat-nguyenn/MIPS-5Stage-Pipelined-CPU.git)
