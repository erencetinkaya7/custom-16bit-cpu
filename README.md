# Custom 16-bit CPU

A simple 16-bit CPU implemented in SystemVerilog as a learning project for RTL design and computer architecture.

## Features

- 16-bit custom instruction format
- 8 general-purpose 8-bit registers
- Multi-cycle control unit with FSM
- ALU with arithmetic and logic operations
- Instruction memory and data memory
- Conditional branch and unconditional jump
- LOAD and STORE instructions
- NOP and HALT support
- Simple Python assembler
- Program loading with `$readmemh`

## Instruction Set

| Instruction | Description |
|---|---|
| ADD | Add two registers |
| SUB | Subtract two registers |
| AND | Bitwise AND |
| OR | Bitwise OR |
| XOR | Bitwise XOR |
| LDI | Load immediate value |
| LOAD | Load data from memory |
| STORE | Store data to memory |
| BEQ | Branch if equal |
| JMP | Unconditional jump |
| NOP | No operation |
| HALT | Stop execution |

## Project Structure

```text
rtl/        SystemVerilog RTL modules
tb/         Testbenches
programs/   Assembly and memory files
tools/      Python assembler
```

## Example Program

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

This program calculates:

```text
1 + 2 + 3 + 4 + 5 = 15
```

The result is stored in data memory, loaded back into a register, and the CPU then halts.

## Tools

- SystemVerilog
- Icarus Verilog
- GTKWave
- Python 3
