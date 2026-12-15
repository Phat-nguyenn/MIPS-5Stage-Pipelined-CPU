# MIPS32 5-Stage Pipelined Processor with Hazard Handling

A 32-bit 5-stage pipelined MIPS processor featuring hardware **Hazard Detection**, **Data Forwarding**, and **Branch Flushing** mechanisms, designed and verified in **Intel Quartus II** using Schematic Block Diagrams (`.bdf`) and Verilog HDL (`.v`).

---

## 🏗️ Processor Architecture

The processor implements the classic 5-stage MIPS pipeline architecture (`IF` → `ID` → `EX` → `MEM` → `WB`) separated by inter-stage pipeline registers (`IF/ID`, `ID/EX`, `EX/MEM`, `MEM/WB`):

![MIPS32 5-Stage Pipeline Architecture](docs/pipeline_architecture.jpg)

### Pipeline Stages
1. **Instruction Fetch (`IF`):** Fetches 32-bit instructions from Instruction Memory (`IMEM.v`) and updates the Program Counter (`PC`).
2. **Instruction Decode (`ID`):** Decodes opcodes via `ControlUnit.bdf`, reads source registers (`Rs`, `Rt`), and performs sign-extension (`SignExtend`).
3. **Execute (`EX`):** Performs ALU operations (`ALU` & `ALU_Control`), resolves branch targets, and handles destination register selection (`RegDst.bdf`).
4. **Memory Access (`MEM`):** Handles data memory read/write operations (`DATA_MEMORY` / `M.bdf`) and resolves branch `PCSrc` logic.
5. **Write Back (`WB`):** Writes ALU results or loaded memory data back to the Register File (`WB.bdf`).

---

## 📋 Supported Instruction Set (14 Instructions)

The processor supports a subset of **14 MIPS32 instructions** across R-Type and I-Type formats:

| # | Instruction | Type | Opcode (Hex) | Funct (Hex) | Operation / RTL Semantics |
| :-: | :--- | :---: | :---: | :---: | :--- |
| 1 | `add rd, rs, rt` | R | `0x00` | `0x20` | `R[rd] = R[rs] + R[rt]` |
| 2 | `sub rd, rs, rt` | R | `0x00` | `0x22` | `R[rd] = R[rs] - R[rt]` |
| 3 | `and rd, rs, rt` | R | `0x00` | `0x24` | `R[rd] = R[rs] & R[rt]` |
| 4 | `or rd, rs, rt` | R | `0x00` | `0x25` | `R[rd] = R[rs] \| R[rt]` |
| 5 | `nor rd, rs, rt` | R | `0x00` | `0x27` | `R[rd] = ~(R[rs] \| R[rt])` |
| 6 | `sll rd, rt, shamt` | R | `0x00` | `0x00` | `R[rd] = R[rt] << shamt` |
| 7 | `srl rd, rt, shamt` | R | `0x00` | `0x02` | `R[rd] = R[rt] >> shamt` |
| 8 | `addi rt, rs, imm` | I | `0x08` | — | `R[rt] = R[rs] + SignExt(imm)` |
| 9 | `ori rt, rs, imm` | I | `0x0D` | — | `R[rt] = R[rs] \| ZeroExt(imm)` |
| 10 | `andi rt, rs, imm` | I | `0x0C` | — | `R[rt] = R[rs] & ZeroExt(imm)` |
| 11 | `lw rt, offset(rs)` | I | `0x23` | — | `R[rt] = Mem[R[rs] + SignExt(offset)]` |
| 12 | `sw rt, offset(rs)` | I | `0x2B` | — | `Mem[R[rs] + SignExt(offset)] = R[rt]` |
| 13 | `bne rs, rt, label` | I | `0x05` | — | `if (R[rs] != R[rt]) PC = PC + 4 + (SignExt(offset) << 2)` |
| 14 | `beq rs, rt, label` | I | `0x04` | — | `if (R[rs] == R[rt]) PC = PC + 4 + (SignExt(offset) << 2)` |

<details>
<summary>📷 View Original Instruction Set Reference Table</summary>
<br>

![Supported 14 MIPS Instructions](docs/instruction_set.jpg)

</details>

---

## ⚡ Hazard Handling Mechanisms

- **Data Hazards (RAW):** Resolved through **Data Forwarding** (`forwarding_unit`) routing intermediate results from `EX/MEM` and `MEM/WB` pipeline buffers directly back to the `EX` stage ALU inputs (`ForwardA`, `ForwardB`).
- **Load-Use Data Hazards:** Detected by `HazardDetectionUnit.bdf`, which stalls the pipeline for one clock cycle by freezing `PC` and `IF/ID` while flushing `ID/EX` (`STALL` / `NOP` bubble).
- **Control Hazards:** Handled via branch hazard detection (`Logic PCSrc` at `MEM` stage) and pipeline flushing (`Flush` on `IF/ID`, `ID/EX`, `EX/MEM`) when `beq` / `bne` branch conditions are taken.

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
