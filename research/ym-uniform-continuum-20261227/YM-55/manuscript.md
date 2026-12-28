---
title: "Reflection-positive reconstruction gates and transfer-gap survival"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 27, 2026"
geometry: margin=0.86in
fontsize: 11pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---
**Research ID:** YM-UNIFORM-YM-55 | **Version:** 1.0 | Independent Researcher

**Scope:** Analytical restricted/conditional results, not a proof of the Millennium problem. Companion Lean declarations are narrowly scoped arithmetic certificates; exact hosted verification is recorded separately.
## Abstract

We prove an abstract dense-core gap-transfer criterion for a compatible reconstructed Hilbert space and quantify a finite upper energy witness. A counterexample shows that positive discrete gaps can vanish in physical units. Reflection positivity and countable compactness are necessary components but do not by themselves prove relativistic reconstruction. The actual four-dimensional Yang-Mills construction remains open.

## Setting and scope

Work at finite lattice spacing $a>0$ and finite periodic physical volume $V$. A positive self-adjoint Markov transfer $P$ on stationary $L^2(\pi)$ is obtained from the ground-state transform of the gauge-projected Wilson transfer; the previously stated construction is an assumption here. For finite observation projection $E$ and physical time $\tau>0$, write $b=\lceil\tau/a\rceil$, $Q_b=EP^bE$. The compressed operator is reversible and positive; projected histories need not be Markov. For a fixed finite cyclic subgroup $Z$ of the gauge-group center, the center-equivariant partition yields labels $(u,g)$ and stationary edge weights $w(u,v,r)$ for relative increment $r\in Z$. Center-blind probabilities are denoted $\bar\pi(u)$. Neither finite cutoff, strict positivity nor compactness supplies the needed quantitative estimate along $\beta(a)$.

The objectives concern the actual four-dimensional interacting Wilson trajectory, uniformly in the mesh and in the relevant ordered volume limit. Synthetic finite models below are explicit counterexamples or demonstrations of the abstract assumptions, not counterexamples to quantum Yang-Mills.
## 1. Reconstruction contract

Assume a nontrivial Euclidean theory satisfying a specified rigorous Osterwalder-Schrader axiom set sufficient for reconstruction, including the requisite distribution regularity/growth, Euclidean invariance, reflection positivity, symmetry/locality, and clustering or other hypotheses for the desired vacuum properties. Assume the resulting positive Hamiltonian $H$, unique vacuum $\Omega$, strongly continuous time translation $e^{-tH}$ and local gauge-invariant field algebra satisfy the required axiomatic quantum field theory on $\mathbb R^4$. These are not consequences of finite Gram positivity alone. The relation of local operators with renormalized gauge-invariant curvature polynomials and expected short-distance properties must also be established.

## 2. Dense-core spectral transfer (55-T)

Let $H_n\ge0$ and normalized vacua $\Omega_n$ be finite-cutoff physical Hamiltonians and let $t_n\to\tau>0$. Suppose for all centered $v_n$,
$$\langle v_n,e^{-t_nH_n}v_n\rangle\le q\|v_n\|^2,\quad 0<q<1.$$
Assume a dense centered test core $\mathcal C\subset\Omega^\perp$ has approximate vectors $v_n$ whose norm, vacuum components and time-$t_n$ quadratic forms converge consistently. Center using the finite vacua (the convergent vacuum inner products ensure the norm and form limits). For every $v\in\mathcal C$ take the limit and obtain
$$\langle v,e^{-\tau H}v\rangle\le q\|v\|^2.$$
The semigroup is bounded, so density extends the inequality to the full orthogonal complement. By the spectral theorem, for any $0<\epsilon<-\tau^{-1}\log q$, the spectral projection onto energies below $-\tau^{-1}\log q-\epsilon$ on the centered space must vanish: a nonzero vector there would have form at least $q e^{\tau\epsilon}\|v\|^2$, contradiction. Therefore
$$\operatorname{spec}(H|_{\Omega^\perp})\subset[-\tau^{-1}\log q,\infty).$$
With the positive nontriviality witness from 54-N, the centered spectrum is not empty and contains finite-energy spectral mass. In fact, if normalized positive-time autocorrelation is $\ge r>0$, then there must be spectral mass below any $R>-t^{-1}\log r$; this shows the physical mass is finite as well as bounded below when all hypotheses hold.

## 3. Link to L5F and new reductions

Assuming the predecessor's finite-cutoff comparison $g_b\ge\theta B_b$ with uniform $\theta>0$, the neutral estimate of E3-C and the direct charged comparison of D3-P or D3-F give a uniform $B_b\ge B>0$ if they control the complete physical compressed space, not merely selected labels. Thus $q=1-\theta B$ is a physical-time contraction independent of $a,V$. L5F's $B_1(a,V)\ge \theta Ba/(2\tau)$ remains conditional. If the gauge group has trivial center, the full neutral estimate is required. Different groups may have different strictly positive constants.

A uniform discrete-cutoff gap is not even well-defined in physical units without the time calibration. For instance $P_a$ with centered eigenvalue $1-a^2$ has finite strict gap $a^2$, but for $a=1/N$ and duration $t=1$ the factor $(1-1/N^2)^N\ge1-1/N\to1$. Contrast $1-ca$ with $c>0$, whose duration-one contraction tends to $e^{-c}$. Finite-cutoff positivity and a strict gap alone are insufficient.

## 4. Independent obstacles and next gate

Even if 55-T is applied, the hard existence theorem must establish a relativistic, local, nontrivial theory with the physical gauge dynamics, not simply a gapped abstract Markov model. In particular 54-C requires scale-uniform renormalized correlator bounds and a compatible infinite-volume limit, 54-N requires a nonzero physical vector with finite energy, and the full reconstruction assumptions must be verified. A positive gap for unrelated finite models or a finite-dimensional synthetic semigroup does not solve the Clay problem. This is an explicit conditional implication, not a claim of independent mathematical acceptance.

## Reproducibility

Run the shared exact rational tests with Python 3 and the Lean companion file using Lean 4.33.1. The tests are finite synthetic checks, not physical simulations or an interacting Wilson estimate. See the shared LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual statuses.

## References and scope

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf . The Millennium problem requires nontrivial continuum theory for every compact simple gauge group and a positive finite mass gap.
2. I. Manoharan, *Yang-Mills Wilson Spectral Research Program: Six L5A-L5F Preprints on Collective Affinity and Coercivity*, Zenodo, DOI https://doi.org/10.5281/zenodo.25704849 (2026). This paper extends the stated conditional route, not a previously proved uniform Wilson bound.
3. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, https://arxiv.org/abs/math/0503537 (2004).
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Communications in Mathematical Physics 31 (1973), 83-112; 42 (1975), 281-305.
5. S. Chatterjee, *The leading term of the Yang-Mills free energy*, Journal of Functional Analysis 271 (2016), 2944-3005, https://doi.org/10.1016/j.jfa.2016.04.032 . A free-energy asymptotic is not a uniform spectral estimate.

AI assistance: ChatGPT assisted mathematical development, writing, implementation and tests. Author supplied the research direction. No independent expert review or complete physical proof is claimed. CC BY 4.0 for the author-owned manuscript; code subject to repository terms. Exact compiler status is maintained in the separate audit; the mathematical arguments below are analytical, not all formalized in Lean.
