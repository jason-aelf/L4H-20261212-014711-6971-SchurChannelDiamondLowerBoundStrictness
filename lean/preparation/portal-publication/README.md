# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strictness of the diamond-distance lower bound for Schur channels

## Original statement

    Does
    $$
    \frac{1}{2}D(\Phi,\Lambda_d)<D\bigl(\Phi,\operatorname{Conv}(\mathcal U_d)\bigr)
    $$
    hold for every positive integer $d$ and every Schur channel $\Phi\in\mathcal S_d$? This is the first inequality in the two-sided bound of Theorem Three, with strictness as conjectured by the authors.

## Source or original work

    Nengkun Yu, Runyao Duan and Quanhua Xu, January 2012 preprint. Section Five, page nine, the paragraph immediately after the proof of Theorem Three, referring to the first inequality of Equation Eight on page eight.

## Definitions and assumptions

    Fix an orthonormal basis of $\mathbb C^d$, and write $M_d(\mathbb C)$ for the complex matrices in that basis. A quantum channel is a completely positive, trace-preserving complex-linear map. The class $\mathcal S_d$ consists of all Schur channels on $M_d(\mathbb C)$. Each acts by $\Phi_C(X)=C\circ X$ on every $X\in M_d(\mathbb C)$, where $\circ$ is entrywise multiplication and $C$ is positive semidefinite with $C_{ii}=1$ for every $i$.
    
    Let $\mathcal U_d$ be the class of unitary channels on $M_d(\mathbb C)$, each acting by $X\mapsto UXU^\dagger$ for a unitary $U\in M_d(\mathbb C)$. Its convex hull consists of the finite mixtures $X\mapsto\sum_{j=1}^{m}p_j U_j X U_j^\dagger$ with $p_j\ge 0$ and $\sum_{j=1}^{m}p_j=1$. Set $\Lambda_d=\mathcal S_d\cap\operatorname{Conv}(\mathcal U_d)$.
    
    For a competitor class $A$, use the unhalved diamond distance to the class,
    $$
    D(\Phi,A)=\inf_{\Psi\in A}\|\Phi-\Psi\|_\diamond .
    $$
    For a linear map $T$ on $M_d(\mathbb C)$, the diamond norm is
    $$
    \|T\|_\diamond=\sup_{k\ge 1}\ \sup_{\substack{X\in M_{dk}(\mathbb C)\\\|X\|_1\le 1}}
    \bigl\|(T\otimes\mathrm{id}_{M_k(\mathbb C)})(X)\bigr\|_1,\qquad
    \|X\|_1=\operatorname{Tr}\sqrt{X^\dagger X}.
    $$
