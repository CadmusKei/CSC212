# P, NP and Intractability

## NP and P

### P

---

**P** is the set of all problems that a computer can quickly solve. It means Polynomial time. 

### NP

---

**NP** is the set of all problems that, given the solution, we can verify it is the correct solution, quickly. It means Non-deterministic Polynomial time. 
$$
p \subset NP,
$$
Is $P \subseteq NP$ or $P=NP$? 
We acutally dont know. 

### NP Hard

---

**NP-Hard** is a problem such that you could simplify any NP problem such that the solution to the NP-Hard problem would solve the NP problem. 

What this means is that if we could find a fast and simple way of solving the NP-Hard problem, we could easily solve ANY NP problem. 

These kind of problems are rare and very important in Computer Science, for this reason. They are a master key to all NP problems. 

NP-Hard problems are **not** NP.

### NP Complete

---

An NP Complete problem is both NP and NP-Hard. Meaning, they are a problem that classifies as NP, but also act as a master key to all other NP problems. 

These problems are even more rare. And, given that they are NP-hard, also the hardest problems to solve in NP. 

## Decision problems, decidable vs undecidable

A problem is decidable if there is an aglorithm that solve it for any input. Conversly, an undecidable problem is one that cannot be solved for every input. An example is the Halt Problem (a solution that, for any arbitrary code, could verify if the code will run or crash quickly). 

![image-20260927210638524](/home/kei/.config/Typora/typora-user-images/image-20260927210638524.png)

## What is Polynomial-Time Reduction ($Y_1 \le_P X$)

**Formally (Nerd Terms):** 

$Y_1 \le_P X$ means  that the problem $Y$ can be efficiently translated (in polynomial time) into an input for problem X, such that the answer to $X$ gives you the answer to $Y$.  

**In English:**

If we can turn a complicated problem $Y$ into a different, easier to solve problem $X$ (one that has a simple/fast solution), and feed that  transalted complicated problem $Y$ into the easier one $X$, then the output of the easy one $X$ will be the answer to $Y$. 

**Why is this important?**

If $X$ is easy, $Y$ is easy: If $Y \le_p X$ and $X$ can be solved in polynomial time, then $Y$ can be solved in polynomial time too. 

The converse...if $Y$ *cannot* be solved in polynomial time, then $X$ can't either. 

> [!IMPORTANT]
>
> Thus we say the hardness (or difficulty) of a problem, spreads. 

In fact, the hardness follows the laws of Transitivity. 

 If $Z \le_p Y$ and $Y \le_p X$, then $Z \le_p X$. Hardness chains together.

## How to prove a problem is NP-Complete

**Formally:**

Show that the problem is in NP, and then reduce a known NP-complete problem to it. Because hardness flows upward from the known problem to your new problem, you successfully prove it is at least as hard as the hardest problems out there.  

**In English**

Since an NP-Complete problem is also an NP problem, that means that the problem we want to prove is NP-Complete must be able to be translate the known NP-Complete problem. If it can be reduced then it is also NP-Complete.

But why? Because NP-complete problems are the hardest problems out there! and if I can say that this new problem is just as hard as the old NP-complete problem, then it must be NP-complete to. (This ties back into our idea of hardness being transitive and spreads.)

---

