# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for OEIS A158119

## Original statement

    In $\mathbb{Z}[[X]]$, form the ordinary generating series
    $$
    F(X)=\sum_{n\ge 0} n!\,X^n\prod_{k=1}^{n}(1+2kX)^{-1}.
    $$
    Let $Q(X)$ be the compositional inverse of $XF(X)$ with $Q(0)=0$. Define $B(X)$ by $B(X)Q(X)=X$, and set $a(m)=\left|[X^{2m}]B(X)\right|$ for every $m\in\mathbb{N}$. This is the unsigned even-indexed subsequence of OEIS A157308.
    
    Paul D. Hanna conjectured that, for every $m\in\mathbb{N}$,
    $$
    a(m)\equiv 1\pmod{2}\quad\Longleftrightarrow\quad
    m=0\ \text{or}\ \exists j\in\mathbb{N},\ m=2^j.
    $$

## Source or original work

    Paul D. Hanna, OEIS A158119, second item under FORMULA, dated March 16, 2009. The entry title and OFFSET identify the sequence, and the MATHEMATICA item gives its factorial-product and reversion construction.

## Definitions and assumptions

    The product for $n=0$ is $1$, and the sum is interpreted coefficient by coefficient. Since $F(0)=1$, the coefficient of $X$ in $XF(X)$ is $1$, so the formal compositional inverse exists and has linear coefficient $1$. Evaluating the inverse identity gives $B(X)=F(Q(X))$. Both natural-number indices $m$ and $j$ start at zero.
