---
title: "Relative boundary energy and a scale-preserving neutral Poincare reduction"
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
**Research ID:** YM-53B.7d-H2-W-L5-E | **Version:** 1.0 | Independent Researcher

**Preprint; AI-assisted drafting, mathematical analysis, implementation and formalization. Not independently peer reviewed. No claim of solving the Yang-Mills mass-gap problem.** Manuscript license: CC BY 4.0. Source code licensing follows applicable repository terms.

## Abstract

We establish a neutral quotient Poincare comparison using orthogonal variance decomposition and an explicit relative boundary-error constant. This avoids multiplying the restriction and aggregate gaps when each is small at microscopic scale. An exit-rate condition makes the relative constant directly testable; uniform estimates on actual Wilson modes remain open.

## Setting and status conventions

For a finite spatial lattice with mesh $a$, periodic cubic physical volume $V$, and a compact connected simple group $G$ represented faithfully by unitary matrices $\rho$, use the finite-cutoff positive gauge-projected Wilson transfer $T=D K D$, where $D$ is the positive spatial Boltzmann multiplier and $K$ the gauge-averaged temporal kernel. With normalized Haar reference $\lambda$, strictly positive ground vector $h$ and eigenvalue $\Lambda$, set $\pi=h^2\lambda$ and $P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x))$. Work on the stationary real or complex $L^2(\pi)$ centered space. Assume the positive semidefinite transfer construction and finite-cutoff comparison established analytically in the cited predecessor; no continuum state is assumed. Let $E$ be conditional expectation onto a finite positive-mass partition, $Q_b=EP^bE$ on label functions, $b=\lceil\tau/a\rceil$, $\tau>0$. This is exact compression, not an assumption that projected trajectories are Markov.

The target uses the actual interacting running coupling $\beta(a)$ and an ordered mesh-then-volume limit. A constant for a fixed $a,V$ or a fixed strong-coupling regime is not a uniform weak-coupling result. The compact group center acts through a fixed periodic twist; for groups with trivial center only the neutral argument applies. We focus on a finite cyclic subgroup of the center and explicitly distinguish this from control of all physical collective modes. Each result below is an author-side analytical theorem under its displayed assumptions. The accompanying Lean file contains only discrete or arithmetic companion declarations, not formalization of Wilson integration, the Hilbert-space proof, or continuum QFT. Audit status is in the separate register.

## 1. Setup (E1)

Let $K$ be the finite reversible neutral orbit kernel of $Q_b$, with stationary $\nu=\bar\pi$. Let $U=\bigsqcup_j S_j$ be a finite positive-mass partition. Define $m=E_\nu[f\mid S_j]$, $h=f-m$, and the form
$$D(f)=\tfrac12\sum_{x,y}\nu(x)K(x,y)|f(x)-f(y)|^2=D_{in}(f)+D_{out}(f),$$
where in/out denote within/across the partition. Both are seminorm squares. The restriction chains retain within-sector transitions and put the outgoing probability into holding; their stationary laws are $\nu(\cdot\mid S_j)$. The aggregate kernel has conductances summed over sectors and stationary sector masses. For complex $f$, use variance $E|f-Ef|^2$.

Assume three estimable constants: (i) each restriction Poincare gap $\alpha>0$ so $\|h\|^2\le D_{in}(f)/\alpha$; (ii) the aggregate gap $\gamma>0$ so $\operatorname{Var}(m)\le D_{out}(m)/\gamma$; (iii) relative boundary inequality $D_{out}(h)\le C D_{in}(f)$ for some $C\ge0$.

**Theorem E1 (scale-preserving neutral bound).**
$$B_0\ge [\alpha^{-1}+(1+C)\gamma^{-1}]^{-1}.$$
*Proof.* By variance orthogonality, $\operatorname{Var}(f)=\|h\|^2+\operatorname{Var}(m)$. On the weighted space of inter-sector edge differences, the triangle inequality gives $\sqrt{D_{out}(m)}\le\sqrt{D_{out}(f)}+\sqrt{C D_{in}(f)}$. Cauchy-Schwarz in two real coordinates bounds its square by $(1+C)(D_{out}(f)+D_{in}(f))$. Substitute the three hypotheses and the variance identity. This yields E1 without the product of two microscopic gaps. QED.

## 2. A directly estimable relative boundary condition (E2)

Define $e(x)=\sum_{y\notin S(x)}K(x,y)$, $e_* = \max_x e(x)$. By $|h(x)-h(y)|^2\le2(|h(x)|^2+|h(y)|^2)$ and detailed balance,
$$D_{out}(h)\le2\sum_x\nu(x)e(x)|h(x)|^2\le 2e_*\|h\|^2.$$
Thus $C\le 2e_*/\alpha$ is sufficient. The bound can be tightened by a weighted relative exit inequality in place of the sup. For $\alpha\ge u a$, $\gamma\ge v a$ and $e_*\le w a$ at microscopic duration, E1 gives
$$B_0\ge a\,[u^{-1}+(1+2w/u)v^{-1}]^{-1}.$$
At physical duration instead seek fixed positive $\alpha,\gamma$ and bounded $C$, then E1 gives a strictly positive constant. The partition must capture true slow collective modes. It cannot rely only on small plaquette deviations: flat periodic holonomies can have identical action but differing winding observables.

## 3. Calibration and countermeasure

For a four-state reversible chain with two sectors of size two, within-sector flips of probability $\alpha/2$, corresponding-index cross-sector flips of probability $\gamma/2$, and otherwise holding, the stationary law is uniform when probabilities sum to at most one. Walsh modes have gaps $\alpha$, $\gamma$, $\alpha+\gamma$, so actual gap is $\min(\alpha,\gamma)$. E1's lower bound with $C=\gamma/\alpha$ is correct and of order $a$ when both are proportional to $a$. If cross-sector exits are large compared with the restriction gap, the simple $e_*$ bound is insufficient; this does not disprove the desired gap. Use the actual relative boundary form, a different partition, or a direct Poincare inequality. Regressions check these finite rational identities and the lower-bound ordering.

## 4. Research obligations

E3 (open): construct a sector partition of the actual interacting Wilson neutral orbit kernel with physical locality and collective data. Prove uniform restriction and aggregate estimates and the relative boundary budget at the actual running coupling. E4 (open): prove direct neutral Poincare coercivity when a useful partition cannot be identified. In groups with trivial center this is the main gap target rather than a subsidiary charged estimate.

## Verification and reproducibility

Neutral restriction/aggregate comparison with relative boundary error and scale-preserving explicit exit criterion. The included Lean companion has a narrowly scoped discrete statement audit; consult LEAN_AUDIT.md for the actual compiler result. Run tests using Python 3 and the source using Lean 4.33.1; see the shared parent README. No simulation of continuum gauge fields or independent mathematical review is claimed.

**Open E3/E4.** Actual uniform neutral Poincare gap, physical partition, restriction/aggregate and relative energy estimates are not established.

## References and provenance

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. I. Manoharan, *Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices*, December 25, 2026. Public manuscript archived at https://github.com/ilakkmanoharan/ilak-conjectures/pull/6 ; exact source revision bedbe18fba91c4c01549f3501272223af3f9f414. Related predecessor: *Midpoint Free Energy of Global Center Transport on the Wilson Lattice: An Endpoint Obstruction and Localized Conditional Criterion*, Zenodo record https://zenodo.org/records/25638541 .
3. I. Manoharan, *Two Conditional Spectral Reductions in the Yang-Mills Mass-Gap Program*, https://zenodo.org/records/25646017 . The independent official H2 proofs by MonMothma1ABY and EugeneDraitsev are merged as https://github.com/lefttosolve2/open-math-agents/pull/368505 and https://github.com/lefttosolve2/open-math-agents/pull/369410 ; the author's parent reductions are PRs 333550 and 336178 respectively.
4. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, Annals of Applied Probability 14 (2004), 1741-1765, https://arxiv.org/abs/math/0503537 . Context for decomposition, not a uniform Wilson estimate.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83-112; II, 42 (1975), 281-305. Reconstruction context.
