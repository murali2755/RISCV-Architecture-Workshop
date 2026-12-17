
# Day 2 – RISC-V ABI and Assembly Language Programming

## RISC-V Architecture Workshop

Day 2 focuses on the Application Binary Interface (ABI), RISC-V register organization, instruction formats, memory addressing, assembly language programming and verification using the Spike ISA simulator.

---

## 1. Learning Objectives

- Understand the Application Binary Interface.
- Study RISC-V general-purpose registers.
- Understand different instruction formats.
- Learn memory addressing and data transfer instructions.
- Understand function calling conventions.
- Integrate C programs with assembly language.
- Execute RISC-V programs using Spike.
- Analyze instructions and register values using debugging.

---

## 2. Application Binary Interface (ABI)

The Application Binary Interface defines the conventions used by compiled programs to communicate with other functions, libraries and system software.

The ABI specifies:

- Register usage
- Function argument passing
- Return values
- Stack organization
- Data type sizes and alignment
- Function calling conventions

The ABI allows C programs and assembly language functions to communicate correctly.

![Application Binary Interface](abi.png)

---

## 3. RISC-V Register Organization

RISC-V provides 32 general-purpose integer registers, represented as x0 to x31.

In RV64, each integer register is 64 bits wide.

| Register | ABI Name | Function |
|---|---|---|
| x0 | zero | Constant zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x3 | gp | Global pointer |
| x4 | tp | Thread pointer |
| x5-x7 | t0-t2 | Temporary registers |
| x8 | s0/fp | Saved register / Frame pointer |
| x9 | s1 | Saved register |
| x10-x11 | a0-a1 | Arguments and return values |
| x12-x17 | a2-a7 | Function arguments |
| x18-x27 | s2-s11 | Saved registers |
| x28-x31 | t3-t6 | Temporary registers |

![RISC-V Registers](registers.png)

### Register Classification

- Argument registers: a0-a7
- Temporary registers: t0-t6
- Saved registers: s0-s11
- Return address register: ra
- Stack pointer: sp
- Constant zero register: zero

Temporary and argument registers are caller-saved, whereas saved registers are callee-saved.

---

## 4. RISC-V Instruction Formats

The base RISC-V instruction set uses 32-bit instruction encodings.

| Format | Purpose | Examples |
|---|---|---|
| R-Type | Register operations | add, sub, and, or |
| I-Type | Immediate operations and loads | addi, ld, jalr |
| S-Type | Store operations | sw, sd |
| B-Type | Conditional branches | beq, bne, blt |
| U-Type | Upper immediate operations | lui, auipc |
| J-Type | Jump operations | jal |

### Instruction Fields

- opcode: Specifies the instruction operation.
- rd: Destination register.
- rs1: First source register.
- rs2: Second source register.
- funct3: Additional operation selection.
- funct7: Additional instruction identification.
- imm: Immediate constant or offset.

![RISC-V Instruction Formats](instruction_formats.png)

---

## 5. Memory Organization and Addressing

RISC-V uses byte-addressable memory.

Each memory address identifies one byte of data.

| Data Type | Size |
|---|---|
| Byte | 8 bits |
| Halfword | 16 bits |
| Word | 32 bits |
| Doubleword | 64 bits |

RISC-V follows a load-store architecture.

Arithmetic operations are performed using registers, while load and store instructions transfer data between registers and memory.

![Memory Organization](memory.png)

---

## 6. RISC-V Assembly Instructions

### Load Instruction

```asm
ld x8, 16(x23)
```

Loads a 64-bit value from the memory address x23 + 16 into register x8.

### Addition Instruction

```asm
add x8, x24, x8
```

Adds the contents of x24 and x8 and stores the result in x8.

### Store Instruction

```asm
sd x8, 8(x23)
```

Stores the 64-bit value in x8 at the memory address x23 + 8.

### Add Immediate Instruction

```asm
addi a2, a2, 1
```

Increments the value of register a2 by one.

### Branch Instruction

```asm
blt a2, a3, loop
```

Branches to the loop label if the signed value in a2 is less than a3.

![Assembly Instructions](instructions.png)

---

## 7. Function Calling Convention

RISC-V uses ABI conventions to transfer arguments and return values between functions.

- a0-a7 are used to pass function arguments.
- a0 and a1 are used for return values.
- ra stores the return address.
- sp points to the stack.
- Saved registers must be preserved by the callee when used.

The jal instruction can call a function and save the return address.

The ret pseudo-instruction returns control to the calling function.

```asm
jal ra, load
```

```asm
ret
```

![Function Calling Convention](function_call.png)

---

# 8. Practical Lab – C and Assembly Language Integration

## Objective

To calculate the sum of integers from 1 to 9 using a C program that calls a RISC-V assembly language function.

## C Program – sum.c

```c
#include <stdio.h>

extern int load(int x, int y);

int main()
{
    int result = 0;
    int count = 9;

    result = load(0, count + 1);

    printf("Sum of numbers from 1 to %d is %d\n",
           count, result);

    return 0;
}
```

The C program passes two arguments to the assembly function using registers a0 and a1.

![C Program](c_program.png)

---

## 9. Assembly Program – load.S

```asm
.section .text
.global load
.type load, @function

load:
    add a2, a0, zero
    add a3, a0, a1
    add a4, a0, zero

loop:
    add a4, a2, a4
    addi a2, a2, 1
    blt a2, a3, loop

    add a0, a4, zero
    ret

.size load, .-load
```

### Register Usage

| Register | Purpose |
|---|---|
| a0 | First argument and return value |
| a1 | Second argument |
| a2 | Loop counter |
| a3 | Loop limit |
| a4 | Accumulated sum |

The assembly function initializes the registers, performs repeated addition and returns the final result through register a0.

![Assembly Program](assembly.png)

---

## 10. RISC-V Cross Compilation

The C and assembly programs are compiled together using the RISC-V GNU toolchain.

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum.elf sum.c load.S
```

### Compilation Flags

| Flag | Description |
|---|---|
| -O1 | Enables compiler optimization |
| -mabi=lp64 | Selects the 64-bit integer ABI |
| -march=rv64i | Selects the RV64I base ISA |
| -o | Specifies the output filename |

![RISC-V Compilation](compilation.png)

---

## 11. Disassembly Using Objdump

The generated executable is disassembled to inspect its RISC-V machine instructions.

```bash
riscv64-unknown-elf-objdump -d sum.elf | less
```

Search for the load function:

```text
/<load>:
```

The disassembly displays instruction addresses, machine-code encodings and assembly instructions.

![Objdump Disassembly](objdump.png)

---

## 12. Simulation Using Spike

The compiled executable is simulated using the Spike RISC-V ISA simulator.

```bash
spike pk sum.elf
```

### Expected Output

```text
Sum of numbers from 1 to 9 is 45
```

### Theoretical Verification

Sum = n(n+1)/2

For n = 9:

Sum = 9(9+1)/2

Sum = 90/2

Sum = 45

The expected simulation result matches the theoretical calculation.

![Spike Simulation Output](spike_output.png)

---

## 13. Spike Debugging

Spike provides an interactive debugging mode to observe instruction execution and register contents.

```bash
spike -d pk sum.elf
```

### Debugging Commands

| Command | Purpose |
|---|---|
| until pc 0 ADDRESS | Execute until a specified program counter |
| reg 0 a0 | Display register a0 |
| reg 0 a1 | Display register a1 |
| reg 0 a2 | Display loop counter |
| reg 0 a3 | Display loop limit |
| reg 0 a4 | Display accumulated sum |
| Enter | Execute the next instruction |

Replace ADDRESS with the actual address obtained from objdump.

![Spike Debugging](debug.png)

---

## 14. Program Execution Flow

```mermaid
flowchart TD
    A[C Source Program] --> C[RISC-V GNU Toolchain]
    B[Assembly Source Program] --> C
    C --> D[RISC-V ELF Executable]
    D --> E[Objdump Disassembly]
    D --> F[Spike ISA Simulator]
    F --> G[Program Output]
    F --> H[Register Debugging]
```

---

## 15. Tools Used

| Tool | Purpose |
|---|---|
| Ubuntu Linux | Development environment |
| GNU GCC | Compilation |
| RISC-V GNU Toolchain | Cross compilation |
| Objdump | Instruction disassembly |
| Spike | RISC-V ISA simulation |
| Proxy Kernel | Program execution environment |
| GitHub | Workshop documentation |

---

## 16. Learning Outcomes

- Understanding of RISC-V ABI conventions.
- Knowledge of integer register organization.
- Understanding of instruction encoding formats.
- Familiarity with load-store architecture.
- Integration of C and assembly programs.
- Cross compilation using the RISC-V toolchain.
- Instruction-level analysis using objdump.
- Simulation and register debugging using Spike.

---

## Conclusion

Day 2 demonstrates how high-level C programs interact with low-level RISC-V assembly instructions through ABI conventions.

The practical experiment illustrates function calling, argument passing, register utilization, arithmetic operations and instruction-level simulation.

---

## References

- [RISC-V International](https://riscv.org/)
- [RISC-V ISA Simulator](https://github.com/riscv-software-src/riscv-isa-sim)
- [RISC-V GNU Toolchain](https://github.com/riscv-collab/riscv-gnu-toolchain)

