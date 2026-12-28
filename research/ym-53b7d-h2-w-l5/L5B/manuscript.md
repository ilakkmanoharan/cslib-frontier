---
title: "An exact unit seed affinity and a binary collective-information diagnostic"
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
**Research ID:** YM-53B.7d-H2-W-L5-B | **Version:** 1.0 | Independent Researcher

**Preprint; AI-assisted drafting, mathematical analysis, implementation and formalization. Not independently peer reviewed. No claim of solving the Yang-Mills mass-gap problem.** Manuscript license: CC BY 4.0. Source code licensing follows applicable repository terms.

## Abstract

The center-blind endpoint orbit pair has identical marginals for the original and terminal-twisted Wilson pair laws. Its seed affinity is exactly one at every cutoff, irrespective of coupling or volume. For a Z2 twist, the complete pair affinity is exactly twice the mean square-root conditional Bernoulli variance. This reduces the remaining charge problem to nondegeneracy of the relative orientation.

## Setting and status conventions

For a finite spatial lattice with mesh $a$, periodic cubic physical volume $V$, and a compact connected simple group $G$ represented faithfully by unitary matrices $\rho$, use the finite-cutoff positive gauge-projected Wilson transfer $T=D K D$, where $D$ is the positive spatial Boltzmann multiplier and $K$ the gauge-averaged temporal kernel. With normalized Haar reference $\lambda$, strictly positive ground vector $h$ and eigenvalue $\Lambda$, set $\pi=h^2\lambda$ and $P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x))$. Work on the stationary real or complex $L^2(\pi)$ centered space. Assume the positive semidefinite transfer construction and finite-cutoff comparison established analytically in the cited predecessor; no continuum state is assumed. Let $E$ be conditional expectation onto a finite positive-mass partition, $Q_b=EP^bE$ on label functions, $b=\lceil\tau/a\rceil$, $\tau>0$. This is exact compression, not an assumption that projected trajectories are Markov.

The target uses the actual interacting running coupling $\beta(a)$ and an ordered mesh-then-volume limit. A constant for a fixed $a,V$ or a fixed strong-coupling regime is not a uniform weak-coupling result. The compact group center acts through a fixed periodic twist; for groups with trivial center only the neutral argument applies. We focus on a finite cyclic subgroup of the center and explicitly distinguish this from control of all physical collective modes. Each result below is an author-side analytical theorem under its displayed assumptions. The accompanying Lean file contains only discrete or arithmetic companion declarations, not formalization of Wilson integration, the Hilbert-space proof, or continuum QFT. Audit status is in the separate register.

## 1. The exact seed (B1)

Let $w$ be the normalized actual two-time relative-increment law from L5A. Let $w^z(u,v,r)=w(u,v,z^{-1}r)$. For probabilities $p,q$ on a finite space define Hellinger affinity $A(p,q)=\sum_x\sqrt{p(x)q(x)}\in[0,1]$. Zero marginal fibers are omitted. Choose the initial observation $O_0=(u,v)$, potentially already containing a large amount of center-blind information.

**Theorem B1 (unit seed).** $A(w_{O_0},w^z_{O_0})=1$ for every finite cutoff, $a,V$, every nonnegative coupling, every duration, and every $z$ in the twist group, under the equivariant labeling assumptions of A1-A2.

*Proof.* For each $(u,v)$, summing $w^z$ over $r$ merely permutes a finite sum, so the orbit pair probabilities are equal. Their affinity is the sum of that common probability law, exactly one. The same statement holds for any center-blind measurable sub-observation. QED.

There is no small-field approximation, comparison with Haar, or use of a volume-dependent bound here. This resolves the **seed** gate, not the full affinity gate. It purposely hides all relative-charge information at the initial stage, which must be revealed under a quantitative bound in L5C/L5D.

## 2. Exact Z2 factorization (B2)

For $Z=\{e,z\}$ with $z^2=e$, write $s(u,v)=w(u,v,e)+w(u,v,z)$ and $p(u,v)=w(u,v,e)/s(u,v)$. For the complete observable $O_J=(u,v,r)$,
$$A(w,w^z)=2\sum_{u,v}s(u,v)\sqrt{p(u,v)(1-p(u,v))}.$$
Also the overlap $M=\sum\min(w,w^z)=2\mathbb E_s\min(p,1-p)$. Both identities follow by adding the two terms in each fiber. Put $t=\min(p,1-p)\in[0,1/2]$. Since $t\le\sqrt{t(1-t)}\le\sqrt t$, $M\le A\le\sqrt{2 M}$ by Jensen. Consequently $A\ge\kappa>0$ implies $M\ge\kappa^2/2$. Conversely a uniform overlap is sufficient for an affinity bound.

**Theorem B2 (positive-mass conditional uncertainty).** If $\Pr_s(p\in[\delta,1-\delta])\ge\eta$ with $\delta\in(0,1/2]$, then $A\ge2\eta\sqrt{\delta(1-\delta)}$ and $M\ge2\eta\delta$. Conversely, if $M\ge m>0$, then $\Pr_s(t\ge m/4)\ge m/2$.

*Proof.* The first two bounds follow from the pointwise minima on the event. Conversely $E_s t=M/2$ and $t\le1/2$. Splitting at $m/4$ gives $M/2\le m/4+\Pr(t\ge m/4)/2$. QED.

This is a potentially useful weaker target than a uniform pointwise ratio bound. The weights are the actual orbit-pair law, not the untwisted product Haar law or a selected conditional distribution.

## 3. Obstruction and experiment

Consider the positive reversible kernel on two orientations with diagonal probability $1-\epsilon$ and off-diagonal $\epsilon$. Orbit is constant; seed affinity equals one for all $\epsilon$. The complete affinity is $2\sqrt{\epsilon(1-\epsilon)}$, which tends to zero. The charged one-step gap is $2\epsilon$. Taking $\epsilon=a^2$ gives the wrong physical scaling. This exact finite calibration is not a Wilson simulation; it shows why the seed theorem alone cannot yield a positive interacting gap.

## 4. Remaining physical objective

B3 (open): for the actual compressed Wilson law at $b=\lceil\tau/a\rceil$, show a positive probability of nondegenerate conditional orientation, or bound the overlap directly. The unit seed theorem does not answer this. For higher cyclic center use a character-separating twist and the full finite-group overlap, not the special binary formula.

## Verification and reproducibility

Unit seed affinity; exact Z2 affinity/overlap formulas and conditional nondegeneracy criterion. The included Lean companion has a narrowly scoped discrete statement audit; consult LEAN_AUDIT.md for the actual compiler result. Run tests using Python 3 and the source using Lean 4.33.1; see the shared parent README. No simulation of continuum gauge fields or independent mathematical review is claimed.

**Open B3.** A uniform positive mass of mixed relative-center fibers (or uniform full pair overlap) is not proved; the exact center-blind seed is resolved.

## References and provenance

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. I. Manoharan, *Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices*, December 25, 2026. Public manuscript archived at https://github.com/ilakkmanoharan/ilak-conjectures/pull/6 ; exact source revision bedbe18fba91c4c01549f3501272223af3f9f414. Related predecessor: *Midpoint Free Energy of Global Center Transport on the Wilson Lattice: An Endpoint Obstruction and Localized Conditional Criterion*, Zenodo record https://zenodo.org/records/25638541 .
3. I. Manoharan, *Two Conditional Spectral Reductions in the Yang-Mills Mass-Gap Program*, https://zenodo.org/records/25646017 . The independent official H2 proofs by MonMothma1ABY and EugeneDraitsev are merged as https://github.com/lefttosolve2/open-math-agents/pull/368505 and https://github.com/lefttosolve2/open-math-agents/pull/369410 ; the author's parent reductions are PRs 333550 and 336178 respectively.
4. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, Annals of Applied Probability 14 (2004), 1741-1765, https://arxiv.org/abs/math/0503537 . Context for decomposition, not a uniform Wilson estimate.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83-112; II, 42 (1975), 281-305. Reconstruction context.
