---
title: "YM-GR-01: Gauge-Field Stress-Energy and Quantitative Curvature Comparison"
author: "Ilakkuvaselvi Manoharan"
date: "27 December 2026"
---

Independent Researcher, Naperville, Illinois, USA | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). AI-assisted derivation and formalization; preprint, not independently refereed. CC BY 4.0. Companion to the [IRC paper](https://sci-layer.vercel.app/articles/interaction-rotation-curvature).

## Abstract

We establish pointwise energy and flux inequalities for smooth classical Yang–Mills curvature with a compact gauge group and positive invariant Lie-algebra metric. We derive a quantitative $L^1$ perturbation bound from $L^2$ curvature control and transfer it to matched-frame Ricci components and spherical quasi-local mass under explicit Einstein constraints. A finite integer companion proves prefix monotonicity, comparison, additivity and integrated two-sided error propagation. Neither the estimates nor the formal companion construct the quantum theory or establish uniform renormalized Wilson-lattice bounds.

## 1. Precise setting

In four spacetime dimensions assume signature $(-,+,+,+)$, $G=c=1$, a smooth Lorentzian metric, positive invariant inner product on the compact Lie algebra, and coupling $g_{YM}>0$. In a local orthonormal frame with future unit timelike $e_0$, set $E_i=F_{0i}$ and $B_i=\frac12\epsilon_{ijk}F_{jk}$, with a consistent sign convention for the flux. Let $X=(E,B)$ in the direct sum of six Lie-algebra copies. Set $K=g_{YM}^{-2}>0$. The classical stress-energy is

$$T_{ab}=K(\langle F_{ac},F_b{}^c\rangle-\tfrac14g_{ab}\langle F_{cd},F^{cd}\rangle).$$

The energy density is $\rho=T_{00}=K\|X\|^2/2$. In an orthonormal frame the spatial flux magnitude is $|S|=K|\sum_A E^A\times B^A|$, where $A$ ranges over an orthonormal Lie-algebra basis. The stress $T_{ij}=\rho\delta_{ij}-K(\langle E_i,E_j\rangle+\langle B_i,B_j\rangle)$. The source is gauge invariant under the adjoint action; the frame, slicing and volume form remain geometric choices.

## 2. Theorem A: positive energy, flux, and component bound

For any such $F$, $\rho\ge0$, $|S|\le\rho$, and $|T_{ij}|\le\rho$ for every spatial component. Proof: use $|a\times b|\le |a||b|\le (|a|^2+|b|^2)/2$ and sum over colors. For diagonal stress, $K(\|E_i\|^2+\|B_i\|^2)$ lies in $[0,2\rho]$. For $i\ne j$, Cauchy–Schwarz and $2ab\le a^2+b^2$ bound the cross contraction by $K\|X\|^2/2$. Since the argument holds for every orthonormal observer frame, it proves the dominant-energy flux bound; for null $k$, $T(k,k)\ge0$ follows either by continuity or the screen-space formula in YM-GR-06.

Sharpness witnesses: $F=0$ yields equality at zero; a single-color crossed electric and magnetic field of equal magnitudes gives $|S|=\rho$. Pure electric fields can have zero flux with positive energy. Thus high field energy does not force momentum transport or rotation.

## 3. Theorem B: quantitative perturbation control

Compare $X$ and $Y$ on a common measured domain $\Omega$, using an isometric fiber identification and matched frames. Let $\|\cdot\|_2$ denote the $L^2$ field norm. Pointwise,

$$|\rho(X)-\rho(Y)|\le K(\|X\|+\|Y\|)\|X-Y\|/2.$$

Proof: polarize the squared norm as $\langle X+Y,X-Y\rangle$ and apply Cauchy–Schwarz. Integrating and applying integral Cauchy–Schwarz gives

$$\|\rho(X)-\rho(Y)\|_1\le K(\|X\|_2+\|Y\|_2)\|X-Y\|_2/2.$$

For each spatial bilinear contraction, expand $\langle X_i,X_j\rangle-\langle Y_i,Y_j\rangle=\langle X_i-Y_i,X_j\rangle+\langle Y_i,X_j-Y_j\rangle$. The same products bound the component error (a conservative constant $3K/2$ for $T_{ij}$, $2K$ for flux components). Thus strong $L^2$ convergence with uniformly bounded field norms implies $L^1$ component convergence of $T$, in the matched setting. Arbitrary changing metrics require separate frame, measure, and inverse-metric errors. Weak $L^2$ convergence alone is insufficient: oscillating fields may retain quadratic energy.

## 4. Reduction to Einstein geometry and mass

With zero cosmological constant, classical four-dimensional Yang–Mills stress has vanishing trace. The Einstein equation yields $R_{ab}=8\pi T_{ab}$; consequently the same matched component $L^1$ bound transfers to the Ricci tensor with factor $8\pi$. Scalar curvature is zero even for nonzero classical gauge energy; Weyl curvature is not bounded by this identity. This rules out a universal monotone scalar-curvature law.

In a time-symmetric spherical untrapped initial slice written in areal radius $r$, assume the radial constraint $m'(r)=4\pi r^2\rho(r)$ and aligned inner mass $m(r_0)$. Then

$$|m_X(r)-m_Y(r)|\le |m_X(r_0)-m_Y(r_0)|+4\pi\int_{r_0}^r s^2|\rho_X(s)-\rho_Y(s)|\,ds.$$

Pointwise ordered densities imply ordered masses on that interval. If $r\ge r_0>0$, the compactness error is at most the right side times $2/r_0$. These assertions concern solutions of the constraints, not arbitrary prescribed densities. At fixed total mass, concentrating energy inward changes the compactness profile but does not create energy.

## 5. Formal certificates and next bottleneck

The separate StressEnergy.lean file kernel target is finite integer accumulation of signed errors; it does not implement tensor calculus. Prefix comparison and integrated error are proved by induction, not by finite enumeration. The tests check rational/integer field examples and the finite sum identities. Consult AUDIT.md for exact toolchain and axioms. The continuum proof above uses standard mathematics and is not itself kernel-checked.

**YM-GR-01A (open):** For a specified sequence of classical gauge-covariant discretizations satisfying the constraints, construct matched isometric frame maps and prove strong local $L^2$ convergence of gauge curvature, uniform field norm, and metric/volume convergence with controlled products. Theorem B then identifies distributional stress; use a separate compactness argument for weak Einstein equations. A test of weak convergence must exclude concentration/oscillation defects. Quantum stress needs a renormalized definition and separate estimates; no classical estimate supplies it.

## Formal verification record

On 27 December 2026, all five companion Lean declarations passed kernel checking in LemmaPilot GitHub Actions run 52180244714 (Lean 4.33.1). 0 are axiom-free; 5 use only standard permitted axioms. All four exact finite regression tests passed. The companion file hash is 3a4636d89362461e1e47ef83a759eb3d7ead8f0b733d19f95c3d7a8741b13eb1. The pinned checked commit is f9b820bb4f2b968ca6c8da57df3ea6dbde873c83. The separate AUDIT.md contains the named axiom dependencies and reproduction instructions. The checked declarations are prefix_nonnegative, prefix_comparison, prefix_add, two_sided_stress_budget, integrated_error. The analytical continuum arguments are not yet formalized.

## References

1. D. Mondal and S.-T. Yau, Global exterior stability of the Minkowski space: coupled Einstein-Yang-Mills perturbations, arXiv:2211.03167, https://arxiv.org/abs/2211.03167 (prior coupled gauge-invariant estimates; not claimed as ours).
2. A. D. Rendall, Local and global existence theorems for the Einstein equations, https://doi.org/10.12942/lrr-1998-4.
3. A. Jaffe and E. Witten, Yang-Mills Existence and Mass Gap, https://www.claymath.org/millennium/yang-mills-the-maths-gap/.
4. I. Manoharan, Interaction, Rotation and Curvature (2026), https://sci-layer.vercel.app/articles/interaction-rotation-curvature.
