---
title: "Conditional microscopic and physical spectral-gap assembly"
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
**Research ID:** YM-53B.7d-H2-W-L5-F | **Version:** 1.0 | Independent Researcher

**Preprint; AI-assisted drafting, mathematical analysis, implementation and formalization. Not independently peer reviewed. No claim of solving the Yang-Mills mass-gap problem.** Manuscript license: CC BY 4.0. Source code licensing follows applicable repository terms.

## Abstract

We assemble the preceding finite-cutoff reductions into an explicit conditional Wilson physical-time and microscopic spectral bound. A uniform neutral estimate and a uniform complete sector overlap (or direct charged estimate), combined with the finite-cutoff action-budget comparison, would imply the desired lattice gap scaling. A separate conditional passage to a reconstructed continuum theory is stated precisely; existence and nontriviality remain unresolved.

## Setting and status conventions

For a finite spatial lattice with mesh $a$, periodic cubic physical volume $V$, and a compact connected simple group $G$ represented faithfully by unitary matrices $\rho$, use the finite-cutoff positive gauge-projected Wilson transfer $T=D K D$, where $D$ is the positive spatial Boltzmann multiplier and $K$ the gauge-averaged temporal kernel. With normalized Haar reference $\lambda$, strictly positive ground vector $h$ and eigenvalue $\Lambda$, set $\pi=h^2\lambda$ and $P(x,dy)=T(x,y)h(y)\lambda(dy)/(\Lambda h(x))$. Work on the stationary real or complex $L^2(\pi)$ centered space. Assume the positive semidefinite transfer construction and finite-cutoff comparison established analytically in the cited predecessor; no continuum state is assumed. Let $E$ be conditional expectation onto a finite positive-mass partition, $Q_b=EP^bE$ on label functions, $b=\lceil\tau/a\rceil$, $\tau>0$. This is exact compression, not an assumption that projected trajectories are Markov.

The target uses the actual interacting running coupling $\beta(a)$ and an ordered mesh-then-volume limit. A constant for a fixed $a,V$ or a fixed strong-coupling regime is not a uniform weak-coupling result. The compact group center acts through a fixed periodic twist; for groups with trivial center only the neutral argument applies. We focus on a finite cyclic subgroup of the center and explicitly distinguish this from control of all physical collective modes. Each result below is an author-side analytical theorem under its displayed assumptions. The accompanying Lean file contains only discrete or arithmetic companion declarations, not formalization of Wilson integration, the Hilbert-space proof, or continuum QFT. Audit status is in the separate register.

## 1. Dependencies and quantitative assembly

Let the finite action-budget comparison from the preceding actual finite-cutoff analysis hold with $\theta=e^{-4\eta}>0$:
$$\theta B_b\le g_b\le B_b,\quad g_b=1-\|P^b\|_0,\quad B_b=1-\|Q_b\|_0.$$
The preceding comparison must be audited on the exact gauge-projected Wilson transfer and the action-budget refinement; we use it as a stated hypothesis, not reprove it here. $P$ is self-adjoint and positive semidefinite, so $Q_b$ is also positive semidefinite. Norms refer to centered functions; on each nontrivial character the mean is zero. Choose $b=\lceil\tau/a\rceil$ with $a\le\tau$. Assume a neutral bound $B_0\ge n>0$ (E1 or a direct alternative). For each nontrivial center character assume averaged overlap $M_\chi\ge m_\chi>0$ from C1/D1 or a direct charged bound. Using the D2 bound, define
$$B=\min\left(n,\min_{\chi\ne1}[n^{-1}+(k_\chi^{-1/2}+n^{-1/2})^2/m_\chi]^{-1}\right)>0.$$
For a trivial center omit the inner minimum. If a direct charged estimate replaces overlap, use that lower bound. The decomposition into finitely many orthogonal character sectors follows from finite Fourier projection, and the transfer preserves these sectors by equivariance. Thus $B_b\ge B$; if constants are uniform in the ordered mesh/volume tails this is a uniform claim. It does not prove those constants.

## 2. Microscopic gap and physical duration (F1)

**Theorem F1.** Under these hypotheses,
$$B_1\ge g_1\ge \frac{\theta B a}{\tau+a}\ge\frac{\theta B}{2\tau}a.$$
*Proof.* Positivity gives $g_b=1-(1-g_1)^b\le b g_1$ by the Bernoulli inequality. The upper bound $a b\le\tau+a$ follows from the ceiling. Centered compression cannot have greater norm than $P$; its gap is therefore at least the uncompressed gap, $B_1\ge g_1$. Combine $\theta B\le g_b$ and $a\le\tau$. QED.

For the positive spectral transfer, write $H_a=-a^{-1}\log P$ on its nonzero spectral subspace (zero eigenvalues may be treated as infinite energy; the continuous-time semigroup requires attention to the physical subspace). The nonzero centered spectral energies satisfy
$$\Delta_a\ge \frac{-\log(1-\theta B)}{ab}\ge\frac{-\log(1-\theta B)}{2\tau}>0$$
for $0<\theta B<1$, with the degenerate full-contraction case handled separately. In particular physical-duration contraction is uniform. As $a\to0$, $ab\to\tau$; no assumption that $b a=\tau$ exactly.

## 3. Continuum passage (F2, conditional)

Suppose a nontrivial reflection-positive continuum limit of gauge-invariant local correlation distributions has been constructed with vacuum $\Omega$, a strongly continuous time-translation contraction semigroup $e^{-tH}$, $H\ge0$, and dense test vectors with compatible finite-cutoff approximants. Assume convergence of norms, vacuum inner products and semigroup quadratic forms at times $ab\to\tau$. Center each approximate vector by its vacuum component. The finite-lattice uniform contraction passes to each centered continuum test vector, hence by density to all centered vectors. The spectral theorem gives $\operatorname{spec}(H|_{\Omega^\perp})\subset[-\tau^{-1}\log(1-\theta B),\infty)$. A nonzero finite-energy centered vector requires separate convergence/nontriviality proof. This is conditional on a constructed continuum semigroup and its compatibility; positivity of finite Gram matrices alone does not imply the required axioms, covariance, locality, or nontrivial field content.

## 4. Exact finite scaling experiments and possible falsification

The synthetic one-mode family $P_a$ with centered eigenvalue $1-ca$ illustrates how $b$-step contraction follows from a microscopic gap. The family $1-ca^2$ remains strictly positive with finite-cutoff gap, but its physical-duration contraction tends to one. At $a=1/N$, $b=N$, rational tests verify $1-(1-g)^b\le b g$ and $b a=1$ in both cases. These are exact arithmetic, not interacting simulations.

## 5. Remaining mathematical gates

F3: prove the uniform $n,m_\chi$ (or direct sector coercivity) of D3/E3 along the actual Wilson trajectory; no uniform interacting result is claimed. F4 (YM-54): obtain selected-phase continuum correlation limits, regularity, control of rare fields and actual gauge-invariant field identities, and nontrivial excitation. F5 (YM-55): prove reconstruction, covariance, locality and finite energy spectral/nontriviality properties for every compact simple gauge group, not just SU(2). Clay's problem is still open. The pure flat-spacetime quantum problem is not solved by the separate Einstein-Yang-Mills gravity research.

## Verification and reproducibility

Conditional spectral assembly, physical-time cutoff-independent lower bound and continuum passage conditional on a constructed compatible limit. The included Lean companion has a narrowly scoped discrete statement audit; consult LEAN_AUDIT.md for the actual compiler result. Run tests using Python 3 and the source using Lean 4.33.1; see the shared parent README. No simulation of continuum gauge fields or independent mathematical review is claimed.

**Open F3–F5.** All needed uniform interacting neutral/charged estimates, continuum existence, nontriviality and relativistic reconstruction remain unproved.

## References and provenance

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. I. Manoharan, *Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices*, December 25, 2026. Public manuscript archived at https://github.com/ilakkmanoharan/ilak-conjectures/pull/6 ; exact source revision bedbe18fba91c4c01549f3501272223af3f9f414. Related predecessor: *Midpoint Free Energy of Global Center Transport on the Wilson Lattice: An Endpoint Obstruction and Localized Conditional Criterion*, Zenodo record https://zenodo.org/records/25638541 .
3. I. Manoharan, *Two Conditional Spectral Reductions in the Yang-Mills Mass-Gap Program*, https://zenodo.org/records/25646017 . The independent official H2 proofs by MonMothma1ABY and EugeneDraitsev are merged as https://github.com/lefttosolve2/open-math-agents/pull/368505 and https://github.com/lefttosolve2/open-math-agents/pull/369410 ; the author's parent reductions are PRs 333550 and 336178 respectively.
4. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, Annals of Applied Probability 14 (2004), 1741-1765, https://arxiv.org/abs/math/0503537 . Context for decomposition, not a uniform Wilson estimate.
5. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83-112; II, 42 (1975), 281-305. Reconstruction context.
