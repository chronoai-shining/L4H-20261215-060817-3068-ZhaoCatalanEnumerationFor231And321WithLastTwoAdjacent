# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Catalan enumeration for the 2-31 and 3-21 avoiding stack

## Original statement

    Let $\mathrm{SC}_{2\underline{31},\,3\underline{21}}$ process an input permutation from left to right through a right-greedy stack that simultaneously avoids the vincular patterns $2\underline{31}$ and $3\underline{21}$, read from top to bottom. It pushes the next input entry whenever the resulting stack avoids both patterns. If the push would create either pattern, it pops the top entry to the output and tries the same input entry again. Once the input is exhausted, it pops the remaining stack to the output.
    
    Let $\operatorname{Sort}_n(\mathrm{SC}_{2\underline{31},\,3\underline{21}})$ be the set of permutations of $\{1,\ldots,n\}$ whose output under this map avoids the classical pattern $231$. Equivalently, West’s stack-sorting map $s$ sends this output to the identity permutation.
    
    Zhao conjectures that for every positive integer $n$,
    $$
    \left|\operatorname{Sort}_n(\mathrm{SC}_{2\underline{31},\,3\underline{21}})\right|=C_n,
    \qquad C_n=\frac{1}{n+1}\binom{2n}{n}.
    $$
    Here $C_n$ is the $n$th Catalan number (OEIS A000108).

## Source or original work

    William Zhao, Stack-sorting with stacks avoiding vincular patterns, arXiv:2410.17057v1 (2024), Section 5, page 21, Table 4 and the sentence immediately following it.

## Definitions and assumptions

    In a stack occurrence at positions $i<j<k$, both vincular patterns require $k=j+1$. An occurrence of $2\underline{31}$ has values $c<a<b$ and an occurrence of $3\underline{21}$ has values $c<b<a$, where $a,b,c$ are the entries in that top-to-bottom order. The classical output pattern $231$ requires $c<a<b$ at three increasing positions with no adjacency condition.
