---
title: "Bounded-conflict conditional-expectation sweeps and a neutral-sector gap reduction"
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
**Research ID:** YM-UNIFORM-L5E3 | **Version:** 1.0 | Independent Researcher

**Scope:** Analytical restricted/conditional results, not a proof of the Millennium problem. Companion Lean declarations are narrowly scoped arithmetic certificates; exact hosted verification is recorded separately.
## Abstract

We establish a uniform finite-dimensional sweep contraction from approximate tensorization of variance and bounded noncommutation degree of conditional expectation projections. The proof telescopes orthogonal norm losses rather than averaging a growing number of single-block updates. A comparison with the physical-time Wilson form transfers the estimate, if established. The two real Wilson assumptions remain open.

## Setting and scope

Work at finite lattice spacing $a>0$ and finite periodic physical volume $V$. A positive self-adjoint Markov transfer $P$ on stationary $L^2(\pi)$ is obtained from the ground-state transform of the gauge-projected Wilson transfer; the previously stated construction is an assumption here. For finite observation projection $E$ and physical time $\tau>0$, write $b=\lceil\tau/a\rceil$, $Q_b=EP^bE$. The compressed operator is reversible and positive; projected histories need not be Markov. For a fixed finite cyclic subgroup $Z$ of the gauge-group center, the center-equivariant partition yields labels $(u,g)$ and stationary edge weights $w(u,v,r)$ for relative increment $r\in Z$. Center-blind probabilities are denoted $\bar\pi(u)$. Neither finite cutoff, strict positivity nor compactness supplies the needed quantitative estimate along $\beta(a)$.

The objectives concern the actual four-dimensional interacting Wilson trajectory, uniformly in the mesh and in the relevant ordered volume limit. Synthetic finite models below are explicit counterexamples or demonstrations of the abstract assumptions, not counterexamples to quantum Yang-Mills.
## 1. Research questions

E3.1: Can a local-update comparison avoid a spurious inverse-number-of-blocks loss? E3.2: Can bounded conflict between conditional updates give a stable complete sweep? E3.3: Which uniform estimates are needed on the actual neutral Wilson law?

## 2. Sweep contraction theorem (E3-S)

Let $H=L^2_0(\bar\pi)$ for a finite probability law, and let $R_1,\ldots,R_m$ be self-adjoint orthogonal conditional expectation projections onto complementary block sigma-algebras. Each preserves the mean. Assume approximate tensorization
$$\|f\|^2\le A\sum_{i=1}^m\|(I-R_i)f\|^2\quad(f\in H),$$
with $A>0$. Assume the undirected conflict graph has an edge when two projections may fail to commute, and maximum degree $d$. Let $S=R_m\cdots R_1$.

**Theorem.** For all $f\in H$,
$$\|Sf\|^2\le\frac{Ad^2}{1+Ad^2}\|f\|^2,$$
interpreting the right side as zero for $d=0$.

**Proof.** Set $f_0=f$, $f_i=R_i f_{i-1}$, and $\delta_i=\|f_i-f_{i-1}\|$. Orthogonality yields $\sum_i\delta_i^2=\|f\|^2-\|f_m\|^2$. For each $i$, $(I-R_i)f_i=0$. At any later commuting $j$, $(I-R_i)f_j=R_j(I-R_i)f_{j-1}$, so its norm does not increase. At any later conflicting $j$, the triangle inequality and contraction of $I-R_i$ bound the norm by its previous value plus $\delta_j$. Therefore
$$\|(I-R_i)f_m\|\le\sum_{j>i:j\sim i}\delta_j.$$
Cauchy-Schwarz bounds its square by $d\sum_{j>i:j\sim i}\delta_j^2$. Summing over $i$, each $j$ occurs at most $d$ times, so the total residual is at most $d^2\sum_j\delta_j^2$. Apply approximate tensorization to $f_m$ and rearrange. All constants are independent of $m$ if $A,d$ are uniform. The proof uses only projection identities and the stated assumptions. It is related to projection/detectability and Markov decomposition arguments; no novelty priority over that literature is claimed.

## 3. Physical-time comparison (E3-C)

Let the actual neutral compressed Wilson operator be $Q_{b,0}$. If for every centered $f$,
$$\langle f,(I-Q_{b,0})f\rangle\ge\kappa\langle f,(I-S^*S)f\rangle,$$
where $\kappa>0$ is uniform, then
$$B_0\ge\frac{\kappa}{1+Ad^2}.$$
Indeed $\langle f,(I-S^*S)f\rangle=\|f\|^2-\|Sf\|^2$. This compares an entire physical-time sweep, not a single randomly selected local block. For a product law, conditional expectations for different coordinates commute, and the full sweep sends any centered function to zero. By contrast the random single-coordinate update of the same product law has gap $1/m$, because a function of one coordinate is untouched with probability $1-1/m$.

## 4. Actual physical partition and missing estimates

As a candidate choose a fixed physical block side length $\ell>0$, group lattice links into blocks of diameter at most $\ell+O(a)$, include boundary link and gauge-invariant holonomy data as retained interface variables, and use conditional expectation onto complements in the exact neutral label law. For a finite-range product law this yields commuting separated updates. The ground-state marginal obtained from transfer is not known to have finite-range conditional dependencies, hence the physical construction does not establish a bounded exact conflict degree. If many distant projections fail to commute, a rigorous decaying commutator bound and altered sweep argument are needed. Also approximate tensorization cannot be deduced from geometry alone; the conditional law is interacting. The comparison between a conditional-expectation sweep and $Q_{b,0}$ must be proved, not inferred from identical invariant measures.

E3-W1: establish uniform approximate tensorization (or a replacement direct Poincare estimate). E3-W2: prove uniformly bounded conflict or a summable commutator generalization. E3-W3: establish physical form comparison. The theorem precisely separates these three independent requirements.

## Reproducibility

Run the shared exact rational tests with Python 3 and the Lean companion file using Lean 4.33.1. The tests are finite synthetic checks, not physical simulations or an interacting Wilson estimate. See the shared LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual statuses.

## References and scope

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf . The Millennium problem requires nontrivial continuum theory for every compact simple gauge group and a positive finite mass gap.
2. I. Manoharan, *Yang-Mills Wilson Spectral Research Program: Six L5A-L5F Preprints on Collective Affinity and Coercivity*, Zenodo, DOI https://doi.org/10.5281/zenodo.25704849 (2026). This paper extends the stated conditional route, not a previously proved uniform Wilson bound.
3. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, https://arxiv.org/abs/math/0503537 (2004).
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Communications in Mathematical Physics 31 (1973), 83-112; 42 (1975), 281-305.
5. S. Chatterjee, *The leading term of the Yang-Mills free energy*, Journal of Functional Analysis 271 (2016), 2944-3005, https://doi.org/10.1016/j.jfa.2016.04.032 . A free-energy asymptotic is not a uniform spectral estimate.

AI assistance: ChatGPT assisted mathematical development, writing, implementation and tests. Author supplied the research direction. No independent expert review or complete physical proof is claimed. CC BY 4.0 for the author-owned manuscript; code subject to repository terms. Exact compiler status is maintained in the separate audit; the mathematical arguments below are analytical, not all formalized in Lean.
