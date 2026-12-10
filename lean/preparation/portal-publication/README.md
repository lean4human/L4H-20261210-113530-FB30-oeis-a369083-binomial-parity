# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s binomial parity conjecture for OEIS A369083

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb{Z}[[x]]$ be the ordinary generating series of OEIS A369083, defined by
    $$
    A(x)=1+\frac{x}{4}\bigl(5A(x)^2-A(-x)^2\bigr).
    $$
    Prove Hanna’s conjecture that
    $$
    a(n)\equiv \binom{4n+3}{n}\pmod{2}\qquad\text{for every }n\ge 0.
    $$

## Source or original work

    Paul D. Hanna, OEIS A369083 (entry dated January 12, 2024). COMMENTS states the conjecture. The entry title and FORMULA (1.a) define the generating series, and OFFSET starts at 0.

## Definitions and assumptions

    The variable $x$ is formal, and the indices are natural numbers starting at $0$. The defining equation is read over $\mathbb{Z}[[x]]$ after clearing the denominator, as $4(A(x)-1)=x\bigl(5A(x)^2-A(-x)^2\bigr)$. The term $A(-x)$ is obtained by multiplying the coefficient of degree $k$ by $(-1)^k$. The Lean target includes existence of an integer series satisfying the equation with $A(0)=1$ and asserts the congruence for every such series.
