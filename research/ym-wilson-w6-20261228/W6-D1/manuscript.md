---
title: "Quadratic conditional likelihood budgets for Wilson endpoint mixtures"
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

**Research ID:** W6-D1 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We derive a squared log-oscillation criterion for conditional inverse moments and a weaker entropy criterion for averaged twist overlap. We identify a finite Gibbs interpolation reduction; uniform estimates for actual weak-coupling Wilson separators remain open.


## 1. Definitions and research questions

At fixed lattice spacing and finite volume take a normalized stationary reversible positive Wilson transfer operator P, stationary measure pi and endpoint law $Q=\pi(dx)P^b(x,dy)$, $b=\lceil t/a\rceil$. A finite Abelian central twist group Z of order m acts measure preservingly and commutes with P. On the gauge quotient put $Q_g=(1,R_g)_*Q$, $M=m^{-1}\sum_g Q_g$ and $L_g=dQ_g/dM$. Assume mutual absolute continuity (positive finite-cutoff densities). Hence $0<L_g\le m$.

R1: Can centered conditional likelihood fluctuations replace linear worst-case comparisons? R2: Can weaker mean entropy suffice for common mass? R3: Can Wilson defect interpolation establish either budget without a divergent cut cost?

## 2. R1: quadratic conditional inverse-moment bound

Let $\mathcal F_0$ be trivial and $\mathcal F_J$ the full endpoint information, including residual gauge-invariant variables. Write $L_{g,j}=E_M[L_g\mid\mathcal F_j]$ and $r_{g,j}=L_{g,j}/L_{g,j-1}$. Then $E_M[r_{g,j}\mid\mathcal F_{j-1}]=1$.

**Theorem 1.** Suppose the conditional essential range of $X=\log r_{g,j}$ lies in an interval of length $\delta_{g,j}$, deterministic but possibly differently centered for each preceding history. For every $p>0$,

$$\log E_M[r_{g,j}^{-p}\mid\mathcal F_{j-1}]\le \frac{p(p+1)}8\delta_{g,j}^2.$$

Proof. Fix a preceding history. The cumulant function $f(s)=\log E e^{sX}$ satisfies $f(0)=f(1)=0$. Differentiate twice: $f''(s)=\operatorname{Var}_s X\le\delta^2/4$ by the range variance inequality, which follows by comparing to the midpoint of the interval. Thus $g(s)=f(s)-\delta^2 s^2/8$ is concave. The slope on [-p,0] is at least the slope on [0,1], so $-g(-p)/p\ge-\delta^2/8$. Rearrange to obtain the result.

With $K_g=p(p+1)\sum_j\delta_{g,j}^2/8$, the conditional tower identity gives $E_M L_g^{-p}\le e^{K_g}$. Union and Markov yield

$$M(-\log\min_g L_g>s)\le\min(1,m e^{\max K_g-ps}).$$

Consequently a uniform squared budget implies uniformly integrable negative logarithmic tails and W5-D1's inverse-moment target. For example, a bound $\delta_j\le Ca$ and at most $B/a$ stages would suffice, **only if the final residual stage is included**. This is a sufficient condition, not an estimate derived for Wilson. A divergent bound for that residual cannot be discarded.

## 3. R2: entropy alone gives common mass

Let $C$ have density $\min_g L_g$ relative to M, and $\alpha=C(1)$. Define $D_g=D(M\|Q_g)=E_M[-\log L_g]$. Suppose these are finite.

**Theorem 2.** $\alpha\ge m^{-(m-1)}\exp(-\sum_g D_g)$.

Proof. On every endpoint choose an index attaining the minimum. The remaining m-1 likelihoods are at most m, so $\prod_g L_g\le m^{m-1}\min_g L_g$. Integrate and apply Jensen to the exponential of $\sum_g\log L_g$. Also, under the stated integrability, the log likelihood telescopes and gives $D_g=\sum_j E_M[-\log r_{g,j}]$ with each summand nonnegative by conditional Jensen. Thus a uniform **expected** conditional entropy budget suffices for common mass, without uniform inverse moments. Combine with the independent neutral contraction theorem in W6-E1.

This weakening is strict: put M mass 1/n on A and 1-1/n outside A, and $L_1=e^{-n}$ on A, $L_1=(1-e^{-n}/n)/(1-1/n)$ otherwise; let $L_2=2-L_1$. For n at least 3 these are positive densities bounded by 2 and average to 1. Their mean entropies stay bounded while $E_M L_1^{-p}\ge e^{pn}/n$ diverges. The negative-log tails need not be uniformly integrable. This abstract mixture need not originate from a Wilson twist.

## 4. R3: finite Gibbs defect interpolation

For a bounded real defect H on a finite regularized path configuration space, let $d\nu_s=e^{sH}d\nu_0/E_{\nu_0}e^{sH}$, $0\le s\le1$. Then

$$D(\nu_0\|\nu_1)=\int_0^1(1-s)\operatorname{Var}_{\nu_s}H\,ds.$$

Proof. Twice differentiate the log partition function, subtract its tangent at zero, and apply the fundamental theorem of calculus. For an endpoint map E with exactly the required pushforward laws, data processing yields $D(E_*\nu_0\|E_*\nu_1)\le D(\nu_0\|\nu_1)$; convexity in the first argument yields $D(M\|Q_g)\le m^{-1}\sum_h D(Q_h\|Q_g)$. For a finite Wilson plaquette defect written as a difference of normalized real traces on a set S, the elementary bound $|H|\le2\beta |S|$ gives only a possibly divergent upper bound. Uniform covariance cancellation or bridge subtraction still requires an actual Wilson estimate. In particular an interpolation between arbitrary path laws whose endpoint marginals are not the required twists cannot establish this result.

## 5. Reproducibility and limitations

The exact finite tests check the likelihood product comparison and a rare-tail example; a floating diagnostic checks the squared-oscillation criterion on two-point laws. Lean certificates concern finite nonnegative integer products and sums, not conditional cumulants, Jensen, or Wilson Gibbs measures. No claim of novelty of the underlying bounded-variable cumulant or entropy chain rules is made. The new research use is the targeted comparison and the link to neutral coercivity. Infinite physical volume, weak-coupling scaling, and final residual influence remain open.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W5 research program: [W5 research archive](https://github.com/ilakkmanoharan/YangMillsResearch/pulls?q=W5).
- Related upstream spectral reductions: [PR 333550](https://github.com/lefttosolve2/open-math-agents/pull/333550) and [PR 336178](https://github.com/lefttosolve2/open-math-agents/pull/336178). Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W6.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
