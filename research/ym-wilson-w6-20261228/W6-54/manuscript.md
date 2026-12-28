---
title: "Local SU(2) variance and a dual finite-energy spectral witness"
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

**Research ID:** W6-54 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We prove a polynomial lower bound for the variance of a single normalized SU(2) plaquette trace under a finite Wilson measure, and a spectral criterion using a separate low-energy probe rather than a full energy bound on the target observable. Nonzero continuum local observables and uniform moment and probe bounds remain open.


## 1. Questions and hypotheses

Take the actual finite four-dimensional SU(2) Wilson probability measure with action weight proportional to $\exp(\beta\sum_p \tfrac12\operatorname{ReTr} U_p)$, $\beta\ge0$. Use an ordinary lattice without a degenerate plaquette that repeats the chosen link. R1: improve crude exponential finite-cutoff local variance. R2: identify a sufficient finite physical spectral weight condition weaker than an energy bound on the whole target observable. R3: distinguish nonzero finite variance from nonzero continuum correlation.

## 2. R1: a polynomial one-link lower bound

Identify SU(2) with unit quaternions q on the unit sphere S3, with Haar probability equal to uniform surface probability. Condition on all links except e. The at most k neighboring plaquette normalized traces are linear in q with unit coefficient vectors, including reversed orientations (inversion is quaternion conjugation). Hence the conditional density is proportional to $\exp(t q_0)$ after an orthogonal rotation, with $0\le t\le k\beta$. A chosen adjoining plaquette trace is a unit linear functional of q after the same rotation.

**Theorem 1.** There is a numerical constant C>0, independent of t and the conditioning, such that the variance of every unit linear functional under this density is at least $C(1+t)^{-2}$. Thus

$$\operatorname{Var}(\tfrac12\operatorname{ReTr}U_p)\ge C(1+k\beta)^{-2}.$$

Proof. Let $r=(1+t)^{-1/2}$, $q_0=\cos\theta$ and $q_\perp=\sin\theta\,u$, with u uniform on S2 independent of theta. The angular density is proportional to $e^{-t(1-\cos\theta)}\sin^2\theta$ on [0,pi]. Its normalizer is at most $C_0r^3$: for $t\ge1$, use $1-\cos\theta\ge2\theta^2/\pi^2$, $\sin^2\theta\le\theta^2$ and integrate the resulting Gaussian on [0,infinity); for $t\le1$, use boundedness and $r\ge1/\sqrt2$.

Both intervals I=[r/4,r/2] and J=[r,5r/4] have probability at least a fixed p>0. Indeed $\sin\theta\ge2\theta/\pi$ there, $t(1-\cos\theta)\le t\theta^2/2\le25/32$, and integrating $\theta^2$ on either interval gives a fixed positive multiple of $r^3$. On I and J the values of cos(theta) differ by at least $\cos(r/2)-\cos r=\int_{r/2}^r\sin s\,ds\ge3r^2/(4\pi)$. The independent-copy variance identity then gives axial variance at least $p^2(3r^2/(4\pi))^2$. Transverse covariance is $E\sin^2\theta/3$ times the identity, bounded below by a constant times $r^2$ using J; cross covariance vanishes by symmetry. All eigenvalues are therefore bounded below by $Cr^4$ as $r\le1$. Conditional variance and the law of total variance prove the plaquette claim.

This is a nonuniform bound in beta, for SU(2) only. It also holds for limits of these finite probability measures in which the bounded plaquette observable converges in distribution and k remains bounded. A slice transfer vector with the corresponding law still requires the ground-state/infinite-time identification.

## 3. R2: spectral weight from a separate probe

Let $P_a$ be positive self-adjoint contraction; work on the centered physical Hilbert space. Let $F_a$ be a unit vector and let $\mu_a$ its spectral probability measure in $x=1-\lambda\in[0,1]$. Suppose there exists a centered probe $G_a$ with $\|G_a\|\le B$, $\langle G_a,(I-P_a)G_a\rangle\le Ma$ and $|\langle F_a,G_a\rangle|\ge c>0$.

**Theorem 2.** For any $L>0$,

$$c\le B\sqrt{\mu_a([0,La])}+\sqrt{M/L}.$$

Thus for $L\ge4M/c^2$ (and L positive) the required spectral mass is at least $\rho=c^2/(4B^2)>0$.

Proof. Let E be the spectral projection on [0,La]. Split the inner product into the orthogonal low/high projections. Cauchy--Schwarz bounds the low term by $B\|EF_a\|$. On the high complement, $\|(I-E)G_a\|^2\le\langle G_a,(I-P_a)G_a\rangle/(La)\le M/L$. Since F has unit norm, Cauchy--Schwarz proves the result.

For sufficiently small a, $La\le1/2$ and fixed t>0, $\lambda^{\lceil t/a\rceil}\ge (1-La)^{\lceil t/a\rceil}\ge e^{-2L(t+a)}$ on the low window. Therefore $\langle F_a,P_a^{\lceil t/a\rceil}F_a\rangle\ge\rho e^{-2L(t+a)}$. This is a positive physical-time witness **if** compatible renormalized slice observables and probes have actually been constructed.

## 4. Obstructions and next tests

Variance normalization alone yields no uniform higher moments or continuum distributional consistency. Independent resampling has P=0 on centered vectors: every unit vector has spectral mass at x=1 and no mass in [0,La] for small a. A conditional plaquette residual $V_p-E[V_p\mid\text{other links}]$ is orthogonal to every square-integrable other-link function, exactly by conditioning. Consequently that residual is not by itself a separated-time correlation witness. It may involve temporal links and need not be a physical slice vector.

A meaningful next step is to construct a smeared renormalized local Wilson observable F and a separate physical block probe G, prove their overlap and energy estimates without assuming the desired gap, and establish higher moment and distributional bounds. Lean certificates are finite integer energy-budget implications; they do not certify the continuum spectral theorem or the angular integral. Quadrature tests are diagnostic, not proof.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W5 research program: [W5 research archive](https://github.com/ilakkmanoharan/YangMillsResearch/pulls?q=W5).
- Related upstream spectral reductions: [PR 333550](https://github.com/lefttosolve2/open-math-agents/pull/333550) and [PR 336178](https://github.com/lefttosolve2/open-math-agents/pull/336178). Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W6.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
