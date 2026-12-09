# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.8 on divergent orbits of supercritical random up-down maps

## Original statement

    Fix $p$ with $\log_3 2 < p < 1$. Form a random subset $S$ of the positive integers by including each positive integer independently with probability $p$. Define $T_S$ on positive integers by
    $$
    T_S(x)=\begin{cases}
    \lceil 3x/2\rceil & x\in S,\\
    \lceil x/2\rceil & x\notin S.
    \end{cases}
    $$
    Does $T_S$ almost surely have a divergent orbit? Equivalently, is the event $\{\exists x\ge 1:\ \lim_{n\to\infty}T_S^{\,n}(x)=+\infty\}$ of probability one for every such $p$?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.8 under “Typical and periodic sets,” printed and PDF p. 33. Independent membership and the parameter range are in Proposition 3.9(b), p. 16. The map and divergent orbits are defined in §1.1, p. 2.

## Definitions and assumptions

    The probability law is the Bernoulli product law indexed by the positive integers. The sample $S$ determines the step at each vertex, including on repeated visits. The starting point $x$ may depend on $S$.
