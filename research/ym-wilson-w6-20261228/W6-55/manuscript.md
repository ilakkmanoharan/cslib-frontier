---
title: "Covariant link deformation normalization and conditional rotation matching"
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

**Research ID:** W6-55 | **Version:** 0.1 | Preprint for author and mathematical review

**Status:** proved finite-cutoff analytic statements and conditional reductions; actual continuum-uniform Wilson hypothesis OPEN.

## Abstract

We derive the classical normalization of a plaquette-based link deformation, show coherent accumulation over loops of bounded physical length, and identify quantitative stochastic matching conditions for actual Wilson measures. This does not establish continuous rotational covariance or Osterwalder–Schrader reconstruction.


## 1. Objectives and convention

Let A be a smooth su(N)-valued connection on a bounded region of Euclidean four-space, with curvature $F=dA+A\wedge A$. Adopt the holonomy convention $\dot U=UA(\dot\gamma)$, $U(0)=I$, so under a gauge change $A\mapsto h^{-1}Ah+h^{-1}dh$, a link transports as $U_{xy}\mapsto h(x)^{-1}U_{xy}h(y)$. Let v(x)=B x for a fixed skew real matrix B generating coordinate rotations. R1: determine the normalization of a gauge-covariant local link deformation; R2: quantify its smooth loop error; R3: identify what stochastic and continuum estimates remain.

## 2. R1: covariant infinitesimal link deformation

By Cartan's identity applied componentwise and the definition of curvature,

$$\mathcal L_v A=i_vF+D_A(i_v A),\qquad D_A\omega=d\omega+[A,\omega].$$

Indeed $i_v(A\wedge A)=[i_v A,A]$ and the two bracket terms cancel. The D_A term is pure infinitesimal gauge and contributes zero to the trace of a closed holonomy: adjacent endpoint gauge factors cancel and the remaining commutator has trace zero. For $\delta A=i_vF$, differentiate the holonomy ODE, obtaining

$$\delta U_e U_e^{-1}=\int_0^a U(s)(i_vF)_\mu(x+s\hat\mu)U(s)^{-1}\,ds.$$

For coordinate link e=(x,x+a mu), smoothness and unitarity imply this equals $a\sum_\nu v^\nu(x)F_{\nu\mu}(x)+O(a^2)$ with constant uniform over a compact region and bounded C2 connection norm.

At x take the oriented based plaquette $V_{\nu\mu}=U_{x,\nu}U_{x+a\nu,\mu}U_{x+a\mu,\nu}^{-1}U_{x,\mu}^{-1}$. Set

$$\mathcal A(V)=\tfrac12(V-V^*)-\tfrac1{2N}\operatorname{Tr}(V-V^*)I.$$

The Taylor expansion of the four smooth link holonomies gives $V_{\nu\mu}=I+a^2F_{\nu\mu}(x)+O(a^3)$: expand each ordered integral through order two, cancel first-order terms, combine derivatives and the product commutator. Trace projection therefore gives $\mathcal A(V)=a^2F_{\nu\mu}(x)+O(a^3)$. So the consistent deformation is

$$\Phi_e=a^{-1}\sum_{\nu}v^\nu(x)\mathcal A(V_{\nu\mu})=\delta U_e U_e^{-1}+O(a^2).$$

It transforms by conjugation at x and thus defines a gauge-equivariant left tangent to U. The factor is a^{-1}, not a volume factor a^4. This is a smooth classical calculation, not a claim that unflowed Wilson configurations have uniformly bounded curvature.

## 3. R2: loop accumulation

For axis lattice closed loops of length at most ell, suppose the link consistency error in operator norm is at most $Ca^2$. Use reverse traversal derivatives by differentiating $U^{-1}$, which preserves the norm of the error. Derivative of the ordered product is the sum of terms with one differentiated link. The remaining factors are unitary, so the normalized trace error is bounded by the sum of link errors, at most $C\ell a$. This proves first-order consistency of the unweighted loop derivative on smooth sampled connections. No assertion of continuous coordinate rotation of the lattice itself is made.

A volume-weighted sum $a^4$ of this same loop deformation would instead tend to zero even when the rotation derivative is nonzero. For example choose an embedded Abelian smooth connection with nonzero constant curvature components F12 and F13 proportional to a single traceless diagonal generator. A rectangular 12-loop rotated infinitesimally into the 13 plane changes its flux by a nonzero multiple of its area; the normalized trace of its holonomy is a cosine in SU(2), whose derivative is nonzero for generic flux. This distinguishes the loop derivative from a volume-integrated local observable, for which smearing and its normalization must be handled separately.

## 4. R3: stochastic matching and Ward identity

For random interpolated smooth fields whose sampled links coincide with the Wilson links, if the random consistency constant C has uniformly bounded expectation at fixed physical loop length, the expected error is $O(a)$ by the preceding deterministic bound. Alternatively, for a loop sequence require directly that the sum of L2 norms of actual link mismatches tends to zero; Minkowski and unitarity give the same conclusion for bounded normalized traces. These are explicit sufficient conditions; neither a matching interpolation nor such uniform bounds has been established for actual Wilson configurations. For smeared composite observables and several insertions, control product errors by corresponding moment bounds and ensure compatible renormalization.

At finite cutoff Haar integration by parts for a smooth cylinder F and smooth link vector field Phi gives $E[D_\Phi F]=-E[F(\operatorname{div}\Phi+D_\Phi\log w)]$, with w the positive Wilson density. This is an exact Ward identity (finite compact configuration manifold, no boundary). It does not show that its score equals the infinitesimal coordinate rotation response. The a^{-1} normalization can enlarge local score bounds as a decreases. One needs distributional cancellation against renormalized test observables, including contact terms, not simply pointwise smallness of a classical defect. Yang--Mills gradient flow supplies a relevant renormalization framework at positive flow time; passing to zero flow time with uniform rotation and moment estimates is separate and not proved here. See H. Suzuki, *Energy-momentum tensor from the Yang--Mills gradient flow*, arXiv:1304.0533, and L. Giusti and M. Pepe, *Energy-momentum tensor on the lattice: non-perturbative renormalization in Yang--Mills theory*, arXiv:1503.07042.

## 5. Continuum requirements

To identify eta_a with an actual distributional rotation defect, specify the renormalized test algebra, consistent interpolations or matching identities, and show its error tends to zero with appropriate test-seminorm control. Full Euclidean covariance, reflection positivity, symmetry, regularity/tempered growth sufficient for OS reconstruction and clustering/vacuum conditions must be verified for limiting correlations, not assumed from finite cubic symmetry. To transfer a physical gap also prove convergence of the relevant time correlations and density of the reconstructed states affected by a uniform cutoff estimate. The elementary Lean bounds audit integer accumulation of local errors only. No relativistic reconstruction or positive continuum gap is asserted.

## References and status

- A. Jaffe and E. Witten, *Quantum Yang--Mills Theory*, Clay Mathematics Institute problem description, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf.
- K. G. Wilson, *Confinement of quarks*, Phys. Rev. D 10 (1974), 2445, doi:10.1103/PhysRevD.10.2445.
- K. Osterwalder and E. Seiler, *Gauge field theories on a lattice*, Ann. Phys. 110 (1978), 440--471, doi:10.1016/0003-4916(78)90039-8. Reflection positivity/positive transfer and strong-coupling results do not imply the required weak-coupling continuum bounds.
- K. Osterwalder and R. Schrader, *Axioms for Euclidean Green's functions II*, Commun. Math. Phys. 42 (1975), 281--305, doi:10.1007/BF01608978.
- I. Manoharan, Wilson W5 research program: [W5 research archive](https://github.com/ilakkmanoharan/YangMillsResearch/pulls?q=W5).
- Related upstream spectral reductions: [PR 333550](https://github.com/lefttosolve2/open-math-agents/pull/333550) and [PR 336178](https://github.com/lefttosolve2/open-math-agents/pull/336178). Distinct credited supporting contributions: MonMothma1ABY (PR 368505), EugeneDraitsev (PR 369410), same upstream repository. These references do not discharge W6.

**AI assistance and author review.** Research direction: Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Drafted with substantive AI-assisted mathematical derivation, coding and writing. Manuscript-specific author and independent mathematical review are not yet recorded. The manuscript makes no claim to solve the Clay problem. Restricted discrete theorem certificates, exact finite tests, and the analytic arguments must be assessed separately. See the verification and publication receipts for actual execution and release status.
