# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Affine dependence of stationary currents on two controlled currents

## Original statement

    Let $G=(X,E,r)$ be a finite weighted directed graph for a continuous-time Markov chain. Choose two distinct reversible edges $e_1$ and $e_2$ and fix a forward orientation for each. Write $r_i=(r(+e_i),r(-e_i))$ for the two rates on input edge $e_i$. Vary all four input rates independently over $(0,\infty)$ and keep all other rates fixed.
    
    For each choice of rates, let $\tau_x$ be the sum, over the spanning trees directed toward $x$, of the products of their arc rates. The stationary probability is $p_x=\tau_x/\sum_{y\in X}\tau_y$. With $s(+f)$ and $s(-f)$ denoting the sources of the forward and reverse arcs of a reversible edge $f$, its stationary current is
    $$
    j_f=r(+f)p_{s(+f)}-r(-f)p_{s(-f)}.
    $$
    For every such network, every choice of input edges and orientations, and every other reversible output edge $e$ with a chosen orientation, do there exist real coefficients $\mu_e^0,\mu_e^1,\mu_e^2$ such that
    $$
    j_e(r_1,r_2)=\mu_e^0+\mu_e^1j_{e_1}(r_1,r_2)+\mu_e^2j_{e_2}(r_1,r_2)
    $$
    for all four positive input rates simultaneously? The coefficients may depend on the graph, the fixed rates, and the selected edges and orientations.

## Source or original work

    Matteo Polettini, Pedro E. Harunari, Sara Dal Cengio, and Vivien Lecomte. Coplanarity of rooted spanning-tree vectors. July 2024 preprint, version one. Final contribution paragraph of the introduction on page two, and Section Three, subsection Two on pages sixteen and seventeen, Equations Thirty-eight through Forty-two.

## Definitions and assumptions

    After deleting both orientations of both input edges, the remaining transition graph is irreducible. There is still a directed path of positive rates between every ordered pair of vertices. The input edges are distinct unordered pairs of distinct vertices. The rate of each present arc is positive, and missing arcs are represented by zero rates.
