# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Božović’s Conjecture Twelve on limited domination in Sierpiński graphs

## Original statement

    Let $n$, $m$, and $k$ be integers with $n\ge 1$ and $1\le k\le m-1$. Prove Božović’s conjectured formula
    $$\gamma_k^{\mathrm L}(S(n,m))=(m-k)m^{\,n-1}.$$

## Source or original work

    Dragana Božović, On k-limited domination: complexity and Sierpiński graphs, arXiv preprint, 2026. Version one, Section Six, Conjecture Twelve.

## Definitions and assumptions

    The hypotheses imply $m\ge 2$. The Sierpiński graph $S(n,m)$ has vertex set $\{0,1,\ldots,m-1\}^{n}$. Two words $u$ and $v$ are adjacent exactly when some $h\in\{1,\ldots,n\}$ satisfies all three conditions.
    - $u_t=v_t$ for every $t<h$.
    - $u_h\ne v_h$.
    - $u_t=v_h$ and $v_t=u_h$ for every $t>h$.
    
    For a finite simple undirected graph $G$, write $N_G(u)$ for the open neighborhood of $u$. A set $D\subseteq V(G)$ is dominating if every vertex in $V(G)\setminus D$ has a neighbor in $D$. It is a $k$-limited dominating set if it is dominating and $|N_G(u)\setminus D|\le k$ for every $u\in D$. The number $\gamma_k^{\mathrm L}(G)$ is the minimum cardinality of such a set.
