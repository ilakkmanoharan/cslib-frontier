---
title: "Compact-time spectral filtering and local nonvanishing criteria"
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

**Research ID:** W5-54 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

An actual bounded local gauge-invariant plaquette at finite cutoff has positive variance, by a conditional Haar comparison. A finite-time Cesaro filter yields an energy upper bound and preserves moments with finite time support. We quantify its nonvanishing in terms of the original local observable spectral weight and a positive fixed-time connected correlation. Uniform local spectral weight and renormalized moments for Wilson theory remain open.


## 1. Finite-cutoff local construction

Fix a spatial plaquette $p$ on a nondegenerate lattice and $F=\mathrm{ReTr}(U_p)/N-E[\mathrm{ReTr}(U_p)/N]$ in the stationary transfer slice, with $0\le P_a\le I$. It is bounded, centered and gauge invariant. In a finite Euclidean Wilson volume with ordinary Haar link reference and bounded plaquette action, condition on all links except a link $e$ traversed once by $p$. If $k$ plaquettes meet $e$, the conditional density relative to Haar lies between $e^{-2\beta k}$ and $e^{2\beta k}$; this follows from the normalized traces lying between $-1$ and $1$ and the same bounds on conditional normalization. This applies to the corresponding slice marginal by conditional variance when it is obtained from such a Euclidean volume, and to compatible infinite-time limits where the same conditional specification holds. No lower bound on a ground-state boundary density is assumed.

Let $h(g)=\mathrm{ReTr}(g)/N$. Under Haar, $h$ has positive variance $v_N$ because it is continuous and nonconstant on $SU(N)$ and Haar has full support. The product of the remaining links maps the free link to Haar by translation/inversion. Conditional variance equals the infimum over constants $c$ of $E[(h-c)^2\mid\mathrm{others}]$. Hence
$$\operatorname{Var}(F)\ge e^{-2\beta k}v_N>0.$$
This establishes finite-cutoff nonvanishing in the stated ensemble, not uniform renormalized variance. The comparison deteriorates at weak coupling. For a smeared family, cancellations between plaquettes and higher moments need separate treatment.

## 2. R1: compact-time filter

For a centered $F_a$ of nonzero variance in $L^2(\pi_a)$, let $n=\lceil T/a\rceil$ for fixed $T>0$, and define $G_a=n^{-1}\sum_{j=0}^{n-1}P_a^j F_a$. Gauge invariance, centering and $L^p$ contraction for $p\ge1$ hold by the Markov property and stationarity. The average involves only $0\le ja<T$, unlike an infinite resolvent tail. In Euclidean positive-time matrix elements it can be represented by insertions at these times; this alone does not identify it with a single-time local field.

Let $x=1-\lambda\in[0,1]$ and $g_n(\lambda)=n^{-1}\sum_{j=0}^{n-1}\lambda^j$. Since $0\le g_n\le1$ and $n x g_n=1-\lambda^n\le1$,
$$xg_n^2\le 1/n.$$
By spectral calculus
$$\langle G_a,(I-P_a)G_a\rangle\le\|F_a\|^2/n\le (a/T)\|F_a\|^2.$$
This is a genuine finite-cutoff energy bound, with no nonvanishing assumption other than defining the observable.

## 3. R2: spectral weight criterion and compactness obstruction

Normalize the spectral measure $\mu_a$ of $F_a$ to a probability measure. For $La<1$, on $x\le La$, $g_n(\lambda)\ge(1-La)^{n-1}$. Thus if $\mu_a(x\le La)\ge\rho>0$, then
$$\|G_a\|^2/\|F_a\|^2\ge\rho(1-La)^{2(n-1)},$$
with a positive limiting lower bound $\rho e^{-2LT}$. Conversely on $x>La$, $g_n\le1/(nLa)\le1/(TL)$, so a norm ratio at least $\eta$ implies band mass at least $\eta-(TL)^{-2}$. Choose $L$ sufficiently large. This proves equivalence of persistent filtered norm ratio and low physical-energy band mass, up to constants.

Write $b=\lceil t/a\rceil$. A normalized connected correlation $c_a=\langle F_a,P_a^bF_a\rangle/\|F_a\|^2\ge q>0$ implies
$$\mu_a(x\le La)\ge q-e^{-Lt},$$
since $\lambda^b\le e^{-b x}\le e^{-Lt}$ outside the band. Conversely band mass $\rho$ gives $c_a\ge\rho(1-La)^b\to\rho e^{-Lt}$ as a lower limit. These are tests on the original observable, not a proof that it passes them.

If $\|F_a\|^2\le V$ and $\|G_a\|^2\ge v>0$, the energy bound yields $\langle G_a,(I-P_a)G_a\rangle\le (V/(Tv))a\|G_a\|^2$. Jensen on its spectral measure then gives positive fixed-time correlation in any compatible limit. In contrast, a Markov chain that independently resamples has $P_aF_a=0$, so $G_a=F_a/n$, and even variance-one bounded input loses its entire filtered norm. Nontrivial input spectral mass and uniform moments are unavoidable.

## 4. Remaining obligations

R1.H1 (OPEN): construct consistently normalized genuinely local gauge-invariant smeared observables with uniform higher moments and a nonzero, cutoff-uniform lower variance. R2.H1 (OPEN): prove positive finite-physical-energy spectral weight (or a nonzero positive fixed-time connected correlation) for such an original local observable, with compatible test-family and infinite-volume limits. The compact support in Euclidean time helps but does not prove locality of reconstructed fields. Mixed moment compactness and OS hypotheses must still be established. No continuum theory or mass gap follows without these.

Exact regression checks use rational finite spectral measures. Lean certificates encode the scaled geometric-filter energy inequality and spectral mass budget in a discrete algebraic setting; the real spectral calculus and actual Wilson limit are not formalized.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W4 research program: https://github.com/ilakkmanoharan/YangMillsResearch/tree/main/research/ym-wilson-w4-20261228.
- Related upstream spectral reductions: https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W5.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
