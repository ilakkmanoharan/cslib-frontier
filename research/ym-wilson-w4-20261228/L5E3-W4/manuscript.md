---
title: "Physical separator coercivity through conditional variance"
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

**Research ID:** L5E3-W4 | **Version:** 0.1 | Research draft for author and mathematical review

**Status:** Finite-cutoff analytical results and conditional reductions. Uniform Wilson estimates and relativistic continuum construction remain open.


## Abstract
We obtain an actual finite-cutoff Wilson conditional block-variance inequality and local transition minorization, followed by a two-block coercivity reduction. It identifies the missing uniform boundary influence and energy comparison at weak coupling. A growing product model shows local mixing alone cannot prove a normalized block gap.

## 1. Setup and objectives
Let $T_a=D_aK_aD_a$ be the positive Wilson transfer kernel, with ground-state eigenpair $(\lambda_0,h_a)$, and normalized stationary reversible Markov operator $P_a$. At $b\ge1$ let $Q(dx,dy)=\pi_a(dx)P_a^b(x,dy)$. For terminal block $A$ and complement $C=Y_{A^c}$ define $d_A=\mathbb E\operatorname{Var}(f(Y)\mid C)$ and $D_A=\mathbb E\operatorname{Var}(f(Y)\mid C,X)$. Let $r_A(c)$ be maximal correlation between $X$ and $Y_A$ conditional on $C=c$. Use regular conditional laws. Objectives: boundary influence, actual Wilson finite-cutoff estimate, and uniform physical separator reduction.

## 2. Conditional influence theorem
If $r_A(c)\le r_*\le1$ a.e., then
$$D_A\ge(1-r_*^2)d_A.$$
For fixed $c$, total variance separates the conditional residual variance and variance of the conditional expectation given $X$. The latter is at most $r_*^2$ times the total variance by maximal correlation. Integrate. Also, for real $f$,
$$D_A\le\|f\|^2-\|P_a^bf\|^2\le2\langle f,(I-P_a^b)f\rangle,$$
using self-adjointness and spectrum in $[-1,1]$. A nonnegative weighted average of the $D_A$ with weights summing to one satisfies the same upper bound.

## 3. Actual Wilson local estimate
Use temporal-kernel convention
$$K(x,y)=\int \exp\{\beta\sum_\ell\operatorname{ReTr}(x_\ell V_{\ell^+}y_\ell^{-1}V_{\ell^-}^{-1})/N\}\,dV.$$
Changing terminal links in $A$ changes at most $|A|$ temporal factors; normalized traces lie in $[-1,1]$. The pointwise ratio before integration lies in $[e^{-2\beta|A|},e^{2\beta|A|}]$; positivity preserves this bound through integration and the multiplication defining $T^b(x,y)/D(y)$. The terminal spatial and ground-state factors cancel in the reverse conditional density $X\mid Y=y$ after normalization. Two terminal configurations with equal complement therefore have normalized reverse density ratio bounded below by $e^{-4\beta|A|}$. Averaging over $Y_A\mid C$ yields
$$Q(dx\mid Y=y)\ge\epsilon_A Q(dx\mid C=c),\qquad \epsilon_A=e^{-4\beta|A|}.$$
Subtracting the independent component leaves a Markov kernel with the same conditional marginal on average; its conditional expectation is an $L^2$ contraction. Consequently $r_A(c)\le1-\epsilon_A$ and
$$D_A\ge(2\epsilon_A-\epsilon_A^2)d_A.$$
This is an actual finite-cutoff inequality for the stated ungauge-fixed kernel convention. It deteriorates as beta or block size grows and is not a continuum-uniform influence estimate.

## 4. Aggregate energy and physical time
**Theorem 2.** For complementary blocks $A,B$, suppose maximal correlation of their sigma-algebras under $\pi_a$ is at most $r_\pi$. For mean-zero $f$, conditional expectations are orthogonal projections onto the two centered subspaces. The synthesis map $(g,h)\mapsto g+h$ obeys $\|g+h\|^2\le(1+r_\pi)(\|g\|^2+\|h\|^2)$. Its product with its adjoint equals the sum of projections, so the sum has norm at most $1+r_\pi$. Therefore $d_A+d_B\ge(1-r_\pi)\|f\|^2$. Average Theorem 1 for the two blocks:
$$\langle f,(I-P_a^b)f\rangle\ge\tfrac14(1-r_\pi)(1-r_*^2)\|f\|^2.$$
A general block family needs a uniform aggregate restriction $\sum_A\theta_A d_A\ge c\|f\|^2$, with $\theta_A\ge0$, sum one; the analogous coefficient is $c(1-r_*^2)/2$. If a common physical sector has $0\le P_a\le I$, then $1-\lambda^b\le b(1-\lambda)$, so a fixed-time coercivity constant yields a one-step constant divided by $b\sim t/a$.

If successive physical separator contractions have norms $r_j$ on the correctly transported centered spaces, their product has norm at most $\prod_j r_j\le \exp(-\sum_j(1-r_j))$ by $\log r\le r-1$ (a zero factor is immediate). The composition and domain compatibility must be proved; no claim of such a Wilson product is made here.

## 5. Obstruction and open obligations W4-E
Take $N$ independent symmetric signs and $f=N^{-1/2}\sum_iY_i$. Its variance is one, yet each single-site $d_i=1/N$ and the average is $1/N$, although cross-coordinate correlation vanishes. This disproves an inference from local independence to a normalized aggregate gap, not Wilson theory.

W4-E1: construct physical separators and prove $\sum_j(1-r_{0,j})\ge\kappa>0$ including actual conditional boundary laws and operator composition. W4-E2: prove scale-independent block restriction and aggregate energy comparison on the neutral gauge-invariant sector at increasing coupling, uniform in physical volume as required. Finite experiments should hold physical time fixed. Neither uniform estimate is established.

## References and provenance

- A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute millennium problem statement, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, "Confinement of quarks", Phys. Rev. D 10 (1974), 2445–2459, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and R. Schrader, "Axioms for Euclidean Green's functions II", Commun. Math. Phys. 42 (1975), 281–305, doi:10.1007/BF01608978.
- I. Manoharan, *Wilson W3 research program*, https://doi.org/10.5281/zenodo.25708119, predecessor conditional results.
- I. Manoharan, upstream spectral reductions, https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Independently authored supporting lemmas: MonMothma1ABY, PR 368505; EugeneDraitsev, PR 369410, same upstream repository. These are not proofs of the Wilson estimates here.

## AI assistance and verification scope
This mathematical investigation was drafted with substantial AI-assisted derivation, review, implementation and formalization under Ilakkuvaselvi Manoharan's research direction. Manuscript-specific human review and independent mathematical review are not yet recorded for W4. The analytical arguments are presented for scrutiny; discrete Lean certificates and exact finite tests are separate and do not certify the full analytical arguments. See LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual execution receipts. No solution of the Clay problem is claimed. No new DOI claimed.
