# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Skalski–Stroiński conjecture on the smallest uniqueness set for the Ising cone

## Original statement

    Let $X_k=\{-1,+1\}^k$. For $L\subseteq\{1,\ldots,k\}$, let $w_L(x)=\prod_{j\in L}x_j$, with $w_\varnothing=1$. Let $B_2^k$ be the real span of the Walsh functions $w_L$ with $|L|\le 2$. A subset $U\subseteq X_k$ is a uniqueness set for $(B_2^k)_+$ if every $f\in B_2^k$ that is nonnegative on all of $X_k$ and vanishes on $U$ is identically zero. Write $u(k,2)$ for the minimum cardinality of such a set.
    
    Prove that for every integer $k\ge 0$, every uniqueness set for $(B_2^k)_+$ has at least $k+1$ elements. Prove that $u(k,2)=k+1$ for every $k\ge 3$ and that $u(2,2)=4$.

## Source or original work

    Tomasz Skalski and Tomasz Stroiński, arXiv:2511.20925v1, Conjecture 3.7, p. 10.

## Definitions and assumptions

    The lower bound uses the same Walsh span formula for $k=0$ and $k=1$. In Lean, the cube is represented by $\mathrm{Fin}(k)\to\mathrm{Bool}$, with true representing $+1$ and false representing $-1$.
