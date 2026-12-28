---
title: "Resolvent averaging and renormalized correlation persistence"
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

**Research ID:** YM-54-W4 | **Version:** 0.1 | Research draft for author and mathematical review

**Status:** Finite-cutoff analytical results and conditional reductions. Uniform Wilson estimates and relativistic continuum construction remain open.


## Abstract
A resolvent average of a centered Wilson observable has a universal physical-scale energy upper bound and does not increase its higher moments. Its nonvanishing variance is quantitatively equivalent to an input spectral mass condition. This separates the energy problem from the nonvanishing and locality problems.

## 1. Actual finite-cutoff observable
Let $0\le P_a\le I$ be the self-adjoint ground-state Wilson transfer Markov operator on $L^2(\pi_a)$, with physical time step $a>0$. Let $F_a$ be a centered gauge-invariant square-integrable observable, such as a consistently smeared, centered combination of plaquette traces with deterministic normalization. Define
$$G_a=a(aI+I-P_a)^{-1}F_a
=\sum_{j\ge0}\frac{a}{(1+a)^{j+1}}P_a^j F_a.$$
The convergent Neumann series has positive weights summing to one. Stationarity and gauge equivariance preserve centering and gauge invariance. Jensen and Markov contraction yield $\|G_a\|_p\le\|F_a\|_p$ for all $1\le p\le\infty$ with finite input norm. This proves moment inheritance, not uniform input moments. Objectives: energy estimate, nonvanishing characterization, local continuum construction.

## 2. Energy theorem
Let $x=1-\lambda$ for $\lambda\in[0,1]$ and let $\mu_{F_a}$ be the spectral measure of total mass $\|F_a\|^2$. Spectral calculus gives
$$\|G_a\|^2=\int\frac{a^2}{(a+x)^2}\,d\mu_{F_a},\qquad
\langle G_a,(I-P_a)G_a\rangle=\int\frac{xa^2}{(a+x)^2}\,d\mu_{F_a}.$$
Since $(a+x)^2\ge4ax$, we obtain the unconditional bound
$$\langle G_a,(I-P_a)G_a\rangle\le(a/4)\|F_a\|^2.$$
If $\|F_a\|^2\le V$ and $\|G_a\|^2\ge v>0$, this implies the requested energy estimate with $M=V/(4v)$:
$$\langle G_a,(I-P_a)G_a\rangle\le Ma\|G_a\|^2.$$

## 3. Exact spectral obstruction and correlation
Normalize $\mu_{F_a}$ to a probability measure when $F_a\ne0$. If its mass on $x\le La$ is at least $\rho>0$, then the multiplier in the norm formula is at least $(1+L)^{-2}$ on that band, giving $\|G_a\|^2/\|F_a\|^2\ge\rho/(1+L)^2$. Conversely if this ratio is at least $\delta$, split the integral into $x\le La$ and its complement. The multiplier is at most one inside and $(1+L)^{-2}$ outside. Thus the band mass is at least $\delta-(1+L)^{-2}$. Choose fixed $L$ large enough for positivity. Uniform norm ratio and finite physical-energy spectral mass are equivalent up to constants.

Under the two norm bounds, $P_a\ge0$ and $Ma\le1$, Jensen applied to the normalized spectral measure of $G_a$ gives for integer $b=\lfloor t/a\rfloor\ge1$
$$\langle G_a,P_a^bG_a\rangle\ge \|G_a\|^2(1-Ma)^b.$$
Hence the liminf at every fixed positive physical time is at least $v e^{-Mt}>0$. A convergent subsequence has nonzero correlation; moment inheritance supports uniform integrability if input higher-moment bounds have separately been proved.

## 4. Counterexample
If each step independently resamples from $\pi_a$, its centered transfer operator is zero. For any centered variance-one $F_a$, $G_a=aF_a/(1+a)$ and its norm tends to zero. Energy upper bounds alone cannot establish nontriviality. The resolvent average also contains an infinite Euclidean-time tail and is not automatically a local OS field.

## 5. Open obligations W4-54
W4-54A: construct a consistent gauge-invariant smeared dense test family and prove uniform higher moments and positive finite-physical-energy spectral mass for at least one fixed physical test. W4-54B: establish locality or control time-support approximations, tightness, uniform integrability for mixed moments, compatible all-order distributional limits, reflection positivity and infinite-volume consistency. Identify a limiting nonzero observable of the required Yang–Mills theory, not merely a nonlocal temporal average. These are genuine unresolved hypotheses. The exact energy inequality and spectral characterization are finite-cutoff results.

## References and provenance

- A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute millennium problem statement, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, "Confinement of quarks", Phys. Rev. D 10 (1974), 2445–2459, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and R. Schrader, "Axioms for Euclidean Green's functions II", Commun. Math. Phys. 42 (1975), 281–305, doi:10.1007/BF01608978.
- I. Manoharan, *Wilson W3 research program*, https://doi.org/10.5281/zenodo.25708119, predecessor conditional results.
- I. Manoharan, upstream spectral reductions, https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Independently authored supporting lemmas: MonMothma1ABY, PR 368505; EugeneDraitsev, PR 369410, same upstream repository. These are not proofs of the Wilson estimates here.

## AI assistance and verification scope
This mathematical investigation was drafted with substantial AI-assisted derivation, review, implementation and formalization under Ilakkuvaselvi Manoharan's research direction. Manuscript-specific human review and independent mathematical review are not yet recorded for W4. The analytical arguments are presented for scrutiny; discrete Lean certificates and exact finite tests are separate and do not certify the full analytical arguments. See LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual execution receipts. No solution of the Clay problem is claimed. No new DOI claimed.
