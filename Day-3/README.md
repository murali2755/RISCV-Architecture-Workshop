# Day 3 – Digital Logic Design using TL-Verilog and Makerchip

## RISC-V Architecture Workshop

Day 3 focuses on understanding digital logic design using Transaction-Level Verilog (TL-Verilog) and implementing hardware circuits using the Makerchip IDE.

The session progresses from fundamental combinational and sequential circuits to pipelining, timing abstraction, validity, clock gating, behavioral hierarchy and memory design. These concepts form the foundation for implementing a RISC-V processor microarchitecture.

## Table of Contents

- Introduction to TL-Verilog
- Introduction to Makerchip IDE
- Combinational Logic
- Sequential Logic
- Pipelining
- Timing-Abstract Modeling
- Retiming
- Validity
- Clock Gating
- State and Memory
- Behavioral Hierarchy and Arrays
- Lab Implementations
- Learning Outcomes
- References

---

# 1. Introduction to TL-Verilog

Transaction-Level Verilog (TL-Verilog or TLV) is a hardware description methodology that extends SystemVerilog with constructs for describing pipeline timing, transaction flow, validity and behavioral hierarchy.

In conventional Verilog, the designer manually specifies registers, clocked blocks and intermediate signals between pipeline stages.

TL-Verilog allows the designer to specify pipeline stages and signal relationships, enabling the compiler to generate the required staging logic.

## Advantages of TL-Verilog

- Reduces manual pipeline register declarations.
- Simplifies complex hardware descriptions.
- Supports timing-abstract modeling.
- Makes pipeline modifications easier.
- Improves code readability and maintainability.
- Supports automatic signal alignment.
- Provides validity information for clock-gating opportunities.
- Simplifies processor and accelerator datapath development.

## Verilog vs TL-Verilog

| Verilog | TL-Verilog |
|---|---|
| Explicit register declarations | Automatic pipeline staging |
| Manual timing management | Timing abstraction |
| Pipeline modifications require more manual changes | Pipeline stages are easier to reorganize |
| Conventional module hierarchy | Behavioral hierarchy support |
| Clock and control logic explicitly implemented | Validity-aware design constructs |

## Important TL-Verilog Identifiers

| Identifier | Description |
|---|---|
| `$` | TL-Verilog signal |
| `*` | SystemVerilog signal |
| `@` | Pipeline stage |
| `\|` | Pipeline declaration |
| `/` | Behavioral hierarchy |
| `?` | Validity scope |
| `>>1` | Previous transaction reference |
| `>>2` | Two-transaction-earlier reference |
| `#` | Hierarchy index |
| `$RETAIN` | Retains a previous value where supported |

Example:

```text
|calc
   @1
      $sum[31:0] = $a + $b;
   @2
      $result[31:0] = $sum * 2;
```

The addition is performed in pipeline stage @1, while multiplication is performed in stage @2. TL-Verilog automatically generates the required staging between them.

---

# 2. Introduction to Makerchip IDE

Makerchip is an online hardware design and simulation platform that supports Verilog and TL-Verilog.

Makerchip provides an integrated environment for writing hardware descriptions, compiling designs, visualizing circuit structures and analyzing waveforms.

Makerchip IDE: https://makerchip.com/ide/

## Different Sections of Makerchip

| Section | Purpose |
|---|---|
| EDITOR | Writing and modifying TL-Verilog code |
| NAV-TLV | Navigating TL-Verilog signals and scopes |
| LOG | Viewing compilation and simulation messages |
| DIAGRAM | Visualizing hardware structure |
| WAVEFORM | Analyzing signal behavior |
| VIZ | Visual representation of supported designs |

## Basic TL-Verilog Template

```text
\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV
   $reset = *reset;

   // Design logic

   *passed = *cyc_cnt > 40;
   *failed = 1'b0;

\SV
   endmodule
```

The Makerchip template provides the surrounding module and simulation support.

The cycle-count condition is used to terminate the simulation. It does not by itself prove the functional correctness of the circuit.

---

## Lab 1 – Exploring Makerchip using the Pythagorean Pipeline

### Objective

To understand the Makerchip IDE and explore pipeline stages, signal connections and simulation waveforms using a Pythagorean theorem example.

### Theory

According to the Pythagorean theorem:

$$
c=\sqrt{a^2+b^2}
$$

The calculation can be divided into three separate pipeline stages.

| Pipeline Stage | Operation |
|---|---|
| @1 | Calculate squares of the two inputs |
| @2 | Add the squared values |
| @3 | Calculate the square root |

### Pipeline Architecture

```mermaid
flowchart LR
    A["Input a and b"] --> B["@1: Squaring"]
    B --> C["@2: Addition"]
    C --> D["@3: Square root"]
    D --> E["Output c"]
```

### TL-Verilog Code

Relevant datapath section of the Makerchip tutorial:

```text
|calc
   ?$valid
      @1
         $aa_sq[7:0] = $aa[3:0] * $aa[3:0];
         $bb_sq[7:0] = $bb[3:0] * $bb[3:0];

      @2
         $cc_sq[8:0] = $aa_sq + $bb_sq;

      @3
         $cc[4:0] = sqrt($cc_sq);
```

The tutorial provides the supporting square-root function, input generation and validity logic.

### Example Calculation

Consider a = 3 and b = 4.

- Stage @1: 3² = 9 and 4² = 16
- Stage @2: 9 + 16 = 25
- Stage @3: √25 = 5

Therefore, the expected output is 5.

### Makerchip Simulation and Pipeline Diagram

![Lab 1 - Pythagorean Pipeline](lab1.webp)

### Observation

The Makerchip diagram displays the different pipeline stages and signal connections. Selecting a signal such as `$bb_sq` highlights the corresponding signal in the code, diagram and waveform.

The captured screenshot also shows a compiler diagnostic, so it documents the IDE exploration and previously generated views rather than confirming a successful compilation of the latest edit.

---

# 3. Combinational Logic

A combinational circuit is a digital circuit whose output depends only on its present input values.

It does not store previous input or output values.

## Examples

- Logic gates
- Half adder
- Full adder
- Multiplexer
- Demultiplexer
- Encoder
- Decoder
- Comparator
- Arithmetic Logic Unit

## Basic Logic Gates

| Gate | Function |
|---|---|
| NOT | Complements the input |
| AND | Output is high when both inputs are high |
| OR | Output is high when either input is high |
| NAND | Complement of AND |
| NOR | Complement of OR |
| XOR | Output is high when inputs are different |
| XNOR | Output is high when inputs are equal |

## Logic Gates Truth Table

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

## NOT Gate Truth Table

| A | Output |
|---|---|
| 0 | 1 |
| 1 | 0 |

## Logical and Bitwise Operators

| Operation | Logical Operator | Bitwise Operator |
|---|---|---|
| NOT | `!` | `~` |
| AND | `&&` | `&` |
| OR | `\|\|` | `\|` |
| XOR | — | `^` |

Logical operators evaluate Boolean conditions, whereas bitwise operators perform operations on individual bits of a vector.

---

## Lab 2 – Implementation of Basic Logic Gates

### Objective

To implement and analyze seven basic logic gates using TL-Verilog in Makerchip.

### TL-Verilog Code

```text
$reset = *reset;

/inverter
   $out = !$in;

/and
   $out = $a && $b;

/or
   $out = $a || $b;

/nand
   $out = !($a && $b);

/nor
   $out = !($a || $b);

/xor
   $out = (!$a && $b) || ($a && !$b);

/xnor
   $out = ($a & $b) | (!$a & !$b);
```

### Simulation Waveforms

![Lab 2 - Basic Logic Gates](lab2.webp)

### Observation

The different behavioral scopes represent individual logic gates. The input and output waveforms can be compared with their respective truth tables.

---

# 4. Adders and Vector Operations

## Half Adder

A half adder adds two single-bit binary inputs and generates a sum and carry.

$$
Sum=A\oplus B
$$

$$
Carry=AB
$$

## Full Adder

A full adder adds three single-bit inputs: A, B and carry input.

$$
Sum=A\oplus B\oplus C_{in}
$$

$$
C_{out}=AB+BC_{in}+AC_{in}
$$

### Full Adder Truth Table

| A | B | Cin | Sum | Cout |
|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 0 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

## Ripple Carry Adder

A ripple carry adder consists of multiple full adders connected in series. The carry output of each full adder is connected to the carry input of the next stage.

```mermaid
flowchart LR
    Cin --> FA0["Full Adder 0"]
    FA0 --> FA1["Full Adder 1"]
    FA1 --> FA2["Full Adder 2"]
    FA2 --> FA3["Full Adder 3"]
    FA3 --> Cout
```

The main disadvantage is carry propagation delay, which increases with the number of bits.

---

## Lab 3 – Vector Addition

### Objective

To perform addition of two 4-bit vectors and generate a 5-bit output.

### TL-Verilog Code

```text
/vectorop
   $out[4:0] = $in1[3:0] + $in2[3:0];
```

### Explanation

- `$in1[3:0]` represents the first 4-bit operand.
- `$in2[3:0]` represents the second 4-bit operand.
- `$out[4:0]` represents the 5-bit addition result.
- An additional output bit is required to preserve the carry.

### Simulation Waveform

![Lab 3 - Vector Addition](lab3.webp)

### Verification

From the highlighted waveform:

```text
Input 1 = E (Hexadecimal)
Input 2 = 6 (Hexadecimal)
Output  = 14 (Hexadecimal)
```

Converting into decimal:

```text
14 + 6 = 20
```

Converting into binary:

```text
  1110
+ 0110
-------
 10100
```

Hence, the simulated result matches the theoretical calculation.

---

# 5. Multiplexer

A multiplexer is a combinational circuit that selects one of multiple input signals and transfers the selected input to the output.

A 2:1 multiplexer consists of two data inputs, one select line and one output.

## Truth Table

| Select | Output |
|---|---|
| 0 | Input 2 |
| 1 | Input 1 |

## Multiplexer Architecture

```mermaid
flowchart LR
    A["Input 1"] --> M["2:1 MUX"]
    B["Input 2"] --> M
    S["Select"] --> M
    M --> Y["Output"]
```

Multiplexers are widely used in ALUs, processors, data selectors and register interfaces.

---

## Lab 4 – Vector Multiplexer

### Objective

To design an 8-bit 2:1 multiplexer using a conditional operator in TL-Verilog.

### TL-Verilog Code

```text
/mux
   $out[7:0] = $sel ? $in1[7:0] : $in2[7:0];
```

### Working

- When `$sel = 1`, input 1 is selected.
- When `$sel = 0`, input 2 is selected.

### Simulation Waveform

![Lab 4 - Vector Multiplexer](lab4.webp)

### Verification

From the highlighted waveform:

| Signal | Value |
|---|---|
| Input 1 | 9C |
| Input 2 | D2 |
| Select | 1 |
| Output | 9C |

Since the select signal is 1, input 1 is transferred to the output.

---

# 6. Combinational Calculator

A combinational calculator performs arithmetic operations based on the present operands and operation-select input.

It consists of arithmetic circuits and a multiplexer that selects the required result.

---

## Lab 5 – Designing a Combinational Calculator

### Objective

To implement a 32-bit calculator capable of performing addition, subtraction, multiplication and division.

### Operation Selection Table

| Select | Operation |
|---|---|
| 00 | Addition |
| 01 | Subtraction |
| 10 | Multiplication |
| 11 | Division |

### Calculator Architecture

```mermaid
flowchart LR
    I["Input operands"] --> A["Addition"]
    I --> B["Subtraction"]
    I --> C["Multiplication"]
    I --> D["Division"]
    A --> M["4:1 MUX"]
    B --> M
    C --> M
    D --> M
    S["Operation select"] --> M
    M --> O["32-bit Output"]
```

### TL-Verilog Code

```text
$reset = *reset;

/calculator
   $val[31:0] = $rand[3:0];
   $val1[31:0] = $rand1[3:0];

   $sum[31:0] = $val + $val1;
   $sub[31:0] = $val - $val1;
   $prod[31:0] = $val * $val1;
   $div[31:0] = ($val1 == 0) ? 32'd0 : ($val / $val1);

   $out[31:0] = ($sel[1:0] == 2'b00) ? $sum :
                ($sel[1:0] == 2'b01) ? $sub :
                ($sel[1:0] == 2'b10) ? $prod :
                                      $div;
```

### Simulation Waveform

![Lab 5 - Combinational Calculator](lab5.webp)

### Observation

Random 4-bit operands are assigned to 32-bit signals. The arithmetic operations are performed, and the corresponding output is selected using the 2-bit selection signal.

Division by zero is handled by assigning zero to the division result.

---

# 7. Sequential Logic

A sequential circuit is a digital circuit whose output depends on present inputs and previously stored state.

Sequential circuits use memory elements such as flip-flops and registers.

## Examples

- Counters
- Registers
- Shift registers
- Finite state machines
- Sequential calculators

## Combinational vs Sequential Logic

| Combinational Logic | Sequential Logic |
|---|---|
| Depends on present inputs | Depends on present inputs and previous state |
| Does not store information | Stores information |
| No clock required for logic function | Usually requires a clock |
| No sequential storage required | Uses flip-flops or other storage |
| Example: Adder | Example: Counter |

## Flip-Flops

A flip-flop is a sequential storage element capable of storing one bit of information.

A D flip-flop captures its input on the active clock edge and retains the value until the next update.

## Importance of Reset

Reset initializes sequential circuits to a known state.

Without proper initialization, the previous state of a circuit may be unknown or unsuitable for starting a computation.

## Previous-Cycle References in TL-Verilog

```text
>>1$signal
```

When referenced at the same pipeline stage, this provides the value associated with the previous clock cycle.

```text
>>2$signal
```

This references a value two transactions earlier. The physical staging also depends on where the producing and consuming signals are located.

These constructs help implement counters, feedback circuits and sequential datapaths.

## Fibonacci Series Example

The Fibonacci sequence is generated by adding the previous two numbers.

```text
$num[31:0] = $reset ? 32'd1 :
             (>>1$num + >>2$num);
```

After initializing the required history, the generated sequence is:

```text
1, 1, 2, 3, 5, 8, 13, 21...
```

---

## Lab 6 – Free-Running Counter

### Objective

To implement a 5-bit sequential counter using TL-Verilog.

### TL-Verilog Code

```text
$reset = *reset;

$counter[4:0] = $reset ? 0 :
                (>>1$counter + 1);
```

### Working

- When reset is high, the counter is initialized to zero.
- When reset is low, the previous counter value is incremented by one.
- A 5-bit counter can represent 32 different values.
- After reaching 31, the counter returns to zero.

### Expected Output

| Clock Cycle | Counter |
|---|---|
| Reset | 0 |
| 1 | 1 |
| 2 | 2 |
| 3 | 3 |
| 30 | 30 |
| 31 | 31 |
| 32 | 0 |

### Simulation Waveform

![Lab 6 - Free Running Counter](lab6.webp)

### Observation

The waveform shows that the counter is initialized to zero during reset and increments in subsequent clock cycles. Since it is a 5-bit counter, it repeats after 32 counts.

---

## Lab 7 – Sequential Calculator

### Objective

To modify the combinational calculator into a sequential calculator by using its previous output as the next input operand.

### Architecture

```mermaid
flowchart LR
    B["New operand"] --> C["Calculator"]
    C --> D["Output"]
    D --> E["One-cycle feedback"]
    E --> C
```

### TL-Verilog Code

```text
$reset = *reset;

$val1[31:0] = >>1$out;
$val2[31:0] = $rand2[31:0];

$sum[31:0] = $val1 + $val2;
$diff[31:0] = $val1 - $val2;
$prod[31:0] = $val1 * $val2;
$quot[31:0] = $val1 / $val2;

$out[31:0] = $reset ? 32'b0 :
             ($op[1:0] == 2'b00) ? $sum :
             ($op[1:0] == 2'b01) ? $diff :
             ($op[1:0] == 2'b10) ? $prod :
                                   $quot;
```

### Working

The most important instruction is:

```text
$val1[31:0] = >>1$out;
```

This uses the previous calculator output as the current first operand, introducing sequential behavior.

### Simulation Waveform

![Lab 7 - Sequential Calculator](lab7.webp)

### Observation

The previous output is fed back into the calculator. Unlike the combinational calculator, the current result depends on an earlier calculation.

Division by zero requires an additional guard in this implementation.

---

# 8. Pipelining

Pipelining is a hardware design technique in which a complex operation is divided into multiple stages separated by registers.

Each pipeline stage performs a portion of the overall computation.

## Pipeline Architecture

```mermaid
flowchart LR
    A["Input"] --> B["Stage 1"]
    B --> R1["Register"]
    R1 --> C["Stage 2"]
    C --> R2["Register"]
    R2 --> D["Stage 3"]
    D --> E["Output"]
```

## Advantages of Pipelining

- Reduces the amount of combinational logic between registers.
- Can reduce the critical path delay.
- Can improve operating frequency.
- Improves throughput for independent transactions.
- Allows multiple transactions to be processed simultaneously.

## Latency and Throughput

Latency is the time required for a transaction to complete.

Throughput is the number of completed transactions per unit time.

| Clock Cycle | Stage 1 | Stage 2 | Stage 3 |
|---|---|---|---|
| 1 | A | - | - |
| 2 | B | A | - |
| 3 | C | B | A |
| 4 | D | C | B |
| 5 | E | D | C |

After filling an independent pipeline, multiple transactions can be processed concurrently.

## Critical Path

The critical path is the longest relevant timing path that limits the operating frequency.

A simplified setup timing constraint is:

$$
T_{clk}\geq T_{cq}+T_{logic}+T_{setup}
$$

By dividing long combinational operations into balanced stages, pipelining can improve the maximum achievable clock frequency.

## Timing-Abstract Modeling

Timing-abstract modeling separates functional descriptions from detailed pipeline-register implementation.

In TL-Verilog, pipeline stages can be specified using stage markers:

```text
|calc
   @1
      $result1 = $a + $b;

   @2
      $result2 = $result1 * $c;
```

The required staging registers are automatically generated by the compiler.

## Retiming

Retiming is the redistribution of registers or logic across pipeline stages to improve timing while preserving the intended functional behavior.

In TL-Verilog, changing stage markers simplifies retiming compared with manually modifying conventional register-transfer descriptions.

All dependent data and control signals must remain correctly aligned when retiming a design.

## Pipeline Challenges

- Data dependencies
- Control signal alignment
- Invalid transactions
- Feedback path delays
- Error propagation
- Unequal stage delays

Processor pipelines can also encounter structural, data and control hazards. Such hazards require techniques including stalling, forwarding and flushing.

---

## Lab 8 – Error Detection using Pipelining

### Objective

To understand how errors generated at different pipeline stages can be propagated and combined.

### TL-Verilog Code

```text
|lab
   @1
      $err1 = $bad_input || $illegal_op;

   @3
      $err2 = $over_flow || $err1;

   @6
      $err3 = $div_by_zero || $err2;
```

### Pipeline Operations

| Stage | Error Detection |
|---|---|
| @1 | Bad input or illegal operation |
| @3 | Overflow or previous error |
| @6 | Division by zero or previous error |

### Architecture

```mermaid
flowchart LR
    A["Bad input or illegal operation"] --> B["@1: err1"]
    B --> C["@3: err2"]
    D["Overflow"] --> C
    C --> E["@6: err3"]
    F["Division by zero"] --> E
```

### Makerchip Pipeline Diagram

![Lab 8 - Error Detection Pipeline](lab8.webp)

### Observation

Error signals generated in earlier stages are automatically aligned and propagated to later stages.

The final error signal combines the different error conditions associated with the transaction.

---

## Lab 9 – Sequential Calculator and Counter in a Pipeline

### Objective

To implement a sequential calculator and a free-running counter inside a TL-Verilog pipeline.

### TL-Verilog Code

```text
|calc
   @1
      $reset = *reset;

      $val1[31:0] = >>1$out;
      $val2[31:0] = $rand2[31:0];

      $sum[31:0] = $val1 + $val2;
      $diff[31:0] = $val1 - $val2;
      $prod[31:0] = $val1 * $val2;
      $quot[31:0] = $val1 / $val2;

      $out[31:0] = $reset ? 32'b0 :
                   ($op[1:0] == 2'b00) ? $sum :
                   ($op[1:0] == 2'b01) ? $diff :
                   ($op[1:0] == 2'b10) ? $prod :
                                         $quot;

      $cnt[4:0] = $reset ? 0 : (>>1$cnt + 1);
```

### Simulation Waveform and Pipeline Diagram

![Lab 9 - Pipelined Sequential Calculator and Counter](lab9.webp)

### Observation

The sequential calculator and counter are organized inside the `|calc` pipeline at stage @1.

The feedback path allows the calculator to use previous results, while the counter increments once per clock cycle after reset.

---

## Lab 10 – Two-Cycle Calculator

### Objective

To divide the sequential calculator into two pipeline stages and perform dependent calculations on alternate valid transactions.

### Pipeline Stages

| Stage | Operation |
|---|---|
| @1 | Generate operands, validity and arithmetic results |
| @2 | Select the required arithmetic result |

### TL-Verilog Code

```text
|calc
   @1
      $reset = *reset;
      $valid = $reset ? 0 : (>>1$valid + 1);

      $val1[31:0] = >>2$out;
      $val2[31:0] = $rand2[31:0];

      $sum[31:0] = $val1 + $val2;
      $diff[31:0] = $val1 - $val2;
      $prod[31:0] = $val1 * $val2;
      $quot[31:0] = $val1 / $val2;

   @2
      $out[31:0] = ($reset || !$valid) ? 32'b0 :
                   ($op[1:0] == 2'b00) ? $sum :
                   ($op[1:0] == 2'b01) ? $diff :
                   ($op[1:0] == 2'b10) ? $prod :
                                         $quot;
```

### Working

The previous one-transaction feedback reference is replaced with:

```text
$val1[31:0] = >>2$out;
```

For a one-bit valid signal, adding one to its previous value alternates between 0 and 1.

When the transaction is invalid or reset is active, the output is forced to zero.

### Simulation Waveform and Pipeline Diagram

![Lab 10 - Two Cycle Calculator](lab10.webp)

### Observation

The diagram shows arithmetic operations at stage @1 and output selection at stage @2.

The waveform contains alternating zero-output intervals associated with the validity condition. Proper verification requires checking the aligned validity, opcode and arithmetic results.

---

# 9. Validity in TL-Verilog

Validity specifies whether a transaction contains meaningful data.

A valid signal enables a designer to distinguish useful computations from invalid or idle transactions.

## Validity Scope

```text
?$valid
```

Assignments within this scope are associated with the validity condition.

## Advantages of Validity

- Simplifies pipeline control.
- Identifies meaningful transactions.
- Improves debugging.
- Avoids treating invalid results as meaningful.
- Provides opportunities for reducing unnecessary switching.
- Supports clock-gating or clock-enable implementation.

## Validity with Reset

```text
$valid_or_reset = $valid || $reset;
```

This condition permits activity for valid transactions as well as reset transactions.

| Valid | Reset | Valid or Reset |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

---

# 10. Clock Gating

Clock gating is a low-power design technique used to reduce unnecessary clock transitions in sequential circuits when their state does not need to change.

## Dynamic Power Dissipation

$$
P_{dynamic}=\alpha CV^2f
$$

Where:

- α = Switching activity
- C = Switched capacitance
- V = Supply voltage
- f = Operating frequency

Reducing unnecessary switching activity can reduce dynamic power consumption.

## Clock Gating Architecture

```mermaid
flowchart LR
    C["Clock"] --> G["Glitch-safe Clock Gating"]
    E["Enable or Valid"] --> G
    G --> R["Pipeline Registers"]
```

In TL-Verilog, validity information can assist the compiler or implementation flow in creating clock-enable or clock-gating logic.

In practical ASIC designs, safe clock-gating structures and timing verification are required.

---

## Lab 11 – Two-Cycle Calculator with Validity

### Objective

To introduce a validity scope into the two-cycle calculator and explore validity-based hardware activity.

### TL-Verilog Code

```text
|calc
   @0
      $reset = *reset;
      $valid = $reset ? 0 : !>>1$valid;
      $valid_or_reset = $valid || $reset;

   ?$valid_or_reset
      @1
         $val1[31:0] = >>2$out;
         $val2[31:0] = $rand2[31:0];

         $sum[31:0] = $val1 + $val2;
         $diff[31:0] = $val1 - $val2;
         $prod[31:0] = $val1 * $val2;
         $quot[31:0] = $val1 / $val2;

   @2
      $out[31:0] = $reset ? 32'b0 :
                   ($op[1:0] == 2'b00) ? $sum :
                   ($op[1:0] == 2'b01) ? $diff :
                   ($op[1:0] == 2'b10) ? $prod :
                                         $quot;
```

### Pipeline Stages

| Stage | Function |
|---|---|
| @0 | Reset and validity generation |
| @1 | Validity-scoped arithmetic operations |
| @2 | Output selection |

### Simulation Waveform and Pipeline Diagram

![Lab 11 - Calculator with Validity](lab11.webp)

### Observation

The signal `$valid_or_reset` provides validity information to the arithmetic stage.

In the captured implementation, stage @2 is outside the validity scope. The output stage therefore requires appropriate validity qualification to ensure that invalid arithmetic results are not interpreted as meaningful outputs.

This experiment demonstrates the concept of validity-aware design. Physical power savings were not measured.

---

# 11. State and Memory

State refers to information stored by a sequential circuit that affects its future behavior.

A memory register allows a digital circuit to retain a value and retrieve it when required.

Memory functionality is important in:

- Processors
- Register files
- Digital calculators
- Hardware accelerators
- Finite state machines

---

## Lab 12 – Two-Cycle Calculator with Memory

### Objective

To extend the validity-based calculator by adding a 32-bit memory register.

The operation selector is extended from two bits to three bits.

### Intended Operation Table

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Multiplication |
| 011 | Division |
| 100 | Memory recall |
| 101 | Memory store |
| 110 | Preserve previous value |
| 111 | Preserve previous value |

### TL-Verilog Code

Recorded implementation:

```text
|calc
   @0
      $reset = *reset;
      $valid = $reset ? 0 : !>>1$valid;
      $valid_or_reset = $valid || $reset;

   ?$valid_or_reset
      @1
         $val1[31:0] = >>2$out;
         $val2[31:0] = $rand2[31:0];

         $sum[31:0] = $val1 + $val2;
         $diff[31:0] = $val1 - $val2;
         $prod[31:0] = $val1 * $val2;
         $quot[31:0] = $val1 / $val2;

   @2
      $mem[31:0] = $reset ? 0 :
                   ($op[2:0] == 3'b100) ? $val1 :
                                         >>2$mem;

      $out[31:0] = $reset ? 32'b0 :
                   ($op[2:0] == 3'b000) ? $sum :
                   ($op[2:0] == 3'b001) ? $diff :
                   ($op[2:0] == 3'b010) ? $prod :
                   ($op[2:0] == 3'b011) ? $quot :
                   ($op[2:0] == 3'b100) ? >>2$mem :
                                         $val1;
```

### Calculator Architecture

```mermaid
flowchart LR
    A["Previous result"] --> B["Arithmetic Unit"]
    C["New operand"] --> B
    B --> D["Output MUX"]
    A --> E["Memory Register"]
    E --> D
    D --> F["Output"]
    F --> A
```

### Simulation Waveform and Pipeline Diagram

![Lab 12 - Calculator with Memory](lab12.webp)

### Observation

An additional memory register is introduced into the calculator to retain and recall an earlier value.

The captured implementation uses opcode `100` for both the memory write and recall conditions.

To implement separate memory store and recall operations, the proposed correction is to use opcode `101` for writing:

```text
$mem[31:0] = $reset ? 0 :
             ($op[2:0] == 3'b101) ? $val1 :
                                   >>2$mem;
```

Opcode `100` remains the recall operation.

The suggested correction requires further simulation and proper validity qualification before confirming independent store and recall functionality.

---

# 12. Behavioral Hierarchy

Behavioral hierarchy in TL-Verilog allows related hardware structures to be grouped and repeated.

A behavioral hierarchy scope is represented using `/`.

For example:

```text
/calculator
   $sum = $a + $b;
```

Indexed behavioral scopes can be used to create multiple instances of similar logic.

```text
/coord[1:0]
```

This represents two coordinate instances.

## Advantages

- Avoids repeated hardware descriptions.
- Simplifies complex digital designs.
- Allows efficient organization of signals.
- Supports repeated structures.
- Can be used to describe register files and processing arrays.

## Hierarchical Pythagorean Example

```text
|calc
   /coord[1:0]
      @1
         $sq[7:0] = $value[3:0] * $value[3:0];

   @2
      $cc_sq[8:0] = /coord[0]$sq +
                    /coord[1]$sq;

   @3
      $cc[4:0] = sqrt($cc_sq);
```

This conceptual example uses two repeated coordinate scopes to calculate squared values. The results are combined in a later pipeline stage.

---

# 13. Arrays and Multi-Entry Memory

Arrays allow multiple values to be stored in separate memory locations.

A single-value memory calculator can be extended to an eight-entry memory calculator using behavioral hierarchy.

## Eight-Entry Memory Architecture

```mermaid
flowchart LR
    A["Write Data"] --> M["8 x 32-bit Memory"]
    B["Write Enable"] --> M
    C["3-bit Address"] --> M
    M --> D["Read Data"]
```

An eight-entry memory requires a three-bit address.

$$
2^3=8
$$

If each entry stores 32 bits:

$$
Memory\ capacity=8\times32=256\ bits
$$

## Important Memory Signals

| Signal | Description |
|---|---|
| wr_en | Write enable |
| rd_en | Read enable |
| wr_data | Data to be written |
| wr_index | Write address |
| rd_index | Read address |
| rd_data | Data read from memory |

Each memory entry updates only when its address matches the selected write address and the write operation is enabled.

Otherwise, its previously stored value is retained.

Behavioral hierarchy and multi-entry memory are additional workshop theory and possible extensions of Lab 12. Separate implementation screenshots are not included for these topics.

---

# Lab Work Summary

| Lab | Experiment |
|---|---|
| Lab 1 | Makerchip IDE and Pythagorean Pipeline |
| Lab 2 | Basic Logic Gates |
| Lab 3 | Vector Addition |
| Lab 4 | Vector Multiplexer |
| Lab 5 | Combinational Calculator |
| Lab 6 | Free-Running Counter |
| Lab 7 | Sequential Calculator |
| Lab 8 | Error Detection Pipeline |
| Lab 9 | Pipelined Calculator and Counter |
| Lab 10 | Two-Cycle Calculator |
| Lab 11 | Calculator with Validity |
| Lab 12 | Calculator with Memory |

---

# Learning Outcomes

Through the Day 3 workshop, I gained an understanding of:

- Digital logic design using TL-Verilog.
- Implementation of basic combinational circuits.
- Vector arithmetic and multiplexer design.
- Sequential logic and feedback-based circuits.
- Counter and calculator implementation.
- Pipeline architecture and timing abstraction.
- Retiming and pipeline signal alignment.
- Error propagation across pipeline stages.
- Validity-based hardware design.
- Clock gating and low-power design concepts.
- Memory and behavioral hierarchy.

These concepts provide a foundation for developing a RISC-V processor using TL-Verilog.

---

# Tools Used

- Makerchip IDE
- Transaction-Level Verilog (TL-Verilog)
- SandPiper Compiler
- Makerchip Waveform Viewer
- GitHub

---


---

**Day 3: From Basic Digital Logic to Pipelined Hardware Design using TL-Verilog.**
