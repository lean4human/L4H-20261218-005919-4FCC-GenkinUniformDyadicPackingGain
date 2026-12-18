# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Genkin’s uniform gain question for zero-sum dyadic packings

## Original statement

    For each positive integer $n$, let
    $$
    A_{n-1}=\left\{x\in\mathbb{Z}^n\;\middle|\;\sum_{i=0}^{n-1}x_i=0\right\},
    \qquad
    \mathcal{D}_n=\left\{z\in A_{n-1}\;\middle|\;(\forall i,\ z_i\ge -1)\ \lor\ (\forall i,\ z_i\le 1)\right\}.
    $$
    Set $\mathcal{D}_n^{(2)}=\bigcup_{j=0}^{\infty}2^j\mathcal{D}_n$. A packing is a set $P\subseteq A_{n-1}$ such that $P-P\subseteq\mathcal{D}_n^{(2)}$, where $P-P=\{x-y:x,y\in P\}$. Let $M_n$ be the largest cardinality of such a packing.
    
    Does there exist a real constant $\varepsilon>0$ such that $M_n\ge (1+\varepsilon)2^{n-1}$ for every integer $n\ge 1$? Equivalently, can one choose a single $\varepsilon>0$ so that for each $n\ge 1$ there is a packing $P$ in that dimension with $|P|\ge (1+\varepsilon)2^{n-1}$?
    
    The cited Lean development shows that every such packing is finite, with $|P|\le 2^{n-1}+225n^8(9999/5000)^n$. Since the empty set is a packing, the bounded set of attainable cardinalities has a maximum. The development gives the stronger eventual upper bound
    $$
    \forall\varepsilon\in\mathbb{R}_{>0}\ \exists N\in\mathbb{N}_{\ge 1}\ \forall n\ge N,\qquad M_n<(1+\varepsilon)2^{n-1}.
    $$
    For each $\varepsilon$, the same $N$ works for every packing. Genkin's neighboring question asks for a lower bound on the order of groups with few elements of order two that carry unique multiset sums families. That group-order question remains separate from the packing disproof.

## Source or original work

    Vadim Genkin, Unique multiset sums in finite abelian groups: odd order, gluing, and the small cases, arXiv:2612.19109v1 (2026). Section 9, p. 10, the packing question in the paragraph after Conjecture 24. The dyadic difference set and the packing condition appear in Section 6, p. 5, immediately before and in Lemma 13.

## Definitions and assumptions

    The dimension parameter $n$ is the positive number of integer coordinates. The packing set can depend on $n$, and the same positive real $\varepsilon$ must work in every dimension. All ordered pairs of points are included in the difference condition, and the dyadic exponent may be any nonnegative integer.
