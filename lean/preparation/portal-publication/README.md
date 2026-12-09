# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weighted local contractivity of Tsallis disturbances for 1 < q < 2

## Original statement

    For a density operator $\sigma$, use spectral powers in the following definitions. Here $\Phi$ denotes a local projective measurement channel and $S_q$ is the Tsallis entropy.
    
    $$
    T_q(\sigma)=\operatorname{Tr}(\sigma^q),\qquad S_q(\sigma)=\frac{T_q(\sigma)-1}{1-q},
    \qquad
    D_q^\Phi(\sigma)=\frac{S_q(\Phi(\sigma))-S_q(\sigma)}{T_q(\sigma)},\qquad
    \pi_q^\Phi(\sigma)=\frac{T_q(\Phi(\sigma))}{T_q(\sigma)}.
    $$
    
    For complete rank-one orthogonal projector families $(P_i)_i$ on $H_A$ and $(Q_j)_j$ on $H_B$, define the two channels by summing over all outcomes, without postselection.
    
    $$
    \Pi^A(X)=\sum_i(P_i\otimes I_B)X(P_i\otimes I_B),\qquad
    \Pi^B(X)=\sum_j(I_A\otimes Q_j)X(I_A\otimes Q_j).
    $$
    
    Do both weighted local contractivity inequalities hold for every real $q\in(1,2)$, every bipartite density operator $\rho$ in arbitrary finite local dimensions, and every such pair of projective measurements?
    
    $$
    \begin{aligned}
    \pi_q^{\Pi^B}(\rho)\,D_q^{\Pi^A}(\Pi^B(\rho)) &\le D_q^{\Pi^A}(\rho),\\
    \pi_q^{\Pi^A}(\rho)\,D_q^{\Pi^B}(\Pi^A(\rho)) &\le D_q^{\Pi^B}(\rho).
    \end{aligned}
    $$

## Source or original work

    G. M. Bosyk, G. Bellomo, S. Zozor, M. Portesi and P. W. Lamberti, Unified entropic measures of quantum correlations induced by local measurements, arXiv:1604.00329v1 (1 April 2016), Physica A 462 (2016), 930–939. DOI 10.1016/j.physa.2016.06.131. p. 8, Fig. 1 caption, last sentence, and shaded region of the left panel. “Interestingly, in the Tsallis case we have been unable to find a counterexample to the mentioned contractivity for q ∈ (1, 2) (shaded region of the left figure).” The inequalities are Eqs. (39)–(40) in §II.D, p. 7.

## Definitions and assumptions

    The spaces $H_A$ and $H_B$ are finite-dimensional complex Hilbert spaces. The operator $\rho$ on $H_A\otimes H_B$ is positive semidefinite and satisfies $\operatorname{Tr}\rho=1$. The two local families each consist of mutually orthogonal rank-one projectors summing to the local identity. The real index satisfies $1<q<2$. In the notation of the source, the Tsallis parameter is $s=1$.
