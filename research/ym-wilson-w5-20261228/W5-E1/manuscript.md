---
title: "Martingale innovation Gram bounds for physical-block coercivity"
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

**Research ID:** W5-E1 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We give an exact cutoff-dependent decomposition of the fixed-time conditional expectation on gauge-invariant terminal observables and a non-diluting Gram row-sum criterion for coercivity. The analytic inequality is valid without independent blocks. It reduces uniform neutral-sector coercivity to quantitative physical-block diagonal and cross-influence bounds for the actual Wilson measure; those remain open.


## 1. Hilbert-space setup

Let $Q(dx,dy)=\pi_a(dx)P_a^b(x,dy)$ at fixed $b=\lceil t/a\rceil$, with positive normalized reversible Wilson transfer operator. On the centered physical Hilbert space $H=L_0^2(\pi_a)$, take an increasing family of gauge-invariant terminal sigma algebras $\mathcal F_0$ trivial through $\mathcal F_J$ generating the sector under study. A finite family of physical-block invariant observables followed by the residual full sigma algebra is always a filtration; proving the residual is controlled is part of the problem. The physical block observables may include Wilson loops, including any global information necessary for the sector. The spaces must be identified before applying the bound.

Write $E_i$ for conditional expectation onto $\mathcal F_i$ and $\Pi_i=E_i-E_{i-1}$. On $H$, the $\Pi_i$ are mutually orthogonal projections; for $f\in H$, $f_i=\Pi_i f$ and $\sum_i\|f_i\|^2=\|f\|^2$ if the last sigma algebra is complete. This follows from $E_iE_j=E_{\min(i,j)}$. Let $T=P_a^b$ restricted to $H$; equivalently $Tf=E[f(Y)\mid X]$.

## 2. R1: exact block operator matrix and Gram bound

For nonzero innovation spaces $H_i=\operatorname{ran}\Pi_i$, suppose positive bounds $d_i$ and symmetric nonnegative $c_{ij}=c_{ji}$ ($i\ne j$) satisfy
$$\|T u\|^2\le d_i\|u\|^2\quad(u\in H_i),\qquad
|\langle Tu,Tv\rangle|\le c_{ij}\|u\|\|v\|\quad(u\in H_i,v\in H_j).$$
These can be taken as $d_i=\|\Pi_i P_a^{2b}\Pi_i\|$ and $c_{ij}=\|\Pi_i P_a^{2b}\Pi_j\|$. Zero spaces cause no difficulty.

**Theorem 1.** With $R=\max_i(d_i+\sum_{j\ne i}c_{ij})$, $\|Tf\|^2\le R\|f\|^2$.

Proof. Expand the squared norm of $\sum_i Tf_i$. Bound each off-diagonal pair by $2c_{ij}\|f_i\|\|f_j\|\le c_{ij}(\|f_i\|^2+\|f_j\|^2)$. Collect each coefficient, then use orthogonality. This is a finite Hilbert-space Gram/Schur bound; it does not depend on the number of blocks when row sums are uniform.

For instance, if $d_i\le d$ and blocks are ordered so that $c_{ij}\le A q^{|i-j|}$, $0\le q<1$, then $R\le d+2Aq/(1-q)$. If that bound is less than one uniformly, the criterion gives uniform contraction. A more general geometry replaces the factor two by actual bounds on numbers of blocks at each distance. This is a sufficient criterion and not an estimate on Wilson dynamics.

## 3. R2: conditional diagonal, physical energy, and obstruction

For $u\in H_i$, $E[u\mid\mathcal F_{i-1}]=0$. If the conditional maximal correlation between $X$ and $\mathcal F_i$ given $\mathcal F_{i-1}$ is bounded by $r_i$, then
$$\|E[u\mid X,\mathcal F_{i-1}]\|^2\le r_i^2\|u\|^2.$$
Project further onto $X$ to obtain $d_i\le r_i^2$. This uses the conditional law, not an unconditional approximation. Cross-influence is not inferred from the diagonal bounds. Cross entries are the actual transported conditional correlations, and all constants must apply on the common innovation spaces.

If $R\le1-\kappa$ with $0<\kappa\le1$, then for $f\in H$,
$$\langle f,(I-P_a^b)f\rangle\ge(1-\sqrt{1-\kappa})\|f\|^2,$$
by Cauchy--Schwarz. The spectral inequality $1-\lambda^b\le b(1-\lambda)$ ($0\le\lambda\le1$) implies a one-step lower bound divided by $b$. Since $a b\to t$, the physical spectral bound survives refinement if the row loss is uniform. This reasoning does not assume independence, does not average $1/J$ single-site Dirichlet forms, and does not establish the needed row losses.

Counterexample to diagonal-only reasoning: in $\mathbb R^2$ take orthogonal coordinate innovations and $T$ the orthogonal projection onto $(1,1)/\sqrt2$. Both diagonal squared operator norms are $1/2$, but the cross entry is $1/2$ and $T$ has norm one. A uniform diagonal bound by itself is insufficient. This finite operator example is not the Wilson operator.

## 4. Actual Wilson target

R1.H1 (OPEN): find a complete physical-size gauge-compatible innovation filtration with uniform $d_i$ and cross-influence row sums, including boundary/global residual spaces. R2.H1 (OPEN): derive $R\le1-\kappa$ for the interacting weak-coupling Wilson transfer at fixed $t$, uniform along the volume/cutoff limits. One may attempt conditional mixing estimates or locality of $P_a^{2b}$ on innovation subspaces. At present the exact decomposition and analytic implication do not give these constants.

The finite regression suite checks row assembly and the two-coordinate obstruction. Lean checks finite nonnegative integer weighted row assembly and residual budgets, not the continuum functional analysis.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W4 research program: https://github.com/ilakkmanoharan/YangMillsResearch/tree/main/research/ym-wilson-w4-20261228.
- Related upstream spectral reductions: https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W5.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
