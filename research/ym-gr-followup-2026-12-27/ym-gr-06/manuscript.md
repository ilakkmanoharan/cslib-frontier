---
title: "YM-GR-06: Integrated Gauge Flux and a Conditional Trapped-Sphere Threshold"
author: "Ilakkuvaselvi Manoharan"
date: "27 December 2026"
---

Independent Researcher, Naperville, Illinois, USA | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). AI-assisted research, preprint, not independently refereed; CC BY 4.0. Companion to YM-GR-01/04 and the [IRC paper](https://sci-layer.vercel.app/articles/interaction-rotation-curvature).

## Abstract

For a regular outgoing null hypersurface in a smooth classical Einstein–Yang–Mills solution, we derive an integrated gauge-energy threshold sufficient to turn nonnegative outgoing expansion negative while the ingoing expansion remains negative. In spherical symmetry we strengthen the geometric interpretation with an areal-radius focusing formula and compactness error margin. The threshold is conditional on the actual null solution and regular evolution up to a sphere, not an initial-data existence or cosmic censorship theorem. A finite exact Lean companion verifies the cumulative inequality, strict threshold, and two-expansion sign test.

## 1. Geometry and assumptions

Use four-dimensional classical Einstein equations with $G=c=1$, compact gauge group, invariant positive inner product, $g_{YM}>0$. Let $k$ be a future, affinely parameterized, twist-free outgoing null generator, with affine parameter $s\in[0,L]$. Assume a smooth null hypersurface segment with no caustic before its final cross-section. Let $l$ be the future ingoing null normal to sections, normalized $g(k,l)=-2$, and $e_1,e_2$ orthonormal screen basis. Write $\theta_+,\theta_-$ for expansions and $\sigma$ for outgoing shear. We assume $\theta_-<0$ on the final closed spacelike section; this sign does not follow merely from incoming flux.

## 2. Theorem A: explicit integrated gauge threshold

For any null $k$, $F(k,k)=0$ and the covector $F(k,\cdot)$ is orthogonal to $k$ for each Lie-algebra component. Decomposing in the null frame, its squared Lorentzian norm therefore equals the screen sum. The trace term in stress vanishes under $g(k,k)=0$, so

$$T(k,k)=g_{YM}^{-2}\sum_{A=1}^2\|F(k,e_A)\|^2\ge0.$$

In the Einstein equation the cosmological term also drops for null contraction: $R(k,k)=8\pi T(k,k)$. Raychaudhuri gives

$$\theta_+'=-\theta_+^2/2-\|\sigma\|^2-8\pi g_{YM}^{-2}\sum_A\|F(k,e_A)\|^2.$$

Integrate on each generator, discarding the two nonnegative losses. For a uniform margin $\eta>0$, impose at every generator label $p$

$$8\pi g_{YM}^{-2}\int_0^L\sum_A\|F(k,e_A)\|^2 ds\ge \theta_+(0,p)+\eta.$$

Then $\theta_+(L,p)\le-\eta$ everywhere on the final section. Together with $\theta_-<0$ it is a future trapped surface by definition. This result is invariant under a constant positive affine rescaling when initial expansion, flux and margin are rescaled consistently. A total averaged flux over a nonspherical hypersurface cannot substitute for the pointwise-in-generator lower bound without further angular regularity.

## 3. Theorem B: spherical areal focusing

On a shear-free spherical radial congruence with positive areal radius $r(s)$, $\theta_+=2r'/r$. Substitution into Raychaudhuri cancels the $r'^2$ terms:

$$r''=-4\pi r\,T(k,k).$$

Suppose $r\ge r_{min}>0$ on $[0,L]$. Then

$$r'(L)\le r'(0)-4\pi r_{min}\int_0^L T(k,k)ds.$$

Strict flux surplus over $r'(0)$ makes $r'(L)<0$ and hence $\theta_+<0$. In ingoing-negative geometry, this yields the trapped-sphere condition. Unlike a prescribed pressure analogy, the inequality follows from exact classical field equations on a regular solution.

The radius lower bound is an actual bootstrap requirement. Since $r''\le0$, $r(s)$ is concave and can fall to zero; one cannot assert a nondegenerate final sphere merely from large flux.

## 4. Compactness margin, counterexamples and numerical target

In spherical symmetry define $m$ by $1-2m/r=g^{ab}\partial_a r\partial_b r$. With $g(k,l)=-2$, $g^{ab}\partial_a r\partial_b r=-(kr)(lr)$ and $\theta_+\theta_-=4(kr)(lr)/r^2$, so

$$1-2m/r=-r^2\theta_+\theta_-/4.$$

If $\theta_-<0$, $2m>r$ is equivalent to negative $\theta_+$. If approximations satisfy $|m-\widehat m|\le e_m$ and $|r-\widehat r|\le e_r$, $2\widehat m-\widehat r>2e_m+e_r$ certifies $2m>r$. This margin theorem is verified in an exact discretized integer analogue. The flow criterion uses strict inequalities: meeting an integrated scalar flux threshold at equality can yield zero outgoing expansion in the linear comparison model. The Raychaudhuri quadratic term may provide additional focusing, so equality alone is not a general counterexample to the full PDE.

## 5. Lean certificate and decisive open obligation

Collapse.lean proves the exact discrete analogue: if $\theta_{n+1}\le\theta_n-q_n$ at every step, then $\theta_N\le\theta_0-\sum_{n<N}q_n$. A strict flux threshold gives negativity; an explicitly assumed ingoing sign gives both negative expansions. It also verifies the compactness margin, and includes a sharp equality witness for the discrete comparison. Finite tests do not solve numerical relativity.

**YM-GR-06A (open):** In characteristic spherical compact-group EYM initial data, prescribe an admissible regular gauge pulse and solve the null constraints. Establish a local development on a double-null rectangle with $r\ge r_{min}>0$, gauge/covariant curvature bounds, and negative ingoing expansion at some closed section; derive a lower bound for the *evolved* flux using the prescribed initial pulse, with all gauge, metric and lapse losses accounted for. Apply Theorem A or B. Formulate subcritical controls (small incoming flux need not imply no collapse globally). A trapped sphere is not itself a statement of a global event horizon or a proof of cosmic censorship. Neither the necessity of rotation nor a literal garbage-collection mechanism is inferred.

## Formal verification record

On 27 December 2026, all five companion Lean declarations passed kernel checking in LemmaPilot GitHub Actions run 52180244714 (Lean 4.33.1). 0 are axiom-free; 5 use only standard permitted axioms. All four exact finite regression tests passed. The companion file hash is 1bed1c8c2de92ef0caff19907715560a2985e4466e43f2a53302fe733108a252. The pinned checked commit is f9b820bb4f2b968ca6c8da57df3ea6dbde873c83. The separate AUDIT.md contains the named axiom dependencies and reproduction instructions. The checked declarations are integrated_focusing, flux_threshold, trapped_proxy, compactness_error_margin, threshold_sharp_example. The analytical continuum arguments are not yet formalized.

## References

1. C. Gundlach and J. M. Martín-García, Critical Phenomena in Gravitational Collapse, https://doi.org/10.12942/lrr-2007-5.
2. P. Bizoń, Colored black holes, https://doi.org/10.1103/PhysRevLett.64.2844.
3. A. D. Rendall, Local and global existence theorems for the Einstein equations, https://doi.org/10.12942/lrr-1998-4.
4. I. Manoharan, Interaction, Rotation and Curvature, https://sci-layer.vercel.app/articles/interaction-rotation-curvature.
