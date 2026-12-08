# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin’s Order-19 Equality Question for Interval Edge-Coloring

## Original statement

    Let $M(n)$ be the maximum span of an interval edge-coloring among all interval-colorable simple graphs on exactly $n$ vertices with at least one edge. Let $T(x)=\sum_{j=0}^{\infty}2^{-j}\operatorname{dist}(2^jx,\mathbb Z)$ be the Takagi function, and put $D(n)=\lceil nT(1/n)\rceil$ and $W^*(n)=2n-2-D(n)$.
    
    Does the equality $M(19)=W^*(19)$ hold? By Lin's ceiling evaluation in Lemma 3.6, $q=\lceil\log_2 19\rceil=5$, $D(19)=5$, and $W^*(19)=31$. Thus the question is whether an interval edge-coloring on 19 vertices attains span $31$, the universal upper bound.

## Source or original work

    Yu-Chia Lin's 3 December 2026 preprint asks in §11 (printed p. 31) which odd orders attain the Takagi bound. This is the n=19 instance. Theorems 1.1–1.2 and Lemma 3.6 establish 30 ≤ M(19) ≤ 31. The exact maximum 31 is established by the TrureTuring team's subsequent formal result IntervalOrder19.exactOptimum19 at revision 6a75e45ffa17e072af804ba14016546336421869.

## Definitions and assumptions

    A graph $G=(V,E)$ is finite and simple, with $|V|=19$ and $E\ne\varnothing$. It may be disconnected and may have isolated vertices. For a positive integer $w$, an interval $w$-coloring is an edge-coloring $\alpha:E\to\{1,\ldots,w\}$ such that:
    
    - Distinct edges incident to the same vertex have distinct colors.
    - Every color $t\in\{1,\ldots,w\}$ occurs on at least one edge in the entire graph.
    - For each nonisolated vertex $v$, the set $\{\alpha(e):e\in E,\ v\in e\}$ consists of consecutive integers. An isolated vertex has empty spectrum.
    
    For each interval-colorable $G$, $W(G)$ is its greatest attainable span $w$. The maximum of $W(G)$ over the indicated graphs is $M(19)$. The Lean target labels the whole vertex set by $\operatorname{Fin}(19)$ and represents an undirected edge by its increasing endpoint pair. The interval at each vertex is represented as a half-open integer interval $[a_v,b_v)\cap\mathbb Z$, which is empty when $a_v=b_v$. The exact equality is expressed by requiring $W^*(19)$ to be the greatest attainable positive span.
