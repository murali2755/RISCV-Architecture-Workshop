
# Day 1 – Introduction to RISC-V ISA and GNU Compiler Toolchain


## Overview

Day 1 of the RISC-V Architecture Workshop conducted by VLSI System Design (VSD) focuses on understanding computer architecture, Instruction Set Architecture (ISA), Application Binary Interface (ABI), GNU compiler toolchain, compiler optimization, assembly-level instruction analysis and integer representation.

The practical session involves compiling a C program using both the native GCC compiler and the RISC-V GNU cross-compiler, analyzing the generated assembly instructions and executing the RISC-V executable using the Spike ISA simulator.

---

## Table of Contents

- [Introduction to RISC-V](#1-introduction-to-risc-v)
- [Instruction Set Architecture](#2-instruction-set-architecture-isa)
- [Software-to-Hardware Architecture](#3-software-to-hardware-architecture)
- [Microarchitecture](#4-microarchitecture)
- [Application Binary Interface](#5-application-binary-interface-abi)
- [RISC-V Instruction Sets](#6-risc-v-instruction-sets)
- [Native GCC Compilation](#7-native-gcc-compilation)
- [RISC-V Cross-Compilation](#8-risc-v-cross-compilation)
- [GCC Optimization Levels](#9-different-optimization-levels-in-gcc)
- [Disassembly and Instruction Analysis](#10-risc-v-disassembly-and-instruction-analysis)
- [Spike ISA Simulation](#11-spike-isa-simulation)
- [Integer Representation](#12-integer-representation-in-risc-v)
- [Results and Observations](#13-results-and-observations)
- [Learning Outcomes](#14-learning-outcomes)

---

## 1. Introduction to RISC-V

RISC-V is an open-standard Instruction Set Architecture based on the Reduced Instruction Set Computer (RISC) design philosophy.

The RISC-V project originated at the University of California, Berkeley, in 2010.

Unlike proprietary instruction set architectures, RISC-V provides an open and extensible instruction set that enables researchers, developers and semiconductor companies to design their own processor implementations.

### Advantages of RISC-V

- Open-standard instruction set architecture.
- Modular and extensible architecture.
- Simple instruction formats.
- Supports 32-bit and 64-bit processor architectures.
- Supports custom instruction extensions.
- Suitable for embedded systems, IoT, SoCs and high-performance computing.
- Provides a strong foundation for processor design and VLSI development.

### RISC vs CISC

| RISC | CISC |
|---|---|
| Reduced Instruction Set Computer | Complex Instruction Set Computer |
| Generally simpler instructions | Supports more complex instructions |
| Regular instruction formats | Often variable-length instruction formats |
| Load-store architecture is common | Memory operands are often supported directly |
| Examples: RISC-V, ARM | Example: x86 |

---

## 2. Instruction Set Architecture (ISA)

Instruction Set Architecture is the interface between software and processor hardware.

It defines the instructions and architectural features that a processor provides to software.

### ISA Defines

- Machine instructions.
- Instruction formats.
- Processor registers.
- Supported data types.
- Memory addressing.
- Arithmetic and logical operations.
- Load and store operations.
- Branch and jump instructions.

The ISA allows software developers to write programs without knowing the internal hardware implementation of the processor.

For example, a RISC-V addition instruction specifies the registers and operation required to perform addition, but it does not specify the internal circuit used to implement the addition.

---

## 3. Software-to-Hardware Architecture

A high-level application cannot be directly understood by processor hardware.

The compiler and other system software convert high-level programs into machine instructions that can be executed by the processor.

### Software-to-Hardware Architecture Diagram

![Software-to-Hardware Architecture](./architecture.png)

### Application Software

Application software consists of programs developed using high-level programming languages such as C, C++ and Java.

### System Software

System software provides the environment and tools required for application development and execution.

Examples include:

- Operating system.
- Compiler.
- Assembler.
- Linker.
- Loader.

### Compiler

The compiler translates high-level source code into lower-level code, such as assembly language.

### Assembler

The assembler converts assembly instructions into machine code.

### Linker

The linker combines object files and required libraries to generate an executable file.

### Hardware

Hardware executes machine instructions using components such as:

- Arithmetic Logic Unit (ALU).
- Registers.
- Control unit.
- Memory.
- Datapath.

### Software-to-Hardware Execution Flow

```mermaid
flowchart TD
    A[Application Software] --> B[System Software]
    B --> C[Compiler and Assembler]
    C --> D[Instruction Set Architecture]
    D --> E[Processor Microarchitecture]
    E --> F[Digital Logic Circuits]
    F --> G[Physical Hardware]
```

The Instruction Set Architecture acts as an interface between software and hardware.

---

## 4. Microarchitecture

Microarchitecture refers to the internal hardware organization and implementation of a processor.

It defines how the instructions specified by the ISA are executed inside the processor.

### ISA and Microarchitecture Relationship

![ISA and Microarchitecture](./isa.png)

### Components of Microarchitecture

- Arithmetic Logic Unit (ALU).
- Register file.
- Program counter.
- Instruction decoder.
- Control unit.
- Datapath.
- Pipeline stages.
- Cache memory.
- Load and store units.

### Difference Between ISA and Microarchitecture

| Instruction Set Architecture | Microarchitecture |
|---|---|
| Defines what the processor does | Defines how the processor performs operations |
| Software-visible architecture | Internal hardware implementation |
| Defines instructions and registers | Implements datapath and control logic |
| Independent of a particular implementation | Depends on the processor design |
| Example: RV64I | Example: Single-cycle or pipelined processor |

Different processors can implement the same ISA using different microarchitectures.

For example, a single-cycle processor and a pipelined processor can execute the same RISC-V instructions while having different internal hardware organizations and performance characteristics.

---

## 5. Application Binary Interface (ABI)

ABI stands for Application Binary Interface.

It defines the binary-level conventions that allow compiled applications, libraries and system software to interact with each other.

### Application Binary Interface Diagram

![Application Binary Interface](./abi.png)

### Functions of ABI

- Defines function calling conventions.
- Specifies register usage.
- Defines function argument passing.
- Specifies return value handling.
- Defines stack organization.
- Specifies data type sizes and alignment.
- Supports compatibility between separately compiled programs and libraries.

### LP64 ABI

The LP64 ABI is used during the RISC-V cross-compilation experiment.

LP64 specifies that long integers and pointers are 64 bits wide, while the standard integer type remains 32 bits wide.

| Data Type | Size |
|---|---|
| char | 8 bits |
| short | 16 bits |
| int | 32 bits |
| long | 64 bits |
| long long | 64 bits |
| Pointer | 64 bits |

### Difference Between ISA and ABI

| ISA | ABI |
|---|---|
| Instruction Set Architecture | Application Binary Interface |
| Defines the software-visible processor architecture | Defines binary-level software conventions |
| Specifies machine instructions | Specifies calling conventions |
| Defines architectural registers | Defines how registers are used by software |
| Example: RV64I | Example: LP64 |

---

## 6. RISC-V Instruction Sets

RISC-V provides different base instruction sets and optional extensions.

### Base Instruction Sets

| Instruction Set | Description |
|---|---|
| RV32I | 32-bit base integer instruction set |
| RV64I | 64-bit base integer instruction set |

### RISC-V Instruction Set Extensions

| Extension | Description |
|---|---|
| I | Base integer instruction set |
| M | Integer multiplication and division |
| A | Atomic instructions |
| F | Single-precision floating-point instructions |
| D | Double-precision floating-point instructions |
| C | Compressed instructions |
| V | Vector instructions |

### RV64I Architecture

RV64I is the 64-bit base integer instruction set used in this experiment.

- Contains 32 general-purpose integer registers.
- Each integer register is 64 bits wide.
- Register x0 always contains zero.
- Supports integer arithmetic and logical operations.
- Supports load and store instructions.
- Supports branch and jump instructions.
- Base instructions are 32 bits wide.

### RISC-V Register Organization

![RISC-V Register Organization](./registers.png)

### RISC-V Integer Registers and ABI Names

| Register | ABI Name | Function |
|---|---|---|
| x0 | zero | Constant zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x3 | gp | Global pointer |
| x4 | tp | Thread pointer |
| x5–x7 | t0–t2 | Temporary registers |
| x8 | s0/fp | Saved register or frame pointer |
| x9 | s1 | Saved register |
| x10–x17 | a0–a7 | Function arguments |
| x18–x27 | s2–s11 | Saved registers |
| x28–x31 | t3–t6 | Temporary registers |

Registers a0 and a1 are also used to return values from functions.

### Difference Between RV32I and RV64I

| Parameter | RV32I | RV64I |
|---|---|---|
| Register width | 32 bits | 64 bits |
| Number of integer registers | 32 | 32 |
| XLEN | 32 | 64 |
| Base instruction size | 32 bits | 32 bits |
| Doubleword load and store | Not supported by base ISA | Supported |

XLEN represents the width of the integer registers in a RISC-V architecture.

Hardware integer multiplication and division instructions require the M extension.

Hardware floating-point operations require appropriate floating-point extensions.

---

## 7. Native GCC Compilation

### Aim

To write a C program that calculates the sum of natural numbers from 1 to 600 and execute it using the native GNU compiler.

### C Program

File Name: `sum1ton.c`

The following is an equivalent implementation of the summation experiment.

```c
#include <stdio.h>

int main()
{
    int i, sum = 0, n = 600;

    for(i = 1; i <= n; i++)
    {
        sum = sum + i;
    }

    printf("sum of numbers from 1 to %d is %d", n, sum);

    return 0;
}
```

### Step 1: Create the C Program

The Nano text editor is used to create and edit the C source file.

```bash
nano sum1ton.c
```

### Step 2: Compile the C Program

```bash
gcc sum1ton.c
```

The GCC compiler compiles the C source code and generates a native executable named `a.out`.

### Step 3: Execute the Program

```bash
./a.out
```

### Practical Output

```text
sum of numbers from 1 to 600 is 180300
```

### Theoretical Calculation

The sum of the first N natural numbers is given by:

$$S = \frac{N(N+1)}{2}$$

Substituting N = 600:

```text
S = 600(600 + 1) / 2

S = (600 × 601) / 2

S = 300 × 601

S = 180300
```

The theoretical result matches the practical output.

### Experimental Screenshot

![Native GCC Compilation and Execution](./Screenshot%202026-12-14%20092604.png)

The C program was successfully compiled and executed using the native GCC compiler in the Ubuntu virtual machine.

---

## 8. RISC-V Cross-Compilation

Cross-compilation is the process of compiling a program on one processor architecture to generate machine code for a different processor architecture.

In this experiment, the C program is compiled on the host computer to generate a RISC-V executable.

### RISC-V GNU Compiler Toolchain

![RISC-V GNU Compiler Toolchain](./toolchain.png)

### Stages of Compilation

| Stage | Function |
|---|---|
| Preprocessing | Processes header files, macros and preprocessor directives |
| Compilation | Translates C source code into assembly code |
| Assembly | Converts assembly instructions into object code |
| Linking | Combines object files and libraries into an executable |

### RISC-V Compilation Command

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
```

### Explanation of the Command

| Command or Flag | Description |
|---|---|
| `riscv64-unknown-elf-gcc` | RISC-V GNU cross-compiler |
| `-O1` | Enables level 1 compiler optimization |
| `-mabi=lp64` | Selects the LP64 Application Binary Interface |
| `-march=rv64i` | Targets the 64-bit base integer instruction set |
| `-o` | Specifies the output filename |
| `sum1ton.o` | Generated RISC-V executable |
| `sum1ton.c` | Input C source file |

Although the output file has a `.o` extension, it is a linked ELF executable because the `-c` flag is not specified.

To generate only an object file, the following command can be used:

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -c sum1ton.c -o sum1ton_obj.o
```

The above command is provided for reference. A linked executable is required for the Spike experiment.

### Native Compilation vs Cross-Compilation

| Native Compilation | Cross-Compilation |
|---|---|
| Uses gcc | Uses riscv64-unknown-elf-gcc |
| Generates host machine code | Generates RISC-V machine code |
| Executes directly on the host | Requires compatible RISC-V hardware or simulation |
| Output: a.out | Output: sum1ton.o |

### RISC-V Compilation and Simulation Flow

```mermaid
flowchart TD
    A[C Source Code] --> B[Preprocessor]
    B --> C[Compiler]
    C --> D[RISC-V Assembly Code]
    D --> E[Assembler]
    E --> F[Object Code]
    F --> G[Linker]
    G --> H[RISC-V ELF Executable]
    H --> I[Spike ISA Simulator]
    H --> J[RISC-V Objdump]
    I --> K[Program Output]
    J --> L[Assembly Instruction Analysis]
```

---

## 9. Different Optimization Levels in GCC

Compiler optimization is the process of improving the generated machine code to achieve better execution efficiency or reduced code size while preserving the required program behavior.

GCC provides different optimization levels depending on the application requirements.

### GCC Optimization Levels

| Optimization Flag | Description |
|---|---|
| `-O0` | No optimization. Default optimization level. |
| `-O1` | Basic optimization with limited compilation overhead. |
| `-O2` | Higher level of optimization for execution efficiency. |
| `-O3` | Aggressive optimization for performance. |
| `-Os` | Optimization focused on reducing code size. |
| `-Og` | Optimization suitable for debugging. |
| `-Ofast` | Aggressive optimization that may relax language-standard guarantees. |

### Purpose of -O1

The `-O1` flag enables the first level of compiler optimization.

It can perform:

- Dead code elimination.
- Constant folding.
- Removal of unnecessary instructions.
- Simplification of expressions.
- Improved register utilization.
- Reduction of unnecessary memory operations.

### Purpose of -Ofast

The `-Ofast` flag enables aggressive compiler optimization, including optimizations that may not strictly comply with all language-standard requirements.

It includes optimizations associated with `-O3` along with additional optimizations.

### Compilation Using -O1

```bash
riscv64-unknown-elf-gcc -O1 -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
```

### Compilation Using -Ofast

```bash
riscv64-unknown-elf-gcc -Ofast -mabi=lp64 -march=rv64i -o sum1ton.o sum1ton.c
```

Different optimization levels can generate different assembly instructions for the same C source program.

Higher optimization levels do not necessarily guarantee smaller code size or faster execution in every situation.

### Difference Between -O1 and -o

| Flag | Purpose |
|---|---|
| `-O1` | Enables level 1 compiler optimization |
| `-o` | Specifies the output filename |

The optimization flag uses uppercase O, whereas the output filename flag uses lowercase o.

---

## 10. RISC-V Disassembly and Instruction Analysis

Disassembly is the process of converting machine instructions into human-readable assembly instructions.

The RISC-V objdump utility is used to analyze the instructions generated by the RISC-V GNU compiler.

### Disassembly Command

```bash
riscv64-unknown-elf-objdump -d sum1ton.o
```

To display the disassembly page by page:

```bash
riscv64-unknown-elf-objdump -d sum1ton.o | less
```

To locate the main function, search using:

```text
/main
```

### Important RISC-V Assembly Instructions

| Instruction | Description |
|---|---|
| lui | Load upper immediate |
| li | Load immediate pseudo-instruction |
| addi | Add immediate |
| addiw | Add immediate word |
| sd | Store doubleword |
| ld | Load doubleword |
| jal | Jump and link |
| bnez | Branch if not equal to zero |
| ret | Return from function |
| auipc | Add upper immediate to program counter |
| sub | Subtract |
| lw | Load word |
| mv | Move register pseudo-instruction |
| jalr | Jump and link register |

---

### Observation 1 – Disassembly With 12 Instructions

![RISC-V Disassembly With 12 Instructions](./Screenshot%202026-12-14%20094444.png)

From the disassembly:

- Starting address of main function: `0x100B0`
- Starting address of next function: `0x100E0`
- Size of each displayed instruction: 4 bytes.

### Instruction Count Calculation

```text
Number of instructions
= (Next function address - Main starting address) / 4

= (0x100E0 - 0x100B0) / 4

= 0x30 / 4

= 48 / 4

= 12 instructions
```

Therefore, the main function contains 12 static instructions occupying 48 bytes.

### Assembly Instructions of Main Function

```assembly
lui     a2,0x2c
lui     a0,0x21
addi    sp,sp,-16
addi    a2,a2,76
li      a1,600
addi    a0,a0,384
sd      ra,8(sp)
jal     ra,1040c
ld      ra,8(sp)
li      a0,0
addi    sp,sp,16
ret
```

### Assembly-Level Verification of the Sum

The following instructions construct the calculated sum:

```assembly
lui  a2,0x2c
addi a2,a2,76
```

The `lui` instruction loads the immediate value into the upper bits of register a2.

The `addi` instruction adds 76 to the register value.

```text
a2 = (0x2C << 12) + 76

   = 0x2C000 + 0x4C

   = 0x2C04C

   = 180300
```

The calculated value is passed to the printf function through the argument register a2.

The register a1 contains the value 600, while a0 contains the address of the format string.

### Function Calling and Stack Operations

| Instruction | Operation |
|---|---|
| addi sp,sp,-16 | Allocates 16 bytes of stack space |
| sd ra,8(sp) | Saves the return address on the stack |
| jal ra,1040c | Calls the printf function |
| ld ra,8(sp) | Restores the return address |
| li a0,0 | Sets the return value of main to zero |
| addi sp,sp,16 | Restores the stack pointer |
| ret | Returns from the function |

### Observations

- The main function contains 12 static instructions.
- No explicit summation loop is present.
- The compiler has simplified the computation.
- The expected sum is directly constructed as a constant.
- The generated main function occupies 48 bytes.

---

### Observation 2 – Disassembly With 15 Instructions

![RISC-V Disassembly With 15 Instructions](./Screenshot%202026-12-14%20094911.png)

From the disassembly:

- Starting address of main function: `0x10184`
- Starting address of next function: `0x101C0`
- Size of each displayed instruction: 4 bytes.

### Instruction Count Calculation

```text
Number of instructions
= (Next function address - Main starting address) / 4

= (0x101C0 - 0x10184) / 4

= 0x3C / 4

= 60 / 4

= 15 instructions
```

Therefore, the main function contains 15 static instructions occupying 60 bytes.

### Assembly Instructions of Main Function

```assembly
addi    sp,sp,-16
sd      ra,8(sp)
li      a5,600
addiw   a5,a5,-1
bnez    a5,10190
lui     a2,0x2c
addi    a2,a2,76
li      a1,600
lui     a0,0x21
addi    a0,a0,400
jal     ra,10418
li      a0,0
ld      ra,8(sp)
addi    sp,sp,16
ret
```

### Loop Instruction Analysis

The following instructions implement a decrement-and-branch loop:

```assembly
li    a5,600
addiw a5,a5,-1
bnez  a5,10190
```

| Instruction | Operation |
|---|---|
| li a5,600 | Initializes register a5 with 600 |
| addiw a5,a5,-1 | Decrements the counter by one |
| bnez a5,10190 | Repeats the loop until the counter becomes zero |

Unlike the first observation, the second disassembly retains a decrement-and-branch loop.

However, the calculated sum is still constructed as a constant.

---

### Comparison of Both Disassembly Observations

| Parameter | Observation 1 | Observation 2 |
|---|---|---|
| Starting address | 0x100B0 | 0x10184 |
| Next function address | 0x100E0 | 0x101C0 |
| Static instruction count | 12 | 15 |
| Instruction size | 4 bytes | 4 bytes |
| Main function code size | 48 bytes | 60 bytes |
| Decrement-and-branch loop | Absent | Present |
| Calculated sum | 180300 | 180300 |

### Static Instruction Reduction

```text
Instruction reduction = 15 - 12

                      = 3 instructions
```

### Percentage Reduction

```text
Percentage reduction = ((15 - 12) / 15) × 100

                     = (3 / 15) × 100

                     = 20%
```

### Code Size Reduction

```text
Code size reduction = 60 - 48

                    = 12 bytes
```

The first observation contains 20% fewer static instructions in the main function compared with the second observation.

### Static vs Dynamic Instruction Count

| Static Instruction Count | Dynamic Instruction Count |
|---|---|
| Number of instructions present in the generated code | Number of instructions executed during runtime |
| Does not count repeated loop executions | Includes repeated loop executions |
| Can be obtained from disassembly | Can be obtained through execution tracing |

### Dynamic Instruction Count Analysis

In Observation 2, the decrement-and-branch loop executes 600 times.

Each iteration contains two instructions:

```assembly
addiw a5,a5,-1
bnez  a5,10190
```

Therefore:

```text
Loop instruction executions = 600 × 2

                            = 1200
```

The remaining 13 static instructions execute once during normal execution of main.

```text
Dynamic instructions in main = 1200 + 13

                             = 1213
```

Observation 1 has no loop in main, so its 12 instructions execute once during normal execution.

| Parameter | Observation 1 | Observation 2 |
|---|---|---|
| Static instructions | 12 | 15 |
| Calculated dynamic instructions in main | 12 | 1213 |
| Code size | 48 bytes | 60 bytes |

These dynamic instruction counts are calculated from the displayed assembly and exclude instructions executed inside printf, startup routines and other library functions. They are not measured simulation results.

The exact optimization flag corresponding to each disassembly screenshot requires confirmation from the respective compilation command.

---

## 11. Spike ISA Simulation

Spike is a functional simulator for the RISC-V Instruction Set Architecture.

It allows developers to execute and verify RISC-V machine instructions without requiring a physical RISC-V processor.

### Features of Spike

- Executes RISC-V machine instructions.
- Supports RISC-V architectural simulation.
- Supports multiple RISC-V instruction set extensions.
- Provides instruction-level debugging capabilities.
- Useful for software development and architectural verification.

### RISC-V Proxy Kernel (PK)

The RISC-V Proxy Kernel provides a lightweight execution environment for RISC-V applications.

It provides basic services required by application programs, including system call handling.

### Simulation Flow

```mermaid
flowchart TD
    A[C Source Program] --> B[RISC-V GNU Compiler]
    B --> C[RISC-V ELF Executable]
    C --> D[Spike ISA Simulator]
    D --> E[RISC-V Proxy Kernel]
    E --> F[Application Execution]
    F --> G[Program Output]
```

### Simulation Command

```bash
spike pk sum1ton.o
```

### Command Explanation

| Command | Description |
|---|---|
| spike | Invokes the RISC-V ISA simulator |
| pk | Loads the RISC-V Proxy Kernel |
| sum1ton.o | RISC-V ELF executable |

### Simulation Output

```text
bbl loader
sum of numbers from 1 to 600 is 180300
```

### Experimental Screenshot

![RISC-V Spike ISA Simulation](./Screenshot%202026-12-14%20101000.png)

The RISC-V executable was successfully executed using the Spike ISA simulator.

### Verification of Results

| Execution Method | Obtained Result |
|---|---|
| Theoretical calculation | 180300 |
| Native GCC execution | 180300 |
| RISC-V Spike simulation | 180300 |

The simulation result matches both the theoretical calculation and the native GCC execution result.

---

## 12. Integer Representation in RISC-V

Computers represent numerical values using binary digits.

RISC-V supports different data sizes for integer arithmetic and memory operations.

### Basic Arithmetic Operations

- Integer addition.
- Integer subtraction.
- Integer multiplication.
- Integer division.
- Floating-point addition.
- Floating-point subtraction.
- Floating-point multiplication.
- Floating-point division.

Integer multiplication and division instructions require the M extension.

Floating-point instructions require appropriate floating-point extensions.

### Basic Data Units

| Data Unit | Size |
|---|---|
| Bit | 1 bit |
| Nibble | 4 bits |
| Byte | 8 bits |
| Halfword | 16 bits or 2 bytes |
| Word | 32 bits or 4 bytes |
| Doubleword | 64 bits or 8 bytes |

A doubleword consists of two words or eight bytes.

### Workshop Theory Screenshot

![Integer Representation in RISC-V](./Screenshot%202026-12-14%20105021.png)

*Source: VLSI System Design RISC-V Workshop lecture material.*

### Signed and Unsigned Integer Representation Diagram

![Signed and Unsigned Integer Representation](./integer-representation.png)

### Unsigned Integer Representation

Unsigned integers represent zero and positive integer values.

For an N-bit unsigned integer:

$$Minimum = 0$$

$$Maximum = 2^N - 1$$

For a 64-bit unsigned integer:

```text
Minimum value = 0

Maximum value = 2^64 - 1

              = 18446744073709551615
```

Therefore, a 64-bit unsigned integer can represent values from 0 to 18446744073709551615.

### Signed Integer Representation

Signed integers represent negative numbers, zero and positive numbers.

RISC-V uses two's complement representation for signed integer values.

The Most Significant Bit (MSB) indicates the sign of a signed integer.

- MSB = 0: Non-negative number.
- MSB = 1: Negative number.

For an N-bit signed integer:

$$Minimum = -2^{N-1}$$

$$Maximum = 2^{N-1}-1$$

For a 64-bit signed integer:

```text
Minimum value = -2^63

              = -9223372036854775808

Maximum value = 2^63 - 1

              = 9223372036854775807
```

### 64-bit Integer Representation

```text
 Bit 63                                    Bit 0
   MSB                                      LSB
    |                                        |
    v                                        v
+-------+--------------------------------------+
| Sign  |          Remaining 63 bits           |
+-------+--------------------------------------+
```

For signed integers, the MSB indicates the sign and has a negative positional weight in two's complement representation.

For unsigned integers, all 64 bits contribute to the numerical magnitude.

### Signed and Unsigned Integer Ranges

| Data Size | Unsigned Range | Signed Range |
|---|---|---|
| 8-bit | 0 to 255 | -128 to 127 |
| 16-bit | 0 to 65535 | -32768 to 32767 |
| 32-bit | 0 to 4294967295 | -2147483648 to 2147483647 |
| 64-bit | 0 to 2^64 - 1 | -2^63 to 2^63 - 1 |

### Two's Complement Representation

Two's complement is used to represent negative binary integers.

Consider the representation of -5 using 8 bits.

Step 1: Convert positive 5 into binary.

```text
00000101
```

Step 2: Obtain one's complement by inverting all bits.

```text
11111010
```

Step 3: Add one to obtain two's complement.

```text
  11111010
+ 00000001
----------
  11111011
```

Therefore:

```text
-5 = 11111011
```

### Signed vs Unsigned Interpretation

The same binary pattern can represent different numerical values depending on whether it is interpreted as signed or unsigned.

For example:

```text
Binary value = 11111111

Unsigned interpretation = 255

Signed interpretation   = -1
```

### Maximum and Minimum 64-bit Binary Values

| Representation | Hexadecimal Value | Decimal Value |
|---|---|---|
| Unsigned minimum | 0x0000000000000000 | 0 |
| Unsigned maximum | 0xFFFFFFFFFFFFFFFF | 18446744073709551615 |
| Signed maximum | 0x7FFFFFFFFFFFFFFF | 9223372036854775807 |
| Signed minimum | 0x8000000000000000 | -9223372036854775808 |
| Signed -1 | 0xFFFFFFFFFFFFFFFF | -1 |

---

## 13. Results and Observations

| Experiment | Result |
|---|---|
| Native GCC compilation | Successful |
| Native C program execution | Successful |
| RISC-V cross-compilation | Successful |
| RISC-V disassembly | Successful |
| Observation 1 instruction count | 12 instructions |
| Observation 2 instruction count | 15 instructions |
| Observation 1 main function size | 48 bytes |
| Observation 2 main function size | 60 bytes |
| Static instruction reduction | 20% |
| Main function code size reduction | 12 bytes |
| Spike ISA simulation | Successful |
| Expected sum | 180300 |
| Native GCC output | 180300 |
| Spike simulation output | 180300 |

The C program was successfully compiled using both the native GCC compiler and the RISC-V GNU cross-compiler.

The generated RISC-V executable was analyzed using objdump and successfully executed using the Spike ISA simulator.

The disassembly observations demonstrate how compiler optimization can affect the generated assembly instructions and code size.

### Experimental Verification

```text
Theoretical Output = Native GCC Output = Spike Output

180300 = 180300 = 180300
```

The obtained results verify the correctness of the summation program for the tested input.

---

## 14. Learning Outcomes

By completing Day 1 of the RISC-V Architecture Workshop, I gained knowledge of:

- Fundamentals of RISC-V architecture.
- Instruction Set Architecture.
- Software-to-hardware interaction.
- Processor microarchitecture.
- Application Binary Interface.
- LP64 ABI and RISC-V registers.
- RISC-V instruction sets and extensions.
- Native GCC compilation.
- RISC-V cross-compilation.
- Different optimization levels in GCC.
- RISC-V assembly instructions.
- Disassembly and instruction analysis.
- Static and dynamic instruction counts.
- Compiler optimization and code size comparison.
- Spike ISA simulation.
- Signed and unsigned integer representation.
- Two's complement representation.
- Hexadecimal and binary number interpretation.

---

## Conclusion

Day 1 of the RISC-V Architecture Workshop provided a strong foundation for understanding the relationship between high-level programming languages, compiler toolchains, assembly instructions and processor hardware.

The successful execution of the summation program using both native GCC and Spike demonstrated the functionality of the RISC-V compilation and simulation flow.

The assembly-level analysis demonstrated the importance of compiler optimization in generating efficient machine code.

The study of signed and unsigned integer representation provided an understanding of how numerical data is represented in a 64-bit RISC-V architecture.

This knowledge forms a foundation for further learning in RISC-V processor design, assembly programming, RTL development and VLSI engineering.

---

## References

- [VLSI System Design](https://www.vlsisystemdesign.com/)
- [VSD-IAT Learning Platform](https://vsdiat.vlsisystemdesign.com/)
- [RISC-V International](https://riscv.org/)
- [RISC-V ISA Specifications](https://docs.riscv.org/)
- [RISC-V GNU Toolchain](https://github.com/riscv-collab/riscv-gnu-toolchain)
- [Spike ISA Simulator](https://github.com/riscv-software-src/riscv-isa-sim)
- [RISC-V Proxy Kernel](https://github.com/riscv-software-src/riscv-pk)
- [GCC Optimization Options](https://gcc.gnu.org/onlinedocs/gcc/Optimize-Options.html)

---

## Acknowledgements

I would like to thank VLSI System Design (VSD) for providing this hands-on learning opportunity in RISC-V architecture and processor design.

---

## Author

**Murali**

Electronics and Communication Engineering (ECE)

Interested in VLSI Design, RTL Development, RISC-V Architecture and Processor Design.

[GitHub Profile](https://github.com/murali2755)

---

[Back to Main Repository](../README.md)
