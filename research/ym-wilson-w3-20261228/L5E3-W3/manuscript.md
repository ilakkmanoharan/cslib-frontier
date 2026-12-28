---
title: "Separator maximal correlation and physical-time variance comparison"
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

**Research ID:** L5E3-W3 | **Version:** 1.0 | Independent research

**Status:** Finite-cutoff analytical results and conditional reductions; no uniform Wilson gap or four-dimensional continuum construction claimed.

## Abstract

For the finite interacting Wilson Gibbs specification, plaquette-incidence separators give an exact conditional-expectation factorization. We bound maximal correlation by products of layer influences, derive a boundary-sensitive minorization and a physical-time bridge variance comparison for the actual ground-state transfer. Scale-independent weak-coupling separator bounds remain unresolved.

## 1. Definitions and objectives

Use finite four-dimensional lattice product Haar link variables with Wilson density proportional to $\exp(\beta\sum_p s(U_p))$, $s\in[-1,1]$. Fix exterior links where relevant. Partition remaining links into layers $X_0,\ldots,X_k$ such that every plaquette involves variables in a single layer or two neighboring layers. This is a property of the interaction graph, not distance alone.

For a joint law of $X,Y$, define $r(X,Y)$ as the supremum of $|\mathbb E[f(X)\overline{g(Y)}]|$ over centered $L^2$ unit vectors; equivalently it is the conditional-expectation operator norm on centered spaces. When a compatible symmetry preserves the joint law define $r_0$ on centered invariant subspaces.

1. E3.1: quantify finite Wilson separator influence with boundary counts.
2. E3.2: convert accumulated influence into a physical-time gap, respecting different Gibbs and transfer conditional laws.
3. E3.3: derive a direct comparison for endpoint-block conditional variances.

## 2. Separator factorization

**Theorem 1.** If $X,Y$ are conditionally independent given $S$, then $r(X,Y)\le r(X,S)r(S,Y)$. Indeed the covariance of centered $f,g$ equals the inner product of their conditional expectations on $S$; Cauchy--Schwarz and their operator norms give the claim. Repeating for a Markov chain gives
$$r(X_0,X_k)\le\prod_{j=0}^{k-1}r(X_j,X_{j+1}).$$
The same proof works on centered invariant subspaces when the joint laws have compatible symmetry and conditional expectation intertwines it. This qualification cannot be dropped.

The Wilson layer density factors into single-layer and neighbor-layer potentials (any fixed exterior enters as parameters). Integrating the left and right factors proves independence given the intervening separator, hence Markov factorization. Marginalizing hidden separator variables or arbitrary gauge fixing may destroy this conditional independence. A full-law bound applies to gauge-invariant functions; a sharper invariant-space bound requires symmetry even with the fixed boundary.

## 3. Finite boundary-sensitive influence

**Theorem 2.** Let $m_j$ count plaquettes meeting both $X_j,X_{j+1}$, possibly also fixed exterior variables. The conditional distribution $K(x,dy)$ of $X_{j+1}$ given $X_j=x$ has density proportional to $w(y)\exp(\beta W(x,y))$ where $w$ includes the integrated right-side weight and $|W|\le m_j$. For any $x,x'$, the exponential ratios and normalizer ratios both lie in $[e^{-2\beta m_j},e^{2\beta m_j}]$. Therefore
$$K(x,dy)\ge e^{-4\beta m_j}K(x',dy).$$
Averaging $x'$ with its marginal gives $K(x,dy)\ge\epsilon_j\nu(dy)$, where $\epsilon_j=e^{-4\beta m_j}$ and $\nu$ is the output marginal.

**Minorization lemma.** If $K\ge\epsilon\nu$ and input marginal is $\lambda$, put $R=(K-\epsilon\nu)/(1-\epsilon)$ for $\epsilon<1$. Then $R$ is Markov and $\lambda R=\nu$. For centered $g$, $Kg=(1-\epsilon)Rg$. Jensen gives $\|Rg\|_{2,\lambda}\le\|g\|_{2,\nu}$. For $\epsilon=1$ the centered operator vanishes. Combining with Theorem 1,
$$r(X_0,X_k)\le\prod_{j=0}^{k-1}(1-e^{-4\beta m_j})
\le\exp[-\sum_{j=0}^{k-1}e^{-4\beta m_j}].$$
This holds for all fixed exterior values obeying the factorization. When separator areas grow like a power of $1/a$ and $\beta(a)$ increases, the certified accumulated loss can converge to zero even with $k=O(1/a)$; the bound then tends to one. That is failure of the sufficient estimate, not evidence of failure of the actual gap.

## 4. Physical-time energy comparison

Use the positive self-adjoint stationary Wilson ground transfer $P$ on gauge-invariant functions and $\pi=h^2dU$ as in L5D3-W3. The stationary time chain factors using $T$ and endpoint $h$ factors, not an arbitrary spatial conditional marginal. On a compatible center-invariant mean-zero space suppose time separators have conditional-expectation norms at most $1-\eta_{a,j}$, $0\le\eta_{a,j}\le1$. By Theorem 1,
$$\langle f,P^bf\rangle\le e^{-\sum_j\eta_{a,j}}\|f\|^2.$$
A uniform cumulative lower bound $\sum_j\eta_{a,j}\ge\kappa>0$ for $b=\lceil\tau/a\rceil$ supplies a scale-independent neutral gap $1-e^{-\kappa}$. This is a sufficient condition on the actual time law. Spatial conditional influence under fixed exterior cannot simply be substituted without the unconditional comparison and control of boundary and ground-state effects.

**Theorem 3 (endpoint-block energy).** For stationary $X\sim\pi,Y\sim P^b(X,\cdot)$, conditional variance and reversibility give
$$\begin{split}
\mathbb E\operatorname{Var}(f(Y)|X)&=\|f\|^2-\|P^bf\|^2\\
&=\langle f,(I-P^{2b})f\rangle\le2\mathcal E_b(f),
\end{split}$$
where $\mathcal E_b(f)=\langle f,(I-P^b)f\rangle$; the final inequality is $1-\lambda^{2b}\le2(1-\lambda^b)$ on the transfer spectrum $[0,1]$. For any endpoint block $A$, conditioning on $X,Y_{A^c}$ and using total variance gives
$$D_A(f)=\mathbb E\operatorname{Var}(f(Y)|X,Y_{A^c})
\le\mathbb E\operatorname{Var}(f(Y)|X).$$
Consequently for nonnegative block-selection weights summing to one, $\sum_A w_A D_A(f)\le2\mathcal E_b(f)$, allowing overlap and any physical partition. Unweighted sums may have a number-of-blocks factor. If one proves the missing lower comparison $\operatorname{Var}_\pi(f)\le C\sum_A w_A D_A(f)$ with $C$ uniform on the neutral subspace, then $\mathcal E_b(f)\ge(2C)^{-1}\operatorname{Var}_\pi(f)$. This is not automatic from a local heat-bath gap.

## 5. Open objectives and reproducibility

E3-W3-H1: define physical separators with uniform accumulated loss including all boundary effects. E3-W3-H2: prove the weighted block variance lower comparison or direct temporal-sector contraction; justify projection to neutral functions. E3-W3-H3: combine with charged common overlap and increasing-volume control. Exact finite-chain tests check Markov products, minorization and the bridge identity; no non-Abelian weak-coupling numerical claim is made. Lean verifies supporting discrete budgets, not the full analytic estimates.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445--2459. https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283--292. https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471. https://doi.org/10.1016/0003-4916(78)90039-8.
4. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions*, Commun. Math. Phys. 31 (1973), 83--112; II, 42 (1975), 281--305.
5. A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute. https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
6. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, https://arxiv.org/abs/1308.4117.
7. I. Manoharan, *Wilson W2 research series*, https://doi.org/10.5281/zenodo.25707413.

**Disclosure:** Ilakkuvaselvi Manoharan supplied the research agenda, conceptual directions and objectives. ChatGPT assisted mathematical derivation, code, tests, drafting and literature synthesis. Independent expert review remains pending. These are supporting mathematical arguments and conditional research notes, not claims of priority or of solving Yang--Mills. Consult LEAN_AUDIT.md for actual formal verification status. The full analytic proofs are not Lean-formalized. CC BY 4.0 proposed for eligible author-owned manuscripts, subject to venue policy; software retains applicable repository terms.
