---
title: "Gauge-compatible defect transport and Wilson path-space entropy"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 28, 2026"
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

**Research ID:** L5D3-W3 | **Version:** 1.0 | Independent research

**Status:** Finite-cutoff analytical results and conditional reductions; no uniform Wilson gap or four-dimensional continuum construction claimed.

## Abstract

We construct a central sheet-growth path with an explicit perimeter bound and equivariant noncentral interpolation in law. On the actual Wilson ground-state transfer chain we derive a path-space relative-entropy identity and its endpoint projection. A strengthened common-overlap criterion follows by Jensen. The path-space computation identifies precisely a conditional entropy cancellation sufficient for a uniform endpoint estimate. None of the finite-cutoff estimates proves continuum-uniform congestion.

## 1. Definitions and objectives

Let $G$ be a compact connected simple Lie group, $\rho$ a faithful unitary representation, and $s(g)=\mathrm{Re}\,\mathrm{tr}\rho(g)/\dim\rho$. Use a periodic spatial lattice with periods $N_i\ge3$, spacing $a$, product Haar $dU$ and Wilson coupling $\beta\ge0$. Let $Z$ be a finite central subgroup. The transfer $T=DKD$ has $D(U)=\exp(\beta\sum_{p\ {\rm spatial}}s(U_p)/2)$ and $K(U,V)=\int\exp(\beta\sum_e s(U_e(V_e^k)^{-1}))\,dk$, where $V^k$ is a vertex gauge transform. Its normalized positive ground state is $h$ with eigenvalue $\Lambda$. Write $\pi=h^2dU$, $P(U,dV)=T(U,V)h(V)dV/(\Lambda h(U))$. Full central cut $R_z$ multiplies positively oriented direction-1 links crossing a fixed sheet by $z$. It commutes with the transfer, and uniqueness of the positive ground state gives $h(R_z U)=h(U)$ [1--3]. Fix physical time $\tau>0$ and $b=\lceil\tau/a\rceil$.

1. D3.1: construct gauge-compatible partial sheet paths with controlled geometric defects.
2. D3.2: compute actual stationary path entropy including ground-state terms.
3. D3.3: strengthen W2 average overlap [7]; specify sufficient uniform bounds.

## 2. Geometric transport with defects

**Theorem 1 (sheet perimeter).** Put $m=\min(N_2,N_3)$ and $n=\max(N_2,N_3)$. Fill the transverse $m\times n$ torus row by row in the length-$n$ direction, each row in cyclic order. For every prefix $C$, the number $B(C)$ of transverse nearest-neighbor edges between $C$ and its complement is at most $2m+2$. Partial cut multiplication $S_C$ by $z$ changes spatial plaquettes only on these boundary edges.

**Proof.** Each of $m$ columns contains a cyclic interval of filled sites, possibly empty/full; hence at most two vertical boundary edges per column. Only a single partially filled row contributes horizontal boundary edges, at most two. Every transverse nearest-neighbor edge corresponds to one spatial plaquette containing the two parallel direction-1 cut links: the central multiplier is $z$ or $z^{-1}$ exactly when one is selected, identity otherwise. Other plaquettes are unchanged. Therefore
$$|\log D(S_C U)^2-\log D(U)^2|\le2\beta(2m+2).$$
This is a perimeter rather than area estimate, but is not uniform in physical volume or cutoff.

**Theorem 2 (noncentral interpolation).** Choose a continuous curve $k_t$ from identity to $z$ (connected Lie group). While growing the prefix by one edge $e$, replace $U_e$ by $r_e k_t r_e^{-1}U_e$ with one Haar-distributed $r_e$ per changed edge, keeping completed central links. A vertex gauge transform $g$ sends this construction to the same path law by $r_e\mapsto g_{s(e)}r_e$. The law therefore descends to gauge orbits. At intermediate times, at most four additional spatial plaquettes change, since a spatial link touches four spatial plaquettes. The action-change bound is $2\beta(2m+6)$. Endpoints are exactly $U$ and $R_zU$. An elementary path segment changes just one edge: its occurrence law is singular against the positive Haar-based joint transition law whenever other continuous link coordinates stay identical. Random conjugation alone does not imply the W2 edge domination. A genuine spreading construction or alternative certificate is necessary.

## 3. Exact stationary path entropy

**Theorem 3 (central defect schedule).** Pick nested row-major prefixes $\varnothing=C_0\subseteq\cdots\subseteq C_b$ equal to the full sheet at $b$ (multi-edge increments allowed). Enlarge the stationary path law to include the temporal gauge integration variables $k_i$. Its density relative to product Haar is
$$
\Lambda^{-b} h(U_0)h(U_b)
\prod_{i=0}^{b-1}D(U_i)D(U_{i+1})
\exp[\beta\sum_{i,e}s(U_{i,e}(U_{i+1,e}^{k_i})^{-1})].
$$
Let $\mathbb P$ be this law and $\mathbb P^S$ its push-forward by $U_i\mapsto S_{C_i}U_i$ with $k_i$ unchanged. Write $\mathcal A$ for the sum of spatial traces (weight one at interior times, half at endpoints) and temporal traces. Haar translations preserve the reference measure; both endpoint ground-state factors are unchanged. Taking the log-density ratio yields the exact identity
$$D(\mathbb P\Vert\mathbb P^S)
=\beta\mathbb E_{\mathbb P}[\mathcal A(U,k)-\mathcal A(S^{-1}U,k)].$$
At intermediate slices only boundary plaquettes change. The temporal trace changes by a central multiplier precisely for edges in $C_i\triangle C_{i+1}$ because central factors commute with $k_i$. Nesting telescopes the total increments to $mn$. Since $s\in[-1,1]$,
$$D(\mathbb P\Vert\mathbb P^S)\le2\beta[mn+\sum_{0<i<b}B(C_i)].$$
Let $Q=\pi(dU)P^b(U,dV)$ and $Q^z=(\mathrm{id},R_z)_*Q$ be endpoint laws. The entropy chain rule on compact standard Borel spaces gives
$$\begin{split}
D(Q\Vert Q^z)&=D(\mathbb P\Vert\mathbb P^S)\\
&\quad-\int D(\mathbb P(\cdot|U,V)\Vert\mathbb P^S(\cdot|U,V))\,dQ.
\end{split}$$
Thus endpoint entropy is at most path entropy. A single abrupt jump gives upper cost $2\beta mn$; spreading the sheet controls instantaneous defects but retains the area term in the absolute-cost estimate. No lower bound on the true entropy follows from this upper bound. To get uniform endpoint KL by this route one needs cancellation from the bridge conditional KL, or a different coupling. Noncentral schedules require a separate temporal/gauge comparison; Theorem 2 does not prove this.

## 4. Sharpened average-overlap criterion

Write $p_z$ for the density of $Q^z$ relative to $\pi\otimes\pi$, $p=p_1$, and $\mu=\int\min_z p_z\,d(\pi\otimes\pi)$. Densities are strictly positive at finite cutoff. Set $L=\sum_{z\ne1}\log_+(p/p_z)$. Pointwise $\min_z p_z/p\ge e^{-L}$. Because $t\log(1/t)\le1/e$ on $0<t<1$, integrating the negative log-ratio part against $Q^z$ gives $\mathbb E_Q\log_+(p/p_z)\le D(Q\Vert Q^z)+1/e$. Jensen under probability $Q$ now yields
$$\boxed{\mu\ge \exp[-\sum_{z\ne1}D(Q\Vert Q^z)-(|Z|-1)/e].}$$
This improves W2's factor $1/2$ and doubled exponent. With its neutral Poincare constant $\delta>0$, W2 then gives charged coercivity at least $\mu\delta/(2\delta+2+\mu)$ simultaneously for nontrivial characters. Trivial center has no nontrivial character sectors. Uniform endpoint KL and uniform neutral coercivity are still hypotheses.

## 5. Open objectives and reproducibility

D3-W3-H1: construct an absolutely continuous weighted edge occurrence law and prove cutoff/volume-independent congestion. D3-W3-H2: alternatively bound the difference of path KL and bridge conditional KL uniformly at fixed physical time for all relevant twists. D3-W3-H3: establish the neutral input in L5E3-W3. The finite prefix counting and discrete entropy budgets have exact regression tests; no simulation of interacting non-Abelian weak-coupling Wilson entropy is asserted. The continuum problem remains open.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445--2459. https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283--292. https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471. https://doi.org/10.1016/0003-4916(78)90039-8.
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions*, Commun. Math. Phys. 31 (1973), 83--112; II, 42 (1975), 281--305.
5. A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute. https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
6. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, https://arxiv.org/abs/1308.4117.
7. I. Manoharan, *Wilson W2 research series*, https://doi.org/10.5281/zenodo.25707413.

**Disclosure:** Ilakkuvaselvi Manoharan supplied the research agenda, conceptual directions and objectives. ChatGPT assisted mathematical derivation, code, tests, drafting and literature synthesis. Independent expert review remains pending. These are supporting mathematical arguments and conditional research notes, not claims of priority or of solving Yang--Mills. Consult LEAN_AUDIT.md for actual formal verification status. The full analytic proofs are not Lean-formalized. CC BY 4.0 proposed for eligible author-owned manuscripts, subject to venue policy; software retains applicable repository terms.
