# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sun’s lower bound for the square-root-normalized parity-weighted reciprocal sum

## Original statement

    For a real cutoff $x\ge 3$, define the parity-weighted reciprocal sum
    $$
    T(x)=\sum_{\substack{n\in\mathbb{Z}_{>0}\\n\le x}}\frac{(-1)^{n-\Omega(n)}}{n}.
    $$
    Is it true that every real $x\ge 3$ satisfies
    $$
    T(x)\sqrt{x}>-\frac{23}{10}\,?
    $$

## Source or original work

    Zhi-Wei Sun, On a Pair of Zeta Functions, thirteenth version, 2016. Preprint page seven, Hypothesis One dot One, part two, final lower bound.

## Definitions and assumptions

    For each positive integer $n$, the function $\Omega(n)$ counts prime factors with multiplicity, with $\Omega(1)=0$. The index $n$ runs through the positive integers up to and including $\lfloor x\rfloor$. The factor $\sqrt{x}$ uses the real cutoff itself.
