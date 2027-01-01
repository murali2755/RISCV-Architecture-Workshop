# Assignment 2 – Student-ID-Based Pipelined Arithmetic Using TL-Verilog

## Objective

To design and implement a personalized pipelined arithmetic circuit using Transaction-Level Verilog (TL-Verilog) in Makerchip.

The arithmetic operation, pipeline depth, input operands and valid-control condition are determined based on the Student ID.

The assignment demonstrates:

- Pipelined arithmetic circuit design.
- Automatic pipeline register insertion.
- Data alignment across pipeline stages.
- Valid signal propagation.
- Arithmetic overflow prevention.
- Functional verification using Makerchip.

---

## Introduction to TL-Verilog

Transaction-Level Verilog (TL-Verilog) is a hardware description language extension that simplifies the implementation of pipelined digital circuits.

In conventional Verilog, pipeline registers must generally be described explicitly. In TL-Verilog, the required pipeline registers are automatically generated based on the pipeline stage definitions.

This simplifies hardware design, signal alignment and pipeline modifications.

### Important TL-Verilog Symbols

| Symbol | Description |
|--------|-------------|
| `$` | TL-Verilog signal |
| `*` | SystemVerilog signal |
| `@` | Pipeline stage |
| `\|` | Pipeline scope |
| `>>` | References an earlier transaction |
| `?` | Conditional validity scope |
| `\TLV` | TL-Verilog section |
| `\SV` | SystemVerilog section |

---

## 1. Student ID and Operand Derivation

**Student ID: 24EG104C35**

**Numerical ID: 10435**

The five-digit numerical ID is represented as:

```text
d1  d2  d3  d4  d5
 1   0   4   3   5
```

According to the assignment conditions, the operands are calculated as follows:

| Operand | Formula | Calculation | Value |
|---------|---------|-------------|-------|
| A | 10d1 + d2 | 10 × 1 + 0 | 10 |
| B | d3 | 4 | 4 |
| C | 10d4 + d5 | 10 × 3 + 5 | 35 |
| D | d1+d2+d3+d4+d5 | 1+0+4+3+5 | 13 |

Therefore, the derived operands are:

- **A = 10**
- **B = 4**
- **C = 35**
- **D = 13**

---

## 2. Selection of Arithmetic Operation

The arithmetic operation is determined using the last digit of the numerical Student ID.

| Last Digit | Arithmetic Operation |
|------------|----------------------|
| 0, 1 | Y = (A+B) × C |
| 2, 3 | Y = (A−B) × C |
| 4, 5 | Y = (A+B) × C + D |
| 6, 7 | Y = (A × B) + C |
| 8, 9 | Y = (A+B+C) × D |

Since the last digit of my Student ID is **5**, the assigned arithmetic operation is:

**Y = (A + B) × C + D**

---

## 3. Determination of Pipeline Depth

The pipeline depth is determined using the second-last digit of the numerical Student ID.

| Second-Last Digit | Pipeline Depth |
|-------------------|----------------|
| 0, 1, 2 | Two stages |
| 3, 4, 5 | Three stages |
| 6, 7, 8, 9 | Four stages |

Since the second-last digit of my Student ID is **3**, the required pipeline depth is **three stages**.

### Pipeline Partitioning

| Stage | Operation | Expression |
|-------|-----------|------------|
| @0 | Input initialization | A, B, C, D |
| @1 | Addition | Y1 = A+B |
| @2 | Multiplication | Y2 = Y1 × C |
| @3 | Final addition | Y_out = Y2+D |

Stage @0 is used for input initialization, while stages @1, @2 and @3 perform the three arithmetic operations.

**Pipeline Depth: 3 Processing Stages**

---

## 4. Determination of Valid-Control Condition

The valid-control condition is determined using the first digit of the numerical Student ID.

| First Digit | Valid-Control Condition |
|-------------|-------------------------|
| 0, 1, 2 | Accept input every cycle |
| 3, 4, 5 | Accept input on alternate cycles |
| 6, 7, 8, 9 | Accept input only when enable = 1 |

Since the first digit of my numerical Student ID is **1**, the circuit accepts input transactions every clock cycle during normal operation.

The valid-control condition is implemented as:

```verilog
$valid_in = !$reset;
```

| Reset | valid_in | Condition |
|-------|----------|-----------|
| 0 | 1 | Valid input |
| 1 | 0 | Invalid input |

The valid signal propagates through all pipeline stages along with the corresponding arithmetic data.

```text
valid_in → valid_s1 → valid_s2 → valid_out
```

The final output is considered meaningful only when `valid_out = 1`.

**Assigned Valid-Control Condition: Accept Input Every Clock Cycle**

---

## 5. TL-Verilog Implementation

```verilog
\m5_TLV_version 1d: tl-x.org
\m5

   //use(m5-1.0)

\SV
   m5_makerchip_module

\TLV
   |calc
      // Student ID: 24EG104C35
      // A=10, B=4, C=35, D=13
      // Y = (A+B)*C+D

      @0
         // Input initialization
         $reset = *reset;

         $A[7:0] = 8'd10;
         $B[7:0] = 8'd4;
         $C[7:0] = 8'd35;
         $D[7:0] = 8'd13;

         // Accept input every cycle outside reset
         $valid_in = !$reset;

      @1
         // Stage 1: Addition
         $Y1[8:0] = $A + $B;
         $valid_s1 = $valid_in;

      @2
         // Stage 2: Multiplication
         $Y2[16:0] = $Y1 * $C;

         // Forward D to the next stage
         $D_2[7:0] = $D;
         $valid_s2 = $valid_s1;

      @3
         // Stage 3: Final addition
         $Y_out[16:0] = $Y2 + $D_2;
         $valid_out = $valid_s2;

         // Verify the final output
         *passed = $valid_out && ($Y_out == 17'd503);
         *failed = $valid_out && ($Y_out != 17'd503);

\SV
   endmodule
```

### Implementation in Makerchip

![TL-Verilog Source Code](./code.png)

---

## 6. Detailed Code Explanation

### TL-Verilog Version Declaration

```verilog
\m5_TLV_version 1d: tl-x.org
\m5
```

These statements specify the TL-Verilog syntax version and enable the M5 macro-processing environment used by Makerchip.

### Makerchip Module

```verilog
\SV
   m5_makerchip_module
```

The `m5_makerchip_module` macro provides the top-level SystemVerilog module and simulation infrastructure required by Makerchip.

It provides support for clock, reset and simulation verification signals.

### Pipeline Scope

```verilog
|calc
```

The pipe symbol defines a pipeline named `calc`.

All arithmetic operations are organized into stages inside this pipeline.

The TL-Verilog compiler automatically inserts the necessary pipeline registers based on the stage definitions.

### Stage @0 – Input Initialization

```verilog
@0
   $reset = *reset;

   $A[7:0] = 8'd10;
   $B[7:0] = 8'd4;
   $C[7:0] = 8'd35;
   $D[7:0] = 8'd13;

   $valid_in = !$reset;
```

The input operands are initialized using the values derived from the Student ID.

Each operand is represented using 8 bits.

For example:

```verilog
$A[7:0] = 8'd10;
```

| Component | Meaning |
|-----------|---------|
| `$A` | TL-Verilog signal named A |
| `[7:0]` | 8-bit signal width |
| `8` | Constant width |
| `d` | Decimal representation |
| `10` | Decimal constant value |

The statement:

```verilog
$reset = *reset;
```

connects the SystemVerilog reset signal to a TL-Verilog signal.

The statement:

```verilog
$valid_in = !$reset;
```

allows input transactions to be considered valid whenever reset is inactive.

In this design, reset controls the validity of transactions rather than explicitly clearing every arithmetic register.

### Stage @1 – Addition

```verilog
@1
   $Y1[8:0] = $A + $B;
   $valid_s1 = $valid_in;
```

The first processing stage adds operands A and B.

**Y1 = A + B**

**Y1 = 10 + 4**

**Y1 = 14**

#### Why is Y1 represented using 9 bits?

The maximum value of an unsigned 8-bit number is 255.

The maximum sum of two unsigned 8-bit numbers is:

**255 + 255 = 510**

An 8-bit signal cannot represent 510, whereas a 9-bit signal can represent values from 0 to 511.

Therefore, 9 bits are used to prevent addition overflow.

The valid signal is propagated to stage @1 using:

```verilog
$valid_s1 = $valid_in;
```

This keeps the validity information aligned with the corresponding arithmetic result.

### Stage @2 – Multiplication

```verilog
@2
   $Y2[16:0] = $Y1 * $C;
   $D_2[7:0] = $D;
   $valid_s2 = $valid_s1;
```

The second processing stage multiplies Y1 by operand C.

**Y2 = Y1 × C**

**Y2 = 14 × 35**

**Y2 = 490**

#### Why is Y2 represented using 17 bits?

The multiplication operands have the following widths:

- Y1 = 9 bits
- C = 8 bits

**Product Width = 9 + 8 = 17 bits**

Therefore, a 17-bit signal is used to accommodate the multiplication result.

#### Why is D_2 used?

Operand D is initialized at stage @0 but is required for the final addition at stage @3.

```verilog
$D_2[7:0] = $D;
```

This statement explicitly forwards operand D to stage @2.

The TL-Verilog compiler automatically inserts the necessary pipeline registers to keep D aligned with the corresponding arithmetic transaction.

D_2 makes this forwarding operation explicit in the code and pipeline diagram.

The valid signal is also propagated from stage @1 to stage @2.

### Stage @3 – Final Addition

```verilog
@3
   $Y_out[16:0] = $Y2 + $D_2;
   $valid_out = $valid_s2;
```

The final processing stage adds the multiplication result to operand D_2.

**Y_out = Y2 + D_2**

**Y_out = 490 + 13**

**Y_out = 503**

The valid signal is propagated to the output using:

```verilog
$valid_out = $valid_s2;
```

The final result is considered meaningful only when `valid_out = 1`.

### Functional Verification

```verilog
*passed = $valid_out && ($Y_out == 17'd503);
*failed = $valid_out && ($Y_out != 17'd503);
```

The `*passed` and `*failed` signals are used for automatic functional verification in Makerchip.

The passed signal becomes high when:

- The output transaction is valid.
- The calculated result matches the expected value of 503.

The failed signal becomes high when:

- The output transaction is valid.
- The calculated result does not match the expected value of 503.

| valid_out | Y_out | passed | failed |
|-----------|-------|--------|--------|
| 0 | Any value | 0 | 0 |
| 1 | 503 | 1 | 0 |
| 1 | 490 | 0 | 1 |
| 1 | 504 | 0 | 1 |

These signals are used for simulation verification and do not perform the actual arithmetic operation.

---

## 7. Pipeline Architecture

The complete arithmetic expression is divided into three processing stages.

```mermaid
flowchart TD
    A["A = 10"] --> ADD["Stage @1: Addition"]
    B["B = 4"] --> ADD
    ADD --> Y1["Y1 = 14"]
    Y1 --> MUL["Stage @2: Multiplication"]
    C["C = 35"] --> MUL
    MUL --> Y2["Y2 = 490"]
    Y2 --> FINAL["Stage @3: Addition"]
    D["D = 13"] --> FINAL
    FINAL --> OUT["Y_out = 503"]
```

### Makerchip-Generated Pipeline Diagram

![Pipeline Architecture](./Screenshot%202027-01-01%20181133.png)

### Pipeline Diagram Explanation

The above diagram shows the pipeline architecture generated by Makerchip.

- `/top` represents the top-level module.
- `|calc` represents the arithmetic pipeline.
- `@0` contains the input operands and valid-control signal.
- `@1` performs the addition of A and B.
- `@2` performs multiplication and forwards operand D.
- `@3` performs the final addition.
- The small square blocks represent automatically inserted pipeline registers.
- The arrows represent the flow of data and control signals.

The pipeline registers maintain the correct alignment of arithmetic data and valid signals.

---

## 8. Signal Width Analysis

| Signal | Bit Width | Maximum Representable Value |
|--------|-----------|-----------------------------|
| A | 8 bits | 255 |
| B | 8 bits | 255 |
| C | 8 bits | 255 |
| D | 8 bits | 255 |
| Y1 | 9 bits | 511 |
| Y2 | 17 bits | 131071 |
| D_2 | 8 bits | 255 |
| Y_out | 17 bits | 131071 |
| reset | 1 bit | 1 |
| valid_in | 1 bit | 1 |
| valid_s1 | 1 bit | 1 |
| valid_s2 | 1 bit | 1 |
| valid_out | 1 bit | 1 |

### Maximum Arithmetic Result

Considering the maximum possible unsigned 8-bit input values:

**A = B = C = D = 255**

Maximum addition result:

**Y1(max) = 255 + 255 = 510**

Maximum multiplication result:

**Y2(max) = 510 × 255 = 130050**

Maximum final result:

**Y_out(max) = 130050 + 255 = 130305**

Maximum value represented using 17 bits:

**2¹⁷ − 1 = 131071**

Since 130305 is less than 131071, a 17-bit final output is sufficient to represent the complete arithmetic result without overflow.

---

## 9. Theoretical Calculations

The assigned arithmetic expression is:

**Y = (A + B) × C + D**

### Stage 1 – Addition

**Y1 = A + B**

**Y1 = 10 + 4**

**Y1 = 14**

### Stage 2 – Multiplication

**Y2 = Y1 × C**

**Y2 = 14 × 35**

**Y2 = 490**

### Stage 3 – Final Addition

**Y_out = Y2 + D**

**Y_out = 490 + 13**

**Y_out = 503**

### Complete Arithmetic Calculation

**Y = (A + B) × C + D**

**Y = (10 + 4) × 35 + 13**

**Y = 14 × 35 + 13**

**Y = 490 + 13**

**Final Theoretical Output: Y = 503**

### Decimal, Binary and Hexadecimal Representation

| Signal | Decimal | Binary | Hexadecimal |
|--------|---------|--------|-------------|
| A | 10 | 00001010 | A |
| B | 4 | 00000100 | 4 |
| C | 35 | 00100011 | 23 |
| D | 13 | 00001101 | D |
| Y1 | 14 | 000001110 | E |
| Y2 | 490 | 00000000111101010 | 1EA |
| D_2 | 13 | 00001101 | D |
| Y_out | 503 | 00000000111110111 | 1F7 |

---

## 10. Simulation and Waveform Analysis

The design was implemented and simulated using the Makerchip IDE.

### Simulation Procedure

1. Open the Makerchip IDE.
2. Enter the TL-Verilog source code.
3. Compile and simulate the design.
4. Open the Diagram tab to observe the pipeline architecture.
5. Open the Waveform tab to observe the signals.
6. Verify the intermediate and final arithmetic results.
7. Observe the propagation of valid signals.
8. Compare the practical results with the theoretical calculations.

### Simulation Waveform

![Makerchip Simulation Waveform](./waveform.png)

### Waveform Observations

The waveform displays the arithmetic values in hexadecimal format.

#### Input Operands

| Signal | Hexadecimal | Decimal |
|--------|-------------|---------|
| A | a | 10 |
| B | 4 | 4 |
| C | 23 | 35 |
| D | d | 13 |

The observed input operands match the values derived from the Student ID.

#### Stage @1 – Addition Output

The waveform shows:

**Y1 = E (Hexadecimal)**

Converting hexadecimal E to decimal:

**E = 14**

The theoretical result is:

**10 + 4 = 14**

Therefore, the theoretical and practical addition results match.

#### Stage @2 – Multiplication Output

The waveform shows:

**Y2 = 1EA (Hexadecimal)**

Converting hexadecimal 1EA to decimal:

**1EA = (1 × 16²) + (14 × 16¹) + (10 × 16⁰)**

**= 256 + 224 + 10**

**= 490**

The theoretical result is:

**14 × 35 = 490**

Therefore, the theoretical and practical multiplication results match.

#### Operand D Alignment

The waveform shows:

**D_2 = D (Hexadecimal) = 13 (Decimal)**

Operand D is forwarded through the pipeline and becomes available along with Y2 at stage @2.

This maintains correct data alignment for the final addition.

#### Stage @3 – Final Output

The waveform shows:

**Y_out = 1F7 (Hexadecimal)**

Converting hexadecimal 1F7 to decimal:

**1F7 = (1 × 16²) + (15 × 16¹) + (7 × 16⁰)**

**= 256 + 240 + 7**

**= 503**

The theoretical result is:

**490 + 13 = 503**

Therefore, the final practical result matches the theoretical result.

**Final Practical Output: Y_out = 503 (0x1F7)**

---

## 11. Cycle-by-Cycle Propagation

The captured waveform shows one valid transaction propagating through the pipeline.

| Relative Clock Cycle | valid_in | valid_s1 | valid_s2 | valid_out | Valid Result |
|----------------------|----------|----------|----------|-----------|--------------|
| Cycle 0 | 1 | 0 | 0 | 0 | Input accepted |
| Cycle 1 | 0 | 1 | 0 | 0 | Y1 = 14 |
| Cycle 2 | 0 | 0 | 1 | 0 | Y2 = 490 |
| Cycle 3 | 0 | 0 | 0 | 1 | Y_out = 503 |

### Valid Signal Propagation

```text
Clock Cycle    C0    C1    C2    C3
-------------------------------------
valid_in        1     0     0     0
valid_s1        0     1     0     0
valid_s2        0     0     1     0
valid_out       0     0     0     1
-------------------------------------
Valid Result    -    14   490   503
```

At the selected final waveform position:

```text
reset     = 1
valid_in  = 0
valid_s1  = 0
valid_s2  = 0
valid_out = 1
Y_out     = 503
```

Although valid_in is zero, valid_out is high because an earlier valid input transaction has reached the final processing stage.

The valid input and valid output correspond to different transactions.

The captured waveform demonstrates the propagation of one valid transaction rather than continuous steady-state operation.

### Continuous Pipeline Operation

During normal operation with reset inactive, the circuit can accept input transactions every clock cycle.

```text
Transaction    C1    C2    C3    C4    C5    C6
------------------------------------------------
Input 1        @0    @1    @2    @3
Input 2              @0    @1    @2    @3
Input 3                    @0    @1    @2    @3
Input 4                          @0    @1    @2
```

Multiple transactions can occupy different pipeline stages simultaneously.

### Pipeline Performance

| Parameter | Value |
|-----------|-------|
| Pipeline depth | 3 processing stages |
| Pipeline latency | 3 clock cycles |
| Input acceptance rate | One input per cycle |
| Steady-state throughput | One output per cycle |

The current simulation may terminate when the first valid correct result asserts the passed signal.

---

## 12. Justification of Pipeline Partitioning

The assigned arithmetic expression contains two addition operations and one multiplication operation.

**Y = (A + B) × C + D**

Without pipelining, all operations could be performed within a single combinational path.

```text
Input → Addition → Multiplication → Addition → Output
```

This results in a longer combinational path.

In the pipelined implementation, the arithmetic operations are distributed across three stages.

```text
Input
  |
  v
Stage 1: Addition
  |
Pipeline Register
  |
  v
Stage 2: Multiplication
  |
Pipeline Register
  |
  v
Stage 3: Final Addition
  |
  v
Output
```

Each stage performs a separate arithmetic operation.

This reduces the combinational logic depth between pipeline stages and allows multiple transactions to be processed simultaneously.

The actual operating frequency depends on the synthesized hardware and its critical path.

---

## 13. Advantages of Pipelining

- Reduces combinational logic depth per stage.
- Can improve maximum operating frequency.
- Allows simultaneous processing of multiple transactions.
- Improves steady-state throughput.
- Maintains synchronization between data and valid signals.
- Simplifies complex arithmetic circuit implementation.
- Enables automatic pipeline register insertion in TL-Verilog.

Pipelining improves the overall processing rate but does not necessarily reduce the latency of an individual transaction.

---

## 14. Conventional Verilog vs TL-Verilog

| Feature | Conventional Verilog | TL-Verilog |
|---------|----------------------|------------|
| Pipeline registers | Manually described | Automatically generated |
| Signal alignment | Manually managed | Automatically handled |
| Pipeline description | Explicit sequential logic | Stage-based description |
| Code complexity | Generally higher | Generally lower |
| Pipeline modification | Requires register changes | Simplified stage changes |
| Valid propagation | Manually implemented | Expressed using staged signals |

---

## 15. Applications

Pipelined arithmetic circuits are commonly used in:

- RISC-V processor datapaths.
- Arithmetic Logic Units (ALUs).
- Digital Signal Processors (DSPs).
- Multiply-Accumulate (MAC) units.
- AI hardware accelerators.
- FPGA-based arithmetic circuits.
- VLSI digital circuit design.

---

## 16. Results

### Theoretical and Practical Result Comparison

| Signal | Theoretical Value | Practical Hexadecimal | Practical Decimal | Status |
|--------|-------------------|-----------------------|-------------------|--------|
| A | 10 | A | 10 | Matched |
| B | 4 | 4 | 4 | Matched |
| C | 35 | 23 | 35 | Matched |
| D | 13 | D | 13 | Matched |
| Y1 | 14 | E | 14 | Matched |
| Y2 | 490 | 1EA | 490 | Matched |
| D_2 | 13 | D | 13 | Matched |
| Y_out | 503 | 1F7 | 503 | Matched |

### Final Design Summary

| Parameter | Result |
|-----------|--------|
| Student ID | 24EG104C35 |
| Numerical ID | 10435 |
| Arithmetic operation | (A+B) × C + D |
| Pipeline depth | 3 stages |
| Valid-control condition | Every cycle outside reset |
| Stage 1 output | 14 |
| Stage 2 output | 490 |
| Theoretical final output | 503 |
| Practical final output | 503 |
| Hexadecimal output | 1F7 |
| Observed valid_out | 1 |
| Expected passed | 1 |
| Expected failed | 0 |
| Arithmetic verification | Successful |

**Theoretical Output: 503**

**Practical Output: 503**

**Result: Theoretical and Practical Results Matched Successfully**

---

## 17. Conclusion

The Student-ID-based three-stage pipelined arithmetic circuit was successfully implemented and simulated using TL-Verilog in Makerchip.

The assigned arithmetic operation was divided into three pipeline stages: addition, multiplication and final addition.

Appropriate signal widths were selected to prevent arithmetic overflow, and the valid signals were propagated through each stage to maintain proper synchronization between data and control signals.

The Makerchip-generated pipeline diagram demonstrates automatic register insertion and correct data alignment across the processing stages.

The simulation waveform confirms the intermediate and final arithmetic results.

**Student ID: 24EG104C35**

**Assigned Arithmetic Operation: Y = (A + B) × C + D**

**Pipeline Depth: 3 Stages**

**Valid-Control Condition: Accept Input Every Clock Cycle**

**Theoretical Output: Y = (10 + 4) × 35 + 13 = 503**

**Practical Output: Y = 503 (0x1F7)**

**Final Output: 503**

The theoretical and practical arithmetic results match, confirming the correct implementation of the assigned arithmetic operation and valid signal propagation.

---

## Tools Used

- Makerchip IDE
- TL-Verilog
- SystemVerilog
- GitHub
- Markdown

---

## Author

**Student ID:** 24EG104C35

**Department:** Electronics and Communication Engineering
