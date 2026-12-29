---
title: "Center-equivariant label hierarchies and exact collective observables"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 27, 2026"
geometry: margin=0.9in
fontsize: 11pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---
**Research ID:** YM-53B.7d-H2-W-L5-A | **Version:** 1.0 | Independent Researcher

**Preprint; AI-assisted drafting, mathematical analysis, implementation and formalization. Not independently peer reviewed. No claim of solving the Yang-Mills mass-gap problem.** Manuscript license: CC BY 4.0. Source code licensing follows applicable repository terms.

## Abstract

An equivariant finite observation hierarchy is constructed at every finite cutoff. A sufficiently fine center-refined partition carries a free center action on raw links, giving an exact orbit/relative-increment representation of the compressed two-time law. The construction preserves the prior action-budget comparison but does not establish an efficient physical blocking or any uniform affinity bound.

## Setting and status conventions

For a finite spatial lattice with mesh $a$, periodic cubic physical volume $V$, and a compact connected simple group $G$ represented faithfully by unitary matrices $\rho$, use the finite-cutoff positive gauge-projected Wilson transfer $T=D K D$, where $D$ is the positive spatial Boltzmann multiplier and $K$ the gauge-averaged temporal kernel. With normalized Haar reference $\lambda$, strictly positive ground vector $h$ and eigenvalue $\Lambda$, set $\pi=h^2\lambda$ and $P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x))$. Work on the stationary real or complex $L^2(\pi)$ centered space. Assume the positive semidefinite transfer construction and finite-cutoff comparison established analytically in the cited predecessor; no continuum state is assumed. Let $E$ be conditional expectation onto a finite positive-mass partition, $Q_b=EP^bE$ on label functions, $b=\lceil\tau/a\rceil$, $\tau>0$. This is exact compression, not an assumption that projected trajectories are Markov.

The target uses the actual interacting running coupling $\beta(a)$ and an ordered mesh-then-volume limit. A constant for a fixed $a,V$ or a fixed strong-coupling regime is not a uniform weak-coupling result. The compact group center acts through a fixed periodic twist; for groups with trivial center only the neutral argument applies. We focus on a finite cyclic subgroup of the center and explicitly distinguish this from control of all physical collective modes. Each result below is an author-side analytical theorem under its displayed assumptions. The accompanying Lean file contains only discrete or arithmetic companion declarations, not formalization of Wilson integration, the Hilbert-space proof, or continuum QFT. Audit status is in the separate register.

## 1. Objective and the finite label construction (A1)

Fix a periodic cut and a nontrivial finite cyclic central subgroup $Z$ acting by multiplication on a cut link (and on the other cut links as prescribed by the twist). In a faithful unitary representation put $d_R(x,y)=\|\rho(x)-\rho(y)\|_{op}$. For $z\ne e$, separation on any twisted link is $d_R(x,zx)=\|I-\rho(z)\|_{op}>0$. Since $Z$ is finite, its minimum $s_Z$ is positive. Compactness supplies a finite measurable product partition $\mathcal P$ such that each cell has projected diameter less than $s_Z$ on the selected link and $\beta\sum_i\operatorname{diam}(C_i)\le\eta$, for a fixed $\eta>0$ (refine the cells as necessary). Null cells are ignored. Define
$$\mathcal P^Z=\bigvee_{z\in Z} z\mathcal P.$$
A transformed cell is again a cell, because multiplication permutes the family of partitions. Every refined cell is contained in an original cell, so both the diameter and action-budget bounds are retained. The gauge-invariant ground measure is center-invariant; positive-mass cells are permuted by $Z$.

**Theorem A1 (exact freeness).** The $Z$ action on the positive-mass labels of $\mathcal P^Z$ is free.

*Proof.* If $zC=C$ and $x\in C$, then $x,zx\in C$. Their selected-link distance is at least $s_Z$ for nonidentity $z$, contradicting the strict diameter bound. Hence $z=e$. QED.

This uses raw link coordinates, not a claim that the action is free on the gauge-orbit quotient. For example an orbit may be fixed by a center transform after a gauge rotation; a character nontrivial on its stabilizer must vanish there. Do not silently use the free representation on such a quotient. Raw label functions are allowed for the positive gauge-projected extension of $P$; the projection kills nonphysical gauge-orthogonal directions. The earlier action-budget comparison, conditional on its stated finite-cutoff hypotheses, remains applicable to any refinement with the same cell-diameter budget.

## 2. Constructing nested observations (A2)

Choose finitely many bounded gauge-invariant functions supported on spatial blocks, e.g. normalized traces of contractible loops, and center-blind functions of paths/winding observables. Quantize each into a finite Borel partition; define each level by the common refinement of the preceding level, new quantized observations, and all their $Z$ translates. The hierarchy is nested and equivariant. At the last level include $\mathcal P^Z$, and any chosen additional labels. This constructs a hierarchy of finite observations, not a scale-efficient Wilson renormalization action.

Let $U$ be the finite set of label orbits; select one representative per orbit. Freeness gives label coordinates $(u,z)\in U\times Z$. Center invariance implies $\pi(u,z)=\bar\pi(u)/|Z|$. The compression commutes with simultaneous center multiplication. For a stationary pair $(X_0,X_b)$ record endpoint labels $(u,g),(v,h)$ and relative increment $r=g^{-1}h$; hence the center-invariant pair data are $(u,v,r)$ (cyclic $Z$). Under a terminal twist $z$, the tuple becomes $(u,v,zr)$.

**Theorem A2 (exact reduced pair law).** Put $w(u,v,r)=\bar\pi(u)Q_b((u,e),(v,r))$. Its entries are nonnegative, sum to one, have initial and terminal orbit marginals $\bar\pi$, and satisfy $w(u,v,r)=w(v,u,r^{-1})$.

*Proof.* Sum out the initial orientation in the stationary pair law, using center invariance; stationarity gives the two marginals, and detailed balance reverses endpoint order and inverts the relative increment. The terminal twist simply permutes $r$. QED.

## 3. Numerical and geometric checks

A finite cell label with a free two-element action is represented by an orbit index and a bit. The companion exact test checks involution, free action, the center-blind orbit projection and pair-increment covariance for all pairs of the two orientations. In the actual lattice the selected twisted-link separation is a representation-theoretic number, not a numerical proxy for a continuum bound. The number of fine labels can grow extremely rapidly; no complexity or locality bound follows from the construction. Gauge invariance of any proposed physical coarse observable must be checked separately.

## 4. Next directions

A3 (open): construct a physical-scale hierarchy with bounded effective interaction/renormalized conditional information and the required final sector observable; control exceptions uniformly on the actual running trajectory. A4 (open): make the construction efficient and gauge-invariant at physical scale without losing collective data, or prove a direct quadratic-form bound that avoids a full observation hierarchy.

## Verification and reproducibility

Finite free-label construction and orbit/relative-increment law; conditional applicability of prior action-budget comparison. The included Lean companion has a narrowly scoped discrete statement audit; consult LEAN_AUDIT.md for the actual compiler result. Run tests using Python 3 and the source using Lean 4.33.1; see the shared parent README. No simulation of continuum gauge fields or independent mathematical review is claimed.

**Open A3/A4.** Uniform physical-scale effective action and gauge-compatible quantitative locality are not proved. Exact free finite raw labels and nested observation construction are analytical results.

## References and provenance

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. I. Manoharan, *Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices*, December 25, 2026. Public manuscript archived at https://github.com/ilakkmanoharan/ilak-conjectures/pull/6 ; exact source revision bedbe18fba91c4c01549f3501272223af3f9f414. Related predecessor: *Midpoint Free Energy of Global Center Transport on the Wilson Lattice: An Endpoint Obstruction and Localized Conditional Criterion*, Zenodo record https://zenodo.org/records/25638541 .
3. I. Manoharan, *Two Conditional Spectral Reductions in the Yang-Mills Mass-Gap Program*, https://zenodo.org/records/25646017 . The independent official H2 proofs by MonMothma1ABY and EugeneDraitsev are merged as https://github.com/lefttosolve2/open-math-agents/pull/368505 and https://github.com/lefttosolve2/open-math-agents/pull/369410 ; the author's parent reductions are PRs 333550 and 336178 respectively.
4. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, Annals of Applied Probability 14 (2004), 1741-1765, https://arxiv.org/abs/math/0503537 . Context for decomposition, not a uniform Wilson estimate.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83-112; II, 42 (1975), 281-305. Reconstruction context.
