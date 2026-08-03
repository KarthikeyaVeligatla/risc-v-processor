# 🚀 32-bit Single-Cycle RISC-V (RV32I) Processor

A complete **32-bit Single-Cycle RISC-V (RV32I) Processor** designed from scratch using **Verilog HDL**. This project implements the RV32I base integer instruction set architecture and demonstrates the complete datapath, control logic, memory system, and execution flow of a single-cycle processor.

The processor was developed module-by-module, integrated into a complete CPU, and thoroughly verified through simulation using **Vivado Simulator**.

---

## 📌 Features

- ✅ RV32I ISA Compatible
- ✅ 32-bit Single-Cycle Architecture
- ✅ Modular RTL Design
- ✅ Designed entirely in Verilog HDL
- ✅ Fully Verified through Simulation
- ✅ Synthesizable RTL
- ✅ Clean Hierarchical Design

---

# 🏗 Processor Architecture

The processor consists of the following RTL modules:

1. Program Counter (PC)
2. Instruction Memory
3. Control Unit
4. Register File (32 × 32-bit)
5. Immediate Generator
6. ALU Control Unit
7. Arithmetic Logic Unit (ALU)
8. Data Memory
9. Next-PC / Branch & Jump Logic
10. Write Back Multiplexer

---

# 📖 Supported RV32I Instructions

## R-Type

- ADD
- SUB
- AND
- OR
- XOR
- SLL
- SRL
- SRA
- SLT
- SLTU

---

## I-Type Arithmetic

- ADDI
- ANDI
- ORI
- XORI
- SLLI
- SRLI
- SRAI
- SLTI
- SLTIU

---

## Load Instructions

- LB
- LH
- LW
- LBU
- LHU

---

## Store Instructions

- SB
- SH
- SW

---

## Branch Instructions

- BEQ
- BNE
- BLT
- BGE
- BLTU
- BGEU

---

## Jump Instructions

- JAL
- JALR

---

## Upper Immediate Instructions

- LUI
- AUIPC

---

# ⚙ Processor Datapath

The execution flow follows the standard single-cycle architecture:

```
          Program Counter
                 │
                 ▼
        Instruction Memory
                 │
                 ▼
          Control Unit
                 │
      ┌──────────┴──────────┐
      ▼                     ▼
 Register File        Immediate Generator
      │                     │
      └──────────┬──────────┘
                 ▼
                ALU
                 │
        ┌────────┴────────┐
        ▼                 ▼
   Data Memory      Branch/Jump Logic
        │                 │
        └────────┬────────┘
                 ▼
           Write Back
                 │
                 ▼
          Register File
```

---

# 📂 Project Structure

```
├── processor.v
├── program_counter.v
├── instruc_mem.v
├── control_unit.v
├── register_file.v
├── imm_gen.v
├── alu_ctrl.v
├── alu.v
├── data_mem.v
├── processor_tb.v
├── memory_program.mem
└── README.md
```

---

# 🧪 Verification

Each module was verified independently before integration.

## Individual Module Verification

- ✅ Program Counter
- ✅ Control Unit
- ✅ ALU Control
- ✅ Register File
- ✅ Immediate Generator
- ✅ ALU
- ✅ Data Memory

---

## Complete Processor Verification

The integrated processor was simulated using a custom RV32I test program verifying:

- Instruction Fetch
- Instruction Decode
- Register Read/Write
- Immediate Generation
- ALU Operations
- Memory Read
- Memory Write
- Branch Execution
- Jump Execution
- Write Back
- PC Update Logic

---

# ✔ Test Program Coverage

The processor successfully executes:

- Arithmetic Operations
- Logical Operations
- Shift Operations
- Comparison Instructions
- Load Instructions
- Store Instructions
- Branch Instructions
- Jump Instructions
- Upper Immediate Instructions

---

# 🛠 Development Tools

| Tool | Purpose |
|------|---------|
| Verilog HDL | RTL Design |
| Xilinx Vivado | Design & Simulation |
| Vivado Simulator | Functional Verification |

---

# 📸 Simulation Results

Repository includes simulation waveforms for:

- Processor Top-Level
- Program Counter
- Control Unit
- ALU Control
- ALU
- Data Memory
- Register File
- Complete Processor Execution

---

# 🎯 Learning Outcomes

This project strengthened my understanding of:

- Computer Architecture
- RISC-V ISA (RV32I)
- RTL Design
- Verilog HDL
- Datapath Design
- Control Logic Design
- Memory Systems
- Simulation & Debugging
- Digital System Verification

---

# 🚀 Future Improvements

- Five-Stage Pipelined Processor
- Hazard Detection Unit
- Data Forwarding Unit
- Pipeline Stall Logic
- Branch Prediction
- Instruction Cache
- Data Cache
- CSR Support
- RV32M Extension (Multiply/Divide)

---

# 👨‍💻 Author

**Karthikeya Veligatla**

Aspiring RTL Design / VLSI Engineer

Interested in:

- RTL Design
- Computer Architecture
- ASIC Design
- FPGA Development
- Digital Design Verification

LinkedIn:
(Add your LinkedIn URL)

---

## ⭐ If you found this project useful, consider giving it a Star!
