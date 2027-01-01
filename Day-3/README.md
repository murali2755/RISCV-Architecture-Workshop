# Day 3 – Digital Logic Design using TL-Verilog and Makerchip

## RISC-V Architecture Workshop

Day 3 focuses on the fundamentals of digital logic design using Transaction-Level Verilog (TL-Verilog) and the Makerchip IDE.

The workshop covers combinational logic, sequential logic, pipelining, timing-abstract modeling, validity, clock gating, behavioral hierarchy and memory design. These concepts provide the foundation for developing a RISC-V processor using TL-Verilog.

---

## Table of Contents

- Introduction to TL-Verilog
- Introduction to Makerchip IDE
- Combinational Logic
- Sequential Logic
- Pipelining
- Timing-Abstract Modeling
- Retiming
- Validity and Clock Gating
- State and Memory
- Behavioral Hierarchy and Arrays
- Lab Implementations
- Learning Outcomes
- References

---

# 1. Introduction to TL-Verilog

Transaction-Level Verilog (TL-Verilog or TLV) is a hardware description methodology that extends SystemVerilog with constructs for describing transaction flow, pipeline timing and validity.

In conventional Verilog, the designer manually specifies registers, clocked blocks and intermediate signals. TL-Verilog simplifies this process by allowing the designer to specify pipeline stages and signal relationships.

The TL-Verilog compiler generates the required staging logic.

## Advantages of TL-Verilog

- Reduces manual register declarations.
- Simplifies pipeline implementation.
- Supports timing-abstract modeling.
- Makes retiming easier.
- Improves readability and maintainability.
- Provides automatic signal alignment.
- Supports validity-based design.
- Provides opportunities for automatic clock gating.
- Simplifies complex processor and accelerator designs.

## Verilog vs TL-Verilog

| Verilog | TL-Verilog |
|---|---|
| Manual register declarations | Automatic pipeline staging |
| Explicit timing implementation | Timing-abstract modeling |
| More manual pipeline modifications | Easier pipeline modifications |
| Conventional module hierarchy | Behavioral hierarchy |
| Explicit clock control | Validity-aware design constructs |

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
| `$RETAIN` | Retains the previous value where supported |

### Example

```text
|calc
   @1
      $sum[31:0] = $a + $b;

   @2
      $result[31:0] = $sum * 2;
```

The addition is performed in pipeline stage @1, while multiplication is performed in stage @2. The compiler automatically generates the required staging.

---

# 2. Introduction to Makerchip IDE

Makerchip is an online hardware development and simulation platform that supports Verilog and TL-Verilog.

It provides an integrated environment for developing digital circuits, compiling designs, visualizing hardware structures and analyzing simulation waveforms.

Makerchip IDE: https://makerchip.com/ide/

## Different Sections of Makerchip

| Section | Description |
|---|---|
| EDITOR | Used to write and modify hardware code |
| NAV-TLV | Used to navigate TL-Verilog signals and scopes |
| LOG | Displays compilation and simulation messages |
| DIAGRAM | Displays the generated hardware structure |
| WAVEFORM | Displays signal values across clock cycles |
| VIZ | Provides visualization of supported designs |

## Basic TL-Verilog Template

```text
\m5_TLV_version 1d: tl-x.org
\m5

\SV
   m5_makerchip_module

\TLV
   $reset = *reset;

   // Design code

   *passed = *cyc_cnt > 40;
   *failed = 1'b0;

\SV
   endmodule
```

The Makerchip module provides the necessary simulation environment. The passed and failed signals control simulation termination. A cycle-count-based passed condition alone does not verify functional correctness.

---

## Lab 1 – Exploring Makerchip using the Pythagorean Pipeline

### Objective

To understand the Makerchip IDE, pipeline architecture, signal navigation and waveform analysis using a Pythagorean theorem example.

### Theory

The Pythagorean theorem states that:

$$
c=\sqrt{a^2+b^2}
$$

The calculation can be divided into three pipeline stages.

| Stage | Operation |
|---|---|
| @1 | Calculate the squares of both inputs |
| @2 | Add the squared values |
| @3 | Calculate the square root |

### Pipeline Architecture

```mermaid
flowchart LR
    A["Inputs a and b"] --> B["@1: Squaring"]
    B --> C["@2: Addition"]
    C --> D["@3: Square Root"]
    D --> E["Output c"]
```

### TL-Verilog Code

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

The supporting square-root function and stimulus logic are provided by the Makerchip tutorial.

### Example Calculation

Consider a = 3 and b = 4.

- Stage @1: 3² = 9 and 4² = 16
- Stage @2: 9 + 16 = 25
- Stage @3: √25 = 5

Therefore, the expected output is 5.

### Makerchip Pipeline Diagram and Waveform

![Pythagorean Pipeline](lab1.webp)

### Observation

The diagram represents the different pipeline stages and connections between the signals.

Selecting a signal highlights its corresponding representation in the code, diagram and waveform.

The screenshot documents Makerchip exploration and previously generated views; the captured log also indicates a compiler diagnostic.

---

# 3. Combinational Logic

A combinational circuit is a digital circuit whose output depends only on its present input values.

It does not store previous inputs or outputs.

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

## Truth Table of Logic Gates

| A | B | AND | OR | NAND | NOR | XOR | XNOR |
|---|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

## NOT Gate Truth Table

| Input | Output |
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

To implement seven basic logic gates using TL-Verilog and analyze their simulation waveforms.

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

![Basic Logic Gates](lab2.webp)

### Observation

The different logic gates are implemented using separate behavioral hierarchy scopes.

The input and output waveforms can be compared with their respective truth tables.

---

# 4. Adders and Vector Operations

## Half Adder

A half adder adds two single-bit binary numbers and generates sum and carry outputs.

$$
Sum=A\oplus B
$$

$$
Carry=AB
$$

## Full Adder

A full adder adds two binary inputs and a carry input.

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

A ripple carry adder consists of multiple full adders connected in series.

The carry output of one full adder is connected to the carry input of the next full adder.

```mermaid
flowchart LR
    Cin --> FA0["Full Adder 0"]
    FA0 --> FA1["Full Adder 1"]
    FA1 --> FA2["Full Adder 2"]
    FA2 --> FA3["Full Adder 3"]
    FA3 --> Cout
```

The major disadvantage is carry propagation delay, which increases with the number of bits.

## Vector Representation

| Vector | Number of Bits |
|---|---|
| `[3:0]` | 4 bits |
| `[4:0]` | 5 bits |
| `[7:0]` | 8 bits |
| `[15:0]` | 16 bits |
| `[31:0]` | 32 bits |

---

## Lab 3 – Vector Addition

### Objective

To perform addition of two 4-bit vectors and generate a 5-bit output.

### TL-Verilog Code

```text
/vectorop
   $out[4:0] = $in1[3:0] + $in2[3:0];
```

### Working

- `$in1[3:0]` represents the first 4-bit input.
- `$in2[3:0]` represents the second 4-bit input.
- `$out[4:0]` represents the 5-bit output.
- The additional bit is required to store the carry.

The maximum sum of two unsigned 4-bit numbers is:

$$
15+15=30
$$

Therefore, five bits are required to represent the complete result.

### Simulation Waveform

![Vector Addition](lab3.webp)

### Verification

From the highlighted waveform:

```text
Input 1 = E (Hexadecimal)
Input 2 = 6 (Hexadecimal)
Output  = 14 (Hexadecimal)
```

Decimal representation:

```text
14 + 6 = 20
```

Binary representation:

```text
  1110
+ 0110
-------
 10100
```

Hence, the theoretical result matches the simulated result.

---

# 5. Multiplexer

A multiplexer is a combinational circuit that selects one of multiple input signals and transfers the selected signal to the output.

A 2:1 multiplexer consists of two data inputs, one selection input and one output.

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

Multiplexers are widely used in ALUs, processor datapaths, register interfaces and control circuits.

---

## Lab 4 – Vector Multiplexer

### Objective

To implement an 8-bit 2:1 multiplexer using TL-Verilog.

### TL-Verilog Code

```text
/mux
   $out[7:0] = $sel ? $in1[7:0] : $in2[7:0];
```

### Working

- When `$sel = 1`, input 1 is selected.
- When `$sel = 0`, input 2 is selected.

### Simulation Waveform

![Vector Multiplexer](lab4.webp)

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

A combinational calculator performs arithmetic operations depending on the present input operands and the operation-select signal.

It consists of arithmetic circuits and a multiplexer used to select the required result.

---

## Lab 5 – Combinational Calculator

### Objective

To implement a calculator supporting addition, subtraction, multiplication and division.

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
    I["Input Operands"] --> A["Addition"]
    I --> B["Subtraction"]
    I --> C["Multiplication"]
    I --> D["Division"]
    A --> M["4:1 MUX"]
    B --> M
    C --> M
    D --> M
    S["Operation Select"] --> M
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

![Combinational Calculator](lab5.webp)

### Observation

Random 4-bit inputs are assigned to 32-bit operands. The arithmetic operations are performed and the corresponding result is selected using a 2-bit selection signal.

Division by zero is handled by assigning zero to the division result.

---

# 7. Sequential Logic

A sequential circuit is a digital circuit whose output depends on the current inputs and the previously stored state.

Sequential circuits use memory elements such as flip-flops and registers.

## Examples

- Counters
- Registers
- Shift registers
- Finite state machines
- Sequential calculators

## Combinational Logic vs Sequential Logic

| Combinational Logic | Sequential Logic |
|---|---|
| Depends on present inputs | Depends on present inputs and previous state |
| Does not store information | Stores information |
| No clock required for logic function | Usually requires a clock |
| No sequential storage required | Uses memory elements |
| Example: Adder | Example: Counter |

## Flip-Flops

A flip-flop is a sequential storage element capable of storing one bit of information.

A D flip-flop captures the data input at the active clock edge and retains its value until the next update.

## Reset

Reset is used to initialize sequential circuits to a known state.

Without proper initialization, previously stored values may be unknown or unsuitable for starting the computation.

## Previous-Cycle References in TL-Verilog

```text
>>1$signal
```

References the previous transaction value. When both signals are at the same pipeline stage, this corresponds to the previous clock cycle.

```text
>>2$signal
```

References a value two transactions earlier.

The physical number of staging registers also depends on the producing and consuming pipeline stages.

## Fibonacci Series

The Fibonacci series is generated by adding the previous two numbers.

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

To implement a 5-bit sequential counter using feedback in TL-Verilog.

### TL-Verilog Code

```text
$reset = *reset;

$counter[4:0] = $reset ? 0 :
                (>>1$counter + 1);
```

### Working

- When reset is high, the counter is initialized to zero.
- When reset is low, the previous counter value is incremented by one.
- The 5-bit counter can represent values from 0 to 31.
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

![Free Running Counter](lab6.webp)

### Observation

The waveform shows the counter initialized to zero during reset and incrementing after reset is released.

Since the counter consists of five bits, it repeats after 32 counts.

---

## Lab 7 – Sequential Calculator

### Objective

To design a sequential calculator by using the previous calculator output as the next input operand.

### Architecture

```mermaid
flowchart LR
    A["New Operand"] --> B["Calculator"]
    B --> C["Output"]
    C --> D["Previous-Cycle Feedback"]
    D --> B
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

The main difference between a combinational calculator and a sequential calculator is the feedback statement:

```text
$val1[31:0] = >>1$out;
```

The previous result is used as the first operand for the current calculation.

### Simulation Waveform

![Sequential Calculator](lab7.webp)

### Observation

The waveform represents the feedback operand, second operand, operation selection and arithmetic results.

The calculator exhibits sequential behavior because its current output depends on an earlier output.

Division by zero requires an additional guard in this recorded implementation.

---

# 8. Pipelining

Pipelining is a hardware design technique in which a complex operation is divided into smaller stages separated by registers.

Each stage performs a specific portion of the overall computation.

## Pipeline Architecture

```mermaid
flowchart LR
    I["Input"] --> A["Stage 1"]
    A --> R1["Register"]
    R1 --> B["Stage 2"]
    B --> R2["Register"]
    R2 --> C["Stage 3"]
    C --> O["Output"]
```

## Advantages of Pipelining

- Reduces the amount of combinational logic between registers.
- Can reduce critical path delay.
- Can improve operating frequency.
- Improves throughput for independent transactions.
- Allows concurrent processing of multiple transactions.

## Latency and Throughput

Latency is the time required for a transaction to pass through the complete pipeline.

Throughput represents the number of transactions completed per unit time.

| Clock Cycle | Stage 1 | Stage 2 | Stage 3 |
|---|---|---|---|
| 1 | A | - | - |
| 2 | B | A | - |
| 3 | C | B | A |
| 4 | D | C | B |
| 5 | E | D | C |

Pipelining allows different stages to process different transactions simultaneously.

## Critical Path

The critical path is the longest relevant timing path that limits the operating frequency of a digital circuit.

A simplified setup timing equation is:

$$
T_{clk}\geq T_{cq}+T_{logic}+T_{setup}
$$

Dividing long combinational paths into balanced pipeline stages can improve the maximum operating frequency.

## Timing-Abstract Modeling

Timing-abstract modeling separates the functional description of a circuit from detailed pipeline register implementation.

In conventional Verilog, registers are explicitly described.

In TL-Verilog, the designer specifies pipeline stages using stage markers.

```text
|calc
   @1
      $result1 = $a + $b;

   @2
      $result2 = $result1 * $c;
```

The compiler generates the required staging between the operations.

## Retiming

Retiming is the redistribution of registers or logic across pipeline stages to improve timing while preserving the intended functional behavior.

TL-Verilog simplifies retiming because the designer can modify pipeline stage markers instead of manually modifying numerous intermediate registers.

Related data and control signals must remain correctly aligned during retiming.

## Pipelining Challenges

- Data dependencies
- Feedback path delays
- Control signal alignment
- Invalid transactions
- Error propagation
- Unequal stage delays

Processor pipelines may also encounter structural, data and control hazards.

Common solutions include forwarding, stalling and flushing.

---

## Lab 8 – Error Detection Pipeline

### Objective

To understand how error signals generated at different stages can be propagated through a pipeline.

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

| Stage | Operation |
|---|---|
| @1 | Detect bad input or illegal operation |
| @3 | Detect overflow or previous error |
| @6 | Detect division by zero or previous error |

### Error Propagation Architecture

```mermaid
flowchart LR
    A["Bad Input / Illegal Operation"] --> B["@1: err1"]
    B --> C["@3: err2"]
    D["Overflow"] --> C
    C --> E["@6: err3"]
    F["Division by Zero"] --> E
```

### Makerchip Pipeline Diagram

![Error Detection Pipeline](lab8.webp)

### Observation

Error information generated at earlier pipeline stages is propagated to subsequent stages.

The final error signal combines the error conditions associated with the same transaction.

The TL-Verilog compiler automatically generates the required signal staging.

---

## Lab 9 – Counter and Sequential Calculator in a Pipeline

### Objective

To implement a sequential calculator and a free-running counter using an explicit TL-Verilog pipeline.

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

### Pipeline Diagram and Simulation Waveform

![Pipelined Calculator and Counter](lab9.webp)

### Observation

The calculator and counter are organized inside the `|calc` pipeline at stage @1.

The calculator uses feedback to obtain the previous output, while the counter increments after reset.

The generated diagram shows the arithmetic units, selection logic and feedback connections.

---

## Lab 10 – Two-Cycle Calculator

### Objective

To divide the sequential calculator into two pipeline stages and perform dependent calculations on alternate valid transactions.

### Pipeline Stages

| Stage | Operation |
|---|---|
| @1 | Validity generation and arithmetic calculations |
| @2 | Output selection |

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

The feedback reference is changed from:

```text
>>1$out
```

to:

```text
>>2$out
```

The two-transaction feedback reference allows the calculator to use a result from the preceding dependent operation.

When the valid signal is one bit wide, incrementing it alternates between 0 and 1.

When reset is active or a transaction is invalid, the output is assigned zero.

### Pipeline Diagram and Simulation Waveform

![Two Cycle Calculator](lab10.webp)

### Observation

The pipeline diagram shows the arithmetic operations at stage @1 and output selection at stage @2.

The simulation waveform contains zero-valued output intervals associated with reset and invalid transactions.

---

# 9. Validity in TL-Verilog

Validity indicates whether a transaction contains meaningful data.

It allows designers to distinguish useful transactions from idle or invalid transactions.

## Validity Scope

```text
?$valid
```

The validity scope associates the operations within it with the validity condition.

## Advantages of Validity

- Simplifies pipeline control.
- Improves hardware debugging.
- Identifies meaningful transactions.
- Avoids interpreting invalid results as useful data.
- Provides opportunities for reducing unnecessary switching.
- Supports clock gating or clock enables.

## Validity with Reset

```text
$valid_or_reset = $valid || $reset;
```

The validity-or-reset condition allows both valid computation transactions and reset transactions.

| Valid | Reset | Valid or Reset |
|---|---|---|
| 0 | 0 | 0 |
| 0 | 1 | 1 |
| 1 | 0 | 1 |
| 1 | 1 | 1 |

---

# 10. Clock Gating

Clock gating is a low-power design technique used to reduce unnecessary switching in sequential circuits.

It can prevent unnecessary clock transitions when the corresponding hardware does not need to update.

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
    A["Clock"] --> G["Glitch-safe Clock Gating"]
    B["Enable / Valid"] --> G
    G --> C["Pipeline Registers"]
```

TL-Verilog validity information can assist the compiler or implementation flow in generating clock-enable or clock-gating structures.

Practical ASIC designs require safe clock-gating cells and timing verification.

---

## Lab 11 – Two-Cycle Calculator with Validity

### Objective

To introduce validity-based arithmetic calculations into the two-cycle calculator.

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
| @1 | Validity-aware arithmetic operations |
| @2 | Output selection |

### Pipeline Diagram and Simulation Waveform

![Calculator with Validity and Clock Gating Concept](lab11.webp)

### Observation

The validity-or-reset signal controls the scope associated with arithmetic operations.

Stage @2 in the captured implementation is outside the validity scope. Proper validity qualification at the output stage is necessary to ensure that invalid arithmetic values are not interpreted as meaningful outputs.

This experiment demonstrates validity-aware design and potential clock-gating opportunities. Physical power savings were not measured.

---

# 11. State and Memory

State represents information stored within a sequential circuit that influences its future behavior.

Memory registers allow a circuit to retain previously calculated values and retrieve them when required.

## Applications of State and Memory

- Processor register files
- Digital calculators
- Finite state machines
- Hardware accelerators
- Digital signal processing systems

---

## Lab 12 – Two-Cycle Calculator with Memory

### Objective

To extend the calculator by introducing a 32-bit memory register for storing and recalling values.

The operation selector is extended from two bits to three bits.

### Intended Operation Selection

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Multiplication |
| 011 | Division |
| 100 | Memory Recall |
| 101 | Memory Store |
| 110 | Preserve previous value |
| 111 | Preserve previous value |

### Calculator Architecture

```mermaid
flowchart LR
    A["Previous Result"] --> B["Arithmetic Unit"]
    C["New Operand"] --> B
    B --> D["Output MUX"]
    A --> E["Memory Register"]
    E --> D
    D --> F["Output"]
    F --> A
```

### TL-Verilog Code

Recorded lab implementation:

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

### Pipeline Diagram and Simulation Waveform

![Calculator with Memory](lab12.webp)

### Observation

An additional memory register is introduced into the calculator to retain a previously calculated value.

The memory value is connected to the output selection logic, providing a memory recall path.

In the captured implementation, opcode `100` is used for both the memory write and recall conditions.

To implement separate store and recall operations, the following correction is proposed:

```text
$mem[31:0] = $reset ? 0 :
             ($op[2:0] == 3'b101) ? $val1 :
                                   >>2$mem;
```

Opcode `100` remains the recall operation, while opcode `101` becomes the store operation.

The corrected memory behavior requires further simulation and proper validity qualification.

---

# 12. Behavioral Hierarchy

Behavioral hierarchy allows related hardware structures to be grouped into individual scopes.

In TL-Verilog, behavioral hierarchy is represented using `/`.

### Example

```text
/calculator
   $sum = $a + $b;
```

Indexed behavioral hierarchy allows multiple instances of similar hardware structures to be represented using a common description.

```text
/coord[1:0]
```

This represents two coordinate instances.

## Advantages

- Reduces repetitive hardware descriptions.
- Improves code organization.
- Simplifies large hardware structures.
- Supports repeated logic blocks.
- Provides a foundation for array-based memory structures.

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

This conceptual example uses two repeated coordinate scopes to perform the square calculations.

The individual results are combined in a subsequent pipeline stage.

---

# 13. Arrays and Multi-Entry Memory

Arrays are used to store multiple values in separate memory locations.

The single-value calculator memory can be extended to an eight-entry memory using indexed behavioral hierarchy.

## Eight-Entry Memory Architecture

```mermaid
flowchart LR
    A["Write Data"] --> M["8 x 32-bit Memory"]
    B["Write Enable"] --> M
    C["3-bit Address"] --> M
    M --> D["Read Data"]
```

An eight-entry memory requires three address bits.

$$
2^3=8
$$

Each location stores 32 bits.

$$
Memory\ Capacity=8\times32=256\ bits
$$

## Memory Interface Signals

| Signal | Description |
|---|---|
| wr_en | Write enable |
| rd_en | Read enable |
| wr_index | Write address |
| rd_index | Read address |
| wr_data | Write data |
| rd_data | Read data |

## Working

- The write-enable signal controls memory writing.
- The write address selects the memory location.
- The write data is stored in the selected location.
- The read address selects the memory location to retrieve.
- Other memory locations retain their previously stored values.

Behavioral hierarchy and multi-entry memory are additional workshop theory and extensions of the single-value memory calculator. No separate simulation screenshots are included for these extensions.

---

# 14. Lab Work Summary

| Lab | Experiment | Screenshot |
|---|---|---|
| Lab 1 | Makerchip IDE and Pythagorean Pipeline | [View](lab1.webp) |
| Lab 2 | Basic Logic Gates | [View](lab2.webp) |
| Lab 3 | Vector Addition | [View](lab3.webp) |
| Lab 4 | Vector Multiplexer | [View](lab4.webp) |
| Lab 5 | Combinational Calculator | [View](lab5.webp) |
| Lab 6 | Free-Running Counter | [View](lab6.webp) |
| Lab 7 | Sequential Calculator | [View](lab7.webp) |
| Lab 8 | Error Detection Pipeline | [View](lab8.webp) |
| Lab 9 | Pipelined Calculator and Counter | [View](lab9.webp) |
| Lab 10 | Two-Cycle Calculator | [View](lab10.webp) |
| Lab 11 | Calculator with Validity | [View](lab11.webp) |
| Lab 12 | Calculator with Memory | [View](lab12.webp) |

---

# 15. Learning Outcomes

Through the Day 3 workshop, I gained knowledge of:

- Digital logic design using TL-Verilog.
- Implementation of basic logic gates.
- Vector arithmetic and multiplexers.
- Combinational and sequential calculations.
- Counter implementation using feedback.
- Pipeline architecture and signal staging.
- Timing-abstract modeling and retiming.
- Error propagation across pipeline stages.
- Two-cycle calculator design.
- Validity and clock-gating concepts.
- State and memory management.
- Behavioral hierarchy and memory arrays.

These concepts provide the foundation for implementing a RISC-V processor microarchitecture using TL-Verilog.

---

# Tools Used

- Makerchip IDE
- Transaction-Level Verilog (TL-Verilog)
- SandPiper Compiler
- Makerchip Waveform Viewer
- GitHub

**Day 3 – Digital Logic Design using TL-Verilog and Makerchip**
