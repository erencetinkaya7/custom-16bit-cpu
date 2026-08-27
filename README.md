<div align="center">

# ⚙️ Custom 16-bit CPU

### A simple custom CPU built from scratch in SystemVerilog.

![SystemVerilog](https://img.shields.io/badge/SystemVerilog-RTL-blue)
![CPU](https://img.shields.io/badge/CPU-16--bit-purple)
![ISA](https://img.shields.io/badge/ISA-Custom-orange)
![Architecture](https://img.shields.io/badge/Control-Multi--Cycle-success)

**Custom ISA · Multi-cycle control · Python assembler · SystemVerilog**

</div>

---

## 🚀 Overview

A simple **16-bit custom CPU** implemented in SystemVerilog as a hands-on learning project for RTL design and computer architecture.

This project was built to explore the fundamentals of processor design before moving on to standard architectures such as RISC-V.

### ✨ Features

- ✅ 16-bit custom instruction format
- ✅ 8 general-purpose 8-bit registers
- ✅ Multi-cycle control unit with FSM
- ✅ Arithmetic and logic ALU
- ✅ Instruction and data memory
- ✅ Conditional branch and unconditional jump
- ✅ `LOAD` / `STORE`
- ✅ `NOP` / `HALT`
- ✅ Simple Python assembler
- ✅ Program loading with `$readmemh`

---

## 🧩 Instruction Set

| Instruction | Description |
|---|---|
| `ADD` | Add two registers |
| `SUB` | Subtract two registers |
| `AND` | Bitwise AND |
| `OR` | Bitwise OR |
| `XOR` | Bitwise XOR |
| `LDI` | Load immediate value |
| `LOAD` | Load data from memory |
| `STORE` | Store data to memory |
| `BEQ` | Branch if equal |
| `JMP` | Unconditional jump |
| `NOP` | No operation |
| `HALT` | Stop execution |

---

## 📁 Project Structure

```text
rtl/        SystemVerilog RTL modules
tb/         Testbenches
programs/   Assembly and memory files
tools/      Python assembler
```

---

## 💻 Example Program

```asm
LDI r1, 0
LDI r2, 1
LDI r3, 5
LDI r6, 0

LOOP:
ADD r1, r1, r2
ADD r6, r6, r1
BEQ r1, r3, END
JMP LOOP

END:
LDI r4, 20
STORE r6, [r4]
LOAD r5, [r4]
HALT
```

The program calculates:

```text
1 + 2 + 3 + 4 + 5 = 15
```

The result is stored in data memory, loaded back into a register, and the CPU then halts.

---

## 🛠️ Tools

`SystemVerilog` · `Icarus Verilog` · `GTKWave` · `Python 3`

---

<div align="center">

**Digital Design · RTL · CPU Architecture · SystemVerilog**

</div>
