# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.7 on chain tails in force-divergent sets

## Original statement

    Does every force-divergent set $A\subseteq P=\{1,2,\ldots\}$ contain a tail of a chain? That is, if for every $S$ with $A\subseteq S\subseteq P$ there is a positive starting point whose $T_S$ orbit never enters a cycle, must there exist $y\in P$ such that $U^k(y)\in A$ for every integer $k\ge 0$?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.7 under “Families,” printed and PDF p. 33. See §1.1, Definition 1.1 and eventual periodicity (p. 2), §2.3 for force-divergence (p. 8), and §3.2 for chain tails and Proposition 3.3(a) (pp. 10–11).

## Definitions and assumptions

    For $x\in P$, let $U(x)=\lceil 3x/2\rceil$ and $D(x)=\lceil x/2\rceil$. Given any $S\subseteq P$, define the map $T_S\colon P\to P$ by
    $$
    T_S(x)=\begin{cases}
    U(x) & x\in S,\\
    D(x) & x\notin S.
    \end{cases}
    $$
    The starting point of a divergent orbit may depend on $S$. An orbit from $x$ enters a cycle exactly when $T_S^{t+p}(x)=T_S^t(x)$ for some integers $t\ge 0$ and $p\ge 1$. The chain tail starting at $y$ is $\{U^k(y):k\ge 0\}$ and includes $y=U^0(y)$.
