# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chu et al.’s conjectured Schreier-type multiset recurrence, §5 item 4

## Original statement

    For each $n\ge 1$, let $a_n=|A^{(2)}_{1,5,n}|$ be the number of distinct submultisets $F$ of the multiset consisting of two copies of each of $1,\ldots,n-1$ and one copy of $n$ that contain $n$ and satisfy $5\min F\ge |F|$. The first seven terms are
    
    $$(a_1,\ldots,a_7)=(1,3,9,23,54,127,314).$$
    
    Is the following recurrence valid for every integer $n\ge 8$?
    
    $$a_n=5a_{n-1}-10a_{n-2}+10a_{n-3}-4a_{n-5}+a_{n-6}+a_{n-7}.$$

## Source or original work

    Chu, Geng, King, Miller, Tresch and Vasseur, Linear Recurrences from Counting Schreier-Type Multisets, Integers 26 (2026), #A53, §5 item 4. The authors list data and conjecture the recurrence in arXiv:2509.05158v1 (5 September 2025) and in the journal article (1 May 2026). TrureTuring later proved this recurrence.

## Definitions and assumptions

    The parameters are $(s,p,q)=(2,1,5)$ in the condition $q\min F\ge p|F|$. The cardinality $|F|$ counts multiplicities inside $F$, and each admissible submultiset contributes once to $a_n$. The sequence starts at $n=1$. The lower bound $n\ge 8$ is the first index for which $n-7\ge 1$. Arithmetic in the recurrence is over the integers.
