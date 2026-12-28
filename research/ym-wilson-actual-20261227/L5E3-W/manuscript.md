---
title: "Explicit Wilson Gibbs influences, variance factorization and strong-coupling transfer bounds"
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

**Research ID:** YM-ACTUAL-L5E3-W | **Version:** 1.0 | Independent Researcher

**Status:** Restricted analytical theorems and conditional reductions. The required four-dimensional weak-coupling mass gap and relativistic continuum existence remain open. Lean companions have a limited arithmetic scope; consult LEAN_AUDIT.md for actual kernel results.

## Abstract

We derive an explicit Dobrushin influence bound for the four-dimensional Wilson plaquette law, prove a uniform variance factorization at small beta and use conditional temporal decorrelation to obtain a physical transfer estimate at strong coupling. The argument controls the actual Wilson measure, not an artificial product law. It explains the failure of this elementary local bound at weak coupling and formulates the missing block-influence criterion.

## 1. Definition and objectives

Let $G$ and $s$ be as in L5D3-W, and let $\Lambda$ be a finite periodic rectangular four-dimensional lattice with at least three sites per direction. Count each oriented positive link once; denote their number by $M$ and the set of positively oriented plaquettes by $\mathcal P$. The Gibbs law is
$$d\mu_\beta(U)=Z_\beta^{-1}\exp(\beta\sum_{p\in\mathcal P}s(U_p))\prod_e dU_e.$$
This exponent is equivalent to the nonnegative Wilson action after subtracting a constant. Let $R_i$ replace link $i$ by its conditional Gibbs law given all other links, as an orthogonal conditional-expectation projection on $L^2(\mu_\beta)$.

Objectives W-E1: uniform approximate variance tensorization for the actual law; W-E2: control physical-time transfer; W-E3: determine conditions enabling extension beyond strong coupling. The argument below proves W-E1/W-E2 in the explicit regime $18\beta<1$, not at the continuum running coupling. It is an elementary explicit specialization of classical Dobrushin strong-coupling methods; no priority claim.

## 2. Explicit influence estimate

Write $n_{ij}$ for the number of plaquettes containing both distinct links $i,j$. If two environments differ only at link $j$, the log-density perturbation $h(v)$ of the conditional distribution for link $i$ has oscillation at most $4\beta n_{ij}$ (each affected plaquette term lies in $[-1,1]$). The interpolation $d\nu_t\propto e^{t h}d\nu_0$ satisfies
$$\frac{d}{dt}\nu_t(A)=\operatorname{Cov}_{\nu_t}(1_A,h),\quad
|\operatorname{Cov}_{\nu_t}(1_A,h)|\le\operatorname{osc}(h)\nu_t(A)(1-\nu_t(A))\le\operatorname{osc}(h)/4.$$
Here the middle inequality follows by writing the covariance as $\nu_t(A)(1-\nu_t(A))$ times the difference of the two conditional means of $h$. Integrating over $t\in[0,1]$ gives $d_{TV}(\nu_0,\nu_1)\le\beta n_{ij}$. This estimate works for a compact continuous gauge group and normalized Haar conditionals, without gauge fixing. Let $C_{ij}=\beta n_{ij}$ for distinct links and $C_{ii}=0$. Every link belongs to six plaquettes, each containing three other distinct links; the sum of shared multiplicities is 18. Symmetry of $n_{ij}$ gives both row and column sums at most
$$\rho_0=18\beta.$$
The submatrix for arbitrary fixed boundary links has the same bound. Write $\rho=\rho_0$ for $0\le\rho<1$.

## 3. Variance tensorization in the actual Gibbs law

Set $R=M^{-1}\sum_i R_i$, the random-link heat-bath operator. It is a positive self-adjoint stationary contraction. Use maximal-coupling heat-bath updates with the same uniformly sampled link. For any two inputs, telescoping single-coordinate changes bounds the probability of new mismatch at the updated link $i$ by $\sum_j C_{ij}1_{U_j\ne V_j}$. With Hamming distance $d_H$, the unconditional expected distance after one step is consequently at most
$$\left(1-\frac{1-\rho}{M}\right)d_H.$$
Iterating and using a stationary second input gives for bounded centered $f$, $|R^n f(U)|\le2\|f\|_\infty M r^n$ with $r=1-(1-\rho)/M$. Thus $|\langle f,R^nf\rangle|\le2M\|f\|_\infty^2 r^n$. The spectral theorem for the positive contraction implies the spectral measure of every bounded centered $f$ is supported in $[0,r]$: mass above $r+\delta$ would contradict this inequality as $n\to\infty$. Bounded centered functions are dense, so $\|R|_{1^\perp}\|\le r$. Therefore
$$\operatorname{Var}_{\mu_\beta}(f)\le\frac1{1-18\beta}\sum_i \mathbb E_{\mu_\beta}[\operatorname{Var}(f\mid U_{\ne i})].$$
The result holds with arbitrary fixed boundary links; the assumption is $18\beta<1$.

The transfer ground-state slice law $\pi=h^2\lambda$ is the infinite periodic temporal-length limit of the marginal of the spatial slice. For a function of the slice alone, all terms for exterior links vanish; conditioning on the entire complement of a link can only decrease expected conditional variance relative to conditioning just on the other slice links. It follows at finite temporal length that the same tensorization inequality holds for the slice marginal, and then for $\pi$. To justify this last limit for bounded functions, the strictly positive compact continuous transfer has a simple top eigenvalue and strictly smaller remaining eigenvalues in modulus. The normalized temporal periodic marginal converges in total variation with uniformly convergent density (use $T$ Hilbert–Schmidt, the eigen-expansion for $T^{N-2}$ and bounded $L^2$ kernel rows). The inequality passes under this uniform convergence: expected conditional variance is the infimum of $\mathbb E|f-g(U_{\ne i})|^2$ over bounded predictors (clamp to the range of bounded $f$, or separately clamp real and imaginary parts), hence converges uniformly under total variation. Bounded functions are dense, and conditional projections are contractions. This is a result for the ground slice measure, not a claim that the latter is finite-range.

## 4. Time-transfer decay without a randomized one-block loss

Fix one temporal slice of spatial links, with values $x$ versus $x'$. In a periodic temporal box of length $N>2t$, condition the Gibbs measures on these two values. Couple heat-bath dynamics on the remaining links as above, starting each marginal in its stationary conditional Gibbs law. Let $p_i^{(n)}$ be mismatch probabilities after $n$ random link updates among $M'$ unfixed links. With $C'$ the submatrix and $b_i=\sum_{j\text{ fixed}} C_{ij}1_{x_j\ne x'_j}$,
$$p^{(n+1)}\le ((1-1/M')I+C'/M')p^{(n)}+b/M'.$$
The matrix on the right has row sum at most $1-(1-\rho)/M'$. Iteration gives a bound in the limit by $\sum_{k\ge0}(C')^k b$. Coupled marginals stay stationary; the bound holds for expectation differences by the coupling inequality. Every path from a spatial link at time $t$ to a fixed spatial link at time zero has at least $t$ shared-plaquette adjacency steps, since each such step changes the base time coordinate by at most one on the temporal circle. The contribution at a given path length $k$ is at most $\rho^k$ by the row bound. Hence every target-link mismatch bound is at most $\rho^t/(1-\rho)$. For bounded $f$ of a spatial slice with $M_s$ links,
$$\operatorname{osc}_{x}\mathbb E[f(U_t)\mid U_0=x]\le 2\|f\|_\infty M_s\rho^t/(1-\rho).$$
For complex functions interpret oscillation as maximum difference of expectations. This is uniform in temporal length; taking $N\to\infty$ at fixed spatial volume gives the ground-state transfer covariance bound
$$|\langle f,P^t f\rangle_\pi|\le 2\|f\|_\infty^2 M_s\rho^t/(1-\rho)$$
for bounded centered physical $f$. The prefactor can grow with spatial volume; the exponential rate need not. By the same spectral-band contradiction and density argument as Section 3, for every spatial volume
$$\|P|_{1^\perp}\|\le\rho,\qquad \langle f,(I-P^b)f\rangle_\pi\ge(1-\rho^b)\|f\|^2.$$
For $\beta=0$, the transfer resamples uniform links, and the conclusion follows directly. Neutral restrictions and center-equivariant compressions inherit this inequality. This elementary strong-coupling result gives a scale-independent physical-duration bound when $\beta$ stays strictly below $1/18$ (not the desired continuum trajectory). For any product $S$ of conditional projections, $I-S^*S\le I$, so physical form comparison holds with $\kappa=1-\rho^b$; no claim of exact conflict locality for the ground marginal is needed here.

## 5. Weak-coupling block program

For local conditional laws on the full four-dimensional Gibbs lattice, updates on disjoint blocks with no common interaction commute: conditional on the complement, their conditional joint law factors. On the slice marginal this exact locality does not follow; exterior integrations can couple distant variables. A future sufficient criterion is a symmetric weighted block-influence matrix with row/column norm strictly below one, on physical blocks of side $\ell$ (including gauge-compatible boundary observables), plus a uniform temporal distance in block units and comparison between full-block covariances and the ground-transfer correlation. The coupling proof would then replace $\rho^t$ by $\rho_{\ell}^{\lfloor t a/\ell\rfloor}$ where supported block paths have the stated geometric range. For fixed $\ell$ choose $\tau\ge\ell$; a uniform block rate would transfer to a mass bound after reconstruction. Exact conflict graph degree for the marginal and the original E3 sweep comparison remain open outside strong coupling. The elementary estimate grows as $18\beta(a)$; it cannot certify the weak-coupling regime.

## 6. Reproducibility

Exact finite tests count shared-link plaquette incidence on small four-dimensional periodic lattices, including row/column bounds, and test rational matrix comparison and gap/power arithmetic. No numerical continuum bound or interacting SU(N) simulation is claimed. Companion Lean declarations check finite sums and scalar certificates, not the full measure coupling and spectral argument. W-E4: derive a genuinely uniform physical-block influence estimate, potentially via screened boundary conditions or renormalization, and validate absence of hidden long-range gauge dependencies.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459, https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292, https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471, https://doi.org/10.1016/0003-4916(78)90039-8. Strong-coupling confinement and lattice positivity precede this note.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, 2014, https://arxiv.org/abs/1308.4117.
6. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. The corrected reconstruction theorem has growth hypotheses; a single positive Gram form is not enough.
7. I. Manoharan, *Yang–Mills Wilson Spectral Research Program: Six L5A–L5F Preprints*, https://doi.org/10.5281/zenodo.25704849; parent research archive https://github.com/ilakkmanoharan/ilak-conjectures/tree/ae8a01cd188578ee3244549926d9a43dce006e94/research/ym-uniform-continuum-20261227.

**Authorship and status.** Ilakkuvaselvi Manoharan supplied the research program, objectives and conceptual direction; ChatGPT assisted literature retrieval, mathematical derivation, implementation, checking and writing. Independent expert and author review of the new derivations remains pending. These are research notes with explicit restricted theorems and conditional gates, not a claim of novelty priority or solution of the mass-gap problem. Manuscript CC BY 4.0 where the author holds rights; repository code terms apply to code. Exact compiler outcomes and artifact hashes are in the accompanying audit, not inferred from source presence.
