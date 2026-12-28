---
title: "Endpoint entropy cancellation via the twist posterior"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 28, 2026"
geometry: margin=0.78in
fontsize: 10pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---

**Research ID:** L5D3-W4 | **Version:** 0.1 | Research draft for author and mathematical review

**Status:** Finite-cutoff analytical results and conditional reductions. Uniform Wilson estimates and relativistic continuum construction remain open.


## Abstract
We identify an exact posterior relative entropy controlling the difference of path and bridge entropies of a finite Wilson transfer chain. A posterior-tail criterion is sufficient for uniform endpoint entropy, and a weaker good-event criterion is sufficient for uniform common overlap. A binary example separates these two conditions. The continuum-uniform Wilson estimate remains open.

## 1. Setting and objectives
Let $G=SU(N)$, $N\ge2$, and let a finite central group $Z$ of order $m\ge2$ act by gauge-compatible twists $R_z$ preserving the stationary law $\pi_a$. Fix physical time $t>0$, $b=\lceil t/a\rceil$, and the ground-state Wilson transfer Markov operator $P_a$. Set $Q(dx,dy)=\pi_a(dx)P_a^b(x,dy)$ and $Q_z=(1,R_z)_*Q$. Assume positive endpoint densities $p_z$ relative to the common invariant product reference $\nu$ (as in the strictly positive finite-cutoff chain). Define $\bar p=m^{-1}\sum_z p_z$, $\bar Q=\bar p\,d\nu$, and $w_g=p_g/(m\bar p)$. Use a right-action convention with $w^z_g=w_{gz}$.

1. Identify exactly the endpoint entropy after bridge cancellation.
2. Derive posterior tail, overlap and variance sufficient conditions.
3. Isolate the missing continuum-uniform Wilson bound.

## 2. Exact endpoint reduction
For path laws $M,N$ with endpoint laws $Q,Q_z$, disintegrate bridges $M_e,N_e$. The chain rule for relative entropy gives
$$D(M\Vert N)=D(Q\Vert Q_z)+\int D(M_e\Vert N_e)\,Q(de).$$
Indeed the density derivative factors into an endpoint ratio and a conditional bridge ratio; integrate their logarithms. When both path and bridge entropies are finite, the difference is precisely endpoint entropy. Subtraction of two infinite quantities is invalid.

**Theorem 1.** Equivariance and invariance give $D(Q_g\Vert Q_{gz})=D(Q\Vert Q_z)$ for each $g$. Averaging these identities and substituting densities yields
$$D(Q\Vert Q_z)=\int\sum_gw_g\log(w_g/w_{gz})\,d\bar Q.$$
The common overlap of all twisted endpoint laws is exactly
$$\mu=\int\min_g p_g\,d\nu=\mathbb E_{\bar Q}[m\min_g w_g].$$
Both are finite-cutoff identities; neither asserts cutoff-uniform estimates.

## 3. Sufficient uniform posterior bounds
**Theorem 2.** Set $J_a=\mathbb E_{\bar Q}[-\log(m\min_g w_g)]$. Since $\sum_g w_g\log w_g\le0$ and each permuted coordinate is at least $\min w$,
$$D(Q\Vert Q_z)\le\log m+J_a.$$
By the layer-cake formula,
$$J_a=\int_0^\infty\bar Q(m\min w<e^{-s})\,ds.$$
A uniform bound $\bar Q(m\min w<e^{-s})\le A e^{-\alpha s}$, $\alpha>0$, would imply $D(Q\Vert Q_z)\le\log m+A/\alpha$. Jensen also gives $\mu\ge e^{-J_a}$.

**Theorem 3.** A weaker sufficient condition is $\bar Q(m\min w\ge c)\ge\eta>0$, which implies $\mu\ge c\eta$. The posterior variance gives an alternative:
$$\mu\ge1-\sqrt{(m-1)\mathbb E_{\bar Q}\chi^2(w\Vert u)},\quad
\chi^2(w\Vert u)=m\sum_g(w_g-1/m)^2.$$
To prove this, put $d=1/m-\min w$. The other $m-1$ deviations sum to $d$; Cauchy–Schwarz gives $\chi^2\ge m^2d^2/(m-1)$. Average and apply Jensen. The bound is useful when its right side is positive. A positive uniform common component can feed the W3 charged-sector reduction only after checking the actual orbit averaging and physical normalization.

## 4. Counterexample
On a four-point space with two two-point twist orbits, let $\bar Q$ assign mass $1/4$ to each point. Take posterior $(1/2,1/2)$ on one orbit and $(1-\epsilon,\epsilon)$ and its swap on the other. Then $\mu=1/2+\epsilon$, while
$$D(Q\Vert Q_z)=\tfrac12(1-2\epsilon)\log((1-\epsilon)/\epsilon)\to\infty.$$
Thus uniform entropy is not necessary for uniform overlap. This is an exact finite equivariant example, not a Wilson counterexample.

## 5. Open conjecture W4-D and next steps
Prove a uniform integrable small-posterior tail at fixed physical time along continuum scaling $\beta(a)$ and the required volume regime. Alternatively prove a positive-measure common-overlap event and identify the relevant charged-sector energy comparison. Try revealing physical separators successively and bounding conditional likelihood ratios without exposing the whole microscopic cut. Finite posterior quantile experiments may calibrate the target but cannot prove uniformity. The precise uniform Wilson cancellation and charge-sector coverage remain open.

## References and provenance

- A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute millennium problem statement, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, "Confinement of quarks", Phys. Rev. D 10 (1974), 2445–2459, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and R. Schrader, "Axioms for Euclidean Green's functions II", Commun. Math. Phys. 42 (1975), 281–305, doi:10.1007/BF01608978.
- I. Manoharan, *Wilson W3 research program*, https://doi.org/10.5281/zenodo.25708119, predecessor conditional results.
- I. Manoharan, upstream spectral reductions, https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Independently authored supporting lemmas: MonMothma1ABY, PR 368505; EugeneDraitsev, PR 369410, same upstream repository. These are not proofs of the Wilson estimates here.

## AI assistance and verification scope
This mathematical investigation was drafted with substantial AI-assisted derivation, review, implementation and formalization under Ilakkuvaselvi Manoharan's research direction. Manuscript-specific human review and independent mathematical review are not yet recorded for W4. The analytical arguments are presented for scrutiny; discrete Lean certificates and exact finite tests are separate and do not certify the full analytical arguments. See LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual execution receipts. No solution of the Clay problem is claimed. No new DOI claimed.
