---
title: "Wilson partition entropy, bare plaquette moment bounds and a renormalized tightness gate"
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

**Research ID:** YM-ACTUAL-YM-54-W | **Version:** 1.0 | Independent Researcher

**Status:** Restricted analytical theorems and conditional reductions. The required four-dimensional weak-coupling mass gap and relativistic continuum existence remain open. Lean companions have a limited arithmetic scope; consult LEAN_AUDIT.md for actual kernel results.

## Abstract

A direct small-ball lower bound on the actual finite-volume Wilson partition function yields a uniform action-density estimate of order log(beta)/beta at weak coupling. We obtain all unrenormalized smeared plaquette moment bounds and subsequential tightness of positive action measures at a logarithmically corrected normalization. The bare observables vanish in the weak-coupling limit. This demonstrates why nonzero renormalized local correlations require additional estimates, not compactness alone.

## 1. Actual finite-volume definition

Let $G$ be a compact connected simple Lie group of dimension $d_G$ with faithful unitary representation $\rho$. On a finite periodic four-dimensional rectangular lattice with $M$ positive links and $N_p$ plaquettes, normalized product Haar, set
$$s_p=1-\operatorname{Re}\operatorname{tr}\rho(U_p)/d_\rho\in[0,2],\quad S=\sum_p s_p,\quad Z(\beta)=\int e^{-\beta S}d\lambda,\quad F(\beta)=-\log Z(\beta).$$
For periods at least three, $M=4N_s$ and $N_p=6N_s$ with $N_s$ sites. This is the actual Wilson Gibbs law in the conventions of L5E3-W. We work on periodic boxes with uniform side lengths bounded below in physical units, and with compactly supported tests in their interiors, or the ordered infinite-volume limit. Constants depend on $G,\rho$ but not the number of sites.

**54-W1:** obtain distributional control at running $\beta$. **54-W2:** test whether bare local observables can yield a nonzero limit. **54-W3 (open):** renormalized moments and nontrivial correlations identifying the continuum field theory.

## 2. Uniform weak-coupling action-density bound

Choose a fixed bi-invariant Riemannian metric on $G$. There exist $r_0>0,c>0,C>0$ such that, for $0<r\le r_0$, normalized Haar measure of $B(e,r)$ is at least $cr^{d_G}$, and $1-\operatorname{Re}\operatorname{tr}\rho(g)/d_\rho\le C d(g,e)^2$ when $d(g,e)\le4r_0$. The first follows from smooth nonvanishing volume density in an exponential chart; the second from smoothness of the unitary representation and the vanishing first derivative at the identity, equivalently $1-\operatorname{Re}\operatorname{tr}V/d_\rho=\|V-I\|_{HS}^2/(2d_\rho)$. Reduce $r_0$ if needed.

For $\beta\ge1$, restrict each link to $B(e,r_0/\sqrt\beta)$. The product and inverse preserve the distance-to-identity triangle bound, so every plaquette lies in $B(e,4r_0/\sqrt\beta)$ and $\beta s_p\le 16Cr_0^2=:C_1$. Therefore
$$Z(\beta)\ge\big(c r_0^{d_G}\beta^{-d_G/2}\big)^M e^{-C_1N_p}.$$
Put $c_0=\min(1,c r_0^{d_G})>0$ to obtain a simpler bound. It yields
$$0\le F(\beta)/N_p\le C_1+\tfrac23\log(1/c_0)+\tfrac{d_G}{3}\log\beta.$$
Differentiation under the finite compact integral gives $F'=\mathbb E_\beta S$ and $F''=-\operatorname{Var}_\beta S\le0$. Since $F(0)=0$, concavity implies $\beta F'(\beta)\le F(\beta)$. Hence
$$\frac1{N_p}\mathbb E_\beta S\le\frac{C_2+(d_G/3)\log\beta}{\beta}.$$
For arbitrary rectangular periods translation invariance still holds separately for each orientation. Nonnegativity and six orientations imply each $\mathbb E s_p$ is bounded by six times the right-hand side, independent of volume. On symmetric boxes all orientations agree and no factor six is needed. The same bounds pass to any compatible local weak infinite-volume limit, because $s_p$ is continuous and bounded at fixed lattice spacing. This is an elementary entropy bound and does not replace precise renormalized asymptotics.

## 3. Bare moments and triviality

Fix one plaquette orientation and a smooth compactly supported test $f$ on $\mathbb R^4$. Let
$$A_{a,\beta}(f)=a^4\sum_{x} f(x)s_{p(x)}.$$
For $0<a\le1$ and support inside the modeled box, $a^4\sum_x|f(x)|\le C_K\|f\|_\infty$ for a compact support $K$ enlarged by a unit neighborhood. Alternatively for Schwartz tests, on the infinite lattice the bound follows from a seminorm $\sup_x(1+|x|)^6|f(x)|$ and uniform comparison to integrable lattice cubes; use cutoff tests before an ordered infinite-volume limit. Thus $|A(f)|\le2C_K\|f\|_\infty$ deterministically and
$$\mathbb E|A(f)|\le C_K\|f\|_\infty\frac{6C_2+2d_G\log\beta}{\beta}.$$
For integer $k\ge1$, $\mathbb E|A(f)|^k\le(2C_K\|f\|_\infty)^{k-1}\mathbb E|A(f)|$. Along any $\beta(a)\to\infty$, every such smeared bare action converges to zero in all fixed finite $L^k$. The same holds after centering by the expectation, by Jensen and the triangle inequality. Mixed moments tend to zero (Hölder); they obey uniform product seminorm bounds even before taking the limit. This is a rigorously constructed, but *trivial*, correlation limit for this bare observable. It is not the desired nonzero curvature distribution.

If a deterministic multiplier $z(a)$ satisfies $|z(a)|(1+\log\beta(a))/\beta(a)\to0$, then the rescaled smeared action tends to zero in $L^1$ and probability. This is a sufficient triviality condition, not a sharp lower bound on the physical renormalization. It does not exclude nontrivial behavior for larger normalizations.

## 4. Positive action measure tightness

Define locally finite positive measures
$$\xi_a=\frac{\beta(a)}{1+\log\beta(a)}a^4\sum_{x}s_{p(x)}\delta_x\qquad(\beta(a)\ge1).$$
For every compact $K$, $\sup_a\mathbb E\xi_a(K)<\infty$. To prove tightness of the laws on nonnegative Radon measures in the vague topology, choose an exhaustion $K_n$ with interiors exhausting $\mathbb R^4$, and nonnegative compactly supported continuous functions $\varphi_n\ge1$ on $K_n$. For any $\varepsilon>0$, choose $B_n$ so the probability of $\xi_a(\varphi_n)>B_n$ is at most $\varepsilon 2^{-n}$. Markov's inequality and the union bound give simultaneous bounds with probability at least $1-\varepsilon$. The closed set of Radon measures satisfying all these bounds is vaguely compact by the local mass compactness theorem (diagonal weak compactness on compact supports). Thus the laws are tight; subsequential distributional limits exist. These limits might be zero, deterministic or otherwise fail field identities. The expectation bound alone gives no uniform $k$th moments at this normalization for $k\ge2$ and no uniform integrability of moments. The same reasoning gives local boundedness in probability of centered signed measures by subtracting deterministic mean measures. This is a restricted random-measure compactness theorem, *not* OS Schwinger moment convergence.

## 5. Needed renormalized estimates

For a candidate gauge-invariant renormalized local field $O_a$ of physically calibrated scaling, a useful sufficient gate is the family
$$\sup_{a,V}\mathbb E|O_a(f)|^k\le C_k p_{N_k}(f)^k\quad(k\ge1),$$
plus a positive-time correlation witness for a centered field and consistent operator mixing/subtractions. Mixed moments then obey uniform seminorm bounds by Hölder; the diagonal argument in the parent YM-54 gives tempered distributional limits. To identify Yang–Mills, one must control nontriviality, Euclidean covariance, local field equations/short-distance behavior, and regularity across *all* required fields. The small-ball estimate does not establish these hypotheses. In particular, the conventional dimension-four action density includes inverse powers of the mesh and renormalization/subtraction; the bare estimate does not bound such a normalization. A possible next approach is multiscale control of local curvature moments, correlations of separated test fields and renormalization counterterms; no bound of that strength is asserted here.

## 6. Tests and formalization

Exact tests check volume combinatorics, finite scalar action estimates, Riemann-sum and moment domination identities using rational arithmetic, and an independent rare-event model with uniformly bounded first moment and diverging second moment to falsify a naive inference from tightness. The companion Lean source proves discrete moment/action budget implications only; compact Lie geometry, concavity, measure tightness and continuum limits are analytical.

## References and provenance

1. K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445–2459, https://doi.org/10.1103/PhysRevD.10.2445.
2. M. Lüscher, *Construction of a selfadjoint, strictly positive transfer matrix for Euclidean lattice gauge theories*, Commun. Math. Phys. 54 (1977), 283–292, https://doi.org/10.1007/BF01614090.
3. K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440–471, https://doi.org/10.1016/0003-4916(78)90039-8. Strong-coupling confinement and lattice positivity precede this note.
4. A. Jaffe and E. Witten, *Quantum Yang–Mills Theory*, official problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
5. P. Rebeschini and R. van Handel, *Comparison theorems for Gibbs measures*, 2014, https://arxiv.org/abs/1308.4117.
6. K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's Functions*, Commun. Math. Phys. 31 (1973), 83–112; II, 42 (1975), 281–305. The corrected reconstruction theorem has growth hypotheses; a single positive Gram form is not enough.
7. I. Manoharan, *Yang–Mills Wilson Spectral Research Program: Six L5A–L5F Preprints*, https://doi.org/10.5281/zenodo.25704849; parent research archive https://github.com/ilakkmanoharan/ilak-conjectures/tree/ae8a01cd188578ee3244549926d9a43dce006e94/research/ym-uniform-continuum-20261227.

**Authorship and status.** Ilakkuvaselvi Manoharan supplied the research program, objectives and conceptual direction; ChatGPT assisted literature retrieval, mathematical derivation, implementation, checking and writing. Independent expert and author review of the new derivations remains pending. These are research notes with explicit restricted theorems and conditional gates, not a claim of novelty priority or solution of the mass-gap problem. Manuscript CC BY 4.0 where the author holds rights; repository code terms apply to code. Exact compiler outcomes and artifact hashes are in the accompanying audit, not inferred from source presence.
