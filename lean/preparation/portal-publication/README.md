# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s five-term recurrence conjecture for OEIS A186335

## Original statement

    For each nonnegative integer $n$, define the central binomial transform $a(n)$ by
    $$
    a(n)=\sum_{\substack{0\le j\le k\le n\\0\le n-k-j\le k-j}}
    \binom{k-j}{n-k-j}\binom{k}{j}\binom{2(n-k-j)}{n-k-j}.
    $$
    Prove Mathar’s conjecture that for every integer $n\ge 4$,
    $$
    \begin{aligned}
    n\,a(n)+(1-2n)a(n-1)+5(1-n)a(n-2)\\
    {}+3(2n-3)a(n-3)+5(n-2)a(n-4)&=0.
    \end{aligned}
    $$

## Source or original work

    R. J. Mathar’s conjecture of 13 February 2015 in OEIS A186335, “A transform of the central binomial coefficients,” FORMULA. Paul Barry is credited as the entry’s author.

## Definitions and assumptions

    The sequence starts at index $0$. Both endpoints of the original summation ranges are included, and pairs outside the displayed support contribute zero. The recurrence is an identity in $\mathbb Z$ for $n\ge 4$, the range where all five indices are nonnegative.
