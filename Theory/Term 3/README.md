# CSC212 Test Preperation and Reference

[TOC]

## Lecture 1 - Algorithms and Complexity 

We study Algorithm Complexity ofr the pure goal of efficiency. 
The difference between an efficient algorithm and an inefficient algorithm is everything.
An inefficient algorithm can make a solution useless.

### Important Terms

---

- **Computational Problem:** 

  A task to be solved by a computer which consists of:
  $$
  Well \ defined \to
  \begin{cases}
  \ Allowed \ input(s) \\ \\
  \ Desired \ output(s) \\ \\
  \ Relationship \ between \ input \ and \ output
  \end{cases}
  $$
  It is discrete in nature, and the solution must clearly satisfy the defined conditions.

- **Algorithm:**

  A sequence of steps to solve a computation problem. 
  It must be *finite*, *deterministic* and *effective*. 

- **Runtime:** 

  The execution time of an algorithm. Alogrithms with the smallest runtime are the best algorithms. But, calculating the exact runtime si difficult. Exact second/miliseconds can be affected by many things. 

  > It is better to count the input, and count the number of operations based on that input. 

### Calculating Runtime

---

When calculating runtime we make a lot of simplifications and assumptions. It is easiest to treat each expression (with more care with loops) as exactly *one unit* of time. 

**Loops**
The inside expression by the number of iterations of the loop. 
Nested loops get multiplied with eachother. 
Loops sequentially after eachother simply get added like any other expression/ set of expressions. 

## Lecture 2 - Algorithm Analysis

### Growth Rate

---

Naturally the runtime of an algorithm increases as the input increases. 
We are interested how different algorithms runtime grows (Growth Rate).

Let an algorithm be defined as $T(n)$, where $n=$ *input size* such that $T(n)$ expresses the exact number of basic operations executed by the algorithm. 
$$
T(n) = 3n^3 + 2n + 5
$$
To find the growth rate of this algorithm we take the dominate term (highest power) and drop the coefficient. 
$$
n^3
$$
This works because for big $n$ the smaller terms are shadowed by the fastest grwoing term. 

Common growth rates (in order):

- $O(1)$ - One single expression

- $O(log(n))$ - A logarithmic growth rate

- $O(log(n)^2)$ - A squared logarithmic growth rate

- $O(n)$  - A linear growth rate (Double the input = Double the runtime)

- $O(n*log(n))$ - Usually dividing data logarithmcly and performaing some linear  work to process it. 

- $O(n^2)$ - The output grows quadratically

  **The following after this are known as non-tractable** 

- $O(2^n)$ - The output grows exponentially

- $O(n!)$ - This is known as factorial time, grows as  a fractorial of the input

- $O(n^n)$ - This is known as superexponential time

### How to Define Efficient Algorithms

---

**Definition:**

- Efficiency: The goal of efficiency is to find the lowest runtime bound	 possible in an algorithm.

### Asymptotic Notation

---

There are 3 bounds for the runtime of an algorithm. 

- $O$ - Big O (Upper - Worst case scenario)
- $\Omega$ - Big Omega (Lower - Best case scenario) 
- $\Theta$ - Big Theta (Tight - General case)

Generally when we analyse an algorithm we think in terms of the worst case (Big O).

---

#### Big O ($O$)

Consider a function $f(n)$ that is non-negative for all intergers $n\ge 0$. We say that $f(n)$ is in order of  $g(n)$, and we write:
$$
f(n)=O(g(n))
$$
 If there exists an integer $n_0$ and a constant $c>0$ such that:
$$
f(n) < c*g(n) \ \forall \ n>n_0
$$

---

#### Big Omega ($\Omega$)

Consider a function $f(n)$ that is non-negative for all intergers $n\ge 0$. We say that $f(n)$ is Omega of  $g(n)$, and we write:
$$
f(n)=\Omega(g(n))
$$
 If there exists an integer $n_0$ and a constant $c>0$ such that:
$$
f(n) > c*g(n) \ \forall \ n>n_0
$$

---

#### Big Theta ($\Theta$)

Consider a function $f(n)$ that is non-negative for all intergers $n\ge 0$. We say that $f(n)$  is Theta of  $g(n)$, and we write:
$$
f(n) = \Theta(g(n)) \iff f(n) \  is \ O(g(n)) \ and \ f(n) \ is \ \Omega(g(n)
$$

### Tractable

---

A problem is tractable if there exists a solution that is polynomial-bound. 

An algorithm is polynomial bound if its worst case is bound by polynomial time in terms of $n$. 

## Lecture 3 - Algorithm Analysis continued

**Properties of Asymptotic functions:**
Transitivity:

- if $f = O(g)$ and $g = O(h)$ $\implies f=O(h)$ 
- if $f = \Omega(g)$ and $g = \Omega(h)$ $\implies f=\Omega(h)$ 
- if $f = \Theta(g)$ and $g = \Theta(h)$ $\implies f=\Theta(h)$ 

Addtivity:

- if $f = O(h)$ and $g=O(h) \implies f+g=O(h)$
- if $f = \Theta(h)$ and $g=\Theta(h) \implies f+g=\Theta(h)$
- if $f = \Omega(h)$ and $g=\Omega(h) \implies f+g=\Omega(h)$

## Lecture 4 - Analysis of Recursive Algorithms

**Recurisve** algorithms are algorithms that reference themselves within their method. 
Good at breaking down problems mathematically. 

### Recursion

---

Every recursive algorthm has two main cases:

- **Base Base:**A simple occurence that can be answered directly, (eg: $n = 0$)

- **Recursive Case:** A more complex occurence of the problem that cannot be directly answered, but can decribed into chucks of easy/smaller occurences of the same problem. (Solved by recusrively calling).

  Some recursive algorthms have more than one base case. A crucial part of recursive programming is identifying these cases.

### Recursion Trees

---

A recursive tree is a useful way of visualising recursive algorithms by showing the steps of each call. 

![image-20260925171646441](/home/kei/.config/Typora/typora-user-images/image-20260925171646441.png)

### Recursion Relations

---

A recurrence relation is an equation which represents a sequence based on some rule. It helps in finding the next term dependant upon the previous term. **They time not inputs/outputs**
$$
T(n)=\begin{cases}
1 \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ n=0 \\
T(n)=(n-1) + 1 \ \ \ n>0
\end{cases}
$$

```java
public static void Test(int n) {
    if (n > 0) { // for n > 0
        System.out.println(n); // + 1 
        Test(n - 1); // T(n-1) 
    }
    else {
        System.out.println(0); // 1 for n = 0
    }
}
```

To setup the recurrence relationship relation:

- Identify its basic operations + the operations that are executed repeatedly.
- Count the number of steps for a given input `n`.

**Example 2**

Code:

```java
public static void TestNum(int n) {
	if (n > 0) { // For n > 0
		for (int i = 0; i < n; i++) {
			System.out.println(n); // + n
		}
		TestNum(n-1) // T(n-1)
	}
} // No other case
```

Recurrence Relation:
$$
T(n) = \begin{cases}
0 \ \ \ \  \ \ \ \ \ \ \ \ \ \ \ \ \  \ \ n=0 \\
T(n-1) + n\ \ \ n>0
\end{cases}
$$
**Example 3**

Code:

```java
public static void Fib(int n) {
    if (n <= 1) {
        return n;
    }
    else {
        return Fib(n-1) + Fib(n-2) + c; 
    }
}
```

Recurrence Relation:
$$
T(n) = \begin{cases}
n \ \ \ \  \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \ \  \ n<=1 \\
T(n-1) + T(n-2) + c \ \ \ n>0
\end{cases}
$$

### Solving Recurrence Relations

---

Solving the recurrence relation means expressing a function T(n) in terms of n and no other instance of T. We do this by 1) backwards substitution, then 2) writing in terms of k 3) Assuming k = n = 0 and 4) finally finding O(n)

**Practice Exercise**

![image-20260926001527792](/home/kei/.config/Typora/typora-user-images/image-20260926001527792.png)

## Lecture 5 - Graphs

### How do graphs differ to Linked Lists and Trees?

---

In graphs: 

- Each node can connect to many other nodes. 

- Each node can be connected to itself.

- Each node can be connected in cycle. 

- A graph has no single root node. 

  ### Graph Structure

  ---

  Graphs encode **<u>pairwise</u>** relationships among a set of objects. 

  A graph consits of two sets: Vertices, Edges

  - **Vertices**: Nodes. They represent objects.
  - **Edges**: Encode relationships between nodes (or lack their of).


$$
  G = (V, E) \\
  V = \{(a,b),(b,c),(c,d)\}
$$

  If two nodes are connected, they are neighbours. 
$$
  G = (V,E) \\ 
  Each \ e \in E \ is \ a \ two \ element \ subset
$$
  When a node is connected to itself. It is refered to as a **<u>Loop</u>**.

  ![image-20260926001903617](/home/kei/.config/Typora/typora-user-images/image-20260926001903617.png)

### Paths

---

  A **<u>path</u>** connects multiple nodes via edges. 
  A path must have at least 2 edges. 
  A path can be directed. Meaning $n_a\to n_b \to n_c$ may be allowed, but $n_c \to n_b \to n_a$ is not allowed. 

  If, for every two nodes $u$ and $v$, 
  there is a directed path from $u$ to $v$,
  and a path from $v$ to $u$, 
  then this is a **Strongly Connected** graph. 

### Cycles

---

  ### A cycle is a path $V_1, V_2, ..., V_{k-1}, V_k$ in which $k > 2$. 

  **The first k-1 nodes** are always unqiue. 
  The last node is always your first node ($V_1$). 

### Terminology

---

#### Strongly Connected Graph

A graph is strongly connected if and only if:
$$
\forall u,v \in V, \exists \ path \ u \to v, \ and \ v \to u
$$

#### Complete Graph

A graph is complete if and only if:
$$
\forall v \in V , \exists \ enough \ e \in E \ s.t \ all \ nodes \ are \ connected \ to \ each \ other.
$$

### Weighted Graphs

---

 The edges of the graphs can be weighted. These weights usually represent quantities like qualities, cost, or probability. 

### Adjacency Matrix

---

An adjacency matrix is a square matrix with dimensions equivalent to the number of nodes. 
The matrix defines the relationship of neighbours in a graph. The elements in the matrix take two forms.

  - 0, and 1. Where 0 is no relationship and 1 is a connection. 
  - 0, and $w$ where $w$ is the weight of the edge. 

>  In an undirected graph, the matrix will be symmetric diagonally. 

However in a directed graph, it will be asymetric. 

Given an graph $G = (V, E)$, we will have an adjancey matrix $V \times V$. 

### ![image-20260926011441605](/home/kei/.config/Typora/typora-user-images/image-20260926011441605.png)

### Adjanecy List

---

An adjancey list is a collection of unordered lists used to represent a finite graph.

Given a graph $G=(V,E)$, an array $L[v]$ is a record containing a list of all nodes $v\in V$, adjacent to the node $V$.

![image-20260926011405968](/home/kei/.config/Typora/typora-user-images/image-20260926011405968.png)

## Lecture 6 - Greedy Algorithms

### Optimisation

---

Greedy algorithms are all about optimisation. We are trying to find the best solution among alternatives. An optimsation problem involves finding a subset $S$ froma collection of candidates $C$. The subset $S$ must satisfy the specific criteria, ie. be a solution and be such that an *Objective Function* is <u>Optimised</u> by $S$. 

Optimised may refer to minimised or maximised. 

> How do we select a good candidiate.  

A greedy algorithm does not look back after making a choice, thus it only has one shot at finding the best solution. 

#### Important Notes on Greedy Algorithms Not Mentioned in the Slides

> [!IMPORTANT]
>
> When you itemtify that a problem neesd to **Maximise** or **Minimise**, it is a likely we need to use Greedy. (Or some form)

> [!IMPORTANT]
>
> An extremely common pattern you'll find in greedy algorithms is that the first step is to sort your data in terms of the value being maximised. eg: Sort weights of edges, or in terms of end time of events. 

### Greedy Properties

---

#### Example

Given a graph of nodes all with edges with weights. And two nodes at either end of the graph, lets say: A and D. We may need to find the shortest path for those nodes.

A naive greedy algorithm will always take the shortest immediate path, regardless if it turns out to be the best solution in the end (perhaps the next path after the shortest one is extremely long.)

**What this means**
Naive Greedy algorithms are great at a local level but when looking at the bigger picture , they often fall short. In these circumstances we prefer solutions like Dynamic Programming which have retrospect. 

However there are more complex Greedy algorithms (Like Dijkstra) that keep tabs on multiple distances.

**Advantages**

- It is easy to design for optimisation problems.

**Disadvantage**

- It does not always yield the optimal solution.
- It is difficult to prove the correctness of the algorithm.

#### Optimal Substructure (Principile of optimality)

A problem exhibits optimial substructure if the optimal solution to the problem also contains optimal solutions to the subproblems. 

### Minimum Spanning Trees

---

#### Trees

A tree is an undirected graph with exactly one simple path between any pair of nodes (There are no cycles). 

**Properties of Trees**

- $|E| = |V| -1$
- Connceted
- No cycles

**NB:** Any two of these properties will imply the third, and thus imply it is a tree.

![image-20260926014948208](/home/kei/.config/Typora/typora-user-images/image-20260926014948208.png) 

#### Forests

An acyclic graph (A graph without cycles) that is not connected everywhere, is known as a forrect. Each connceted subgraph withen the parent graph is a tree. 

![image-20260926015154589](/home/kei/.config/Typora/typora-user-images/image-20260926015154589.png)

#### Spanning Trees

Given an undirected, connected graph (which may have many cycles), a spannning tree of that graph is a subgraph which is a tree and connects all the vertices of the tree. A graph with more cycles will have more possible spanning trees. 

**Formally**
$$
Given \ G=(V,E), \ T \subseteq E \\
Spanning \ Tree = (V, T)
$$
![image-20260926020111179](/home/kei/.config/Typora/typora-user-images/image-20260926020111179.png)

#### Minimum Spanning Tree

A minimum spanning tree of a weighted graph is a spanning tree that has the smallest sum of weights of its edges out of all possible spanning trees for that weighted graph. 

The minimum spanning tree may not be unique as there may be several other spanning trees with the same sum weight. 

We impliment greedy algorithms to find the minimum spanning tree since we are optimising (minimising) for the smallest sum weight. 

Given $G=(V,E)$ where each $e\in E$ has a weight, our goal for a minimum spanning tree: 
$$
Minimise \ f(T) = \sum_{e \in T}w(e)
$$
There are a couple algorithms used to find the minimum spanning tree.

#### Prim's Algorithm

Prim's algorithm is incredibly simple. 

<u>Start with any vertex</u> add minimum weight edge extending that connceted component that does not form a cycle. 

The total sum weight found by Prim's algorithm is entirely deteriministic, regardless of which vertex your start with. However the relationship (set of edges) amongst the vertices may differ with each starting vertex.

#### Kruskal's Algorithm

Find a <u>mininum weight edge</u>. If it forms a cycle with the edges already taken, throw it out, otherwise keep it. 

Unlike Prim's, which grows a single connected component from a starting vertex, Kruskal's can build several disconnected tree fragments simultaneously, merging them as edges are added. 

| PRIM'S ALGORITHM                                             | Kruskal's  ALGORITHM                                      |
| ------------------------------------------------------------ | --------------------------------------------------------- |
| Starts with any vertex.                                      | Starts wiht minum                                         |
| Traverses one node more than one time.                       | Traverses one node only once                              |
| $O(V^2)$ can be optimised to $O(E+\log(V))$ using financci heaps. | $O(E\times\log(V))$                                       |
| Only generates connected trees and only works on connected graphs. | Can generate forests and can work on disconnected graphs. |
| Runs faster in dense graphs.                                 | Runs Faster in sparse graphs.                             |

### Dijkstra's Algorithm

---

Dijkstra's algorithm will always give you the shortest path by calculating the minimum sum of weights (known as cost) for a graph with non-negative edge weights. It does not simply consider the local best decision, but keeps track of multiple tentative distances across the graph, only finalising a node once no shorter path could possibly exist for it.

Nodes are assigned a **tentative** (Temporary) total distance as they're discovered. This distance may be updated if a shorter path is later found, but only while the node remains **unvisited**. A core part of the algorithm is marking nodes as visited, a node is visited once it holds the smallest tentative distance among all remaining unvisited nodes, since no path through an unvisited node could beat that value. At that point, its distance is locked in and won't change again.

We start by assigning all unvisited nodes a distance of $\infty$ and whittle it down to the best solution.

**Overview of the steps**

1. Pick the unvisited vertex with the smallest known distance. (At the start, that's the source itself, distance 0.)
2. Mark it visited; its distance is now final.
3. Look at all its neighbors. For each one, check: is the distance through *this* vertex shorter than what we currently have recorded for that neighbor? If so, update it (this is called "relaxing" an edge).
4. Repeat from step 1 until every vertex is visited

**Dijkstra's algorithm requires 3 things:**

- The destination node must be connected in some way to S. (The graph may still be partially connected)
- All edges must have non-negative weights
- Directed or undirected graph

> We 'relax' the neibouring nodes when considering the current node of shortest distance. 

#### Dijkstra's Algorithm Explained

It helps significantly to understand the algorothm in terms of all its parts. Here is a mathematical understanding. 

- $V$ is the set of all nodes in the graph. 

-  $v$ is any node in V (an unvisited node). Then $v \in V$

- $S$ = the set of visted nodes

-  $u$ is ny node in $S$. then $u \in S$

- Distance is written as $d(u)$

- Initially S = {s}, where s = the source ($\implies$ d(s)  = 0 )

- $d(u)$ is therefor the final shortest path to $u$, since $u$ is locked in

- If we wish to talk about a specific edge between two nodes we talk about $e=(u,v)$,  additioanlly the cost of any edge is $c=(u,v)$

- ℓ is the weight of an edge. $\implies ℓ_e$ is the weight of a specific edge

- $d^\prime(v)$ is the tentative distance to v (since the $d(u)$ is always final). $\therefore d^\prime(v)$ can change. 

- P is a path, a list of consecutive edges. 

- ℓ(P) is therefore the total weight of the path. 

  **Finally we can consider the pseudocode**

  ![image-20260926175252168](/home/kei/.config/Typora/typora-user-images/image-20260926175252168.png)

**In simpler terms:**

1) While the set of visited nodes $\ne$ the set of all nodes
2) Look at **every** unvisited node that borders $S$.
3) For **each** of those candidates, calculate what its tentative distance would be (`d'(v)`) via each of its explored neighbors, taking the smallest option per node.
4) **Compare across all these candidates** and pick whichever node has the overall smallest tentative distance.
5) Mark that one as visited, lock in its distance.

For a very good simple understanding of the this topic, that gives a practical and visual understanding, **watch this video!!!!!!:** https://www.youtube.com/watch?v=GazC3A4OQTE 

## Lecture 7 - Data Structures for Prim, Kruskal and Dijkstra's Algorithm

### Priority Queues

---

A priority queue (PQ) is an abstract data type that stores elements each tagged with a **key** (known in this case as a priority). This data structure will always hand out the element with the smallest (or largest) priority. **It does not care for the order in which elements were inserted.**

The most common implementation of PQs that we have seen is in binary heaps. `O(log(n))`. 

**Core methods**

- `insert(elem, key)` place an element with the given key
- `extract-min():` extract and return the element with the smallest key
- `decrease-key(elem, newkey)`  Lower the elements key, (cant increase it most often since this would violate heap priority)
- `peek-min()` look at the minimum without extraction

### Priority Queues in Graphs

---

We find priority queues both in Dijkstra's and Prim's algorithm, although the serve different purposes. 

#### Priority Queues in Dijkstra's Algorithm

The PQ is used to hold the tentative distances as the key for each unvisted node. `ExctractMin()` allows us to consider the next lowest-cost unvisted node. `decrease-key()` allows us to change the priority of a node if we find a cheaper way to reach it. 

#### Priority Queues in Prim's Algorithm

Prim's algorithm has a similar structure, but the PQ's key is the "Cheapest edge connected the tree to the growing spanning tree. "

<u>A walkthrough of how Prim's Algorithm uses Priority Queues:</u>

> [!TIP]
>
> T is the final minimum spanning tree

**Setup:**

- Insert every vertex in V \ {r} into the PQ,  with key $\infty$ and insert r with key 0
- They key of a vertex = weight of the cheapest edge connecting v to any node in T. 
- key(v) = 0, if v $\in T$
- key(v) = $\infty$ if no edge can connect v to T

**Main Loop**:

- `extract-min()` pulls out the vertex $u$ with the smallest key; add $u$ ( and the edge that gives $u$ it's key) to T.
- For each neighbour $v$ of $u$ still in the PQ, call `decrease-key(v, w(u, v))`, but only if `w(u,v)` si smaller than the current key for v. 	

It is worth noting that while Prim's algorithm is $O(V^2))$ it can be improvied to $O(E + V\times log(V))$ if the PQ implemented is a Fibanacci Heap. 

#### Dijkstra vs Prim

Dijkstra's and Prim's algorithm are incredibly similar. they have the same skeleton in terms of design, only differing in the manner in which they update. 

For Dijkstra, D[v] = min(D[v], D[u] + c(u,v)); the new candidate distance is the path to u plus the edge weight, since D[v] tracks total distance from the source.

For Prim, D[v] = min(D[v], c(u,v)); the new candidate is just the raw edge weight itself, with no addition, since D[v] tracks the cheapest single edge connecting v to the tree, not a cumulative path.

### Union-Find

---

We implement the Union-Find data structure for Kruskal's Algorithm. 

#### The problem it solves

You are given a bunch of items, and you want to track which ones are "connected" or "grouped together" as connections get added over time. Think of it like a friend-group tracker, people start out as strangers but may eventually becomes freinds. Their friendgroups merge into one. You want to be apply to quickly asnwer "are these two people in the same group?"

**The mental model**

Picture each group as a tree, where every element points to a parent element, and the root of the tree is the groups representative ("It's name tag"). Intitailly, every element is their own own tree, with itself as the root. 

**Union Find Methods**

- `makeset(elem)`: Create a new tree with just one node. It points to itself. 
- `find(elem)`: Walk up the parent pointers from `elem` until you find root (a node that points to itself). We can use this to classify two nodes to be in the same tree, since `find(elem)` will return the same root. 
- `union(elem1, elem2)`: Find the roots of each element's tree, then attach one root under the other. This merges the two trees. 

#### How Kruskal uses Union-Find

We know that Kruskal's creates a minimum spanning tree by adding edges one at a time, cheapest first, but skipping any that would create a cycle. An edge creates a cycle exactly when its two endpoints are already in the same connected component. So for every candidate edge (u, v), you do:

- `find(u)` and `find(v)`: if they're equal, skip this edge (adding it would form a cycle).
- Otherwise, add the edge and call `union(u, v)` to merge their components.

This is why we use the algorthm, so we can easily find if we are creating a cycle or merging trees. 

### Interval Schedule Problem (a common interview question for Greedy, I've even come across it myself twice.)

---

#### Problem

Say we have a day filled with all sorts of events, our goal is to go to as many events as possible. But once we are attending one job, we cannot attend another one that is overlapping. How can we attend the **maximum** amount. <u>Recall</u>: Maximum $\to$ Greedy. 

#### Solution

As with most Greedy solutions, our first step is to sort our data in terms of optimimum results to be **greedy**. Since we want to attend as many events as possible, There are two first thoughts, we could sort in terms of the shortest events, or sort in job in times starting with the earliest end time. The latter is a better solution. Why?

Sorting by **earliest end time** always leaves you with the most possible room in the rest of the day. Once an job ends, that time is gone forever, but the job that finishes earliest leaves the largest remaining window for everything that comes after. Duration doesn't matter, only when the job frees up the timeline. 

**TLDR:** We want to maximise time $\to$ We sort data for earliest end time to maximise time after. 

From here it is easy, just check for conflicts as  you go down the sorted lists. 

However, if eventse were weighted (such that some events were more important that others), greedy cannot solve this problem...

### Dynamic Programming

---

At its core Dynamic programming (DP) is about avoiding repeated work. In orde r for DP to be a viable solution two requirements must be met:

<u>Optimal Substructure</u>

A problem exhibits optimal substructure if the optimal solution also contains solutions to the subproblems. 

In english: The best solution to the main problem is built out of the best solutions to smaller subproblems.

<u>Overlapping Subproblems</u>

As you break the problem down, you end up needing to solve the exact same smaller problems multiple times.    

#### The weighted Interval Scheduling Problem

When the intervals (Events) have weights (or values), no optimal greedy solution exists.

#### The problem

We are given a set of $n$ events, and you want to accept a combination of eventsthat give the highest total value without any of their timeframes overlapping. Greedy fails since it will miss an opturtunity where a missed job might produce events with higher values. 

#### Variables

- $S$ = {$1, ..., n$}, the set of all events
- $s_i, f_i$ the start and end time for a specific job
- $v_i \ or \ V_n$: The value (or profit) you get for completing that specific job. 
- We still sort $f_i$ from earlist to latest. 

#### The Most Important Variable: $p(j)$

$p(j)$ is the largest index $i<j$ such that inerval $i$ and $j$ are disjoint.

**In english:** If you are looking at job $j, p(j)$ is simply the closest previous job that does not overlap with job $j$. trivially If job $j$ overlaps with all previous jobs, then $p(j)=0$.

#### Dynamic Programming Logic (To pick or not to pick?)

When evaluating the last job (job $n$), you only have two choices: it is either part of your final optimal schedule, or it isn't. 

- If you include it. You get its value ($V_n$). Because you picked, you must eliminate any overlapping previous jobs. You then add the optimal profit of the remaining non-overlapping jobs which is found at $p(j)$.
- If you <u>do not</u> include it: You get no value from it. So your total profit is just the optimal solution of the first n-1. 

**However:** Since we do not know which is better, we compute both and take the optimum result. This is how we get the **core DP formula:**
$$
opt(j) = \max \{ v_j + opt(p(j)), opt(j-1) \}
$$

> *(Where $opt(j)$ is the maximum possible value achievable considering just the tasks up to $j$)*.   

#### The Problem With Pure Reccursion

If you simply code the solution as a standard recurrsive solution, you form a massive tree (nested scopes), and the algorithm will recalculate the exact same branches over and over. This would take $O(2^n)$ (Non-tractable). 

#### The solution (Memoisation)

Memoisation is an important concept in Computer Science and Optimisation. Is it the technique of storing the results of methods such that we do not need to recalculate the values. (Or call the methods again). You sacrifice memory for time. 

In this solution:

- You create a global array $M$ of size $n + 1$and initialise it with $-1$ (Meaning uncalculated)
- Base case: $M[0]=0$
- Before doing any calculations, the funciton checks $M[j]$. If $M[j] \ne -1$ then some calculations have already been done. So it will return the result so far. 
- Here is the part that is quite magical: By completely cutting off those recurrsive calls we reduce the runtime from $O(2^n)$ to $O(n)!$

#### Finding the Acutal Schedule

By the end, the array $M$ should store the maximum values, but how do we know which  jobs gave the result? You work backwards through the array. 

For any job $j$, you check the formula again: 

- If $v_j + opt(p(j)) > opt(j-1)$, it means picking job $j$ was the winning move. You add job $j$ to your final schedule and jump backward to $p(j)$ to see what your next non-overlapping choice was.
- f that statement is false, it means job $j$ wasn't worth it. You skip it and simply check the job right before it, $j-1$. 

#### The code

```python
def weighted_interval_scheduling(v, p):
    n = len(v) - 1
    
    # Initialize our memoization array M with -1 (uncalculated)
    # The size is n + 1 to account for job 0 through job n
    M = [-1] * (n + 1)
    
    # Base case from the slides: if j == 0, return 0
    M[0] = 0
    
    def opt(j):
        # If already calculated, return the stored value to avoid repeated work
        if M[j] != -1:
            return M[j]
        
        # The core DP formula: Max of (include job j) or (exclude job j)
        include_job = v[j] + opt(p[j])
        exclude_job = opt(j - 1)
        
        # Store the best choice in M and return it
        M[j] = max(include_job, exclude_job)
        return M[j]
        
    # Run the recursive function starting from the last job
    max_value = opt(n)
    
    # --- Part 2: Backtracking to find WHICH jobs were scheduled ---
    schedule = []
    j = n
    while j > 0:
        # If including the job gave us a strictly better or equal optimal value
        if v[j] + M[p[j]] >= M[j - 1]:
            schedule.append(j)
            j = p[j] # Jump backward to the next non-overlapping job
        else:
            j = j - 1 # Skip this job and check the previous one
            
    # Reverse the schedule so it reads from first job to last job
    schedule.reverse()
    
    return max_value, schedule, M

# --- Example Data directly from Slides 8 & 9 ---
# 0th index is dummy data (0) so job 1 is at index 1.
v = [0, 2, 4, 4, 7, 2, 1] 
p = [0, 0, 0, 1, 0, 3, 3] 

max_val, optimal_jobs, final_M = weighted_interval_scheduling(v, p)

print(f"Maximum Value: {max_val}")
print(f"Optimal Schedule (Jobs chosen): {optimal_jobs}")
print(f"Final Memoization Array (M): {final_M}")
```

---



