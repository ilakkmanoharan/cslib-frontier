---
title: "Constructing the time semigroup from lattice reflection forms: gap transfer and reconstruction obstructions"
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

**Research ID:** YM-ACTUAL-YM-55-W | **Version:** 1.0 | Independent Researcher

**Status:** Restricted analytical theorems and conditional reductions. The required four-dimensional weak-coupling mass gap and relativistic continuum existence remain open. Lean companions have a limited arithmetic scope; consult LEAN_AUDIT.md for actual kernel results.

## Abstract

We strengthen the earlier conditional gap-transfer statement by constructing the continuum Euclidean time-translation semigroup directly from compatible limiting lattice reflection forms and a continuity condition. We prove a positive spectral gap under uniform physical-time contraction and show why lattice reflection positivity and hypercubic covariance still do not imply relativistic reconstruction. A reflection-positive anisotropic Gaussian example separates these gates.

## 1. Problem and hypotheses

Let $a_n\to0$ along an admissible volume limit of finite Wilson lattices. Let $\mathcal A_+$ be a complex vector space of finite positive-time gauge-invariant test words, including 1, with formal Euclidean positive-time translations $\sigma_t$, $t\ge0$, preserving the space and satisfying $\sigma_s\sigma_t=\sigma_{s+t}$ and $\sigma_t1=1$. Each test word has a compatible lattice representative $F_n$. We state precisely the extra assumptions, not supplied by finite cutoffs:

- H1: a normalized limiting sesquilinear reflection form $K(F,G)=\lim_n\langle F_n,G_n\rangle_n$ exists for every pair, with $K(1,1)=1$, where the lattice reflection form is positive semidefinite and its quotient physical vectors are $[F_n]$.
- H2: for each $t\ge0$ and all pairs the shifted forms converge to $K(F,\sigma_t G)$ and consistent shifted norms converge to $K(\sigma_t F,\sigma_t F)$. In particular the shifted representatives match the action of positive self-adjoint lattice transfer powers $P_n^{k_n(t)}$, $a_n k_n(t)\to t$, in limiting pairings and limiting norms. The fractional-step discrepancy and possible time boundary errors must be controlled. (No uniform operator identification is assumed.)
- H3: $K(F,\sigma_t F)\to K(F,F)$ as $t\downarrow0$ for every $F$. This is a time continuity requirement, separate from existence of fixed-time limits.
- H4 (gap): there exist $\tau>0,q<1$ with $0\le q$ such that $\|P_n^{k_n(\tau)}|_{\Omega_n^\perp}\|\le q$. Centering of lattice words uses $\Omega_n=[1_n]$.
- H5 (nontriviality): some $F$ satisfies $K(F,F)-|K(1,F)|^2>0$.
- H6 (relativity): the full regularity/growth, Euclidean covariance, symmetry, reflection positivity and other appropriate Osterwalder–Schrader hypotheses for the specified observable family hold, including the identification of Yang–Mills dynamics rather than unrelated fields.

The first three concern time-semigroup construction, the next two gap and nontriviality, and H6 is needed separately for relativistic field reconstruction. These conditions are not asserted for the continuum Wilson trajectory.

## 2. Constructing the Hilbert space and the semigroup

By H1, $K$ is positive semidefinite; Cauchy–Schwarz follows from positivity of every two-vector Gram matrix. Quotient by the null space $\mathcal N=\{F:K(F,F)=0\}$ and complete to a Hilbert space $\mathcal H$. The vacuum vector is $\Omega=[1]$. Lattice contractions and H2 give
$$K(\sigma_t F,\sigma_t F)\le K(F,F).$$
Therefore $\sigma_t$ preserves null vectors and induces a contraction $T(t)$ on the dense quotient, extending uniquely to $\mathcal H$. The formal shift identities show the semigroup law and $T(0)=I$ by density. The limits of the lattice quadratic forms imply $T(t)$ is self-adjoint and positive for each $t$; this follows by polarization, with positivity inherited for all quotient vectors. H3 yields at the dense vectors
$$\|T(t)[F]-[F]\|^2\le2(K(F,F)-\operatorname{Re}K(F,\sigma_t F))\longrightarrow0.$$
Contraction and density extend this convergence to every Hilbert vector; the semigroup law gives strong continuity at all $t\ge0$. By the self-adjoint contraction semigroup theorem there is a positive self-adjoint generator $H$ with $T(t)=e^{-tH}$. The preservation of 1 gives $H\Omega=0$. This constructs time evolution without *assuming* a continuum Hamiltonian. Actual verification of H1–H3 for renormalized fields remains necessary.

## 3. Transfer of the mass-gap bound

For $F^0=F-K(1,F)1$, subtract the corresponding lattice vacuum coefficient. H1/H2 make squared norms, vacuum coefficients and shifted forms converge. H4 therefore yields $\langle [F^0],T(\tau)[F^0]\rangle\le q\|[F^0]\|^2$. Centered quotient words are dense in $\Omega^\perp$, so this extends to all centered vectors. For $0<q<1$, applying the spectral theorem to $H$,
$$\operatorname{spec}(H|_{\Omega^\perp})\subset[-\log(q)/\tau,\infty).$$
Indeed for energies below the claimed threshold by any positive $\delta$, their spectral projection would have form $\ge q e^{\tau\delta}$ times squared norm, contradiction. H5 ensures this centered space is nonzero. Strong continuity gives a nonzero finite-energy spectral projection (spectral projections of $[0,R]$ increase strongly to identity), and for a normalized centered vector its positive-time autocorrelation is strictly positive at every finite time. The vacuum is unique by the gap. If $q=0$, $T(\tau)$ vanishes on the centered subspace, impossible for a nonzero vector since $e^{-\tau H}$ is injective for a self-adjoint $H\ge0$; H4 with $q=0$ contradicts H5. Thus no degenerate infinite-mass solution is admitted.

If the uniform actual weak-coupling sector estimates from D3-W/E3-W and the predecessor's physical full-space comparison hold, H4 follows for some strictly subunit $q$. Strong-coupling fixed-$\beta$ results alone do not suffice: in E3-W, $\|P_n^{\lceil t/a_n\rceil}\|_{1^\perp}\le\rho^{\lceil t/a_n\rceil}\to0$ for each $t>0$. Any compatible centered nonzero finite-norm limit would then contradict strong continuity at zero. In this scaling, H3 or H5 must fail; this identifies the divergence of energy in unrescaled physical units.

## 4. Explicit relativistic obstruction

Consider a centered real stationary Gaussian field on $\mathbb R^4$ with covariance $C(x)=\prod_{\mu=0}^3 e^{-|x_\mu|}$. This is positive definite: each one-dimensional exponential is the Fourier transform of a positive Cauchy density, and products give a nonnegative product spectral measure. It is invariant under translations, coordinate permutations and sign flips (the hypercubic group). It is reflection positive in time: if $s,t>0$, $C((-s,\mathbf x)-(t,\mathbf y))=e^{-s}e^{-t}\prod_{j=1}^3e^{-|x_j-y_j|}$, a positive semidefinite kernel (a rank-one time factor times a positive spatial kernel). For the Gaussian polynomial algebra, Wick order the variables with respect to their within-half-space covariance. Reflection pairings of centered Wick monomials of different degrees vanish; equal-degree pairings are sums of products of the cross kernel, precisely positive inner products on symmetric tensor powers. Hence the full polynomial reflection form is positive. These statements also hold for smeared fields; Gaussian moments obey the expected distributional regularity.

However $C(r,0,0,0)=e^{-r}$ while $C(r/\sqrt2,r/\sqrt2,0,0)=e^{-\sqrt2 r}$ for $r>0$, despite equal Euclidean length. Full Euclidean covariance fails. This example is not Yang–Mills; it proves that hypercubic symmetry plus time reflection positivity cannot by themselves constitute the missing relativistic reconstruction theorem. Full OS covariance, growth, clustering and local field identifications must be supplied. We make no claim that a covariance identity alone proves the entire OS theorem.

## 5. Reconstruction roadmap and reproducibility

Prove convergence of the actual renormalized lattice words and translated words (H1–H2), establish uniform small-time continuity (H3) by a compatible energy or modulus estimate, prove a physical-duration subunit bound (H4), and identify a nonvacuum correlation (H5). Then check full Euclidean rotation covariance and the precise OS axioms and growth condition for a chosen reconstruction theorem (H6), with rigorous Yang–Mills field identities in the ordered infinite-volume continuum limit for every compact simple group. Exact tests check finite Gram matrix positivity, contractivity/null and spectral-band scalar implications, the equality of squared radii under rational rotations with different L1 radii, and a finite-energy toy countermodel. The companion Lean statements are discrete proof obligations, not a formalization of full QFT.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459, https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292, https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471, https://doi.org/10.1016/0003-4916(78)90039-8. Strong-coupling confinement and lattice positivity precede this note.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, 2014, https://arxiv.org/abs/1308.4117.
6. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. The corrected reconstruction theorem has growth hypotheses; a single positive Gram form is not enough.
7. I. Manoharan, *Yang–Mills Wilson Spectral Research Program: Six L5A–L5F Preprints*, https://doi.org/10.5281/zenodo.25704849; parent research archive https://github.com/ilakkmanoharan/ilak-conjectures/tree/ae8a01cd188578ee3244549926d9a43dce006e94/research/ym-uniform-continuum-20261227.

**Authorship and status.** Ilakkuvaselvi Manoharan supplied the research program, objectives and conceptual direction; ChatGPT assisted literature retrieval, mathematical derivation, implementation, checking and writing. Independent expert and author review of the new derivations remains pending. These are research notes with explicit restricted theorems and conditional gates, not a claim of novelty priority or solution of the mass-gap problem. Manuscript CC BY 4.0 where the author holds rights; repository code terms apply to code. Exact compiler outcomes and artifact hashes are in the accompanying audit, not inferred from source presence.
