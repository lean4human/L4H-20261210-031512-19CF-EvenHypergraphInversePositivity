# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chaithra P, Rani and Venkatesh’s Conjecture 1 on edge parity and inverse positivity in hypergraphs

## Original statement

    Is the following equivalence valid for every finite simple hypergraph $G=([n],E)$ with $n\ge 1$? Every coefficient of the formal power series $I(G,-\mathbf{x})^{-1}$ is nonnegative if and only if every edge in $E$ has even cardinality.

## Source or original work

    Chaithra P, Shushma Rani and R. Venkatesh, Marked multi-colorings and marked chromatic polynomials of hypergraphs and subspace arrangements, arXiv:2507.20847v1 (28 July 2025), DOI 10.48550/arXiv.2507.20847.

## Definitions and assumptions

    Let $[n]=\{1,\ldots,n\}$ and let $E$ be a set of subsets of $[n]$, possibly empty. Simplicity means that $|e|\ge 2$ for every $e\in E$ and that $e\subseteq f$ implies $e=f$ for $e,f\in E$. A set $S\subseteq[n]$ is independent if no edge is contained in $S$. The multivariate independence polynomial is
    
    $$
    I(G,\mathbf{x})=\sum_{\substack{S\subseteq[n]\\\text{S is independent}}}\prod_{i\in S}x_i.
    $$
    
    The empty set contributes $1$. Substitute $-x_i$ for every $x_i$ and take the multiplicative inverse in $\mathbb{Q}[[x_1,\ldots,x_n]]$. Coefficientwise nonnegativity means that the coefficient of $x_1^{m_1}\cdots x_n^{m_n}$ is nonnegative for every $(m_1,\ldots,m_n)\in\mathbb{Z}_{\ge 0}^n$.
