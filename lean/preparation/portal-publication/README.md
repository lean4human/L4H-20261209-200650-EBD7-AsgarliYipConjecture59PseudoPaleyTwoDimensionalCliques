# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asgarli–Yip Conjecture 5.9 on two-dimensional cliques in pseudo-Paley graphs

## Original statement

    Let $p$ be an odd prime and $g$ a generator of $\mathbb F_{p^4}^{\times}$. For $0\le j\le p$, put $C_j=g^j\langle g^{p+1}\rangle$. For $I\subseteq\{0,1,\ldots,p\}$ of size $(p+1)/2$, let $PP(p^4,p+1,I)$ be the Cayley graph on the additive group of $\mathbb F_{p^4}$ with connection set $\bigcup_{j\in I}C_j$.
    
    Prove that a two-dimensional $\mathbb F_p$-subspace $V$ of $\mathbb F_{p^4}$ containing $1$ is a clique in $PP(p^4,p+1,I)$ for some such $I$ if and only if there is an odd integer $k$ with
    $$
    V=\mathbb F_p\oplus g^{(p+1)k}\mathbb F_p.
    $$

## Source or original work

    Shamil Asgarli and Chi Hoi Yip, The subspace structure of maximum cliques in pseudo-Paley graphs from unions of cyclotomic classes, arXiv:2110.07176v5, 22 July 2024. §5.3, Conjecture 5.9, printed and PDF p. 17. The conventions on the prime and primitive root and the cyclotomic classes are on p. 1. Definition 1.1 spans pp. 1–2.

## Definitions and assumptions

    The scalars of $V$ lie in the prime subfield $\mathbb F_p$. The primitive element $g$ is arbitrary and is used both to define the classes $C_j$ and to specify the spanning element. Two distinct vertices $x,y$ of the Cayley graph are adjacent when $y-x\in\bigcup_{j\in I}C_j$.
