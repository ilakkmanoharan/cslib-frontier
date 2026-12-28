---
title: "Local Wilson score cancellation and dynamical rotation defects"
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

**Research ID:** YM-55-W4 | **Version:** 0.1 | Research draft for author and mathematical review

**Status:** Finite-cutoff analytical results and conditional reductions. Uniform Wilson estimates and relativistic continuum construction remain open.


## Abstract
A local Wilson link-score identity yields an $L^2$ cancellation estimate under the interacting measure, requiring no independence. A rotation-matching hypothesis then suffices for a distributional rotation-defect estimate. Actual rotation matching and the continuum reconstruction remain open.

## 1. Gauge-link setting
On a finite four-dimensional box or torus take independent link coordinates $U_e\in SU(N)$, product normalized Haar reference, Wilson density $Z^{-1}e^{\beta\mathcal A}$ and $\mathcal A=\sum_p\operatorname{ReTr}(U_p)/N$. Let $D_{e,k}$ differentiate by left multiplication along an orthonormal Lie-algebra basis. For smooth local bounded coefficient fields $\phi_{e,k}$ define
$$B_e=\sum_k(D_{e,k}\phi_{e,k}+\beta\phi_{e,k}D_{e,k}\mathcal A).$$
The coefficients should transform equivariantly for a gauge-invariant contracted differential operator and score. The identities below apply before that restriction. Objectives: conditional cancellation, local score bound, dynamical rotation matching and reconstruction.

## 2. Exact Wilson integration by parts
**Theorem 1.** Conditional on all links except $e$, $B_e$ has mean zero. For smooth $F$,
$$\mathbb E\sum_k\phi_{e,k}D_{e,k}F=-\mathbb E[FB_e].$$
Proof: Haar invariance makes the integral of $D_{e,k}(F\phi_{e,k}e^{\beta\mathcal A})$ vanish. Divide by positive conditional normalization, sum over $k$, and take $F=1$ for centering. Only plaquettes touching the link enter the action derivative.

## 3. Local score theorem
Assume each $B_e$ depends on a fixed-radius neighborhood. Join distinct indices $e,f$ if either score depends on the other's link, with maximum graph degree $d_*$. For nonadjacent scores conditional centering gives $\mathbb E B_eB_f=0$ (condition away the $e$ link). For deterministic real weights $c_e$,
$$\|\sum_ec_eB_e\|_2^2\le(d_*+1)\sum_ec_e^2\|B_e\|_2^2.$$
Expand the square and apply Cauchy–Schwarz and $2|uv|\le u^2+v^2$ to each graph edge; bounded degree gives the sum. The measure is interacting, not independent. At fixed $N$, uniform bounds on $\phi$ and its first link derivatives give $\|B_e\|_2\le C(1+\beta)$ since incident plaquette counts and derivatives are bounded. On a fixed physical support with at most $C_2 a^{-4}$ links and $|c_e|\le C_1 a^4$, the bound implies
$$\|\sum_ec_e B_e\|_2=O(a^2(1+\beta)).$$
This vanishes if $a^2\beta(a)\to0$. Boundary and uniform support conditions are essential.

## 4. Conditional rotation-defect theorem
Let $S_{a,n}(\psi)=\mathbb EF_{a,n}(\psi)$ be the lattice correlation functional linear in its test argument, and assume $|S_{a,n}(\psi)|\le C_np_N(\psi)$ for a uniform Schwartz seminorm. For rotation generator $L$ (including tensor action as applicable), the centered finite-difference approximation $L^a$ satisfies $p_N((L-L^a)\psi)\le C_{\psi}a^2$ by Taylor on smooth compact support, or on Schwartz tests with weighted derivative control.

Assume gauge-compatible coefficients as in Section 3 satisfy the actual matching premise
$$|\mathbb E[F_{a,n}(L^a\psi)-\sum_{e,k}c_e\phi_{e,k}D_{e,k}F_{a,n}(\psi)]|\le\eta_a(\psi)\to0,$$
and $\|F_{a,n}(\psi)\|_2\le M_\psi$. Add and subtract the finite-difference derivative, apply the seminorm bound, integration by parts, Cauchy–Schwarz and the local score theorem:
$$|S_{a,n}(L\psi)|\le C_{n,\psi}a^2+\eta_a(\psi)+M_\psi O(a^2(1+\beta)).$$
Thus a distributional limit annihilates each rotation generator. Along one-parameter rotation subgroups on a rotation-stable test domain the derivative is zero; these generate connected $SO(4)$, yielding rotational covariance. Reflections and translations need their own compatibility. The matching premise is not implied by link Ward identities or hypercubic symmetry.

## 5. Conditional Osterwalder–Schrader reconstruction and spectral transfer
Apply the relevant OS theorem only after constructing a compatible nontrivial Euclidean-invariant family satisfying reflection positivity, regularity and growth (including corrected OS II requirements), symmetry and clustering/vacuum uniqueness where needed. Positive-time product limits and identification with the Yang–Mills theory must be justified. Assume a dense continuum centered physical domain with compatible quotient norms and time matrix elements, a strongly continuous positive self-adjoint semigroup, and uniform cutoff bounds
$$|\langle f_a,P_a^{\lfloor t/a\rfloor}g_a\rangle|\le e^{-mt}\|f_a\|\|g_a\|.$$
Passing to the limit and extending by density yields $\|e^{-tH}|_{\Omega^\perp}\|\le e^{-mt}$. Spectral calculus then places the physical vacuum-complement spectrum in $[m,\infty)$. This is conditional, not a proof of the physical gap.

## 6. Open hypotheses W4-55
W4-55A: derive the gauge-compatible coordinate-rotation matching premise and uniform coefficient, support and observable bounds from actual Wilson dynamics. W4-55B: prove full distributional convergence and OS reconstruction, nontriviality and complete physical-domain identification with the gap, including infinite volume. The exact link-score theorem is a finite-cutoff result; no full continuum theorem has been established.

## References and provenance

- A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute millennium problem statement, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, "Confinement of quarks", Phys. Rev. D 10 (1974), 2445–2459, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and R. Schrader, "Axioms for Euclidean Green's functions II", Commun. Math. Phys. 42 (1975), 281–305, doi:10.1007/BF01608978.
- I. Manoharan, *Wilson W3 research program*, https://doi.org/10.5281/zenodo.25708119, predecessor conditional results.
- I. Manoharan, upstream spectral reductions, https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Independently authored supporting lemmas: MonMothma1ABY, PR 368505; EugeneDraitsev, PR 369410, same upstream repository. These are not proofs of the Wilson estimates here.

## AI assistance and verification scope
This mathematical investigation was drafted with substantial AI-assisted derivation, review, implementation and formalization under Ilakkuvaselvi Manoharan's research direction. Manuscript-specific human review and independent mathematical review are not yet recorded for W4. The analytical arguments are presented for scrutiny; discrete Lean certificates and exact finite tests are separate and do not certify the full analytical arguments. See LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual execution receipts. No solution of the Clay problem is claimed. No new DOI claimed.
