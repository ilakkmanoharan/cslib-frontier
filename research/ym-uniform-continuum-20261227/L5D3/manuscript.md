---
title: "Phase-holonomy path comparison for charged Wilson sectors"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 27, 2026"
geometry: margin=0.86in
fontsize: 11pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---
**Research ID:** YM-UNIFORM-L5D3 | **Version:** 1.0 | Independent Researcher

**Scope:** Analytical restricted/conditional results, not a proof of the Millennium problem. Companion Lean declarations are narrowly scoped arithmetic certificates; exact hosted verification is recorded separately.
## Abstract

We derive a charged-sector Poincare criterion that does not require matched transition overlap. A probability-weighted collection of relative-increment cycles with nontrivial character holonomy yields a coercive estimate from a computable directed-edge congestion constant. We give the simpler constant-phase local Fourier alternative and distinguish the remaining physical Wilson construction.

## Setting and scope

Work at finite lattice spacing $a>0$ and finite periodic physical volume $V$. A positive self-adjoint Markov transfer $P$ on stationary $L^2(\pi)$ is obtained from the ground-state transform of the gauge-projected Wilson transfer; the previously stated construction is an assumption here. For finite observation projection $E$ and physical time $\tau>0$, write $b=\lceil\tau/a\rceil$, $Q_b=EP^bE$. The compressed operator is reversible and positive; projected histories need not be Markov. For a fixed finite cyclic subgroup $Z$ of the gauge-group center, the center-equivariant partition yields labels $(u,g)$ and stationary edge weights $w(u,v,r)$ for relative increment $r\in Z$. Center-blind probabilities are denoted $\bar\pi(u)$. Neither finite cutoff, strict positivity nor compactness supplies the needed quantitative estimate along $\beta(a)$.

The objectives concern the actual four-dimensional interacting Wilson trajectory, uniformly in the mesh and in the relevant ordered volume limit. Synthetic finite models below are explicit counterexamples or demonstrations of the abstract assumptions, not counterexamples to quantum Yang-Mills.
## 1. Research questions

D3.1: Is uniform overlap essential? D3.2: Can a family of short or low-congestion charge-transport cycles prove uniform coercivity directly on the stationary edge form? D3.3: Can the bound cover every character without assuming a neutral estimate?

## 2. Exact phase-holonomy comparison (D3-P)

For character $\chi$ define
$$D_\chi(F)=\tfrac12\sum_{u,v,r} w(u,v,r)|F(u)-\chi(r)F(v)|^2.$$
All sums are finite. Fix $z$ with $\chi(z)\ne1$. For each $u$ with positive $\bar\pi(u)$, choose a finite probability distribution $\nu_u$ on cycles of directed labeled edges $e_i=(u_{i-1},u_i,r_i)$ with $u_0=u_\ell=u$ and $r_1\cdots r_\ell=z$. Each traversed edge must have positive $w$. Define $n_e(\gamma)$ as its number of occurrences and
$$C=\max_{e:w(e)>0}\frac{1}{w(e)}\sum_u\bar\pi(u)\,E_{\nu_u}[\ell(\gamma)n_e(\gamma)].$$
**Theorem.** If $C$ is finite and positive, then
$$D_\chi(F)\ge\frac{|1-\chi(z)|^2}{2C}\|F\|^2_{L^2(\bar\pi)}.$$

**Proof.** Let $s_i=r_1\cdots r_i$, $s_0=1$. Telescoping the successive phased differences gives
$$\sum_{i=1}^\ell\chi(s_{i-1})[F(u_{i-1})-\chi(r_i)F(u_i)]=(1-\chi(z))F(u).$$
The phases have unit modulus. Cauchy-Schwarz bounds the squared left side by $\ell\sum_i|F(u_{i-1})-\chi(r_i)F(u_i)|^2$. Average by $\nu_u$ and then $\bar\pi(u)$. Group by directed edge, including all repeated occurrences. By definition of $C$, the result is at most $2C D_\chi(F)$. Divide by $2C$. No neutral Poincare assumption is used. For a fixed finite center, pick a separating $z$ for each nontrivial character and take the finite minimum of the resulting constants. This argument permits random paths and does not require two competing increments on any individual edge.

## 3. A second route: Fourier domination (D3-F)

Write $K_0(u,v)=\sum_r w(u,v,r)/\bar\pi(u)$ and $K_\chi(u,v)=\sum_r w(u,v,r)\chi(r)/\bar\pi(u)$. Let $T(u,v)=|K_\chi(u,v)|$. Reversibility implies $\bar\pi(u)T(u,v)=\bar\pi(v)T(v,u)$. If the row sums of $T$ are at most $1-\kappa$ for $\kappa>0$, Cauchy-Schwarz yields
$$\|K_\chi F\|^2\le (1-\kappa)\sum_{u,v}\bar\pi(u)T(u,v)|F(v)|^2\le(1-\kappa)^2\|F\|^2.$$
Thus $D_\chi\ge\kappa\|F\|^2$. The uniform cancellation requirement is local to each conditioned endpoint pair; it is sufficient, not necessary.

## 4. Falsification and examples

In the C2-O product chain, uniform charged coercivity follows exactly from its character spectrum while terminal all-coordinate overlap collapses. This proves that a direct sector estimate may succeed without global affinity. For a quotient with one orbit, a two-step cycle carrying nontrivial phase has a positive comparison if the edge weights are positive. In a family where weights of all charge-carrying edges vanish, the congestion bound may diverge; fixed-cutoff connectivity does not resolve the problem.

## 5. Wilson obligation

Construct the actual cycles or row-cancellation estimate for the physical-time compressed Wilson edge law and prove uniformly bounded congestion in scale and volume, without paths that traverse an increasing number of exceptionally rare gauge configurations. The paths above are on the quotient with known relative increments, not freely invented physical transitions. Where no uniform global charge statistic exists, the physical observable sector must be justified directly; nontrivial-center estimates alone leave neutral modes and groups with trivial center untreated.

## Reproducibility

Run the shared exact rational tests with Python 3 and the Lean companion file using Lean 4.33.1. The tests are finite synthetic checks, not physical simulations or an interacting Wilson estimate. See the shared LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual statuses.

## References and scope

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf . The Millennium problem requires nontrivial continuum theory for every compact simple gauge group and a positive finite mass gap.
2. I. Manoharan, *Yang-Mills Wilson Spectral Research Program: Six L5A-L5F Preprints on Collective Affinity and Coercivity*, Zenodo, DOI https://doi.org/10.5281/zenodo.25704849 (2026). This paper extends the stated conditional route, not a previously proved uniform Wilson bound.
3. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, https://arxiv.org/abs/math/0503537 (2004).
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Communications in Mathematical Physics 31 (1973), 83-112; 42 (1975), 281-305.
5. S. Chatterjee, *The leading term of the Yang-Mills free energy*, Journal of Functional Analysis 271 (2016), 2944-3005, https://doi.org/10.1016/j.jfa.2016.04.032 . A free-energy asymptotic is not a uniform spectral estimate.

AI assistance: ChatGPT assisted mathematical development, writing, implementation and tests. Author supplied the research direction. No independent expert review or complete physical proof is claimed. CC BY 4.0 for the author-owned manuscript; code subject to repository terms. Exact compiler status is maintained in the separate audit; the mathematical arguments below are analytical, not all formalized in Lean.
