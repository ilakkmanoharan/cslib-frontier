---
title: "YM-GR-05: Curved-Spacetime Gap Stability and a Horizon Redshift Obstruction"
author: "Ilakkuvaselvi Manoharan"
date: "27 December 2026"
---

Independent Researcher, Naperville, Illinois, USA | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). AI-assisted preprint, not independently refereed; CC BY 4.0. Companion to YM-GR-01/04/06 and the [IRC paper](https://sci-layer.vercel.app/articles/interaction-rotation-curvature).

## Abstract

A gap of a nonnegative self-adjoint energy generator survives controlled perturbations of its quadratic form on a matched physical subspace. Conversely, a massive free scalar in a Schwarzschild exterior admits normalized test functions of arbitrarily small global Killing-time energy-squared because the effective potential vanishes at the horizon over an infinite tortoise-coordinate interval. We give explicit estimates and a variational proof, distinguish the model obstruction from interacting quantum Yang–Mills, and formulate the genuine curved-space gap-stability obligation. Lean verifies discrete Rayleigh bounds and trial-state obstruction, not a quantum field construction.

## 1. Definitions and hypothesis boundary

A physical mass gap for a specified stationary Hamiltonian is a strictly positive lower spectral bound on the excitation sector after subtracting vacuum energy. In flat quantum Yang–Mills one must first construct the nontrivial continuum quantum theory and then prove its mass gap. In a curved stationary background, the choice of time generator, Hilbert space, vacuum representation and boundary conditions matter. A classical free field spatial operator $A$ on a static background is distinct from a quantum gauge-theory Hamiltonian; for the free positive-frequency theory its one-particle generator is $\sqrt A$.

## 2. Theorem A: precise quadratic-form transfer

Let $q_0,q_1$ be densely defined closed nonnegative forms on one common Hilbert subspace $\mathcal H_*$ and common form core $\mathcal C$. Assume $q_0[v]\ge\Delta\|v\|^2$ on $\mathcal C$, $\Delta>0$, and

$$q_1[v]\ge(1-\eta)q_0[v]-\epsilon\|v\|^2,$$

where $0\le\eta<1$, $\epsilon\ge0$, and $(1-\eta)\Delta>\epsilon$. Substitution gives $q_1[v]\ge d\|v\|^2$ with $d=(1-\eta)\Delta-\epsilon>0$. By the form-core property and closed form convergence, the bound holds throughout the form domain; the representation theorem and spectral theorem imply $\inf\sigma(H_1)\ge d$, where $H_1$ is the associated generator on that subspace. For different vacua, a unitary identification or a proved comparison on the true excitation subspaces is essential. A bound on bare lattice energy does not guarantee these hypotheses.

If $H_1$ is instead the energy-squared operator, infer a frequency bound $\sqrt d$. Do not equate these two quantities. This proof is elementary and conditional; the difficulty is obtaining cutoff-uniform relative-form bounds for the interacting physical Hamiltonian.

## 3. Theorem B: zero lower spectral bound in a massive free-field horizon model

Consider the Schwarzschild exterior $r>2M$, $M>0$, $f(r)=1-2M/r$, and tortoise coordinate $x=r+2M\log(r/(2M)-1)\in\mathbb R$. Then $dr/dx=f(r)$. For a Klein–Gordon scalar of mass $\mu>0$, separation into spherical harmonics and radial function $u/r$ yields the energy-squared operator

$$A_\ell=-d^2/dx^2+V_\ell(x),\qquad V_\ell=f(r(x))[\mu^2+\ell(\ell+1)/r(x)^2+2M/r(x)^3].$$

Here $\ell\ge0$ is an integer. This is a nonnegative bounded smooth potential, with $V_\ell(x)\to0$ as $x\to-\infty$ and $V_\ell(x)\to\mu^2$ as $x\to\infty$. Use the nonnegative closed form on $H^1(\mathbb R)$ given by $q[u]=\int(|u'|^2+V_\ell|u|^2)dx$.

Choose $\phi\in C_c^\infty(0,1)$ normalized in $L^2$, and choose $R_L$ so that $0\le V_\ell(x)\le L^{-2}$ for all $x\le-R_L$. Let

$$u_L(x)=L^{-1/2}\phi((x+R_L+L)/L),\quad L\ge1.$$

Its support lies in $(-R_L-L,-R_L)$, and change of variables gives $\|u_L\|_2=1$, $\|u_L'\|_2^2=L^{-2}\|\phi'\|_2^2$. Therefore

$$0\le q[u_L]\le(\|\phi'\|_2^2+1)L^{-2}\to0.$$

By the Rayleigh variational principle nonnegativity and these trial states prove $\inf\sigma(A_\ell)=0$. There is no strictly positive global lower spectral bound for $\sqrt{A_\ell}$. The kernel is trivial: a zero form forces $u'=0$ almost everywhere, and an $L^2(\mathbb R)$ constant is zero, so there is no isolated zero eigenvector whose removal could restore a positive gap. Trial states can be placed on disjoint intervals by choosing $R_L$ successively larger; thus the obstruction is not a single mode. This is an exact free scalar result, not a result for interacting Yang–Mills or an assertion that local rest mass vanishes. Redshift has changed the global asymptotic-time spectral observable.

## 4. Horizon-free comparison and toy regression

On a static background with lapse $N\ge N_0>0$, a normalized free energy form containing $N^2\mu^2$ with nonnegative kinetic part and the same Hilbert measure has lower bound $N_0^2\mu^2$; for a different static formulation the measure and field rescaling must be accounted for. An ideal flat massive one-dimensional form $\int (|u'|^2+\mu^2|u|^2)$ has infimum $\mu^2$. Theorem B refutes the *unqualified* inference that a positive local massive term always supplies a global stationary energy gap. It does not refute the flat-space Yang–Mills mass-gap conjecture.

For discrete certification, if $Q_i$ is a Rayleigh numerator and $N_i>0$ its denominator, a proposed gap $g$ imposes $Q_i\ge gN_i$ for every trial state. A single strict witness $Q_i<gN_i$ contradicts that bound. Spectral.lean proves this logical obstruction and scaled form comparison; finite regressions use exact rational trial budgets and convergence surrogates, not quantum simulations.

## 5. Decisive open objective and relation to YM-53/54/55

**YM-GR-05A:** starting with a rigorously constructed flat physical theory and uniform positive gap, prove an identification of physical excitation Hilbert spaces on an explicitly restricted static horizon-free geometry, common form core, and uniform relative comparison with $(1-\eta)\Delta>\epsilon$. Derive constants from renormalized gauge-invariant transfer or Hamiltonian estimates, not bare field energies. Separately, for a stationary black-hole exterior, construct actual gauge-invariant physical trial states localized toward the horizon and compute their normalized global-time energy including constraints and interactions, or prove an obstruction to such localization. A free scalar model cannot supply this missing gauge-theory argument. No implication from YM-GR-06 trapped surfaces to quantum mass gap is assumed; no Millennium Prize solution is claimed.

## Formal verification record

On 27 December 2026, all five companion Lean declarations passed kernel checking in LemmaPilot GitHub Actions run 52180244714 (Lean 4.33.1). 1 are axiom-free; 4 use only standard permitted axioms. All four exact finite regression tests passed. The companion file hash is 11346e31fd51bcbcc230e6aba38c712076a043b9d306cff951dc16102729e993. The pinned checked commit is f9b820bb4f2b968ca6c8da57df3ea6dbde873c83. The separate AUDIT.md contains the named axiom dependencies and reproduction instructions. The checked declarations are scaled_gap, lower_gap_obstruction, positive_gap_from_coercivity, trial_budget, nonzero_trial_denominator. The analytical continuum arguments are not yet formalized.

## References

1. K. D. Kokkotas and B. G. Schmidt, Quasi-Normal Modes of Stars and Black Holes, https://doi.org/10.12942/lrr-1999-2 (radial wave/tortoise framework).
2. A. Jaffe and E. Witten, Yang-Mills Existence and Mass Gap, https://www.claymath.org/millennium/yang-mills-the-maths-gap/.
3. I. Manoharan, Two Kernel-Checked Finite-Measure Implications in a Yang-Mills Reduction Chain, https://doi.org/10.5281/zenodo.25641912.
4. I. Manoharan, Interaction, Rotation and Curvature, https://sci-layer.vercel.app/articles/interaction-rotation-curvature.
