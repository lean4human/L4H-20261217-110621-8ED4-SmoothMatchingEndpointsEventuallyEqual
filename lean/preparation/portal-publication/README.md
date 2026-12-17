# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Eventual equality of smooth and full matching endpoints

## Original statement

    Is $f_0(n)=f(n)$ for every sufficiently large natural number $n$?

## Source or original work

    Paul Erdős and Carl Pomerance, Matching the natural numbers up to n with distinct multiples in another interval, Proceedings A 83(2) (1980), pp. 147–161. Section 6 (Other Problems), printed p. 160 (PDF p. 14), final sentence of the paragraph defining the smooth-number matching endpoint, specifically the alternative “for all sufficiently large n”.

## Definitions and assumptions

    For a natural number $n$, let $f(n)$ be the least natural number $M\ge n$ for which one can assign to each integer $d$ from $1$ through $n$ a multiple $b(d)$ of $d$ in the interval $(n,M]$. The assigned multiples must be pairwise distinct.
    
    Define $f_0(n)$ in the same way, selecting only the integers $d$ from $1$ through $n$ whose prime divisors are all at most $\log n$. Here $\log$ is the natural logarithm. The integer $1$ has no prime divisors and is included whenever $n\ge 1$.
    
    For either selection, $b(d)=(n+1)d$ gives a matching with endpoint $(n+1)n$, so the least natural endpoint exists. The question asks whether there is a threshold $N$ such that the equality holds for every $n\ge N$.
    
    The source also asks whether equality holds for almost all n. That weaker alternative is outside this target.
