---
title: "Gauge-covariant plaquette score fields and the rotation-matching obstruction"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 28, 2026"
geometry: margin=0.82in
fontsize: 10pt
documentclass: article
colorlinks: true
linkcolor: blue
header-includes:
  - \usepackage{xurl}
  - \setlength{\emergencystretch}{4em}
  - \sloppy
---

**Research ID:** W5-55 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We construct explicitly local gauge-equivariant Wilson link vector fields from based plaquettes and derive their conditional score cancellation and an averaged score bound. We isolate a scaling obstruction to identifying this average with the actual coordinate-rotation derivative, and show that reflection positivity survives compatible correlation limits. Full rotation matching and corrected Osterwalder--Schrader reconstruction remain open.


## 1. Gauge-covariant coefficient fields (R1)

Use a finite four-dimensional Wilson lattice with normalized Haar reference, $G=SU(N)$ and density $Z^{-1}e^{\beta\mathcal A(U)}$, $\mathcal A=\sum_p\mathrm{ReTr}(U_p)/N$. A link $e=(x,\mu)$ transforms as $U_e\mapsto h_xU_eh_{x+a\hat\mu}^{-1}$. A plaquette $V_{\mu\nu}(x)$ based at $x$ transforms by conjugation at $x$. For $V\in SU(N)$ define
$$A(V)=\tfrac12(V-V^*)-\tfrac1{2N}\mathrm{Tr}(V-V^*)I\in\mathfrak{su}(N).$$
Then $A(hVh^{-1})=hA(V)h^{-1}$ for unitary $h$. For a bounded smooth compactly supported coordinate vector field $v$ (a rotation field on the test support), set
$$\Phi_e(U)=a^{-1}\sum_{\nu\ne\mu}v^\nu(x)A(V_{\mu\nu}(x)).$$
These actual lattice fields are smooth and local. With an orthonormal basis $X_k$ of the real Lie algebra, write components $\phi_{e,k}$. The link directional derivative $\sum_k\phi_{e,k}D_{e,k}$ transforms covariantly because both the vector field and the left derivative transform by the adjoint representation at the source. Applied to gauge-invariant smooth $F$, the contraction is gauge invariant. It includes only finitely many plaquettes per link. Compactness and differentiating finite products of unitary matrices give $|\phi|+|D\phi|\le C/a$ at fixed $N$ and bounded $v$, with $C$ independent of the box size. This is a nonperturbative bound, not a typical-field estimate.

For $B_e=\sum_k(D_{e,k}\phi_{e,k}+\beta\phi_{e,k}D_{e,k}\mathcal A)$, Haar integration of a total derivative yields
$$E[B_e\mid U_{\ne e}]=0,\qquad E[\sum_k\phi_{e,k}D_{e,k}F]=-E[FB_e].$$
The conditional normalization is finite and positive. Each $B_e$ depends on a uniformly bounded neighborhood. Thus $E[B_e B_f]=0$ whenever neither score depends on the other's link, by conditioning on all links except $e$. At fixed $N$, $\|B_e\|_2\le C(1+\beta)/a$.

For deterministic weights $c_e$ supported on a fixed physical region and satisfying $|c_e|\le C'a^4$, the dependency graph has finite maximum degree $D$, and $\#\{e:c_e\ne0\}\le C''a^{-4}$ for regular boxes. Expanding the square, using Cauchy--Schwarz on edges, and collecting terms proves
$$\|\sum_e c_eB_e\|_2^2\le(D+1)\sum_e c_e^2\|B_e\|_2^2\le C_3a^2(1+\beta)^2.$$

This establishes a uniform averaged Ward estimate at $a(1+\beta(a))\to0$ for $F$ with bounded $L^2$ norm, with the specified weights. No independence or perturbation approximation was used.

## 2. R2: actual rotation matching is an additional theorem

A smooth classical connection has $A(V_{\mu\nu})=O(a^2)$ (indeed the leading term is $a^2F_{\mu\nu}$ up to orientation convention), so the link variation constructed above has the scale $a v^\nu F_{\mu\nu}$. This classical motivation is not a uniform probabilistic estimate for quantum configurations. The unweighted link variation $\sum_e\Phi_e D_e$ is the natural candidate for a simultaneous link deformation; its score is **not** the volume-weighted average bounded in Section 1. With $c_e=1$ on order $a^{-4}$ links the same crude variance estimate is $O(a^{-6}(1+\beta)^2)$, not vanishing. Renormalized observable derivatives, smearing and cancellations must be controlled to justify the actual normalization.

For a distributional functional $S_{a,n}(\psi)=E F_{a,n}(\psi)$, let $L$ be a coordinate rotation generator (including tensor action where relevant), and $L^a$ its centered-difference approximation on compactly supported tests. Suppose uniform test-seminorm control and consistency $|S_{a,n}((L-L^a)\psi)|\le C_\psi a^2$. Assume separately the actual matching inequality
$$|E[F_{a,n}(L^a\psi)-\sum_{e,k}c_e\phi_{e,k}D_{e,k}F_{a,n}(\psi)]|\le\eta_a(\psi)$$
with $\eta_a\to0$, the stated coefficient scaling, and $\sup_a\|F_{a,n}(\psi)\|_2<\infty$. Then integration by parts bounds the rotation defect by $C_\psi a^2+\eta_a+C_{\psi}'a(1+\beta)$. A distributional limit annihilating all rotation generators is invariant under connected $SO(4)$ on a rotation-stable test domain, by integrating along one-parameter subgroups. The conditional proof does not establish matching.

At finite cutoff on a symmetric box/torus, Wilson action and Haar measure are invariant under permitted signed permutations of axes (orientation reversal uses inverse links and real traces); this does not imply full rotations. The polynomial $x_1^4+\cdots+x_4^4$ has that finite symmetry but is not rotationally invariant: compare $(1,0,0,0)$ with $(3/5,4/5,0,0)$.

## 3. R3: reconstruction stability, conditional only

For any finite set of positive-time test polynomials $F_i$, reflection positivity at the cutoff gives the positive semidefinite Hermitian matrix $G^a_{ij}=E[\overline{\Theta F_i}F_j]$ in the compatible convention. If all entries converge, then for every finite complex vector $z$, $z^*Gz=\lim_a z^*G^a z\ge0$. Thus reflection positivity passes to compatible limiting moments, provided test supports, reflections, and identification are controlled. It does not create a limit or the required nontriviality and regularity.

Given a reconstructed physical Hilbert space with dense centered domain, compatible positive-time norms and matrix elements, and uniform cutoff exponential fixed-time contraction estimates, the limit inherits the bound on that domain and by continuity on its closure. Spectral calculus then implies a gap for the limiting positive generator restricted to the vacuum complement. All corrected OS growth/regularity, complete Euclidean covariance, nontriviality, locality, vacuum/domain identifications and infinite-volume consistency must be proved before claiming reconstruction.

## 4. Open hypotheses and reproducibility

R2.H1 (OPEN): derive the actual gauge-compatible coordinate-rotation matching with vanishing errors and correct normalization from the interacting Wilson dynamics, not the artificially averaged link variation. R3.H1 (OPEN): establish a compatible nontrivial limiting family satisfying the full corrected OS assumptions and physical-domain gap transfer. Finite gauge covariance and the score estimate do not imply either.

Exact finite tests check the dependency-degree inequality and a hypercubic anisotropy example. Lean checks finite nonnegative row/covariance accounting and the exact equal-radius counterexample; it does not formalize Haar Lie-group calculus or OS reconstruction.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W4 research program: https://github.com/ilakkmanoharan/YangMillsResearch/tree/main/research/ym-wilson-w4-20261228.
- Related upstream spectral reductions: https://github.com/lefttosolve2/open-math-agents/pull/333550 and https://github.com/lefttosolve2/open-math-agents/pull/336178. Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W5.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
