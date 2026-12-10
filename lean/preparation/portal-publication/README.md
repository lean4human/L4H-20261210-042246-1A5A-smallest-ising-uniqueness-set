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

## Source attribution

Authors: Tomasz Skalski, Tomasz Stroiński

Location: §3.1, Conjecture 3.7, p. 10. Definition 1.1, p. 2, and §1.2, pp. 2–3, define the objects. The minimum is defined at the start of §3, p. 7.

Skalski and Stroiński pose Conjecture 3.7. Their Theorem 2.5 and Theorem 3.6 give the upper bound for dimensions at least three and the full-degree value in dimension two. The fixed TrureTuring theorem D5.S3.Combinatorics.IsingUniquenessSets.result also proves the universal lower bound and establishes the equality for every dimension at least three.

Previous manuscript commit: `359b1cd84eeda8a73652e1b758080ba89a9f054e`

## 中文题面

设 $X_k=\{-1,+1\}^k$。对每个 $L\subseteq\{1,\ldots,k\}$，定义 $w_L(x)=\prod_{j\in L}x_j$，其中 $w_\varnothing=1$。令 $B_2^k$ 为所有满足 $|L|\le 2$ 的 Walsh 函数 $w_L$ 的实线性张成空间。若任意 $f\in B_2^k$ 在整个 $X_k$ 上非负且在 $U$ 上为零时必恒为零，则称 $U\subseteq X_k$ 为 $(B_2^k)_+$ 的唯一性集。记 $u(k,2)$ 为这类集合的最小基数。

证明对每个整数 $k\ge 0$，$(B_2^k)_+$ 的任意唯一性集至少有 $k+1$ 个元素。证明对每个 $k\ge 3$ 都有 $u(k,2)=k+1$，并且 $u(2,2)=4$。
