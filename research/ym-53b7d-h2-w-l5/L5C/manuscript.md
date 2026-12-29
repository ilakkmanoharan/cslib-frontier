---
title: "Exceptional-fiber budgets for renormalized midpoint affinity"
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
**Research ID:** YM-53B.7d-H2-W-L5-C | **Version:** 1.0 | Independent Researcher

**Preprint; AI-assisted drafting, mathematical analysis, implementation and formalization. Not independently peer reviewed. No claim of solving the Yang-Mills mass-gap problem.** Manuscript license: CC BY 4.0. Source code licensing follows applicable repository terms.

## Abstract

We prove a refinement criterion that permits exceptional fibers without requiring global bounded log likelihood. The criterion gives quantitative uniform affinity from bounded total expected good-fiber oscillation and bad-fiber probabilities, provided no single stage loses almost all overlap. It isolates the remaining interacting weak-coupling task.

## Setting and status conventions

For a finite spatial lattice with mesh $a$, periodic cubic physical volume $V$, and a compact connected simple group $G$ represented faithfully by unitary matrices $\rho$, use the finite-cutoff positive gauge-projected Wilson transfer $T=D K D$, where $D$ is the positive spatial Boltzmann multiplier and $K$ the gauge-averaged temporal kernel. With normalized Haar reference $\lambda$, strictly positive ground vector $h$ and eigenvalue $\Lambda$, set $\pi=h^2\lambda$ and $P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x))$. Work on the stationary real or complex $L^2(\pi)$ centered space. Assume the positive semidefinite transfer construction and finite-cutoff comparison established analytically in the cited predecessor; no continuum state is assumed. Let $E$ be conditional expectation onto a finite positive-mass partition, $Q_b=EP^bE$ on label functions, $b=\lceil\tau/a\rceil$, $\tau>0$. This is exact compression, not an assumption that projected trajectories are Markov.

The target uses the actual interacting running coupling $\beta(a)$ and an ordered mesh-then-volume limit. A constant for a fixed $a,V$ or a fixed strong-coupling regime is not a uniform weak-coupling result. The compact group center acts through a fixed periodic twist; for groups with trivial center only the neutral argument applies. We focus on a finite cyclic subgroup of the center and explicitly distinguish this from control of all physical collective modes. Each result below is an author-side analytical theorem under its displayed assumptions. The accompanying Lean file contains only discrete or arithmetic companion declarations, not formalization of Wilson integration, the Hilbert-space proof, or continuum QFT. Audit status is in the separate register.

## 1. Exact conditional refinement

Let $O_0,\ldots,O_J$ be nested observations of two actual pair laws, the last resolving the complete sector observable in L5A. At level $j$, denote the laws by $p_j,q_j$, their affinity by $A_j>0$, and the normalized geometric-mean marginal by $\omega_j(x)=\sqrt{p_j(x)q_j(x)}/A_j$. On a parent fiber let $r_j(x)$ be the conditional affinity of its children. By expanding the finite sums,
$$A_{j+1}=A_j E_{\omega_j}r_j=A_j(1-d_j),\quad d_j=E_{\omega_j}(1-r_j).$$
The formula uses the midpoint law of the **current projected pair**, not a fixed untwisted history law. From L5B, $A_0=1$ for a center-blind seed.

## 2. New good/exceptions split (C1)

Assume a measurable good event $G_j$ in the parent fibers and an upper bound $b_j(x)$ on the essential oscillation of the log unnormalized child likelihood ratio on $G_j$. The normalized log ratio lies in $[-b_j,b_j]$, since its density ratio has mean one. In the finite case the chord of $\sqrt r$ between $e^{-b_j}$ and $e^{b_j}$ lies below the graph and evaluates at 1 to $\operatorname{sech}(b_j/2)$. Hence $r_j\ge\operatorname{sech}(b_j/2)$ on the good event. For $y\ge0$, $\log\cosh(y)\le y^2/2$ by integration of $\tanh y\le y$, and $1-e^{-u}\le u$. Therefore
$$d_j\le\epsilon_j+\tfrac18 E_{\omega_j}[b_j^2\mathbf1_{G_j}] =: c_j,$$
where $\epsilon_j=\omega_j(G_j^c)$. The bad fibers can have arbitrarily large log-likelihood oscillation; only their midpoint mass is charged.

**Theorem C1 (uniform exceptional budget).** Given $A_0\ge\eta_0>0$, $d_j\le d_*<1$ for all refinements, and $\sum_j c_j\le C$, then
$$A_J\ge\eta_0\exp[-C/(1-d_*)].$$
If instead $\sum c_j\le1-\delta$ with $\delta>0$, no separate per-level slack is necessary and $A_J\ge\eta_0\delta$.

*Proof.* For the first result take logarithms of the exact product, using $-\log(1-d)\le d/(1-d_*)$. For the second, $\prod(1-d_j)\ge1-\sum d_j$ by induction with nonnegative factors (or a union bound). Positive partial products are guaranteed by the strict budgets. QED.

A dyadic sufficient target: $\epsilon_j\le E2^{-\gamma j}$ and $b_j\le B2^{-\gamma j/2}$ on $G_j$, $\gamma>0$. The total cost is at most $(E+B^2/8)/(1-2^{-\gamma})$. If smallness fails, a nonvanishing *finite prefix* affinity and a strict tail budget suffice: start C1 at that prefix, not at a zero-affinity stage.

## 3. Why a bare Wilson action estimate is not enough

At fixed support the earlier $\operatorname{sech}(6\beta k)$ bound is uniform in transverse volume but can vanish as $\beta(a)$ grows or a block contains more links. The oscillation in C1 concerns the conditional effective likelihood on a fiber after marginalizing all unresolved links and conditioning on the exact retained observations. It is not the oscillation of the total bare plaquette action, which generally grows with the number of links. The known rectangular global-affinity obstruction cannot be ignored. A center-resolving observation must be tested on the intended isotropic ordered limits.

## 4. Reproducible finite experiment

Exact rational losses $d_j=2^{-j-3}$ with four or more levels give a finite product bounded below by its union bound. A single nearly total loss and tiny remaining losses demonstrates why an upper bound on total loss alone (if exceeding one) does not prevent a vanishing final overlap. Exact tests check the union-bound and dyadic-tail arithmetic; they do not sample Wilson histories.

## 5. Research obligation

C2 (open): derive the good-fiber log-oscillation and actual midpoint exceptional probabilities on the interacting renormalized trajectory. First attempt a shell-local influence estimate on scale-adapted conditional Wilson effective actions and account for rare fields under $\omega_j$. An estimate on ordinary $p_j$-probabilities alone does not suffice. Prove all finite-prefix nondegeneracy including the final collective label; if this cannot be done, use the direct energy route in L5D.

## Verification and reproducibility

Exceptional-fiber splitting, finite product certificate, strict slack and finite-prefix/tail reduction. The included Lean companion has a narrowly scoped discrete statement audit; consult LEAN_AUDIT.md for the actual compiler result. Run tests using Python 3 and the source using Lean 4.33.1; see the shared parent README. No simulation of continuum gauge fields or independent mathematical review is claimed.

**Open C2.** Construct the actual running-coupling renormalized conditional likelihood estimates and uniform midpoint exceptional-field budget, including collective tail.

## References and provenance

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. I. Manoharan, *Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices*, December 25, 2026. Public manuscript archived at https://github.com/ilakkmanoharan/ilak-conjectures/pull/6 ; exact source revision bedbe18fba91c4c01549f3501272223af3f9f414. Related predecessor: *Midpoint Free Energy of Global Center Transport on the Wilson Lattice: An Endpoint Obstruction and Localized Conditional Criterion*, Zenodo record https://zenodo.org/records/25638541 .
3. I. Manoharan, *Two Conditional Spectral Reductions in the Yang-Mills Mass-Gap Program*, https://zenodo.org/records/25646017 . The independent official H2 proofs by MonMothma1ABY and EugeneDraitsev are merged as https://github.com/lefttosolve2/open-math-agents/pull/368505 and https://github.com/lefttosolve2/open-math-agents/pull/369410 ; the author's parent reductions are PRs 333550 and 336178 respectively.
4. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, Annals of Applied Probability 14 (2004), 1741-1765, https://arxiv.org/abs/math/0503537 . Context for decomposition, not a uniform Wilson estimate.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83-112; II, 42 (1975), 281-305. Reconstruction context.
