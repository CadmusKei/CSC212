#  CSC212 Test 2 Notes

> [!IMPORTANT]
>
> Visual content and exercises are on the slides and my personal notes. 
> This file serves as the theory needed for the paper.

## Lecture 1: Digital Logic

### Abstraction

Abstraction is the process of hiding how a system works behind layers that a user can use, such that the user does not need to understand how the system works. 

The levels of abstraction in a computer:

- **Application Software:** Used by users. Chrome etc.

- **Operating System:** Handles low-level details such as accessing the hard drive or handling memory. 

- **Instruction Set Architecture (ISA):** Describes a computer from a programmers perespectve. It is the set of instructions and registers a programmer is allowed to use. 

  > Contrary to the slides. ISA is NOT a software, it is a middle man between software and hardware. 

- **Hardware:** Performs the processes. 

---

### The hardware: Bottom to Top

- **Transistors** act as a switch. They are controlled by electricity. They make up:
- **Gates:** are tiny circuits that compute one basic logic function. They make up:
- **Circuits:** are gates wired up to compute bigger problems. They make up:
  - **Flip-Flops:** A circuit that can store one bit of memory. They make up: 
  - **Finite State Machines:** are circuits that step through different steps of finite memory. 
  - **ALU (Arithmetic Logic Unit):** The part of the process responsbile for arithmetic and logic evaluation. 
  - Devices: A generic term used  by the slides for other complex circuits. 
- **Processors:**  Made of everything above. They are the brain of the computer. 
  - Assembly: A human-readable form of the processor's instructions, it is the ISA as a programmer sees it. 

> The slides here are inaccurate. Assembly is not made out of processors. It is a tool to communicate with them.  

---

### Gates and Functional Complete Sets

#### *Gates*

A gate control boolean logic function. It can serve the purpose of AND, OR, NAND, etc. 

#### *Functionally Complete Sets*

A set is said to be functionally complete if it can perform AND, OR and NOT functions. With this it can express any boolean logic and eventually more complex logic too. 

The goal is to have a functionally complete set made uip with as little parts for efficiency and cost. 

> **Interesting Fact:** You can build every functional gate out of just NAND gates (or a NOR GATE). This is mathematically usefull but practically inefficient. 

---

### SOM vs POM

There are two ways to turn a truth table to a boolean expression. 

#### ***Sum of Minterms** (SOM)*

- Look at the rows where the output is 1
- Each of those rows become an AND term. 
- OR all the terms together

You will get something like: $(A\cdot{B}) + (A\cdot{\overline{B}})+(\overline{A}\cdot{{B}})$

#### ***Product of Maxterms** (POM)*

- Look at the rows where the outputs are 0
- Each of those rows become an OR
- AND all the terms together

You will get something like: $(A+B)(C+D)(\overline{A+D})$

---

## Lecture 2: Karnaugh Maps

### Motivation: Why Use Karnaugh Maps

If we take a truth table and try and translate that into logic into gates. We may have a incredibly overcomplicated inefficient circuit that happens to produce the truth table. 
Karnaugh Maps are a tool we can use to find the simplest solution, and thefroe build the most effcient circuit. 

> [!NOTE]
>
> The key question to ask when building a K-map is: *What input stays the same when the output is high*. 

> [!IMPORTANT]
>
> A Truth table as $2^n$ many lines where $n$ is the number of inputs. 	

### What is a K-Map

A K-map is a way of laying out the truth table so that terms differing in exactly one variable sit next to each other. This allows us to easily find pairs. In summary, they are tables with easier pattern recognition. 

- 2D-Grid
- Cells are organised in Gray code (*More on this too*).

### Finding Groups in Karnaugh maps

- A group must only include 1s, no 0
- A group must contain $2^n \ 1$s
- Each group should be as large as possible
- Groups may wrap around a table
- Every 1 must be in at least one group
- There should be as few groups as possible
- You can overlap groups

# Lecture 3: Devices

How do we build usefull CPU parts with gates? Devices sit between complex ALUs and simple gates and circuits. 

A processor needs two basic abilities: 

- Move data to the right place (The Multiplexer)
- Doing Arithmetic (The adders)

The method to creating good circuits is the same: 

- Describe the behavior
- Write a truth table
- Simplify it 
- Draw the Gates

## Multiplexers: Choosing between sources

**The problem:** many parts of a CPU can supply a value to the same place, and you can't just wire them together., because signals would collide. A **multiplexer** picks in the input for a process. They work as hardware `if`, `else` circuits. In fact it is used in conditions. 

#### How they work (2-to-1 MUX):

- **The setup:** A basic 2-to-1 MUX has two data inputs (X and Y), one output (F) and a select line (S).
- **The rule:** if the select line is 0, the output is X. If S is 1, the output is y.
- **The wireing:** Under the hood, this is build using a combination of AND, OR and NOT gates. the boolean formula for this logic is:

$$
\boxed{F = Y*S + X*\bar{S}} \\ \\ 
S \in \{0, 1\}
$$

#### Scaling up:

- You can create a 4-to-1 MUX (4 inputs, 1 output) by using select lines ($S_1$ and $S_2$). you can even build one 4-to-1 MUX by wiring three smaller 2-ti-1 MUXs together. 
- **Why we need this:** CPUs use multiplexers to control the routing of signals. For example, during a fetch cycle, a MUX decides which memory address gets loaded into the Program Counter (PC). If your memory addresses are 16 bits long, you simply stack 16 MUX side-byside so each MUX handles one bit. 

## Adders: The Math Engines

**The Motivation:** to do arithmetic, the computer needs hardware circuits that can literally add 1s and 0s. 

### The Half Adder (HA):

- A half adder simply adds two 1-bit numbers together
- It gives you two outputs: **Sum (S) and a Carry (C)** 
- For example, if you add 1 + 1, the *Sum* is 0 and the *Carry* is 1 (Which gives you binary 10 = decimal 2)
- **The wiring:** The *Sum* is calculated using a XOR gate, and the *Carry* is calculated using an AND gate. 
- **The flaw:** A Half Adder outputs a carry bit, but it has no way to *recieve* a carry bit from previous addition. 

### The Full Adder (FA)

- To Fix the Half Adders flaw, we use a Full Adder. It takes three inputs, X, Y, and Carry-in bit (Z or $C_{in}$)
- **The wiring:** You can build one full adder by simply wiring two Half Adders together. 
- **Scaling up:** by themselves, Full Adders only add 1-bit numbers. But if you want to add 4-bit numbers together, you can just stack 4 Full Adders together. The Carry-out of the one will flow to the carry-in of the next one. 

### The Add-Subtracter Circuit: (Two birds, One stone)

**The motivation:** Building a dedicated circuit just to subtraction is a waste of hardware. We want to cleverly modify our existing Full Adder chain so that a single circuit can do both addition and subtraction. ($X + Y$) and ($X - Y$).

**The Trick:** Computers don't actually subtract: Instead, to do $X - Y$, they make Y negative and *add* it to $X$.  To make a binary number negative (Two's complement), you follow a strict rule: 

>  [!IMPORTANT]
>
> **Invert every bit (turn 1s to 0s and 0s to 1s), and then add 1 to the end.** 

How the circuit does it:

- We take our standard chain of Full Adders and attack an XOR gate to every Y input (*This inverts*). 
- We also ad a master control switch called 'SUB'. This switch connects to all the XOR gates, and it also connects directly to $Cin$ of the very first adder. 

**Addition Mode (Sub = 0):**

- When the switch is off (0): the XOR gate is switches off. The $Y$ its pass as intended. The inital Carry-in is 0. The circuit therefore adds. 

**Subtraction Mode** 

- When the switch is on (1), The XOR gates now flip the $Y$ bits. 
- Because the Sub wire is also connected to the initial $C_{in}$, it feeds in a +1 into the start. This adds that 1 at the end. 
- By inverting the values and adding 1 we have turned the adding circuit into a subtracting circuit, and now ahve an all in one add-subtraction circuit. 

## Lecture 4: Number Systems

A number system is just a tool counting things efficiently. Different number systems work better for some problems. 

- Decimal (Base 10): Normal counting base
- Binary (Base 2): Computers use this system because hardware is fundamentally built out of gates that follow a binary system of logic. (On and Off)
- Hexadecimal (Base 16): Binary strings get very long and are hard to read, so these are converting to hex. It is the shorthand of binary to be human readable. 

### The core rule: The positional weighting system

Every number system follows this rule: A digits weighting is based on its position in a sequence. 

- Every position ($i$) has an associated "weight" calculated as $Base^i$ (or $b^i$)
- Positions start at 0 on the far right, and count upwards as you move left.
- If there is a decimal point, then positions to the right of the decimal are negative (-1, -2, -3)

> Notice how Base 10 is:
> $617 = 6\times10^2 + 1\times10^1 + 7 \times 10^0$
> **Other Bases use this same system**

## Converting from decimal to any other base

- **The rule:** Take your decimal number and repeatedly divide it by the new base. you want to convert to. 
- **The answer:** The answer always lies in the remainders. 
- **Last step:** Add the values in reverse. 
- **Example (Convert $19_{10}$ to Binary):**
  - $19 \div 2 = 9$ with a remainder of **1**.   
  - $9 \div 2 = 4$ with a remainder of **1**.   
  - $4 \div 2 = 2$ with a remainder of **0**.   
  - $2 \div 2 = 1$ with a remainder of **0**.   
  - $1 \div 2 = 0$ with a remainder of **1**.
  - **Answer**: *10011*

## Representations

> Computers don't have any idea of negative, since they store everything in 0s and 1s

Thus we used binary signed binary format. It works slightly different from conversion. The format lest the computer know that a number know is negative or a fraction, using only 0s and 1s.

There is **Integer Representation and Floating-Point representation**

## Signed-Magnitude (Integer)

The leftmost bit is the sign. 0 is positive and 1 is negative. The bits after are the magnitude (normal Binary). 

### Decimal to signed-magnitude

> If we are storing $-18_{10}$ as a 8 bit digit using signed magnitude:
> 18 dec = 10010. which is 5 bits. its negative so we make the front 1: 110010. but this is only 6 digits so we need two digits padding:
> **10010010**
>
> ****
>
> 

### Signed-Magnitude

> Simply convert form binary to decimal and interpret the front

### The drawback!

When we perform arithmetic like addition and subtraction, we need to consider **BOTH** sign and magnitude of the number. > [!IMPORTANT]

> [!IMPORTANT]
>
> This makes computation even more complicated! 
>
> We even have two ways to represent 0!

## Twos Complement

In twos complement: the leftmost bit has a *negative* weight. All the other bits have their own normal positive weights. 
The value is the sum of the weights, where the bit is 1.  
$$
A = -2^{n-1}a_{a-1} + \sum^{n-2}_{i=0}s^ia_i
$$

>  $n$ is the number of bits. $a_i$ is the bit in position $i$ and $a_{n-1}$ is the leftmost bit, known as the Sign Bit (MSB). 
> **A is the decimal value of the number. **

Then use the table to easily sum the weights

---

#### Converting decimal to Twos Complement

$$
2^n - decimal \to convert \ to \ binary
$$

## Computer Architecture

Computer architecture is basically the computers "instruction manual" for software developers. Depending on the architecture of computer, it will execute code differently. 

- Deals with the attributes (rules)of a System that <u>directly</u> impact logical execution.
  - **Instruction Format:** How commands are packages into 1s and 0s, including how many bits are used to store different types of data. 
  - **Instruction Opcode:** The instructions the hardware understands (ADD, SUB, LOAD)
  - **Registers and Memory:** How the hardware physically stores the memory. Especially data when it is actively working on them
  - **Instruction execution control:** How the hardware manages flow (`if` and `else`). 
  - **Techniques for memory addressing:** The different methods for searching and loading memory from memory. 

> Computer Architecture = ISA (Instruction Set architecture)

### Terminology and Language:

- architecture = words 
- **Machine Language:** Instructions written in 0s and 1s
- **Instruction Set:** 
  - All the words of a computer language
  - Defines the functions of the processor
  - Programmers means of controlling processor 

For human convenience, instructions are encoded in a symbolic format called Assembly

### Building an Instruction Set

- Operation Repertoire 
- Data types
- Instruction format
-  Registers
- Addressing

### Instructions

Every instruction has some paramters:

- Opcodes: The operations performed by a binary code. 
- Source operand reference: Inputs for oprations
- Result Operand reference: Result Operands are outputs from the operation 
- Next instruction reference: This is only ever an address. 

#### Instruction Types

- Arithmetic: +-*/
- Logic (boolean): True or False
- Memory: Move memory
- I/O: Move from and to memory
- Test: Test the value of data.
- Branch: Move to a different address in a program. 

> ### Properties of a good ISA: **COMPLETE, CONCISE,  GENERIC, SIMPLE**

#### Complete

With just a few operands, we cannot perform all needed functions. With just ADD we cannot loop!

#### CONCISE

A Set is very limited in space. Each instruction costs hardware space. Intel x86 has about 1000 instructions. 

#### Generic

Having instrucitons that server very specific purposes takes up valuable spaces and leaves holes where generic problems would need filling. ADD, OR, SUB are super generic and can build other tools. $\sin(x)$ would be a very specific and overall useless instruction. 

#### Simple

Naturally instructions should be simple. To add a list of numbers, one instruction that adds two number beats two instructions. 

### Instruction Set Architecture

- **CISC:** Complex Instruction Set
  - Many instructions
  - Which means smaller programs
  - But also take longer runtime
  - **Example:** x86,(x86-x64) 
- **RISC:** Reduced Instruction Set
  - Few instrucitons
  - Which means longer programs
  - Which means shorter instruction runtime 
  - Android, IOS and new Silicon ARM processors. 

### ARM Architecture 

- ARM began as the **Acorn RISC Machine**, from the Acorn Computer Company in 1985
- It is **RISC** and used in most embedded systems
- Made for low power usage, high performance and small devices.
- ARM Holdings now designs ARM Architectures and licenses to manufacturers like Apple and Amazon
- ARM instructions are 32 bits long. 

### Organization

> Computer Organization: Influenced by the architecture. The architecture demands some tools and operations. That architecture needs the mechanics under the hood. This is the organization.  It decides how to carry out instructions. 

- Control Signals
- Interfaces between Computer and Peripherals
- Memory Technology used. 

> [!NOTE]
>
> *How hardware delivers whats needed* 

Two computers could have the same architecture but could have two different kinds of organization such that one is far more efficient. (A multiplication unit vs stacked adders). 

As organisation improves, so can architecture. (It can be more complex). 

### Structure and Function

**Structure:** How components relate to each other.

**Function:** How each individual component works.

#### Function

There are four basic functions a Computer can perform

- **Data Processing: ** things like arithmetic
- **Data Storage:** loading and storing from memory
- **Data movement:** Moving data across like through pc to peripheries 
- **Control:** Controlling resources and where they are used. 

#### Structure

The computer is a hierarchical system:

Computer:

- IO: manages memory to external enviroment. 
- System BUS: mechnaism for communication
- Main Memory: Stores data
- CPU:
  - ALU: Data Processing 
  - Registers: Provides internal storage
  - Internal BUS: internal communication mechnism
  - Control Unit: Controls the operations of the CPU and therefore the computer
    - ...

> [!NOTE]
>
> The above is an example of a single processor single CPU

#### Powering CPUs effectively

Although Moores law seems to hold. There is a limit to how much power can be supplied before we melt the melt the chips (by powering transistors)

#### Evolution of Processors

in 2004, Dennard Scaling law broke. The theory was that as transistors grew smallers, the power distrobute in their area stayed constant. This broke because transisitors got too small, that one couldnt shrink the voltage proportionally anymore. Electrons would literally leak. Keeping it higher would melt the chips. 

> The solution was multi core processors. 

#### Cores

A core:

- An individual processor on a processing chip
- A specialised unit
- Equivalent to a single CPU

Many cores now share cache memory stored on the processing unit. 

The processor has cache, and even each core has cache memory. 

### History of Computers

Computers are made of digital logic units. These get smaller with each generation

The started off wit just vacuum tubes which were power hungry and were large

Then came transistors, it was invented in 1947. it was probably the most important invention of the 20th century. They are much smaller than vacuum tubes. They are discrete and so are tedious to make a crap ton. 

#### Moores law

Transistors per a chip double each year.

- cabeling gets smaller
- Computer cost drops
- Computers are smaller
- Power and cooling drops

After transitiors, integrated circuits (chips), became popular. The transitors per chip grew exponentially with each generation.

## Computer Function

How a stored program runs. the registers, the fetch and execute cycle. interrupts and buses. 

#### Hardwired programs

A hardwaired computer performs one program only. Physically creating Hardware programs counts as programming. A new task requires new wiring. 

### Store program

The hardware does general purpose wiring. An **instruction interpreter** reads instructions, reads from memory and sends control signals. The Control Unit of a CPU is the **Intruction Interpreter**. 

### Computer Components

- `PC`: program counter, the next instruction
- `IR`: the current intruction being performed. It holds everything! Not just the adress. including OPCODES.
- `MAR`: memory address register, the memory address of the word being written into.
- `MBR`: Memory Buffer Unit: The data to wire into memory, or read. 
- `/IO AR`: address of I/O
- `I/O:` the actual data being sent along

The I/O buffer stores data to be sent. 

### The Instruction Cycle

> A computer runs a program with two steps: 
>
> - Fetch the instruction
> - Run the instruction

This runs forever. Until an error occurs or the computer is turned off. 

#### **The cycle**

- PC holds next instruction
- Fetch instruction
- increment PC 
- Execute instruction
  - Check for interrupts
- Go back to Step 1

#### **What is the instruction:**

The instruction could be to:

- Process-memory
- Process I/O
- Data processing
- Control: used for branching

### Interrupts

A mechanism such that an I/O or external instruction can suspend normal execution of the processor. 	

**Interrupts are most used for efficiency**: Most components and I/O is slower than a CPU. So if a CPU waited for the IO to finish ti would take forever (think about await and async)

There are four classes to interupts

- **Program**: An instruction called by be executing an instruction. eg: division by 0
- **Timer:** A timer in the processor. it does some regular instruction. 
- **I/O:** An I/O controller. Signals that an operation is completed normally. 
- **Hardware Faliure:** some hardware component has failed. 

#### Multiple Interrups

What happens when a more than one module tries to interrupt the processor. 

There are two approaches:

- Disable Interrupts sequentially: While one is handled, the others are disabled. IT will come back to it.
- Prioritised Interrupts: Each source has a priority. higher priority interrupts may interrupt another one currently being executed. 

### Interconnection and the Bus

These are the itnerconencted wires than connect  memory, I/O amd processors. 

An interconnection structure must support:

- Mem to CPU
- CPU to Mem
- CPU to I/O
- I/O to CPU
- I/O to and fro Mem

The processor speaks to I/O with I/O instructions **NOT ADDRESSES**. 

With DMA, the processor allows I/O to speak directly to memory without micromanaging it. 

The two common **Interconnection Structures** are BUS and point-to-point interconnect. 

### Buses

> [!IMPORTANT]
>
> A interconnection structure that connects two or more devices is a bus. A bus that connects the CPU, MEM and I/O is the **System Bus**. Its lines fall into three groups: **Data, Address** and **control.**  

- A bus shares its medium. Two signals can not be sent at the same time, so they are sent one at a time. 
- Each line carries exactly one bit. Several lines can carry bits in parallel. 

> [!TIP]
>
> Requesting data requites sending a request via control and address buses. Then data is sent via data busses. 

#### Data buses

Memory access per instruction fetch = $\frac{instruction \ length}{data \ bus \ length}$ 

#### Address buses

Locations $=2^{number \ of \ address \ lines}$

Address lines also address **I/O** ports. 

### Point-to-point Interconnect

Shared buses gave way to point-to-point interconnects because 

- Buses hit electric and frequency limits
- Synchronization became difficult 
- Multicore chips did not favour buses for the above reasons. 

Point to point has lower latency, better scalability and higher bandwidth. 

> [!NOTE]
>
> Components are directly connected to eachother. 
>
> Components are layered with standard network protocols
>
> Data is transfered in packets. Similar to HTTP with Headers

## Performance

Performance is measured in Clockspeed, Instrucitons per a second, and FLOPS. Clockspeed alone is not enough, since instructions can take several cycles. 

The components used to get perforamnce today are the same as 50 years ago. Just more efficient. 

### Designing for performance

**Improved by:**

- Better organistion (Parralilsation)
- Microprocessor speed
- performance balance 
- multicore and GPUs 

We can also increase performance by increasing cache and making it more efficient. 

### Increasing Microprocssor speed

- Pipelining: Multiple stages of an intruction are processed at the same time. While one intruction is being executed, the next is being decoded and the following is being fetched. 
- Supercsalar execution: Issues more than one intruction per a clock cycle
- Branch predition: Looks at branches ahead, does not execute or decode
- Data flow analysis: Works out which ones depend on eachother. Then schedules them more efficently. 
- speculative execution: Using branch prediction and data flow to execute instructions before they appear.

Two laws provide insight on performance of parralel and multicore systems

### Amdahl's Law

This deals with the *potential* speedup of a program when run on many cores instead of one. 

Software must be built specifically such that parralisation can improve them. (built for multicores)

Basically how much speed can benefit from more cores at a program. Not everything can increase. Some things must be sequential .

- $f$ = the fraction of code that can sped up
- $1-f$  = The fraction of code that cannot
- $N$ the number of processors. 

$$
Speedup = \frac{1}{(1-f) + \frac{f}{n}}
$$

 There are diminishing returns with how many processors we add. limit $n \to \infty$ would be 1/(1-f). 

### Littles Law

The legnth of a queue is dependant the speed of arrival and the speed of execution. 

$L$ = Load

$\lambda$ = Speed of arrival

$W$ = wait time of execution

$L = \lambda Q$

---





