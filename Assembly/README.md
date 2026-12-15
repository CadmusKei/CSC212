# **ARM Assembly**

## Prerequisite: Conversions

> [!NOTE]
>
> Unfortunately being able to convert between hex, binary and decimal is non-negotiable for Assembly :( Luckily this is revision of last semester and `COS101`.
>
> *Apologies for typos.

> [!TIP]
>
> The Hex/Binary Cheat Code: The entire reason we use Hexadecimal in computer science is that **one Hex digit equals exactly four binary bits**. It is just shorthand for binary. Instead of doing heavy math, you can instantly translate between Hex and Binary by treating every digit independently:
>
> Convert 10101111: Break up into (1010 1111)
>
> A = 1010
>
> F = 1111
>
> Answer: AF
>
> > An 8 digit hexadecimal number like `ff200040` is 32 bits (8 x 4 = 32)

---

## Lecture 1: Registers and Condition Flags

Registers hold data. We can store data in registers using operations like `MOV` and `MVN` (Covered in lecture 2).

### Scratch Registers

Temporary data is stored in the **Scratch Registers**:
$$
\boxed{r0\to r3, r12}
$$

### Preserved Registers

**Preserved Registers** are saved to a stack before use:
$$
\boxed{r4\to r11}
$$

### Special Registers

$r13$ is the **Stack Pointer** (`sp`). $r14$ is the **Link Register** (`lr`) which stores a link back to a point for functions and conditions. $r15$ is the **Program Counter** (`pc`) which stores the next instruction.

### Conditional Flags

> [!NOTE]
>
> This will get more coverage! Do not stress if you don't know what the flags do right now, just know they exist and we may need to update them.

The **CPSR** register tracks four main flags based on ALU results: N (Negative), Z (Zero), C (Carry), and V (Overflow)

## Lecture 2: Moving Data and Gate Operations

### Storing Data

To create any sort of program we need to store data. We use two major operations for storing data.

- `MOV`: Stores data in a specific register. eg: `MOV r0, #10` stores the number ten in $r0$. We can also pass other registers.
- `MVN`: Stores the exact opposite of the value being passed in. eg: `MVN r1, r0` will store the '*op*posite' of whatever is stored in $r0$

We can store data in several different **Bases**.

- `MOV r0, #10`: Stores the decimal 10. We can also use `#22`
- `MOV r0, #0xA`: Stores the hexadecimal number A (10)
- `MOV r0, #0b1010` Store the binary number 1010 (10)

> [!IMPORTANT]
>
> Here is a good test of `MVN`.
>
> ![image-20261106222443832](/home/kei/.config/Typora/typora-user-images/image-20261106222443832.png)

### Logic Gates

You should already know logic gates. In assembly the logic gate operations are:

| Logic Gate | Operation               |
| ---------- | ----------------------- |
| AND        | `AND`                   |
| OR         | `ORR`                   |
| XOR        | `EOR`                   |
| NAND       | `AND` followed by `MVN` |
| NOR        | `ORR` followed by `MVN` |
| XNOR       | `EOR` followed by `MVN` |
| Bit Clear  | `BIC`                   |

> [!NOTE]
>
> The bit Clear `BIC` acts as an eraser for your register. In Assembly, the second register you pass into the instruction acts as a "mask." Wherever you place a `1` in that mask, the processor erases (sets to `0`) that exact position in your original data. Wherever you place a `0` in the mask, the original data is left completely untouched.

---

## Lecture 3: Arithmetic & Bit Shifting

We can perform basic arithmetic on values.

### Arithmetic

Some common operations are `ADD`, `SUB`, and `RSB` (reverse subtract which computes **$r3 - r2$** rather than **$r2 - r3$**).

### Updating Flags

By default, math instructions do not update the condition flags. You must append an '**S**' (eg: If we wanted to add with carry we use `ADCS`, or to subtract `SUBS`.) if you want to update the **N**, **Z**, **C** or **V** flags.

> [!IMPORTANT]
>
> <u>Don't get caught out!</u>
>
> ![image-20261106222352982](/home/kei/.config/Typora/typora-user-images/image-20261106222352982.png)

### Shifting (multiplication / Division)

To do efficient math, ARM uses bit shifting.

> [!NOTE]
>
> <u>U</u><u>nsigned vs Signed</u> division:
>
> - Unsigned: The system assumes the number is **strictly** positive, meaning every single bit just represents pure magnitude. When you divide by shifting the bits to the right, the system pulls a `0` into the new empty space on the far left.
> - Signed: the system assumes the number **could** be negative or positive. The far left bit tells you the sign. 0 for positive, 1 for negative.

- `LSL` (Logical Left Shift): Multiplies by $2^n$
- `LSR` (Logical Right Shift): Performs unsigned division by $2^n$
- `ASR` (Arithmetic Shift Right): Performs signed division by $2^n$
- `ROR`: Logically rotates bits.

## Exercises Lecture 1 - 3

> [!NOTE]
>
> Practice questions marked (Gemini) were AI-generated. The solutions are mine.

### *The Security Vault*

Imagine `r0` holds the raw 8-bit status code for a digital security vault: `0b10101100`. Each 1 or 0 represents a different sensor or lock. In computer science, we count bits from right to left, meaning Bit 0 is the far right digit, and Bit 7 is the far left digit.

Your Missions:

1. **Initialize:** Load the binary value `0b10101100` into `r0`. (You can type the `#0b` binary directly into your code to start).
2. **The Override (`BIC`):** Bit 3 is currently `1`, which is triggering a false alarm. Mentally convert the binary mask `0b00001000` into a **Hexadecimal** number. Use the `BIC` instruction and your Hex mask to surgically turn off that alarm bit without touching the others. Store the result in `r1`.
3. **The Lockdown (`ORR`):** Bits 0 and 1 control the physical deadbolts. Force both of them to turn ON (`1`) by mentally converting the binary mask `0b00000011` into Hex. Use the `ORR` instruction and your Hex mask to lock the bolts. Store the result in `r2`.
4. **The Encryption Shift (`LSL`):** The system requires the final code to be mathematically multiplied by 4 before it accepts the lockdown. Use the correct logical bit shift instruction on `r2` to multiply it by 4, storing the final answer in `r3`.

Try for yourself first!

> [!NOTE]
>
> ### Answer:
>
> ```assembly
> @ === The Security Vault ===
>       MOV r0, #0b10101100
>       @ (16^0 x 12) + (16^1 x 10) = 12 + 160 = 172
>       BIC r1, r0, #0b00001000
>       ORR r2, r1, #0b00000011
>       LSL r3, r2, #0b10
>       @ 12 x 1 + 9 x 16 + 2 x 16^2 = 668
> ```

### *Boolean Logic* (From Lecture 2, Slide 9)

Write an ARM assembly program to compute: **NOT (A OR B)**

- A and B are 1-bit Boolean values.
- Assume that `A = 0` and `B = 1`.
- Save the final result in `r0`. *(Hint: You will need to use `MOV` to set up your A and B values in different registers first, then use your logical gate operations to combine and invert them).*

> [!NOTE]
>
> ### Answer
>
> ```assembly
> @ === Slide Problem 1 ===
> MOV r1, #0b1
> MOV r2, #0b0
> ORR r3, r1, r2
> EOR r0, r3, #1
> SVC #0
> ```

### *Problem 2: Arithmetic* (From Lecture 3, Slide 3)

Write an ARM assembly program to compute: **4 + 5 - 19**

- Save the final result in `r1`. *(Hint: Try to do this the "Optimal" way using the fewest registers possible!)*

> [!NOTE]
>
> ### Answer
>
> ```assembly
> MOV r1, #4
> ADD r1, r1, #5
> SUB r1, r1, #19
> ```

## Lecture 4.1: Memory Access & Arrays

In Assembly programming we are constantly reading and writing to memory addresses. This is especially important for arrays.

So far the registers $r0 \to r15$ are stored in the CPU for quick access. But for bigger structures like arrays, we need to store and retrieve data from RAM.

- `LDR` (Load Register): Loads data from memory into a register
- `STR` (Store Register): Stores data from a register to memory

#### Arrays

We store our data at the end of the program.

#### `.data`

```assembly
.data
my_list:
    .word 10, 20, 30    @ This is your actual array in memory
```

#### The Pointer

```assembly
LDR r0, =my_list    @ Find where 'my_list' lives in memory, and put that hex address into r0
```

#### The 4 Byte rule

In ARM assembly, memory is divided into bytes (8 bits). A standard integer (a "word") takes up 4 bytes.
Therefore when reading from memory we must jump by 4 to get to the next value.

#### Loading Array Values

To read an array, you first load the memory address of that array into a register (acting as a pointer). Then you use brackets `[ ]` to tell the processor which piece of data to retrieve.

- Standard Read: `LDR r1, [r0]` loads the value stored at the address in $r0$ into $r1$
- Pre-increment: `LDR r1, [r0, #4]!` first increases the pointer in $r0$ by $4$, then loads the value at that address into $r1$. (The `!` tells it to do it permanently)
- Post-increment: `LDR r1, [r0], #4` loads the value into $r1$ then increases the pointer by 4

#### Storing Array Values

Luckily we use the same syntax style. Just use `STR` for store.

- `STR r1, [r0]` stores the value in $r1$ at the address in $r0$
- `STR r1, [r0, #4]!` first increases the pointer by 4 and then stores $r1$ at the new address
- `STR r1, [r0], #4` stores the value into the array and then increases the pointer

```assembly
.global _start
_start:
    LDR r0, =my_list    @ r0 is now pointing to the start of the array

    LDR r1, [r0], #4    @ Loads 10 into r1, then moves the pointer forward by 4
    LDR r2, [r0], #4    @ Loads 20 into r2, then moves the pointer forward by 4
    LDR r3, [r0], #4    @ Loads 30 into r3, then moves the pointer forward by 4

end:
    SVC #0

.data
my_list:
    .word 10, 20, 30    @ This is your actual array in memory
```

## Lecture 4.2: Branching and Control Flow

#### Control Flow: Comparisons and Branching

Assembly does not have `if`, `else` or `while`. Instead they are built using **Comparison and branches**.

#### The Comparison

Before we can do a condition, we must first compare.

- `CMP r0, r1`: Subtracts r1 from r0 without storing the result
- The comparison updates the CPSR Condition Flags (N, Z, C, V)

#### The Branch

Once the flags are updated, you use a Branch instruction to jump to a different label in your code based on the result.

- `BEQ` (Branch if Equal, `==`)
- `BNE` (Branch if Not Equal, `!=` or `<>`)
- `BGT` / `BGE` (Branch if Greater Than `>`, or Greater/Equal `>=`)
- `BLT` / `BLE` (Branch if Less Than `<`, or Less/Equal `<=`)
- `BAL` (Branch Always), Unconditional jump

```assembly
CMP R0, R1      @ Compare R0 and R1
    BGT greater     @ IF R0 > R1, jump to the "greater" label
    BAL default     @ ELSE, jump to the "default" label

greater:            @ Here is a label! End your label with a colon.
    MOV R2, #1      @ Code that runs if R0 > R1
    BAL exit        @ Skip the default block

default:
    MOV R2, #2      @ Code that runs if R0 <= R1

exit:
    @ Code continues here
```

You can use this to create `while` loops!

### While Loop

```assembly
        MOV r0, #0
        MOV r1, #20

loop:
        CMP r0, r1
        BGT end

less:
        ADD r0, r0, #1
        BAL loop

end:
        SVC #0
```

### The Ultimate Loop & Array Challenge (Gemini)

**The Mission:** Write a program that loops exactly 3 times to read an array, double every number in it, and overwrite the old numbers with the new ones.

**The Setup:**

```assembly
.global _start
_start:
    MOV r0, #0          @ Your loop counter
    MOV r1, #3          @ Your loop limit
    LDR r2, =my_list    @ Pointer for READING from the array
    LDR r3, =my_list    @ Pointer for WRITING to the array

    @ ... Write your loop here! ...

end:
    SVC #0

.data
my_list:
    .word 5, 10, 15
```

### Answer

```assembly
.global _start
_start:

        LDR r2, =my_list        @ Pointer for reading
        LDR r3, =my_list        @ Pointer for writing
        MOV r0, #0              @ Loop Counter
        MOV r1, #3              @ Loop limit

loop:
        CMP r0, r1
        BGE end
        LDR r4, [r2], #4
        LSL r4, #1              @ The second digit acts as n
        STR r4, [r3], #4
        ADD r0, #1
        BAL loop

end:
        SVC #0

.data
        my_list:
                .word 5, 10, 15
```

## Lesson 5.1 Conditional Execution and Functions

Instead of writing a full `CMP` and branching to a different label for a simple math operation.

- `ADDLT` add if less than
- `ADDGT` add if greater than

```assembly
CMP R0, R1      @ Compare R0 and R1
ADDLT R2, #1    @ Only adds 1 to R2 if R0 was Less Than R1
```

### Functions

In assembly we use branching to create functions. We use operations like `BL` (Branch with Link). This stores the address of the next line in `lr` = $r14$ (See beginning for refresher).

To return back to your main code after the function is complete we use `BX lr` (Branch exchange to Link Register). This tells the CPU to look at `lr` and jump back to where it left off.

## Lesson 5.2 The Stack

When calling functions, you run the risk of erasing/overwriting data in your scratch registers $r0 \to r3$. To protect your data you can temporarily store your data in *the stack* in memory.

- `PUSH {r0, r1}`: Pushes the current value in $r0$ and $r1$ into stack memory before a function messes with them. This will automatically update the `sp` ($r13$)
- `POP {r0, r1}`: Retrieves those exact values back from the stack and puts them back into $r0$ and $r1$ when the function finishes.

### Practice Question (Gemini)

You are going to write a main program that calls a function named `scramble`. The problem is that `scramble` aggressively overwrites scratch registers `r0` and `r1` to do some rogue math. You must **protect** your original data by saving it to the stack before the math happens, restoring it afterward, and then successfully jumping back to where you left off.

Here is your starting code snippet. Your job is to fill in the missing 4 steps:

```assembly
.global _start
_start:
    MOV r0, #42         @ Important data 1
    MOV r1, #100        @ Important data 2

    @ 1. Call the 'scramble' function right here!


            @ If you survive, r0 will still be 42 and r1 will still be 100.
        end:
            SVC #0

scramble:
    @ 2. Protect r0 and r1 by pushing them to the stack

    @ --- Rogue Math (The function messes with your registers!) ---
    MOV r0, #99
    MOV r1, #99
    ADD r0, r0, r1
    @ ------------------------------------------------------------

    @ 3. Retrieve your original values back from the stack


    @ 4. Return to the main code using the link register

```

#### Answer

```assembly
.global _start
_start:

    MOV r0, #42         @ Data for first register
    MOV r1, #100        @ Data for second register

    @ Call for scramble function
    BL scramble


end:
        SVC #0

scramble:
    @ Protect r0 and r1 by pushing them to the stack
        PUSH {r0, r1}

    @ Random method expressions
    MOV r0, #99
    MOV r1, #99
    ADD r2, r0, r1

    @ Retrieve original values back from the stack
        POP {r0, r1}

    @ Return to the main code using the link register
        BX lr
```

## Lesson 5.3 Controlling Hardware

In ARM Assembly, you interact with physical hardware components like LEDs, switches, and push buttons using **Memory-Mapped I/O**.

We use the same `LDR` and `STR` operations to read and write from hardware status.

- Because the random hexes are hard to read, we can give a name to them using `.equ`

Here is a program that turns an LED on when the switch is on:

```assembly
.equ SWITCH, 0xff200040
.equ LED, 0xff200000
.equ NUM, 0xff200020


.global _start
_start:

        LDR r0, =SWITCH
        LDR r1, [r0]

        LDR r2, =LED
        STR r1, [r2]

        LDR r3, =NUM
        MOV r4, #20
        STR r4, [r3]
```
