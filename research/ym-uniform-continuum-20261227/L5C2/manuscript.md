---
title: "Global twist affinity obstruction and entropy-controlled collective revelation"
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
**Research ID:** YM-UNIFORM-L5C2 | **Version:** 1.0 | Independent Researcher

**Scope:** Analytical restricted/conditional results, not a proof of the Millennium problem. Companion Lean declarations are narrowly scoped arithmetic certificates; exact hosted verification is recorded separately.
## Abstract

We show that exact unit seed affinity, positivity, and a uniform transfer gap do not imply uniform global twist affinity. A fully explicit reversible product family has gap $2/5$ for all dimensions and affinity $(4/5)^n$ after resolving the global twist; this rules out deriving the desired affinity from those assumptions alone. A relative-entropy chain rule and finite-prefix estimate give alternative sufficient criteria that isolate the unresolved Wilson collective-tail estimate.

## Setting and scope

Work at finite lattice spacing $a>0$ and finite periodic physical volume $V$. A positive self-adjoint Markov transfer $P$ on stationary $L^2(\pi)$ is obtained from the ground-state transform of the gauge-projected Wilson transfer; the previously stated construction is an assumption here. For finite observation projection $E$ and physical time $\tau>0$, write $b=\lceil\tau/a\rceil$, $Q_b=EP^bE$. The compressed operator is reversible and positive; projected histories need not be Markov. For a fixed finite cyclic subgroup $Z$ of the gauge-group center, the center-equivariant partition yields labels $(u,g)$ and stationary edge weights $w(u,v,r)$ for relative increment $r\in Z$. Center-blind probabilities are denoted $\bar\pi(u)$. Neither finite cutoff, strict positivity nor compactness supplies the needed quantitative estimate along $\beta(a)$.

The objectives concern the actual four-dimensional interacting Wilson trajectory, uniformly in the mesh and in the relevant ordered volume limit. Synthetic finite models below are explicit counterexamples or demonstrations of the abstract assumptions, not counterexamples to quantum Yang-Mills.
## 1. Research questions

C2.1: Can the center-blind seed and uniform gap force the complete twisted affinity to stay positive? C2.2: Can the actual effective conditional likelihoods be controlled in a weighted average rather than by an essential supremum? C2.3: Is global overlap necessary for charged coercivity?

## 2. Obstruction theorem (C2-O)

On $X_n=(\mathbb Z/2\mathbb Z)^n$ let $\pi$ be uniform and take independent flips of each coordinate with probability $p=1/5$. The transition on a coordinate has eigenvalues $1,3/5$. Tensor products of the functions $1$ and $(-1)^x$ diagonalize the full positive kernel; a nonempty subset of $k$ coordinates has eigenvalue $(3/5)^k$. Hence its centered spectral gap is exactly $2/5$ for every $n$.

Let $z=(1,\ldots,1)$ act by addition on states. Define pair law $w(x,y)=\pi(x)P(x,y)$ and terminal-twisted law $q(x,y)=w(x,y+z)$. Both have identical pushforwards to the pair of endpoint orbits under $z$, hence seed affinity one. In complete pair coordinates, relative increments are independent Bernoulli$(p)$ under $w$ and Bernoulli$(1-p)$ under $q$. Multiplication of the finite sums yields
$$A_n=\sum_{x,y}\sqrt{w(x,y)q(x,y)}=[2\sqrt{p(1-p)}]^n=(4/5)^n.$$
Thus $A_n\to0$ despite the uniform gap. All transition entries are positive, the global center action is free, and the operator commutes with it. Every charged function under the global flip is a linear combination of odd-degree characters and therefore itself has a gap at least $2/5$. Since $\min(w,q)\le\sqrt{wq}$ pointwise, matched overlap also tends to zero. This is a genuine obstruction to an abstract implication, not evidence that the same failure occurs for Wilson gauge theory.

## 3. Entropy-chain sufficient criterion (C2-R)

For positive finite nested projections $p_j,q_j$ of the actual pair laws, define $D_j=\sum_x p_j(x)\log[p_j(x)/q_j(x)]$. On a parent cell $x$, let $D_j^{\rm child}(x)$ be the relative entropy of conditional child laws. Directly expand the logarithm of the parent marginal times conditional likelihood; summing gives
$$D_{j+1}=D_j+\sum_x p_j(x)D_j^{\rm child}(x).$$
If the level-zero laws coincide then $D_0=0$. Write $L=\log(p_J/q_J)$. Jensen's inequality for the exponential gives
$$A_J=E_{p_J}e^{-L/2}\ge e^{-D_J/2}.$$
Consequently a uniform bound $\sum_j E_{p_j}D_j^{\rm child}\le K$ implies $A_J\ge e^{-K/2}$. The entropy weight is the current untwisted parent, unlike the midpoint budget in L5C1. This criterion is only sufficient; high entropy can coexist with positive affinity.

If a finite prefix has affinity $\eta>0$, then for remaining levels it suffices to control $\sum_j E_{\omega_j}(1-r_j)\le1-\delta$ using the exact midpoint factors of L5C1. The final lower bound is $\eta\delta$. Neither small marginal variances nor fixed-mesh positivity supplies the required tail bound. In particular in C2-O the per-coordinate entropy equals $(3/5)\log4$, which accumulates linearly despite uniformly gapped dynamics.

## 4. Actual Wilson estimate still required

The missing estimate is a bound on the conditional effective Wilson likelihoods after integrating unresolved links, with the complete final charge information. Either prove uniformly bounded cumulative conditional entropy along the chosen physical scales or prove a nonvanishing finite prefix and a strictly subunit midpoint loss on the remaining collective tail. A bound that grows with the number of revealed links is inadequate. The product counterexample motivates prioritizing D3's direct charged form rather than treating global affinity as logically necessary.

## Reproducibility

Run the shared exact rational tests with Python 3 and the Lean companion file using Lean 4.33.1. The tests are finite synthetic checks, not physical simulations or an interacting Wilson estimate. See the shared LEAN_AUDIT.md and PUBLICATION_RECEIPTS.md for actual statuses.

## References and scope

1. A. Jaffe and E. Witten, *Quantum Yang-Mills Theory*, Clay Mathematics Institute official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf . The Millennium problem requires nontrivial continuum theory for every compact simple gauge group and a positive finite mass gap.
2. I. Manoharan, *Yang-Mills Wilson Spectral Research Program: Six L5A-L5F Preprints on Collective Affinity and Coercivity*, Zenodo, DOI https://doi.org/10.5281/zenodo.25704849 (2026). This paper extends the stated conditional route, not a previously proved uniform Wilson bound.
3. M. Jerrum, J.-B. Son, P. Tetali and E. Vigoda, *Elementary bounds on Poincare and log-Sobolev constants for decomposable Markov chains*, https://arxiv.org/abs/math/0503537 (2004).
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Communications in Mathematical Physics 31 (1973), 83-112; 42 (1975), 281-305.
5. S. Chatterjee, *The leading term of the Yang-Mills free energy*, Journal of Functional Analysis 271 (2016), 2944-3005, https://doi.org/10.1016/j.jfa.2016.04.032 . A free-energy asymptotic is not a uniform spectral estimate.

AI assistance: ChatGPT assisted mathematical development, writing, implementation and tests. Author supplied the research direction. No independent expert review or complete physical proof is claimed. CC BY 4.0 for the author-owned manuscript; code subject to repository terms. Exact compiler status is maintained in the separate audit; the mathematical arguments below are analytical, not all formalized in Lean.
