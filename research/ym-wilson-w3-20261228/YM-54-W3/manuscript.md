---
title: "Smeared Wilson plaquette observables, cumulant bounds and nonzero witnesses"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 28, 2026"
geometry: margin=0.76in
fontsize: 10pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---

**Research ID:** YM-54-W3 | **Version:** 1.0 | Independent research

**Status:** Finite-cutoff analytical results and conditional reductions; no uniform Wilson gap or four-dimensional continuum construction claimed.

## Abstract

We construct a centered smeared observable directly from Wilson plaquettes at sparse sites and prove a finite-cutoff lower variance bound by conditioning on separated links. We give an exact scaled cumulant criterion for uniform higher moments, and a one-step physical-energy criterion sufficient for a positive time-separated spectral witness. The cutoff-dependent renormalization, summability and energy inputs needed for a nonzero continuum limit are not established.

## 1. Construction and objectives

Use the four-dimensional finite periodic Wilson law with periods multiples of three, at least six, and nontrivial compact connected simple Lie group $G$. Let $s(g)$ be the normalized real trace of a faithful unitary representation, $B_{x}=1-s(U_{p(x)})$, where $p(x)$ is the positively oriented $(1,2)$ plaquette anchored at $x$. Write $\widehat B_x=B_x-\mathbb E B_x$. Let $d=4$, or $d=3$ for a spatial time slice. Choose a subgrid of spacing $\ell=3a$ in the $d$ coordinates, with compactly supported smooth real test $f$ in a fundamental box. Define
$$X_a(f)=\ell^d Z_a\sum_{x\in\ell\mathbb Z^d}f(x)\widehat B_x,$$
where $Z_a$ is a deterministic real normalization to be chosen. All sums in finite volume are over subgrid sites in the fundamental box; for torus tests use periodic tests. Centering is with respect to the specified law. This is an honest gauge-invariant smeared variable at cutoff; the subgrid quadrature converges for smooth deterministic integrands, but that is not a proof of a continuum field. The choice of orientation is intentional: for a scalar rotational target one can instead average the four plaquettes incident to the site in each coordinate plane (clover), but the variance proof below applies to the stated sparse single-orientation observable, not automatically to the clover sum.

1. 54.1: derive an explicit finite lower variance bound on a whole smearing.
2. 54.2: reduce uniform even moments to scaled connected cumulant summability.
3. 54.3: reduce the positive physical-time witness to normalized energy and variance bounds.

## 2. Sparse-link variance theorem

Let $I$ be the contributing subgrid sites and choose the positively oriented direction-1 link at each $x\in I$. Distinct chosen links belong to no common geometric plaquette: two parallel links in the same plaquette have transverse separation exactly one lattice spacing, while distinct subgrid sites differ by at least three in some coordinate, including across periodic seams. Each observable plaquette contains exactly its own chosen link. Conditional on all other links, these selected links are independent because no action plaquette touches more than one of them. Each conditional link density relative to Haar is bounded below by $e^{-12\beta}$: a four-dimensional link touches six plaquettes, each trace in $[-1,1]$, and the normalizer is between $e^{-6\beta}$ and $e^{6\beta}$.

Given the remaining links, the selected plaquette holonomy is a Haar-preserving left/right transform of its chosen link (or inverse). Haar variance $\sigma_G^2=\operatorname{Var}_{\rm Haar}(s)>0$ by nontriviality, faithfulness, continuity and full Haar support. Taking the infimum over constants in the squared deviation therefore gives conditional variance at least $e^{-12\beta}\sigma_G^2$. Conditional independence makes variances additive, even for signed weights. Total variance yields
$$\boxed{\operatorname{Var}X_a(f)\ge
 e^{-12\beta}\sigma_G^2 Z_a^2\ell^{2d}\sum_x f(x)^2.}$$
Thus the smearing is not identically constant whenever $Z_a\ne0$ and a sampled weight is nonzero. At fixed spatial cutoff, the spatial slice bound passes to the ground-state marginal by the positive transfer infinite-time limit for these bounded continuous observables. The lower bound is of order $e^{-12\beta}Z_a^2\ell^d$ for fixed smooth nonzero test; it deteriorates without an appropriate normalization and does not imply any uniform upper moments for that normalization.

## 3. Scaled cumulant criterion

For a finite law write $\kappa_k(x_1,\ldots,x_k)$ for the joint cumulant of the centered plaquette variables, defined by the moment-partition formula. Let
$$K_{k,a}=\sup_{x_1}\sum_{x_2,\ldots,x_k}|\kappa_k(x_1,\ldots,x_k)|.$$
The sums are over the sampled lattice (or a larger grid for a stronger bound). Multilinearity and the triangle inequality yield, for $k\ge2$,
$$|\kappa_k(X_a(f))|\le \ell^{d(k-1)}|Z_a|^k K_{k,a}
 \|f\|_{1,\ell}\|f\|_\infty^{k-1},$$
where $\|f\|_{1,\ell}=\ell^d\sum_x|f(x)|$. Define the scaled summability hypothesis
$$\sup_{a,V}\ell^{d(k-1)}|Z_a|^kK_{k,a}\le M_k<\infty.$$
For each $k=2,\ldots,2r$ satisfying it, the moment-cumulant identity gives a uniform $2r$th absolute moment: since $\kappa_1=0$, only set partitions without singleton blocks contribute,
$$\mathbb E|X_a(f)|^{2r}
\le\sum_{\mathcal P:\,|B|\ge2}\prod_{B\in\mathcal P}
 M_{|B|}\|f\|_{1,\ell}\|f\|_\infty^{|B|-1}.$$
For example the fourth moment has bound $M_4 \|f\|_{1,\ell}\|f\|_\infty^3+3M_2^2\|f\|_{1,\ell}^2\|f\|_\infty^2$. Mixed moments follow by the same multilinearity or polarization/Hölder. This is a sufficient criterion on the actual Wilson connected correlations, not their derivation. For test functions with fixed compact support or Schwartz decay, the norms on the right are uniformly bounded for small $\ell$; on increasing volumes this requires compatible embeddings.

Uniform second moments make every finite vector of tests tight. A diagonal subsequence on a countable dense rational linear family, with uniform second-moment control on differences, gives consistent finite-dimensional limits. Fourth moments give uniform integrability of products, so connected correlations pass on that subsequence. This does not yet prove a random tempered distribution, the all-order linear-growth hypothesis, or uniqueness of the sequence; such compactness and regularity require separate proof.

## 4. Physical-time nonzero witness

For $d=3$ let $F_a=X_a(f)$ in the spatial ground marginal and $v_a=\|F_a\|^2>0$. Suppose one proves $v_a\ge v_*>0$ and
$$\langle F_a,(I-P_a)F_a\rangle\le M a\,v_a$$
with $M<\infty$ uniform and $a$ sufficiently small. The normalized spectral measure of the positive transfer $P_a$ has average eigenvalue at least $1-Ma$. Jensen for the power $n\ge1$ gives
$$\langle F_a,P_a^nF_a\rangle\ge v_a(1-Ma)^n.$$
At $n=\lceil t/a\rceil$, $\liminf\langle F_a,P_a^nF_a\rangle\ge v_*e^{-Mt}>0$. A positive temporal smearing supported in a fixed compact interval of positive separations retains a positive lower bound if the cutoff discretizations and covariance limits agree (the bound is uniform over that interval). Together with the scaled cumulant hypotheses even just through order four and joint finite-test convergence, this gives a nonzero limiting connected physical-time witness. The energy condition is an upper bound on one mode, not the lower bound on all modes needed for a mass gap. It and the uniform variance bound are open for the actual renormalized Wilson variables.

## 5. Next obligations

54-W3-H1: identify a justified renormalization $Z_a$ and symmetry-compatible smearings with uniform lower variance. 54-W3-H2: prove scaled connected cumulant bounds with growth sufficient for corrected OS reconstruction, not merely finite test sequences. 54-W3-H3: prove a bounded physical energy for a nonzero mode and compatible time smearing. Exact tests check sparse geometry, elementary cumulant identities and integer-scaled energy estimates; no claimed Monte Carlo or actual continuum limit.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445--2459. https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283--292. https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471. https://doi.org/10.1016/0003-4916(78)90039-8.
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions*, Commun. Math. Phys. 31 (1973), 83--112; II, 42 (1975), 281--305.
5. A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute. https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
6. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, https://arxiv.org/abs/1308.4117.
7. I. Manoharan, *Wilson W2 research series*, https://doi.org/10.5281/zenodo.25707413.

**Disclosure:** Ilakkuvaselvi Manoharan supplied the research agenda, conceptual directions and objectives. ChatGPT assisted mathematical derivation, code, tests, drafting and literature synthesis. Independent expert review remains pending. These are supporting mathematical arguments and conditional research notes, not claims of priority or of solving Yang--Mills. Consult LEAN_AUDIT.md for actual formal verification status. The full analytic proofs are not Lean-formalized. CC BY 4.0 proposed for eligible author-owned manuscripts, subject to venue policy; software retains applicable repository terms.
