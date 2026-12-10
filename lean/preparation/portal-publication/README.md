# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A370630 permutation conjecture for the Zeckendorf greedy sequence

## Original statement

    Let $F_0=0$, $F_1=1$, and $F_{k+2}=F_{k+1}+F_k$. For each positive integer $m$, let $Z(m)$ be the unique finite set of pairwise nonconsecutive indices $k\ge 2$ such that $m=\sum_{k\in Z(m)}F_k$.
    
    Start with $a(1)=1$. For each $n\ge 1$, choose $a(n+1)$ to be the least positive integer $m$ such that
    $$
    m\notin\{a(1),\ldots,a(n)\}
    \qquad\text{and}\qquad
    |Z(a(n))\cap Z(m)|=1.
    $$
    
    Prove or disprove that this rule defines $a(n)$ for every $n\ge 1$ and that the resulting sequence is a permutation of the positive integers. In other words, every positive integer occurs at exactly one positive index of this same sequence.

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, entry A370630 by Rémy Sigrist (2024), revision 16. The conjecture appears in %C, and %N and %O specify the sequence and its indexing.

## Definitions and assumptions

    All sequence positions and values are positive integers. The Zeckendorf weights begin with $F_2=1$ and $F_3=2$.
