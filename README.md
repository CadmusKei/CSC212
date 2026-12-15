# CSC212

## About CSC212

This repo contains both theory and practical work covered in my second semester of Computer Science. On the theory side, it covers algorithm analysis, graphs and the algorithms built on them, such as Dijkstra's, Prim's and Kruskal's, as well as greedy algorithms and dynamic programming. It also covers computer architecture.

On the practical side, it covers ARM Assembly, from storing basic data in registers to loops, conditions and functions.

> [!IMPORTANT]
>
> All notes were personally written by me. 
> Practice questions marked (Gemini) were AI-generated, 
> and the solutions are mine.

## Theory

The theory is split by term. Each folder has its own README with the full notes.

### [Term 3: Algorithms and Graphs](Theory/Term%203/README.md)

Test prep and reference notes covering:

- Algorithm complexity and asymptotic notation (Big O, Omega, Theta)
- Recurrence relations for recursive algorithms
- Graph structure, adjacency matrices and adjacency lists
- Greedy algorithms: Prim's, Kruskal's, Dijkstra's and interval scheduling
- Priority queues and Union-Find
- Dynamic programming, with weighted interval scheduling in Python

### [Term 4: Computer Architecture](Theory/Term%204/README.md)

Test 2 notes covering:

- Digital logic: gates, sum of minterms vs product of maxterms, Karnaugh maps
- Multiplexers, half adders, full adders and a combined add-subtract circuit
- Number systems, signed magnitude and two's complement
- Instruction set architecture, CISC vs RISC and ARM
- The instruction cycle, interrupts and buses
- Performance: pipelining, Amdahl's Law and Little's Law

## Assembly

Notes and worked solutions are in the [Assembly README](Assembly/README.md). It covers:

- Registers and the CPSR condition flags
- Moving data and bitwise operations: `MOV`, `MVN`, `AND`, `ORR`, `EOR`, `BIC`
- Arithmetic and bit shifting
- Memory access and arrays with `LDR` and `STR`, including pre- and post-indexing
- Comparisons, branching and `while` loops
- Conditional execution, functions with `BL` and `BX`, and the stack
- Memory-mapped I/O: reading switches and driving LEDs

Each section has practice exercises with my solutions.

---

