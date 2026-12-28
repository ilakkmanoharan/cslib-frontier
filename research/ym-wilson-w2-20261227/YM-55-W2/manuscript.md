---
title: "Dense-rotation testing and spectral gap transfer in relativistic reconstruction"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 27, 2026"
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

**Research ID:** YM-55-W2 | **Version:** 1.0 | Independent research

**Status:** Restricted analytical theorems and conditional reductions; four-dimensional Yang–Mills existence and mass gap remain open.

## Abstract

A dense-generator criterion yields continuous Euclidean rotations under distributional convergence. Positive reflected Gram forms and physical-time gap bounds pass under explicit compatibility conditions. Rotational defects, corrected reconstruction growth conditions, continuum existence and spectral survival are open for the actual Wilson sequence.

## 1. Setup and objectives

Let $S_{a,n}$ denote Euclidean Schwinger distributions for gauge-invariant observables embedded in $\mathcal S'((\mathbb R^4)^n)$. For scalar tests use $\rho(R)\varphi(x_1,\ldots,x_n)=\varphi(R^{-1}x_1,\ldots,R^{-1}x_n)$; tensor tests require specified representation action. A genuine distributional embedding is assumed, not merely grid point evaluation. Finite hypercubic invariance alone is not continuous rotations.

1. 55-W2.1: reduce continuous rotations to finitely many irrational-angle generator defects.
2. 55-W2.2: transfer positivity and physical-time gap under compatible reconstruction.
3. 55-W2.3 (open): prove actual Wilson defects and all reconstruction hypotheses and nontriviality.

## 2. Dense rotations

Take $\theta/\pi$ irrational and rotations $R_{ij}(\theta)$ in each of six coordinate planes, and inverses. The closure of each powers subgroup is its full plane rotation circle by density of irrational multiples modulo one. Every $SO(4)$ element is a finite product of plane rotations: successively eliminate subdiagonal entries of an orthogonal matrix, and realize determinant-one diagonal signs with plane rotations of $\pi$. Thus the generators produce a dense subgroup.

Assume $S_{a,n}\to S_n$ on every Schwartz test, and for every test $\varphi$ and generator $g$, $S_{a,n}(\rho(g)\varphi)-S_{a,n}(\varphi)\to0$. The limit is invariant under generators and inverses, hence all finite words. For $R$ in the closure choose words $w_j\to R$. The action on Schwartz space is continuous (chain rule, orthogonality, decay and one extra derivative of a fixed test). Thus $\rho(w_j)\varphi\to\rho(R)\varphi$ in all seminorms, and continuity of $S_n$ proves its invariance. Reflections or full $O(4)$ can separately be included if needed.

Quantitative form: choose invariant seminorm $p_N$ using Euclidean norms of derivative tensors and radial weights $(1+|x|)^N$ on the product space. Suppose $|S_{a,n}(\psi)|\le M p_N(\psi)$ and generator defects are bounded by $\epsilon_a p_N(\psi)$ uniformly in tests. Telescoping words of length $\ell$ yields defect at most $\ell\epsilon_a p_N(\varphi)$. A short path between nearby rotations and the mean value theorem give
$$p_N(\rho(w)\varphi-\rho(R)\varphi)\le C_N d(w,R)p_{N+2}(\varphi),$$
since the infinitesimal action differentiates with a linear coefficient, requiring one derivative and radial weight. Hence total defect is bounded by $\ell\epsilon_a p_N(\varphi)+MC_Nd(w,R)p_{N+2}(\varphi)$. For fixed target and tolerance pick a finite word first, then take $a\to0$. Density alone supplies no polynomial rate or actual Wilson defect bounds.

## 3. Reflected positivity and gap transfer

For positive-time polynomial tests $A_i$, assume compatible lattice discretizations and convergence of all reflected pair correlations. At each cutoff $\sum_{ij}\bar c_i c_j\langle\Theta A_{i,a}A_{j,a}\rangle_a\ge0$ by reflection positivity. Finite sums converge, giving positivity of the continuum Gram form. This does not by itself give a continuous time group, local fields or relativistic vacuum theory.

Assume centered test vectors dense in continuum vacuum complement, centered cutoff analogues with convergent norms and fixed-time matrix elements, and a compatible reconstructed strongly continuous self-adjoint contraction semigroup $e^{-tH}$ with $H\ge0$ and invariant vacuum. If $b_a a\to\tau>0$ and uniform $0<q<1$ gives $\langle f_a,P_a^{b_a}f_a\rangle\le q\|f_a\|^2$ for all centered vectors, the limit gives the same bound for $e^{-\tau H}$ on the dense centered space, hence by continuity on its closure. The spectral theorem excludes any positive spectral projection in $[0,-\log(q)/\tau-\epsilon]$ on vacuum complement, since its expectation would exceed $q$ times norm squared. Therefore
$$\operatorname{spec}H|_{\Omega^\perp}\subset[-\log(q)/\tau,\infty).$$
A nonzero complement establishes nontriviality only if identified with the required physical theory; the estimate requires all centered sectors or a valid exhaustive orthogonal assembly, not one mode.

## 4. Unresolved assumptions and reproducibility

Corrected OS reconstruction needs full Euclidean covariance including translations, reflection positivity, symmetry/locality-compatible Schwinger functions, regularity and growth conditions of the chosen theorem, appropriate clustering/vacuum uniqueness, nontriviality and identification of gauge-invariant fields. Volume and cutoff limits require control. Uniform physical spectral bound and six actual Wilson generator defects are open. Exact tests check telescoping and finite positive semigroup examples. Lean checks discrete word budgets, not reconstruction or QFT. The Yang–Mills existence and mass gap problem remains open.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459. https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292. https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471. https://doi.org/10.1016/0003-4916(78)90039-8.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. Corrected reconstruction requires more than reflection positivity.
6. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, https://arxiv.org/abs/1308.4117.
7. I. Manoharan, predecessor Wilson research series, https://doi.org/10.5281/zenodo.25706511. The preceding finite-cutoff results are not uniform weak-coupling estimates.

**Disclosure:** Ilakkuvaselvi Manoharan supplied the research agenda, conceptual direction and objectives. ChatGPT assisted derivations, implementation, checking, drafting and literature synthesis. Independent expert and author review of these new derivations is pending. The restricted theorems are mathematical arguments, not novelty or priority claims. The accompanying Lean files concern discrete supporting statements only, not the full analytic results; refer to LEAN_AUDIT.md for actual compiler and axiom audit. CC BY 4.0 proposed for author-owned manuscript content, subject to venue requirements; code retains applicable repository terms.
