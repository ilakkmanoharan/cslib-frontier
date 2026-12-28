---
title: "Sequential likelihood budgets and charged-sector endpoint overlap"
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

**Research ID:** W5-D1 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We prove a finite-cutoff posterior-tail reduction using conditional inverse likelihood moments on an endpoint filtration, and an explicit charged-sector bound from the terminal marginal of the common twisted law. The latter distinguishes averaged overlap from the operator inequality actually needed. The required uniform conditional moment budgets and terminal domination remain open for weak-coupling Wilson measures.


## 1. Setup and objectives

Let $Q=\pi_a(dx)P_a^{b}(x,dy)$, $b=\lceil t/a\rceil$, be the stationary finite-volume Wilson endpoint law at fixed physical time. Here $P_a$ is the normalized positive self-adjoint transfer Markov operator, and $Z$ a finite central twist group of order $m$. Assume twists $R_g$ commute with $P_a$ and preserve $\pi_a$; use the common gauge-invariant endpoint quotient and strictly positive densities. Put $Q_g=(1,R_g)_*Q$, $M=m^{-1}\sum_g Q_g$, and $w_g=m^{-1}dQ_g/dM$. Thus $\sum_g w_g=1$. We seek bounds uniform in cutoff and the required physical volume. We do not assume them.

Objectives: R1 prove a sequential inverse-moment tail bound; R2 identify precisely the sufficient charged-sector operator estimate and the inadequacy of mere average overlap.

## 2. R1: sequential inverse moments

Choose a finite increasing filtration $\mathcal F_0\subset\cdots\subset\mathcal F_J$ of endpoint information, starting trivial and ending in the full endpoint sigma algebra (on a standard Borel gauge quotient, these may be successive sets of invariant observables, with the last sigma algebra including any missing information). Let $L_{g,j}=E_M[dQ_g/dM\mid\mathcal F_j]$, positive almost surely. Set $r_{g,j}=L_{g,j}/L_{g,j-1}$. For $p>0$, suppose deterministic $k_{g,j}\ge0$ obey

$$E_M[r_{g,j}^{-p}\mid\mathcal F_{j-1}]\le e^{k_{g,j}},\qquad\sum_{j=1}^J k_{g,j}\le K.$$

**Theorem 1 (proved conditional implication).** Under these hypotheses,
$$M(-\log(m\min_g w_g)>s)\le \min(1,m e^{K-ps}),\qquad s\ge0.$$

Proof. $L_{g,0}=1$ and $L_{g,J}=mw_g$. Since $L_{g,j-1}^{-p}$ is measurable at the preceding stage, the tower identity gives $E_M L_{g,j}^{-p}\le e^{k_{g,j}}E_M L_{g,j-1}^{-p}$. Induction and Markov's inequality give $M(L_{g,J}<e^{-s})\le e^{K-ps}$. Union over $g$. This also works with a nontrivial initial sigma algebra if its inverse moment is separately budgeted. Integrating the tail, with $s_0=(\log m+K)/p$, yields
$$E_M[-\log(m\min w_g)]\le s_0+1/p.$$
The same bound gives uniform integrability: $E[X1_{X>L}]=L M(X>L)+\int_L^\infty M(X>s)ds$ for $X=-\log(m\min w_g)\ge0$. Thus $\sup_a E[X1_{X>L}]\to0$ if $K,p,m$ are uniform. This is stronger than merely bounded expected entropy.

All steps are exact for a finite-cutoff Wilson law, conditional on the specified stage budgets. A filtration that omits information cannot replace the final stage: conditional expectation may hide severe posterior tails. The new target is a sum of conditional inverse moments, not pointwise full-cut energy comparison.

## 3. R2: common terminal mass and charged coercivity

Let $C$ be the positive common measure with density $\min_g dQ_g/dM$ relative to $M$. It is invariant under each endpoint twist and dominated by $Q$. Disintegrate $C=\pi_a(dx)C_x(dy)$, where $C_x$ is a subprobability dominated by the conditional kernel $K_x=P_a^b(x,dy)$. For a nontrivial character $\chi$ and $f(R_g y)=\chi(g)f(y)$, $\int f dC_x=0$ almost everywhere: equivariance of the finite group and uniqueness of disintegration give invariance of $C_x$, and character averaging annihilates $f$.

Writing $D_x=K_x-C_x$, Cauchy--Schwarz yields

$$|P_a^bf(x)|^2=|\int f\,dD_x|^2\le D_x(1)\int |f|^2\,dD_x\le\int |f|^2\,dD_x.$$

Integrate over $x$ and use stationarity. With terminal marginal $C_Y$,
$$\|P_a^b f\|_2^2\le\|f\|_2^2-\int |f|^2\,dC_Y.$$

Hence, if $C_Y\ge\delta\pi_a$ (or only the corresponding quadratic-form inequality on the charged sector), then $\|P_a^b f\|\le\sqrt{1-\delta}\|f\|$. This is a fixed-physical-time operator estimate. For $0\le P_a\le I$ it implies $\langle f,(I-P_a)f\rangle\ge(1-\sqrt{1-\delta})\|f\|^2/b$, by the spectral inequality $1-\lambda^b\le b(1-\lambda)$. The constant is uniform only if $\delta$ is.

By Jensen, R1 ensures $C(1)=E_M[m\min w_g]\ge e^{-E_M X}>0$ uniformly. This is **not** terminal domination. Indeed a disjoint union of two invariant components, one well mixed and the other having a binary twist posterior $(1-\epsilon,\epsilon)$ and its swap, has common mass at least the good component's weight while its common terminal density on the bad component approaches zero. The obstruction concerns inference from total mass, not a counterexample to Wilson theory.

## 4. Remaining mathematical obligations and reproducibility

R1.H1 (OPEN): construct physical separators whose conditional inverse moments sum to a uniform $K$ at $\beta(a)\to\infty$, including final residual reveal and relevant volumes. R2.H1 (OPEN): derive the sector-wise lower bound on the terminal marginal, or an alternative directly coercive energy estimate; mere positive average overlap is insufficient. The finite filtration and common-part inequality are established, not these uniform premises.

Tests exercise the exact finite budget, tail counting and a binary two-component overlap. Lean certificates are restricted natural-number realizations of budget assembly and finite counting; no entropy/disintegration or Wilson measure theory is formalized by them.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W4 research program: https://github.com/ilakkmanoharan/YangMillsResearch/tree/main/research/ym-wilson-w4-20261228.
- Related upstream spectral reductions: https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W5.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
