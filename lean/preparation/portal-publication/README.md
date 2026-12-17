# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 600, Part II — Convergence of the Ratio of Consecutive Book Thresholds to One

## Original statement

    For every fixed integer $r\ge 2$, is it true that $$\frac{e(n,r+1)}{e(n,r)}\longrightarrow 1 \qquad\text{as }n\to\infty?$$

## Source or original work

    Paul Erdős, “Some problems on finite and infinite graphs” (1987), Section 11, pp. 226–227. The threshold is stated explicitly in T. F. Bloom’s Erdős Problems, Problem 600.

## Definitions and assumptions

    Let $G$ be a finite simple undirected graph on $n$ vertices. The codegree of an edge $uv$ is the number of common neighbors of $u$ and $v$, equivalently the number of triangles containing $uv$. Assume that every edge of $G$ lies in at least one triangle. Let $b(G)$ be the maximum codegree over the edges of $G$, with $b(G)=0$ if $G$ has no edges.
    
    For $n\in\mathbb{N}$ and integers $r\ge 2$, let $e(n,r)$ be the least nonnegative integer $m$ such that every $n$-vertex graph $G$ satisfying the triangle condition and $|E(G)|\ge m$ has $b(G)\ge r$.
