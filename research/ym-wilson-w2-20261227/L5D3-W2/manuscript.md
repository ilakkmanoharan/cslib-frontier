---
title: "Average-overlap and weighted phase transport for Wilson charged sectors"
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

**Research ID:** L5D3-W2 | **Version:** 1.0 | Independent research

**Status:** Restricted analytical theorems and conditional reductions; four-dimensional Yang–Mills existence and mass gap remain open.

## Abstract

An average common-subkernel bound yields charged coercivity assuming neutral coercivity, with a weighted transport alternative. A finite-torus obstruction rules out small-support flat central transport but not general localized gauge-compatible paths. Entropy supplies a sufficient average-overlap criterion. Uniform estimates for the actual weak-coupling Wilson family remain open.

## 1. Setup and objectives

Let $G$ be a compact connected simple group, $\rho$ a faithful unitary representation, and $Z$ a finite subgroup of its center. On a periodic spatial lattice with spacing $a$ and side lengths $N_i a$, use the positive Wilson transfer kernel $T=D K D$, where $D$ is the spatial half-weight and $K(U,V)=\int\exp(\beta\sum_e\operatorname{Re}\operatorname{tr}\rho(U_e(V_e^k)^{-1})/\dim\rho)\,dk$. With normalized positive ground state $h$ and eigenvalue $\Lambda$, $P(U,dV)=T(U,V)h(V)dV/(\Lambda h(U))$, reversible for $\pi=h^2dU$ (normalized product Haar underlying $dU$). The standard Wilson transfer supplies positivity on the physical gauge-invariant subspace. Let $b=\lceil\tau/a\rceil$ for fixed physical $\tau>0$; write $p$ for the density of $P^b$ relative to $\pi$, symmetric and nonnegative. A center twist $R_z$ along a full transverse cut preserves $\pi$, commutes with gauge transformations and the transfer. Define $\mathcal E(f)=\langle f,(I-P^b)f\rangle_\pi$. Characters label $f(R_zx)=\chi(z)f(x)$; trivial center means no nontrivial sectors.

1. D3-W2.1: replace minimum pointwise overlap by a stationary average.
2. D3-W2.2: bound it through relative entropy or an admissible weighted path flow.
3. D3-W2.3 (open): uniform actual Wilson bounds as $a\downarrow0$, $\beta(a)\uparrow\infty$, with volume control.

## 2. Average-overlap theorem

Let $j(x,y)=\min_{z\in Z}p(x,R_z y)$, $c(x)=\int j(x,y)d\pi(y)$ and $\mu=\int c\,d\pi$. Equivariance, symmetry, and closure under inverse give $j(x,y)=j(y,x)$ and independent center invariance in either variable. Thus $Jf=0$ for every nontrivial character by group averaging and $0\le c\le1$. For normalized charged $f$, the residual nonnegative symmetric kernel gives
$$\mathcal E(f)=\int c|f|^2d\pi+\tfrac12\iint(p-j)|f(x)-f(y)|^2d\pi(x)d\pi(y).$$
Consequently $\mathcal E(f)\ge\int c|f|^2$. Let $u=|f|$, $m=\int u$, $v=\operatorname{Var}(u)=1-m^2$. The modulus is neutral and gauge-invariant and $\mathcal E(u)\le\mathcal E(f)$ by the reverse triangle inequality. Suppose the neutral variance inequality $\mathcal E(g)\ge\delta\operatorname{Var}(g)$ holds with $\delta>0$. Then $v\le\mathcal E(f)/\delta$. Since $m^2\le2u^2+2(u-m)^2$ pointwise,
$$\mu(1-v)\le2\mathcal E(f)+2v,\qquad
\boxed{\mathcal E(f)\ge\frac{\mu\delta}{2\delta+2+\mu}.}$$
This bound holds simultaneously for all nontrivial characters without requiring $\inf_x c(x)>0$. Uniform positive $\mu,\delta$ at fixed physical time would imply charged coercivity; neither uniform input is proved here.

## 3. Entropic and weighted-path certificates

Let $Q=p\,\pi\otimes\pi$, $Q_z=p(x,R_zy)\pi\otimes\pi$. At finite Wilson cutoff the densities are strictly positive. Put $L=\sum_z\int\log_+(p/p_z)dQ$. For each $z$, the negative logarithmic contribution is at most $1/e$, since $t\log(1/t)\le1/e$ for $0<t<1$ against $Q_z$. Thus $L\le\sum_z(D(Q\|Q_z)+1/e)$. Markov's inequality shows $\sum_z\log_+(p/p_z)\le2L$ on $Q$-mass at least $1/2$ if $L>0$. There $j/p\ge e^{-2L}$. If $L=0$, $j=p$ almost everywhere. Hence $\mu\ge\tfrac12e^{-2L}$ for $L>0$. Uniform averaged endpoint KL is sufficient but open, and may fail on some trajectories.

For weights $\omega_z\ge0$, $\sum_z\omega_z=1$, take measurable probability laws of finite paths from $x$ to $R_zx$, integrated against $\pi(dx)\omega_z$. Give each occurrence positive weight $w_i$ and let $R_\gamma=\sum_i w_i^{-1}$. Define the directed edge measure $M$ by summing $R_\gamma w_i$ over path occurrences. If $M\le C p\,\pi\otimes\pi$, weighted Cauchy–Schwarz on the telescoping $f$ differences and integration yield
$$\sum_z\omega_z|1-\chi(z)|^2\|f\|_2^2\le2C\mathcal E(f).$$
If supported twists generate $Z$, minimum $\lambda_Z$ of the left coefficient over nontrivial characters is positive. The bound $\lambda_Z/(2C)$ is uniform if $C$ is uniform. Gauge-compatible means paths descend to physical states or their law is gauge-equivariant. Singular deterministic paths need not satisfy edge domination. Uniform localized Wilson congestion remains unproved.

## 4. Flat-central topology obstruction

A flat central link cochain has inverse on reversed links and plaquette product identity. Since $Z$ is abelian, multiplying plaquettes in a strip proves equal holonomies of all parallel winding lines in direction 1. If holonomy is nonidentity, each of the $N_2N_3$ edge-disjoint straight winding lines contains at least one nonidentity edge. Thus support has at least $N_2N_3$ links. Products of flat trivially winding local cochains cannot produce a nontrivial twist because the winding map is a homomorphism. A uniformly bounded-support central-flat algorithm cannot realize the desired charge under refinement. Noncentral paths and intermediate defects are not ruled out.

## 5. Reproducibility and next experiment

Exact finite tests check the scalar inequality, weighted Cauchy–Schwarz, and a reversible four-state example with small row overlap but positive average. Lean companions concern discrete algebra and sums only. Construct equivariant defect-moving paths with absolutely continuous weighted occurrence laws and bound their ground-state density ratio, or prove a uniform averaged twisted endpoint KL bound; simultaneously seek neutral coercivity in L5E3-W2. The actual uniform charged gap remains open.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459. https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292. https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471. https://doi.org/10.1016/0003-4916(78)90039-8.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, Clay Mathematics Institute, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. Corrected reconstruction requires more than reflection positivity.
6. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, https://arxiv.org/abs/1308.4117.
7. I. Manoharan, predecessor Wilson research series, https://doi.org/10.5281/zenodo.25706511. The preceding finite-cutoff results are not uniform weak-coupling estimates.

**Disclosure:** Ilakkuvaselvi Manoharan supplied the research agenda, conceptual direction and objectives. ChatGPT assisted derivations, implementation, checking, drafting and literature synthesis. Independent expert and author review of these new derivations is pending. The restricted theorems are mathematical arguments, not novelty or priority claims. The accompanying Lean files concern discrete supporting statements only, not the full analytic results; refer to LEAN_AUDIT.md for actual compiler and axiom audit. CC BY 4.0 proposed for author-owned manuscript content, subject to venue requirements; code retains applicable repository terms.
