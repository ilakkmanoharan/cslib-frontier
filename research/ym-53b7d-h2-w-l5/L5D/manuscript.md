---
title: "Matched-transition overlap and a charged-sector coercivity certificate"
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
**Research ID:** YM-53B.7d-H2-W-L5-D | **Version:** 1.0 | Independent Researcher

**Preprint; AI-assisted drafting, mathematical analysis, implementation and formalization. Not independently peer reviewed. No claim of solving the Yang-Mills mass-gap problem.** Manuscript license: CC BY 4.0. Source code licensing follows applicable repository terms.

## Abstract

We derive a direct comparison on the compressed stationary edge weights for any character of a finite cyclic center. Matching a relative increment with its twist yields a rigorous weighted lower bound on charged energy; a neutral Poincare inequality then converts averaged overlap into a charged gap without a pointwise uniform overlap or path-congestion estimate.

## Setting and status conventions

For a finite spatial lattice with mesh $a$, periodic cubic physical volume $V$, and a compact connected simple group $G$ represented faithfully by unitary matrices $\rho$, use the finite-cutoff positive gauge-projected Wilson transfer $T=D K D$, where $D$ is the positive spatial Boltzmann multiplier and $K$ the gauge-averaged temporal kernel. With normalized Haar reference $\lambda$, strictly positive ground vector $h$ and eigenvalue $\Lambda$, set $\pi=h^2\lambda$ and $P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x))$. Work on the stationary real or complex $L^2(\pi)$ centered space. Assume the positive semidefinite transfer construction and finite-cutoff comparison established analytically in the cited predecessor; no continuum state is assumed. Let $E$ be conditional expectation onto a finite positive-mass partition, $Q_b=EP^bE$ on label functions, $b=\lceil\tau/a\rceil$, $\tau>0$. This is exact compression, not an assumption that projected trajectories are Markov.

The target uses the actual interacting running coupling $\beta(a)$ and an ordered mesh-then-volume limit. A constant for a fixed $a,V$ or a fixed strong-coupling regime is not a uniform weak-coupling result. The compact group center acts through a fixed periodic twist; for groups with trivial center only the neutral argument applies. We focus on a finite cyclic subgroup of the center and explicitly distinguish this from control of all physical collective modes. Each result below is an author-side analytical theorem under its displayed assumptions. The accompanying Lean file contains only discrete or arithmetic companion declarations, not formalization of Wilson integration, the Hilbert-space proof, or continuum QFT. Audit status is in the separate register.

## 1. The actual edge form (D1)

With $w(u,v,r)$ from L5A and a nontrivial character $\chi:Z\to\mathbb C$ with $|\chi|=1$, a character-sector function has the form $f(u,g)=\chi(g)F(u)$ (the opposite convention complex conjugates the character and leaves all energy estimates unchanged). Its norm squared is $E_{\bar\pi}|F|^2$. Its Dirichlet form is exactly
$$D_\chi(F)=\tfrac12\sum_{u,v,r}w(u,v,r)|F(u)-\chi(r)F(v)|^2 .$$
This follows by summing out the initial orientation. The neutral form has the same weights without the phase. The inequality $||A|-|B||\le|A-\chi(r)B|$ gives $D_0(|F|)\le D_\chi(F)$.

Fix $z$ with $\chi(z)\ne1$. Define $m(u,v,r)=\min(w(u,v,r),w(u,v,zr))$, $M=\sum m$, and
$$d(v)=\frac{\sum_{u,r}m(u,v,r)}{\bar\pi(v)}.$$
Stationarity gives $0\le d(v)\le1$ and $E_{\bar\pi}d=M$.

**Theorem D1 (matched transition energy).** Set $k_\chi=|1-\chi(z)|^2/8>0$. Then
$$D_\chi(F)\ge k_\chi E_{\bar\pi}d|F|^2.$$
*Proof.* Let $e_r=|F(u)-\chi(r)F(v)|^2$. The sum $\sum m(e_r+e_{zr})\le2\sum we_r=4D_\chi$. The first term is dominated by $w_r$; for the second reindex $r\mapsto zr$ and use $m_r\le w_{zr}$. For complex numbers $A,B,C$, $|A-B|^2+|A-C|^2\ge\frac12|B-C|^2$ by completing the square around $(B+C)/2$. Take $B=\chi(r)F(v),C=\chi(zr)F(v)$. Therefore $4D_\chi\ge\frac12|1-\chi(z)|^2\sum m|F(v)|^2$, as asserted. QED.

## 2. Convert averaged overlap to gap (D2)

Assume the neutral quotient has gap $B_0>0$, so $\operatorname{Var}_{\bar\pi}(|F|)\le D_\chi/B_0$. Write $H=|F|$, $h=E H$. With $0\le d\le1$,
$$\sqrt M h\le \|\sqrt d H\|_2+\|\sqrt d(H-h)\|_2\le \sqrt{D_\chi}(k_\chi^{-1/2}+B_0^{-1/2}).$$
It follows by $EH^2=\operatorname{Var}(H)+h^2$ that
$$\boxed{B_\chi\ge [B_0^{-1}+(k_\chi^{-1/2}+B_0^{-1/2})^2/M]^{-1}.}$$
This works for any nonnegative overlap mass $M>0$ (no positive lower bound on each $d(v)$). Finite centers have finitely many nontrivial characters; choose a separating twist per character. For a uniform family, the resulting constants require uniform $B_0$ and $M$ and a fixed group.

## 3. Affinity versus overlap

For two probability vectors $p,q$, Cauchy-Schwarz applied to $(\sqrt p-\sqrt q)(\sqrt p+\sqrt q)$ gives $TV(p,q)\le\sqrt{1-A^2}$. Thus $M=1-TV(w,w^z)\ge A^2/2$. Combine C1 with D2, or try to directly prove $M\ge m>0$ without bounded likelihood. The estimate is sufficient, not necessary: a charged-sector gap may hold even if a particular global twist affinity vanishes. An alternative is to prove the first line of D2 via a direct charged Poincare inequality, avoiding the global overlap requirement.

## 4. Finite tests and remaining estimates

For $Z_2$ and one orbit with probabilities $(1-\epsilon,\epsilon)$, exact overlap is $2\epsilon$ for $\epsilon\le1/2$, and exact charged energy for a constant amplitude is $2\epsilon |F|^2$. D1 is conservative and the inequality holds. A two-orbit chain with symmetric rational transition weights tests D1 for real amplitudes, including negative amplitudes; this is not a gauge simulation. The arithmetic companion is a discrete domination certificate only.

D3 (open): prove a uniform positive $M$ on the exact interacting running-coupling Wilson lattice, or a direct uniformly coercive charged form. D4 (open): control charged and neutral modes outside a single selected twist, including possible holonomy/topological collective degrees. The sector gap statement requires the neutral estimate from L5E.

## Verification and reproducibility

Exact character-sector form; matched transition dominance; explicit charged coercivity from averaged overlap and neutral Poincare. The included Lean companion has a narrowly scoped discrete statement audit; consult LEAN_AUDIT.md for the actual compiler result. Run tests using Python 3 and the source using Lean 4.33.1; see the shared parent README. No simulation of continuum gauge fields or independent mathematical review is claimed.

**Open D3/D4.** Actual interacting uniform charged overlap/coercivity, all collective modes and neutral gap are still missing.

## References and provenance

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. I. Manoharan, *Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices*, December 25, 2026. Public manuscript archived at https://github.com/ilakkmanoharan/ilak-conjectures/pull/6 ; exact source revision bedbe18fba91c4c01549f3501272223af3f9f414. Related predecessor: *Midpoint Free Energy of Global Center Transport on the Wilson Lattice: An Endpoint Obstruction and Localized Conditional Criterion*, Zenodo record https://zenodo.org/records/25638541 .
3. I. Manoharan, *Two Conditional Spectral Reductions in the Yang-Mills Mass-Gap Program*, https://zenodo.org/records/25646017 . The independent official H2 proofs by MonMothma1ABY and EugeneDraitsev are merged as https://github.com/lefttosolve2/open-math-agents/pull/368505 and https://github.com/lefttosolve2/open-math-agents/pull/369410 ; the author's parent reductions are PRs 333550 and 336178 respectively.
4. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, Annals of Applied Probability 14 (2004), 1741-1765, https://arxiv.org/abs/math/0503537 . Context for decomposition, not a uniform Wilson estimate.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83-112; II, 42 (1975), 281-305. Reconstruction context.
