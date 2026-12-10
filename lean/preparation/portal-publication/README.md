# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s row-polynomial conjecture for OEIS A102086

## Original statement

    Let $X$ be an indeterminate. A source matrix is a function $T\colon\mathbb{N}\times\mathbb{N}\to\mathbb{Z}$ satisfying
    $$
    \begin{aligned}
    T(n,k)&=0 && (n<k),\\
    T(n,n)&=n+1,\\
    T(n,k)&=\sum_{j=k}^{n-1}T(n-1,j)T(j,k) && (k<n).
    \end{aligned}
    $$
    
    A source polynomial table is a function $P\colon\mathbb{N}\times\mathbb{Z}\to\mathbb{Z}[X]$ satisfying
    $$
    \begin{aligned}
    P(a,a)&=X^a,\\
    P(a,0)&=1,\\
    P(a,b)&=0 && (b<0\ \text{or}\ b>a),\\
    P(a,b)&=P(a,b-1)+(b+1)P(a-1,b) && (0<b<a).
    \end{aligned}
    $$
    
    Prove that both source tables exist and that for every such pair $T,P$ and every $n\in\mathbb{N}$,
    $$
    \sum_{k=0}^{n}T(n,k)X^k=P(n+1,n).
    $$

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, A102086, version 19. Paul D. Hanna introduced the matrix on December 29, 2004. Mikhail Kurkov proposed the row-polynomial identity on July 3, 2026. Adapted from the OEIS entry under CC BY-SA 4.0.
    https://creativecommons.org/licenses/by-sa/4.0/

## Definitions and assumptions

    The natural numbers include zero. Rows and matrix columns are indexed from zero, and the row polynomial uses the entry at column $k$ as the coefficient of $X^k$. Multiplication by the integer $b+1$ in the polynomial recurrence takes place in $\mathbb{Z}[X]$. At $(a,b)=(0,0)$ the diagonal and zeroth-column rules agree because $X^0=1$.
