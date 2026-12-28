---
title: "Overlapping-block maximal correlation and multiscale Wilson coercivity"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 27, 2026"
geometry: margin=0.76in
fontsize: 10pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---

**Research ID:** L5E3-W2 | **Version:** 1.0 | Independent research

**Status:** Restricted analytical theorems and conditional reductions; four-dimensional Yang–Mills existence and mass gap remain open.

## Abstract

A two-projection inequality yields a block variance recursion with explicit multiplicative losses. Summable correlations control loss independently of refinement and chi-square influence bounds maximal correlation. Wilson conditional independence does not imply the required integrated weak-coupling estimates. The bridge to physical-time transfer remains separate.

## 1. Setup and objectives

For fixed boundary use Wilson law $\nu(dU)=Z^{-1}\exp(\beta\sum_p s(U_p))\prod_e dU_e$ with normalized trace $s$. Variance statements hold on the full $L^2$ and hence on gauge-invariant functions where relevant. A Gibbs heat-bath gap is different from the neutral ground-state transfer gap at fixed physical time.

1. E3-W2.1: local influence-to-variance criterion at arbitrary coupling subject to hypotheses.
2. E3-W2.2: cutoff-independent recursion under summable physical-scale loss.
3. E3-W2.3 (open): actual running Wilson influence and physical-time comparison.

## 2. Two overlapping blocks

For parent $B$ with fixed exterior let $A_1,A_2$ cover $B$. In its conditional Hilbert space set $P_i f=\mathbb E[f\mid B\setminus A_i]$, orthogonal projections. Restrict to centered functions and let $r=\|P_1P_2\|\in[0,1]$. This equals maximum absolute centered correlation of unit functions in the two ranges, by the characterization of projection norm. For $S=P_1+P_2$,
$$\|Sf\|^2\le(1+r)(\|P_1f\|^2+\|P_2f\|^2)=(1+r)\langle f,Sf\rangle.$$
The cross term is bounded by $2|\langle P_1f,P_2f\rangle|\le r(\|P_1f\|^2+\|P_2f\|^2)$. Cauchy–Schwarz gives $\|Sf\|\le(1+r)\|f\|$ (including zero). Hence
$$(1-r)\operatorname{Var}(f)\le
\mathbb E\operatorname{Var}(f\mid B\setminus A_1)+\mathbb E\operatorname{Var}(f\mid B\setminus A_2).$$
The two-block loss is $(1-r)^{-1}$ for $r<1$; no independence is assumed.

## 3. Multiscale recursion

Define $\mathcal D_B(f)=\mathbb E_\nu\operatorname{Var}(f\mid B^c)$. Condition on $B^c$, assume the bound $r_B$ uniformly (essentially) over boundary, and average:
$$\mathcal D_B\le(1-r_B)^{-1}(\mathcal D_{A_1}+\mathcal D_{A_2}).$$
Iterate along a finite covering tree, allowing repeated block labels. If root is the full variable set,
$$\operatorname{Var}_\nu(f)\le\sum_{\ell\text{ leaf}}\left(\prod_{B\text{ ancestor of }\ell}(1-r_B)^{-1}\right)\mathcal D_\ell(f).$$
Suppose each level $j$ has $r_B\le r_j\le r_*<1$ and $\sum_j r_j\le R$. Since $-\log(1-r)\le r/(1-r_*)$, the products are bounded by $e^{R/(1-r_*)}$. If each leaf label appears at most $M$ times and the terminal inequality $\sum_{\ell\text{ distinct}}\mathcal D_\ell\le K\mathcal B$ holds for a nonnegative form $\mathcal B$, then
$$\operatorname{Var}_\nu(f)\le MK e^{R/(1-r_*)}\mathcal B(f).$$
Exact overlap accounting is required. Random covers also work if path weights and leaf loads are bounded after averaging; linearity gives the same integrated inequality. For physical time $\tau$, separately assume a variance-preserving correspondence between the neutral transfer functions $g$ and Gibbs observables $f$, and $\langle g,(I-P^b)g\rangle_\pi\ge k\mathcal B(f)$ for $b=\lceil\tau/a\rceil$. Then physical gap is at least $k/[MK e^{R/(1-r_*)}]$. The correspondence and comparison are indispensable, not automatic. Alternatively run the projection estimate directly under the ground-state measure, controlling its conditional laws.

## 4. Influence certificate and counterexample

For exteriors $X,Y$ in the two projection ranges under the parent conditional law, suppose $d\nu_{XY}=q\,d(\nu_X\otimes\nu_Y)$. Mean-zero unit $u(X),v(Y)$ have correlation $\int uv(q-1)d(\nu_X\otimes\nu_Y)$. Cauchy–Schwarz gives
$$r\le\min\{1,\|q-1\|_2\}.$$
Summable conditional chi-square square roots uniform over boundaries and scales therefore suffice; this is a strong conditional criterion, not a weak-coupling assertion.

Actual Wilson conditional laws factorize across parts with no common plaquette after fixing all separator links, because their exponential terms and Haar factors split. Independence need not persist after integrating the separator. For unbiased sign $S$, let sign bits $X,Y$ be conditionally independent given $S$, with $\Pr(X=S)=\Pr(Y=S)=1-\epsilon$. Then $\mathbb E[XY]=(1-2\epsilon)^2\to1$ despite full support for $0<\epsilon<1/2$. Thus local conditional independence is not uniform mixing. Strong-coupling Dobrushin bounds cannot be extended to large $\beta$ merely by extrapolation.

## 5. Reproducibility and next steps

Lean checks discrete aggregation and scaled comparison only. Exact rational tests check the covariance counterexample, recursion products and multiplicity. Choose physical separator thickness; prove conditional maximal-correlation estimates or energy-weighted replacements for gauge-invariant observables, track overlap and boundary effects, and derive physical transfer/Gibbs comparison uniformly along $\beta(a)$. These actual Wilson inputs remain open.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459. https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292. https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471. https://doi.org/10.1016/0003-4916(78)90039-8.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. Corrected reconstruction requires more than reflection positivity.
6. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, https://arxiv.org/abs/1308.4117.
7. I. Manoharan, predecessor Wilson research series, https://doi.org/10.5281/zenodo.25706511. The preceding finite-cutoff results are not uniform weak-coupling estimates.

**Disclosure:** Ilakkuvaselvi Manoharan supplied the research agenda, conceptual direction and objectives. ChatGPT assisted derivations, implementation, checking, drafting and literature synthesis. Independent expert and author review of these new derivations is pending. The restricted theorems are mathematical arguments, not novelty or priority claims. The accompanying Lean files concern discrete supporting statements only, not the full analytic results; refer to LEAN_AUDIT.md for actual compiler and axiom audit. CC BY 4.0 proposed for author-owned manuscript content, subject to venue requirements; code retains applicable repository terms.
