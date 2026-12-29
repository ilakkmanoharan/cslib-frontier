---
title: "YM-GR-04: Weighted Energy Feedback and a Quantitative Small-Gain Criterion"
author: "Ilakkuvaselvi Manoharan"
date: "27 December 2026"
---

Independent Researcher, Naperville, Illinois, USA | ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416). AI-assisted research and formalization, preprint, not independently refereed. CC BY 4.0. Companion to YM-GR-01 and the [IRC paper](https://sci-layer.vercel.app/articles/interaction-rotation-curvature).

## Abstract

A two-sector comparison system isolates the mathematical distinction between stabilizing, neutral and potentially amplifying feedback between gauge-field and gravitational perturbations. We obtain an explicit weighted coercive estimate when a small-gain determinant is positive, derive a nonlinear bootstrap radius, and exhibit an exact linear example where feedback genuinely amplifies. These are conditional inequalities for suitably constructed energies, not a new global stability theorem for Einstein–Yang–Mills. The Lean companion proves exact discrete energy balance and cumulative dissipative estimates.

## 1. Comparison hypotheses

Let $x,y:[0,T]\to[0,\infty)$ be absolutely continuous, representing gauge and geometry energies on an actual smooth solution in a chosen gauge and foliation. Assume almost everywhere

$$x'\le -\alpha x+b y+f_x,\qquad y'\le c x-\beta y+f_y,$$

with $\alpha,\beta>0$, $b,c\ge0$ and locally integrable nonnegative forcing. All constants refer to energy rates, and their existence for a particular PDE is a separate obligation. One must account for constraint preservation, boundary flux and gauge compatibility.

## 2. Theorem A: exact small-gain criterion

If $bc<\alpha\beta$, select $\lambda>0$ so $b/\beta<\lambda<\alpha/c$ when $c>0$; when $c=0$, select any $\lambda>b/\beta$. Define $W=x+\lambda y$ and

$$\delta=\min(\alpha-\lambda c,\ \beta-b/\lambda)>0.$$

Then $W'\le-\delta W+f_x+\lambda f_y$. Proof: add the two inequalities after multiplying the second by $\lambda$, group the $x,y$ coefficients, and use $x,y\ge0$. The integrating-factor estimate holds:

$$W(t)\le e^{-\delta t}W(0)+\int_0^t e^{-\delta(t-s)}(f_x(s)+\lambda f_y(s))\,ds.$$

With zero forcing, decay in the weighted energy follows. The weights need not describe a conserved physical mass; this is a Lyapunov comparison.

At $bc=\alpha\beta$, $b,c>0$, set $\lambda=b/\beta=\alpha/c$. The comparison system gives $W'\le f_x+\lambda f_y$, a nonincreasing bound without forcing, not strict decay. At $bc>\alpha\beta$, no such strictly dissipative positive weighting exists.

## 3. Genuine amplification witness and limitation

For the equality system with constant matrix $M=[[-\alpha,b],[c,-\beta]]$, the larger eigenvalue is

$$r_+=-(\alpha+\beta)/2+\sqrt{(\alpha-\beta)^2/4+bc}.$$

It is positive exactly when $bc>\alpha\beta$. In this case $b,c>0$; the vector $(b,\alpha+r_+)$ is componentwise positive and evolves as $e^{r_+t}$ times itself. Example: $\alpha=\beta=1,b=c=2$ gives $x=y=e^t$. Conversely, the zero solution or a more strongly damped solution can satisfy the upper inequalities with the same constants. Hence a positive upper-bound coefficient is not proof of real instability. A physical instability claim demands an actual growing linear mode and nonlinear control.

## 4. Theorem B: nonlinear bootstrap

Suppose the weighted energy is continuous, absolutely continuous in time, satisfies

$$W'\le-\delta W+C W^{3/2}+f(t),$$

where $C\ge0$. If $C>0$, choose $0<R\le(\delta/(2C))^2$ (if $C=0$, any $R>0$). Assume $W(0)<R$ and a.e. $f(t)\le f_*<\delta R/2$. On every interval with $W\le R$, $C\sqrt W\le\delta/2$; hence

$$W(t)\le e^{-\delta t/2}W(0)+(2f_*/\delta)(1-e^{-\delta t/2})<R.$$

A first-exit argument excludes crossing $R$ on the whole interval of regular existence. With zero forcing, obtain rate $\delta/2$. This controls energy while the solution exists, but extending the interval requires a PDE continuation theorem from the controlled norm. If damping coefficients are time-dependent, replace the constant integrating factor by the integrated positive margin; integrability and coercivity must be shown.

## 5. Discrete energy and formal interface

Split exact discrete changes as $X_{n+1}-X_n\le-d_n-a_n+b_n+u_n$, $Y_{n+1}-Y_n\le-e_n+a_n-b_n+v_n$. Internal exchange cancels, yielding $E_{n+1}+d_n+e_n\le E_n+u_n+v_n$ for $E=X+Y$. Summing gives $E_N+\sum_{n<N}(d_n+e_n)\le E_0+\sum_{n<N}(u_n+v_n)$. If loss terms are nonnegative, the energy is bounded by initial energy plus total input. This is a precise finite conservation/dissipation reduction independent of step-size claims. Feedback.lean proves five exact integer statements including telescoping and induction on an invariant barrier; no pretending that these constitute a PDE formalization.

## 6. YM-GR-04A: open realization objective

For a named classical EYM reference, choose gauge-invariant flux norms controlling Yang–Mills curvature and Weyl/Ricci derivatives, and specify null boundaries or weighted Cauchy slices. Derive the coupled inequalities with actual constants or integrated coefficients, including commutators and deformation-tensor terms. Use YM-GR-01 only where strong norm estimates apply. Prove coercivity and local continuation; in a stable exterior construct an integrable forcing budget or damping margin. If testing a colored black hole, first specify the background and its known instability modes, then use actual eigenmodes rather than a comparison-matrix sign. Acceptance: demonstrable PDE estimates and verification of assumptions, not chosen coefficients or finite models. Existing global exterior EYM results are prior mathematical work.

## Formal verification record

On 27 December 2026, all five companion Lean declarations passed kernel checking in LemmaPilot GitHub Actions run 52180244714 (Lean 4.33.1). 1 are axiom-free; 4 use only standard permitted axioms. All four exact finite regression tests passed. The companion file hash is a7ce0fabac84c24885e4dd82aa9010d77209a0e53210574f38c114906c45e150. The pinned checked commit is f9b820bb4f2b968ca6c8da57df3ea6dbde873c83. The separate AUDIT.md contains the named axiom dependencies and reproduction instructions. The checked declarations are weighted_step, dissipative_step, telescoping_energy, invariant_barrier, absorption_bound. The analytical continuum arguments are not yet formalized.

## References

1. D. Mondal and S.-T. Yau, Global exterior stability of the Minkowski space: coupled Einstein-Yang-Mills perturbations, https://arxiv.org/abs/2211.03167.
2. P. Bizoń, Colored black holes, Phys. Rev. Lett. 64 (1990), 2844, https://doi.org/10.1103/PhysRevLett.64.2844.
3. I. Manoharan, Interaction, Rotation and Curvature, https://sci-layer.vercel.app/articles/interaction-rotation-curvature.
