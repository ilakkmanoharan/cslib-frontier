---
title: "Cut-supported center twists and charged Wilson transfer coercivity"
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

**Research ID:** YM-ACTUAL-L5D3-W | **Version:** 1.0 | Independent Researcher

**Status:** Restricted analytical theorems and conditional reductions. The required four-dimensional weak-coupling mass gap and relativistic continuum existence remain open. Lean companions have a limited arithmetic scope; consult LEAN_AUDIT.md for actual kernel results.

## Abstract

For the actual gauge-averaged Wilson time-slice kernel, a nontrivial central cut gives an explicit endpoint minorization and uniformity over the characters of a fixed finite center subgroup. We prove a charged gap at every positive finite cutoff without assuming global collective affinity. The bound deteriorates with the cut size and coupling, so it does not prove physical-scale coercivity along the four-dimensional weak-coupling trajectory. We define a sharper measurable transport certificate and give exact finite tests.

## 1. Question and setup

Let a periodic cubic spatial lattice of side lengths $L_i=N_i a$ have links $E$ and sites $X$. All periods have at least three vertices unless stated otherwise. Let $G$ be a fixed compact connected simple Lie group with a faithful unitary representation $\rho$ of dimension $d_\rho$. Set $s(g)=\operatorname{Re}\operatorname{tr}\rho(g)/d_\rho\in[-1,1]$. Fix $\beta>0$. Let $Z\subset Z(G)$ be a finite subgroup; if the center is trivial the charged problem is vacuous. Gauge transformations are $U^k_{xy}=k_x U_{xy}k_y^{-1}$, with normalized product Haar measure $d\lambda$ on links. On the gauge-invariant subspace the standard Wilson transfer has the positive continuous kernel
$$T(U,V)=D(U)K(U,V)D(V),\quad
K(U,V)=\int_{G^X}\exp\{\beta\sum_{e\in E}s(U_e (V^k_e)^{-1})\}\,dk,$$
where $D$ is the positive spatial plaquette half-weight. Harmless constant factors in $T$ cancel. By compactness, strict kernel positivity, and the standard Wilson reflection-positive transfer construction, $T$ has a simple positive top eigenvalue $\Lambda$ and unique normalized positive ground eigenfunction $h$, with $h$ gauge-invariant. The ground-state transform
$$P(U,dV)=\frac{T(U,V)h(V)}{\Lambda h(U)}d\lambda(V),\qquad \pi(dU)=h(U)^2d\lambda(U)$$
is a reversible self-adjoint positive Markov contraction (on the physical subspace), and $P^b$ represents $b$ Euclidean time steps. These are finite-volume standard ingredients, not a continuum assumption.

**D3-W1:** construct actual paths/energy bounds respecting gauge and center symmetries. **D3-W2:** quantify the scale of the estimate. **D3-W3 (open):** find a bound uniform along the running $\beta(a)$ and ordered infinite-volume limit.

## 2. Exact center action and temporal cut bound

Fix a direction $j$ and the sheet $C$ of positively oriented $j$-links crossing one periodic boundary plane. It has $m=\prod_{i\ne j} N_i$ links. For $z\in Z$ define $R_zU$ by multiplying links in $C$ by $z$ (inverse multiplier on reversed orientations). A spatial plaquette has zero signed intersections with the sheet. Centrality shows the plaquette holonomy, hence $D$, is unchanged. $R_z$ commutes with every gauge transformation and preserves product Haar. The simultaneous action on $U,V$ leaves each temporal trace unchanged: on twisted edges the central factors cancel. Thus $T(R_zU,R_zV)=T(U,V)$. Simplicity and positivity of the top eigenfunction yield $h(R_zU)=h(U)$ and hence $P$ is equivariant. A winding Wilson loop through the sheet transforms by the induced center representation, so this is a global symmetry, not necessarily a periodic gauge redundancy; no claim is made that it creates every possible charged sector.

For the action on the final endpoint alone each untwisted temporal term is unchanged and each twisted term changes by at most 2. Pointwise in the integrating gauge variable,
$$ e^{-2\beta m}\le\frac{\exp(\beta\sum_e s(U_e((R_zV)^k_e)^{-1}))}
{\exp(\beta\sum_e s(U_e(V^k_e)^{-1}))}\le e^{2\beta m}.$$
Integrating preserves the inequalities; the endpoint factors $D$ and $h$ cancel identically. Therefore for $\epsilon=e^{-2\beta m}$,
$$P(U,R_z A)\ge\epsilon P(U,A)\quad\text{for every Borel }A,z.$$
The inequality is valid before quotienting by gauge, so it remains valid for physical functions without selecting representatives or assuming a free quotient action.

## 3. All-character comparison by explicit stationary paths

Let $M=|Z|^{-1}\sum_{z\in Z} R_z^*$ be the orthogonal averaging operator on $L^2(\pi)$. Average the above endpoint domination to obtain the operator kernel inequality $P\ge\epsilon PM$ (entrywise, not operator order). In the nondegenerate case $\epsilon<1$, the remainder
$$R=(P-\epsilon PM)/(1-\epsilon)$$
is a Markov kernel, stationary for $\pi$, and a contraction on $L^2(\pi)$ by Jensen. It is also self-adjoint by equivariance. On every nontrivial character subspace $H_\chi$, $Mf=0$, hence $Pf=(1-\epsilon)Rf$. Consequently
$$\|P^b|_{H_\chi}\|\le(1-\epsilon)^b,\quad
\langle f,(I-P^b)f\rangle\ge[1-(1-\epsilon)^b]\|f\|^2.$$
For $\epsilon=1$, $P=PM$ and the conclusion holds with zero charged norm. The bound also holds on all of the orthogonal complement of the invariant sector. For a center-equivariant finite observation projection $E_o$, $E_oP^bE_o$ satisfies the same restricted quadratic-form estimate.

There is a direct path interpretation. Sample a stationary edge $(U,V)$ from $\pi(dU)P(U,dV)$ and choose $z$. The partner edge $(U,R_zV)$ has stationary density at least $\epsilon$ times that of the first edge. For $f(R_zV)=\chi(z)f(V)$, the two edge differences bound a difference of the phases. In detail,
$$|1-\chi(z)|^2|f(V)|^2\le 2|f(U)-f(V)|^2+2|f(U)-f(R_zV)|^2.$$
After integrating and applying the density domination, the directed-energy comparison gives
$$\mathcal E_P(f)\ge\frac{|1-\chi(z)|^2}{4(1+\epsilon^{-1})}\|f\|^2.$$
This two-edge walk is a legal gauge-compatible path from $V$ to $U$ to $R_zV$, equivalently a cycle on the central quotient with holonomy $z$. Its first leg is sampled in reverse and reversibility supplies its weight. The second leg has bounded stationary congestion as just calculated. The averaging result above is stronger and does not require choosing $z$ depending on $\chi$. All constants in this section are exact at fixed cutoff.

## 4. Physical-scale obstruction and an improved target

With physical duration $\tau$, $b=\lceil\tau/a\rceil$. The desired lower bound is independent of $a$ and volume. At fixed physical transverse lengths, $m=L_{\perp,1}L_{\perp,2}/a^2$. The certified lower bound is at most $b\exp(-2\beta m)$ by Bernoulli's inequality; this tends to zero as $a\to0$ along $\beta(a)\to\infty$. This concerns the *lower-bound certificate*, not an upper bound on the actual spectral gap. It does not show that Yang–Mills is gapless.

A sharper endpoint certificate can be measured on any fixed physical-duration transfer $P^b$. Let $p_b(U,V)$ denote its density relative to $\pi(dV)$ (strictly positive at finite cutoff), and set
$$c_b(U)=\int\min_{z\in Z}p_b(U,R_zV)\,\pi(dV).$$
The minimum defines a nonnegative center-invariant subkernel $J\le P^b$, with row mass $c_b(U)$. Both kernels are symmetric in $\pi$, since equivariance and taking all $z$ give $j(U,V)=j(V,U)$. The operator $J$ annihilates $H_\chi$ for $\chi\ne1$. If $\inf_U c_b(U)\ge\kappa>0$, then the symmetric remainder $P^b-J$ has row and column sums at most $1-\kappa$, so its $L^2$ norm is at most $1-\kappa$ by Schur's test. The charged gap is at least $\kappa$. This is an integrated overlap condition on actual time-block kernels; it can be strictly weaker than uniform pointwise density ratios. A direct holonomy path estimate with uniformly bounded weighted congestion from the predecessor is an alternative. Neither a uniform $\kappa$ nor uniform congestion is proved on the running-coupling trajectory.

## 5. Experiments and remaining hypotheses

The exact finite tests enumerate all link configurations on a small spatial two-torus with gauge group $\mathbb Z_2$, gauge-average the temporal weight at rational $e^{2\beta}$ and verify cut/gauge invariance, stationary-free kernel dominance, and invariance of the pointwise minimum. This is a finite discrete gauge illustration of the formulas, not a simulation of four-dimensional non-Abelian continuum Yang–Mills. The full proof above applies at finite cutoff to the stated compact group; the test is not its proof.

Open W-D1: show a physical-scale endpoint kernel minimum, or probabilistic path comparison, bounded below across $a,V$. W-D2: preserve control of all physical modes not just one sheet character. W-D3: control groups with trivial center by neutral estimates. The sheet area penalty is the decisive issue. Use the separate Lean source for arithmetic/minorization identities only; it does not formalize Haar integration, positivity of the Wilson transfer or the analytic spectral theorem.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459, https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292, https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471, https://doi.org/10.1016/0003-4916(78)90039-8. Strong-coupling confinement and lattice positivity precede this note.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, 2014, https://arxiv.org/abs/1308.4117.
6. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. The corrected reconstruction theorem has growth hypotheses; a single positive Gram form is not enough.
7. I. Manoharan, *Yang–Mills Wilson Spectral Research Program: Six L5A–L5F Preprints*, https://doi.org/10.5281/zenodo.25704849; parent research archive https://github.com/ilakkmanoharan/ilak-conjectures/tree/ae8a01cd188578ee3244549926d9a43dce006e94/research/ym-uniform-continuum-20261227.

**Authorship and status.** Ilakkuvaselvi Manoharan supplied the research program, objectives and conceptual direction; ChatGPT assisted literature retrieval, mathematical derivation, implementation, checking and writing. Independent expert and author review of the new derivations remains pending. These are research notes with explicit restricted theorems and conditional gates, not a claim of novelty priority or solution of the mass-gap problem. Manuscript CC BY 4.0 where the author holds rights; repository code terms apply to code. Exact compiler outcomes and artifact hashes are in the accompanying audit, not inferred from source presence.
