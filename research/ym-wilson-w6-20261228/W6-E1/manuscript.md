---
title: "Weighted innovation Gram contraction and average-overlap charged coercivity"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 28, 2026"
geometry: margin=0.82in
fontsize: 10pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---

**Research ID:** W6-E1 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We prove a weighted row criterion for the neutral innovation Gram operator and a charged-sector contraction from common twisted endpoint mass plus neutral contraction. The actual Wilson influence inequalities and common-mass estimates remain open.


## 1. Setup

Use the stationary positive reversible transfer P, $T=P^b$ at $b=\lceil t/a\rceil$, and the finite Abelian twist action from W6-D1. Let $\mathcal H_0$ be invariant L2 functions and centered neutral observables be orthogonally decomposed into a finite sequence of innovations $f=\sum_i f_i$. R1: improve unweighted row dominance. R2: remove the pointwise terminal common-density requirement by combining neutral contraction with average overlap.

## 2. R1: weighted innovation Gram criterion

Assume diagonal bounds $\|Tf_i\|^2\le d_i\|f_i\|^2$ and cross bounds $|\langle Tf_i,Tf_j\rangle|\le c_{ij}\|f_i\|\|f_j\|$, $c_{ij}=c_{ji}\ge0$. These are operator bounds on complete innovation spaces, not only individual samples.

**Theorem 1.** If positive weights w and $0<\kappa\le1$ satisfy

$$d_i+\sum_{j\ne i} c_{ij}w_j/w_i\le1-\kappa$$

for every i, then $\|Tf\|^2\le(1-\kappa)\|f\|^2$ for all centered neutral f in the complete orthogonal decomposition.

Proof. With $x_i=\|f_i\|$, expand the squared norm and use the real inequality $2x_ix_j\le (w_j/w_i)x_i^2+(w_i/w_j)x_j^2$, obtained from the square of the difference of the scaled x's. Sum over unordered pairs. Orthogonality gives the final claim. Arbitrary weights need not be comparable: for each finite cutoff the bound holds exactly, but construction of positive weights satisfying the entire row condition uniformly is required. This is a weighted Schur estimate, not an assertion of new matrix theory.

Example: $d=(4/5,1/5)$, $c_{12}=1/4$, $w=(3,1)$ give weighted rows $53/60$ and $19/20$. The first unweighted row is $21/20>1$. The symmetric Gram-bound matrix is positive definite (determinant 39/400) so the example is not inconsistent with a Gram operator.

## 3. R2: average common mass plus neutral coercivity

Let $Q=\pi(dx)T(x,dy)$, twisted laws $Q_g$, mixture M, and $C=(\min_g dQ_g/dM)M$ as above. Let $\alpha=C(1)>0$. Since C is dominated by Q, its terminal marginal is $c(y)\pi(dy)$ with $0\le c\le1$ and $\int c\,d\pi=\alpha$. Assume the neutral estimate from Theorem 1, or any other proof of it:

$$\|Th\|^2\le |E_\pi h|^2+(1-\kappa)\operatorname{Var}_\pi(h)$$

for invariant h.

**Theorem 2.** For every nontrivial character sector and unit vector f in it,

$$1-\|Tf\|^2\ge \frac{\alpha\kappa}{(1+\sqrt\kappa)^2+\alpha}\ge\frac{\alpha\kappa}{4+\alpha}.$$

Proof. Disintegrate $C=\pi(dx)C_x(dy)$. It is unchanged by endpoint twists because the finite family of twisted laws is permuted. Consequently $\int f dC_x=0$ almost surely (finite character averaging). Let $D_x=T(x,dy)-C_x$, a positive subprobability. Then $|Tf(x)|^2\le\int |f|^2 dD_x$ by Cauchy--Schwarz. Integrating stationarity gives $\eta:=1-\|Tf\|^2\ge\int c|f|^2d\pi$.

Put $h=|f|$, invariant, $v=\operatorname{Var}h$ and $m_h=E h=\sqrt{1-v}$. Markov positivity gives $|Tf|\le Th$. The neutral contraction implies $\eta\ge\kappa v$. The triangle inequality in L2 gives

$$m_h\sqrt\alpha=\|\sqrt c\,m_h\|_2\le\|\sqrt c\,h\|_2+\|\sqrt c(h-m_h)\|_2\le\sqrt\eta+\sqrt v.$$

Squaring and using $v\le\eta/\kappa$ proves $\alpha(1-\eta/\kappa)\le\eta(1+1/\sqrt\kappa)^2$, which rearranges to the result. It is uniform across all nontrivial characters; no pointwise lower bound on c is assumed.

## 4. Physical scaling and a counterexample

Commutation gives orthogonal character decomposition. For centered vectors the neutral and all charged estimates combine to $\|P^bf\|^2\le(1-\delta)\|f\|^2$, $\delta=\alpha\kappa/(4+\alpha)$. By the spectral theorem for positive P, physical energy $-a^{-1}\log\lambda$ is at least $-\log(1-\delta)/(2ab)$ away from the constant state. If uniform at fixed physical t and the required volume, this gives a positive cutoff physical gap. It does not construct a continuum quantum field theory or exclude additional sectors outside the specified Hilbert space.

Average overlap alone is insufficient: on four equally weighted states, twist exchanges pairs (0,1) and (2,3), while T mixes the first pair uniformly and acts as the identity on the second. The common mass is 1/2 and the signed vector on the second pair has norm preserved. Neutral contraction fails on the centered pair-indicator. This finite example does not model actual Wilson ergodicity; it distinguishes assumptions.

## 5. Open Wilson obligations

Construct physical-block innovation subspaces including boundary and residual information, prove uniform influence bounds (weighted or not) at increasing beta, and justify comparison to the actual physical-time transfer. Establish W6-D1 common overlap uniformly. The Lean certificates audit integer budget absorption and exact rational row arithmetic after clearing denominators; analytic L2 and Wilson estimates are not certified.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W5 research program: [W5 research archive](https://github.com/ilakkmanoharan/YangMillsResearch/pulls?q=W5).
- Related upstream spectral reductions: [PR 333550](https://github.com/lefttosolve2/open-math-agents/pull/333550) and [PR 336178](https://github.com/lefttosolve2/open-math-agents/pull/336178). Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W6.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
