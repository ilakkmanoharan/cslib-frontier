---
title: "Optically Renormalized Einstein–Scalar Radiation: Uniform Radial Transport, Source Budgets, and the Global Differentiability Gate"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.82in
fontsize: 10pt
colorlinks: true
linkcolor: blue
urlcolor: blue
---

**RS-33 research preprint.** CC BY 4.0. AI-generated research and manuscript (ChatGPT), following the author's proposed research direction; independent mathematical and author review pending. Not peer reviewed. Results are restricted mathematical derivations, not a claim of full nonlinear Einstein–scalar scattering.

## Abstract

We extend RS-32 by constructing an exactly normalized radial Schwarzschild optical coordinate, including uniform fifth-amplitude-derivative convergence of its short-range correction. An integrable-coefficient characteristic theorem gives a nonintersecting, uniformly differentiable optical labeling for a class of radial transport models. We identify a matter-source decay budget controlling all five amplitude derivatives of quadratic scalar stress under explicit mixed energy and pointwise decay hypotheses. A normal-form primitive criterion additionally permits conditional convergence of sources that are not absolutely integrable. Together these yield a conditional uniform radiation-map differentiability theorem, including convergence across recursive refinements. On the fixed Minkowski background, the interacting scalar potential has global energy-space well-posedness and uniform coercivity. We distinguish that result from the unsolved stability of the coupled Einstein–matter system. The cubic coefficient is stable under frame shifts of order two in amplitude, but can change under first-order shifts. An orthogonal nuisance-space criterion supplies conditional detectability rather than physical identifiability. Numerical checks are synthetic.

## 1. Setup and scope (RS-33A)

Use the RS-31/32 signed amplitude path of asymptotically flat constrained Cauchy data, scalar field $\phi(0,x)=\epsilon f_n(x)$, $\partial_t\phi(0,x)=K=0$, spatial metric $h=\psi^4\delta$, where $f_n$ converges in Schwartz topology and has uniform Schwartz seminorms. Work with $G=c=1$ and $(-,+,+,+)$ signature. The Einstein–scalar equations are $G_{ab}=8\pi T_{ab}$, $\square_g\phi=V'(\phi)$ with

$$V(x)=\frac{m^2x^2}{2}+\gamma\frac{x^3}{1+x^2},\qquad m>0,\qquad |\gamma|\le m^2/6.$$

The RS-32 conformal constraint chart yields analytic $M_n(\epsilon)=\epsilon^2 M_{2,n}+\epsilon^3 M_{3,n}+O(\epsilon^4)$ uniformly on a common smaller amplitude interval, with a positive leading mass floor for nontrivial families [1]. We use this chart, not a prescribed dynamical Schwarzschild metric.

**Theorem 1 (fixed-background global energy bound).** On Minkowski spacetime the same self-interacting scalar equation $\partial_t^2\phi-\Delta\phi+V'(\phi)=0$ is globally well posed in $H^1\times L^2$, with time-conserved energy

$$ E(t)=\int_{\mathbb R^3}\left(\frac{|\partial_t\phi|^2+|\nabla\phi|^2}{2}+V(\phi)\right)dx.$$

Indeed $2|x|\le1+x^2$ implies $5m^2 x^2/12\le V(x)\le 7m^2x^2/12$. Differentiating the cubic rational interaction twice gives $2x(3-x^2)/(1+x^2)^3$, whose absolute value is at most 3: use $2|x|\le1+x^2$ and $|3-x^2|\le3(1+x^2)$. Hence $m^2/2\le V''(x)\le3m^2/2$. The nonlinear force $F(x)=V'(x)-m^2x$ is globally Lipschitz with constant $m^2/2$, vanishes at zero, and is therefore a globally Lipschitz Nemytskii map $L^2\to L^2$. The free massive Klein–Gordon propagator is unitary in the energy norm. Duhamel's contraction on a short time interval, with length depending only on $m$, iterates globally in the energy space, giving uniqueness and continuous dependence. Conservation follows for smooth data by multiplication and integration by parts, then for energy data by smooth approximation and continuous dependence (the quadratic growth and Lipschitz force ensure continuity of the potential energy). Thus

$$\frac5{12}\big(\|\partial_t\phi\|_2^2+\|\nabla\phi\|_2^2+m^2\|\phi\|_2^2\big)\le E(0).$$

For the RS family this is $O(\epsilon^2)$ uniformly in time and refinement. It is genuine nonlinear scalar well-posedness, but gravity is frozen. The nonlinear force is smooth, with a quadratic leading term. The coupled metric energy and parameter-differentiated estimates, particularly wave-zone long-range terms, are not supplied by this proof. Established coupled stability frameworks for massive Klein–Gordon fields [2,3] and their normal-form estimates are relevant, but their hypotheses and uniform dependence in signed amplitude need new verification for this interacting potential and the RS data (see the relative-smallness issue in [1]). We do not infer a coupled global theorem.

## 2. RS-33B: normalized optical coordinates

### Exact radial exterior model

Let $R_0>0$, and assume $0\le M_n(\epsilon)\le R_0/4$ and uniformly bounded amplitude derivatives through order five. For an exact Schwarzschild exterior with this mass and areal radius $r\ge R_0$, put $A(r)=1-2M/r$. The radial outgoing optical time is $u=t-L_M(r)$, with boundary normalization

$$L_M(r)=r-R_0+2M\log\frac{r-2M}{R_0-2M}.$$

Its derivative is $r/(r-2M)=1/A(r)$. Since the inverse metric on the radial two-plane is $g^{tt}=-1/A$, $g^{rr}=A$, we have $g^{-1}(du,du)=-1/A+A/A^2=0$ exactly. Choosing the fixed anchor $R_0$ avoids the misleading mass-dependent additive term in an unnormalized tortoise convention at zero mass.

Subtract the flat and logarithmic pieces:

$$H_M(r)=L_M(r)-(r-R_0)-2M\log(r/R_0).$$

Then
$$H_M(r)=2M\left[\log(1-2M/r)-\log(1-2M/R_0)\right],$$
$$\partial_rH_M(r)=\frac{4M^2}{r(r-2M)}\le\frac{8M^2}{r^2}.$$

Consequently $H_M(\infty)=-2M\log(1-2M/R_0)$ and

$$0\le H_M(\infty)-H_M(R)\le 8M^2/R.$$

This is an exact optical solution on the specified radial exterior, including $M=0$. It is not the optical function of an arbitrary inhomogeneous radiating metric.

**Theorem 2 (uniform amplitude derivatives).** For each $0\le j\le5$ there is a constant $C_j$ independent of $n,R,\epsilon$ on a common compact amplitude interval, such that

$$\left|\partial_\epsilon^j[H_{M_n(\epsilon)}(\infty)-H_{M_n(\epsilon)}(R)]\right|\le C_j/R.$$

Proof: on $r\ge R_0$ the denominator $r-2M\ge r/2$; all mass derivatives through five of $4M^2/[r(r-2M)]$ are bounded by $c_j r^{-2}$ with constants depending on $R_0$ and the mass upper bound. The chain rule and uniform derivatives of $M_n$ give the same bound for amplitude derivatives. Differentiate the absolutely convergent tail integral by dominated convergence. The derivatives converge uniformly and the estimate follows. If $M_n\to M_\infty$ in $C^5$, the regularized correction converges uniformly in radius and derivatives by the same integral bound. Since $M_n=O(\epsilon^2)$, $H_M(r)=O(\epsilon^4)$ uniformly, whereas the removed term is $O(\epsilon^2\log r)$ and is not uniform. Related long-range optical corrections are fundamental in wave-coordinate asymptotic analysis [4].

### Perturbed radial transport theorem

**Theorem 3 (integrable characteristic coefficients).** Suppose an outgoing radial null slope in a two-dimensional Lorentzian exterior, or a prescribed scalar characteristic model, takes the form

$$\frac{dt}{dr}=1+2M_n(\epsilon)/r+b_n(r,w,\epsilon),\qquad
w=t-(r-R_0)-2M_n(\epsilon)\log(r/R_0).$$

Assume $b_n$ is continuous in $r$, $C^5$ in $(w,\epsilon)$ with all mixed derivatives of total order $\le5$ and $b_n$ itself bounded by $C_j r^{-1-\delta}$, $\delta>0$, uniformly for $r\ge R_0$, all real $w$ and the compact amplitude interval. The characteristic $w'=b_n(r,w,\epsilon)$ has initial value $w(R_0)=v$. It exists on $[R_0,\infty)$ because $b_n$ is bounded and uniformly Lipschitz in $w$ on every finite interval. Moreover,

$$ |w(R)-w(\infty)|\le (C_0/\delta)R^{-\delta},\qquad
 e^{-L}\le\partial_v w(R)\le e^L,$$

where $L=\int_{R_0}^\infty\sup|\partial_w b_n|\,dr$ has a uniform upper bound. The derivative solves $J'=b_wJ$, $J(R_0)=1$. Each mixed $(v,\epsilon)$ derivative through order five solves a linear ODE with coefficient $b_w$ and an inhomogeneous finite sum of mixed derivatives of $b$ times lower solution derivatives. Induction and Gronwall give uniform bounds; the differential equation then gives an integrable derivative bound $O(r^{-1-\delta})$ and convergence with $O(R^{-\delta})$ tails in all these derivative orders. Uniform convergence of the derivatives implies $C^5$ regularity of the limiting flow. The limit is an increasing diffeomorphism of the real label line: derivative bounded away from zero, with bounded displacement from $v$, hence onto. The inverse defines a common optical label normalized at $R_0$; implicit differentiation gives uniform derivatives through order five for the inverse as well, and the inverse converges on bounded sets with derivatives (the top-order convergence need not inherit a quantitative rate without a modulus of continuity or a sixth derivative). If finite-radius coefficients converge with their derivatives on compact parameter sets, continuous dependence and the uniform tails imply refinement convergence on bounded label sets.

In a radial two-plane with the specified outgoing null slope, level sets of the inverse label are outgoing null curves, hence it solves the radial eikonal equation. For genuinely nonspherical spacetime the eikonal equation involves angular covectors and angular transport, possible caustics and gauge matching; bounded radial slopes alone do not establish that construction. The theorem is an explicit target for radial or appropriately reduced transport estimates, not a solution of the full angular eikonal problem.

## 3. RS-33C: differentiated source estimates and normal forms

### Quadratic matter stress

**Theorem 4 (source budget from mixed norms).** Assume in the chosen common optical frame, for $0\le j\le5$, the components $D\phi_n$ relevant to the quadratic radiative projection satisfy

$$\|\partial_\epsilon^jD\phi_n(t)\|_\infty\le a_j(1+t)^{-3/2+\eta},\qquad
\|\partial_\epsilon^jD\phi_n(t)\|_2\le b_j(1+t)^\eta,$$

uniformly, where $0\le\eta<1/4$. Here $D$ denotes specified space/time derivatives after coordinate pullback, not an unbounded differential operator acting on arbitrary energy data. Product differentiation and Holder give

$$\|\partial_\epsilon^j[(D\phi_n)(D\phi_n)](t)\|_2
\le \sum_{k=0}^j {j\choose k}a_k b_{j-k}(1+t)^{-3/2+2\eta}.$$

A fixed bounded spatial TT projection preserves the estimate up to its operator norm. Thus these differentiated quadratic matter terms are integrable, with explicit tail $B_j(1+T)^{-1/2+2\eta}/(1/2-2\eta)$. Metric-dependent bounded multipliers can also be inserted if all their required amplitude derivatives are uniformly bounded; Leibniz gives a larger finite constant. A comparable good-derivative bound can be used for other specified null-form products. In the full Einstein system weak-null gravitational terms need not satisfy this simple mixed-norm criterion. Parameter differentiation of modified-scattering phases can produce logarithmic losses; any fixed power of $\log(2+t)$ is absorbable with an arbitrarily small loss of the positive exponent margin. These hypotheses are not proved for the actual coupled system.

### Normal-form primitive: less restrictive than absolute source integrability

Let $X$ be a Banach energy space, $Y$ a waveform space, $\mathcal R:X\to Y$ bounded linear, and $f_n(t,\epsilon)$ the interaction-picture radiative source (for a free wave, $f_n=U(-t)(0,F_n)$). Suppose an identity, rather than an assumed pointwise decay of the entire source, holds:

$$ f_n(t,\epsilon)=\partial_tQ_n(t,\epsilon)+G_n(t,\epsilon). $$

Assume all functions are $C^5$ in amplitude (a.e. in time for $G_n$), $Q_n$ is locally absolutely continuous in time, the parameter derivatives commute with its time integration, and

$$\|\partial_\epsilon^jG_n(t,\epsilon)\|_X\le B_j(1+t)^{-1-\nu},
\quad\|\partial_\epsilon^j(Q_n(T,\epsilon)-Q_{n,\infty}(\epsilon))\|_X
\le D_j(1+T)^{-\mu}$$

with $\nu,\mu>0$, $Q_{n,\infty}$ $C^5$, all bounds uniform for $0\le j\le5$. Then the finite-time integral equals $Q_n(T)-Q_n(0)+\int_0^T G_n dt$. Its derivatives converge uniformly with tail

$$ D_j(1+T)^{-\mu}+\frac{B_j}{\nu}(1+T)^{-\nu}. $$

This is a conditional scattering theorem with a normal-form primitive, not a construction of the required Einstein normal form. It is strictly weaker than requiring $\int\|f_n\|$ finite: e.g. $Q=\epsilon^3\sin(t)/(1+t)$, $G=0$, $f=\epsilon^3[\cos(t)/(1+t)-\sin(t)/(1+t)^2]$. For nonzero amplitude $f$ is not absolutely integrable (integrate on infinitely many periods with $|\cos t|\ge1/2$, subtract the absolutely integrable second term), but its integral converges and all five derivatives converge uniformly. By contrast a nonzero coefficient of $1/(1+t)$ in the interaction picture with integrable remainder cannot converge without subtracting an unbounded logarithmic term. Such a subtraction is physical only if matched to the asymptotic optical/gauge or scattering construction.

## 4. RS-33D: uniform differentiation and refinement commutation

**Theorem 5 (conditional radiation map).** In Theorem 4 or the normal-form model, assume the initial energy data $D_n(\epsilon)$ is $C^5$ with uniform derivatives. Suppose the genuine nonlinear waveform extraction in a fixed asymptotic frame has been identified with

$$N_n(\epsilon)=\mathcal R\left[D_n(\epsilon)+Q_{n,\infty}(\epsilon)-Q_n(0,\epsilon)
       +\int_0^\infty G_n(t,\epsilon)dt\right].$$

In the absolute-integrability case use $Q=0$, $G=f$. The finite-time expressions are $C^5$ and their derivatives through five converge uniformly by the above tail. The theorem on uniform limits of derivatives (proved by integrating each derivative over finite amplitude intervals, successively from order 5 down to 0) yields a $C^5$ map with precisely the limiting derivatives. The operator norm of $\mathcal R$ multiplies the tail constant. For recursive refinement, if the finite-time expressions and derivatives converge uniformly on the amplitude interval, compare the two infinite-time limits via the two tails plus the finite-time difference. Letting $n\to\infty$ then $T\to\infty$ proves refinement convergence in $C^5$. No exchange of limits is inferred from pointwise convergence alone. The abstract uniform-tail Cauchy theorem is formalized over arbitrary complete metric spaces; the integral differentiability and nonlinear Bondi identification are not formalized.

## 5. RS-33E: cubic coefficient, optical normalization and gauge

Any frame translation $U_{a(\epsilon)}B(u)=B(u-a(\epsilon))$ on $L^2(\mathbb R_u\times S^2)$ is isometric, including an angular-dependent shift independent of $u$. For $B\in H^1_u$ the difference norm is bounded by $\|a(\epsilon)\|_\infty\|\partial_u B\|_2$, by the fundamental theorem of calculus and Minkowski's inequality. If $a=O(\epsilon^2)$ uniformly and $N(\epsilon)=\epsilon^2B+\epsilon^3A+O(\epsilon^4)$ with $A\in H^1_u$, translation changes the waveform by $O(\epsilon^4)$, preserving the cubic coefficient. Even for $A\in L^2$ alone, strong continuity of small shifts suffices for preservation of the cubic coefficient, with an $o(\epsilon^3)$ rather than necessarily $O(\epsilon^4)$ error. Conversely a first-order shift $a=\epsilon a_1$ changes the coefficient to $A-a_1\partial_u B$ (in $L^2$ for $B\in H^1_u$). This exposes a further matching requirement: an arbitrary amplitude-dependent frame can produce or remove an apparent cubic term. The normalized radial correction above has no first-order shift; a common full Bondi normalization must be checked independently.

Under Theorem 5 and the RS-31 cubic packet coefficient identification, if $\inf_n\|A_n\|\ge a_*>0$ in the common frame and the fifth derivative is uniformly bounded, RS-32 gives a signed-waveform gap $2\epsilon^3\|A_n\|-2C\epsilon^5$. The result is conditional. An unconditional nonzero Bondi news requires global coupled existence, actual extraction, and identification of the Taylor coefficient; none follows from the radial Schwarzschild proof. A spherical Schwarzschild exterior has no gravitational news. We do not claim it supplies a radiating example.

## 6. RS-33F: invariant distinction versus matched-model degeneracy

Fixed rest-frame band energy is invariant under time translations, pure supertranslations on each angle, and spatial rotations (for a full rotationally invariant band); general boosts change frequency and angular weights [5]. A signed cubic coefficient can lie in the nuisance tangent space, e.g. $A=a_1\partial_u B$ is removable at first order in an amplitude-dependent retiming. A conditional invariant measurement reduction is to use a specified closed nuisance subspace $\mathcal T\subset Y$ in a real waveform Hilbert space and orthogonal projection $P_{\mathcal T^\perp}$. If the projected cubic coefficient has floor $a_*>0$ and the fifth-order residual bound is available in a common frame, the same odd-gap inequality holds with the projected coefficient. If template modeling error is at most $\tau$ per template and additive measurement error at most $\sigma$, distinguishability follows from reference gap $>2(\tau+\sigma)$ by the reverse triangle inequality. This tests only the stated nuisance model; nonlinear nuisance families, calibration, actual astrophysical data and cross-model inference are not established. A conventional Einstein–matter model using identical initial data and potential has the identical evolution, regardless of labeling a construction recursive.

## 7. RS-33G: formal and computational verification

The Lean extension proves supporting statements for potential coercivity, the exact radial eikonal algebra and residual, its short-range bound, gauge-order polynomials, source-product and finite normal-form estimates, convergence in complete metric spaces from uniform tails, and waveform error margins. These are not a formal proof of the smooth Einstein–scalar PDE, the optical ODE differentiability theorem, or Bondi extraction. **Verification:** [canonical Lean CI passed](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51824524974) on commit `da64c8062a3e09dee7fd2a3187048f6a6596dd64`: 23 new and 416 cumulative unique axiom reports, no admitted or custom axioms. The initial run failed on absolute-value notation spacing; the corrected run passed.

The independent Python audit uses 60-digit arithmetic: 25 optical cases verify the residual and $8M^2/R$ tail; 75 explicit transport cases test $w(R)=\operatorname{arsinh}(\sinh(v)\exp[\epsilon^2(R_0^{-1}-R^{-1})])$ against its ODE, tail and Jacobian margin, plus derivative tails through order five. Four normal-form endpoint integrals agree with the boundary primitive; 501 potential sample checks pass. Maxima of $R|\partial_\epsilon^5(H_\infty-H_R)|$ and the analogous flow tail across the sampled grid are 56.2213 and 7.1333, respectively (rounded up); these finite tests do not prove the analytic constants or simulate the Einstein equations. Source, results, Lean file and audit are supplied.

## Conclusion and next gate

The new exact radial renormalization removes the long-range logarithm and leaves an integrable residual with uniform fifth-order parameter tails. A mixed-norm scalar-source budget and a conditional normal-form primitive supply complementary routes to infinite-time differentiation. These results isolate the central problem: derive the integrable short-range angular optical Hamiltonian and interaction-picture gravitational normal form with uniform mixed parameter derivatives **from the actual spatially inhomogeneous Einstein–scalar evolution**. The fully coupled global result, nonlinear Bondi news and observational distinguishability remain open.

## References

1. I. Manoharan, *Recursive Einstein–Scalar Geometry: Constraint Analyticity, Odd-Amplitude Radiation, and Null-Infinity Limit Obstructions* (RS-32, 2026), AI-generated working preprint. [DOI 10.5281/zenodo.25633577](https://doi.org/10.5281/zenodo.25633577).
2. P. G. LeFloch and Y. Ma, *Nonlinear stability of self-gravitating massive fields*, [arXiv:1712.10045](https://arxiv.org/abs/1712.10045).
3. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*, [arXiv:1911.10652](https://arxiv.org/abs/1911.10652), especially energy and normal-form estimates.
4. H. Lindblad, *On the asymptotic behavior of solutions to the Einstein vacuum equations in wave coordinates*, [arXiv:1606.01591](https://arxiv.org/abs/1606.01591).
5. A. Strominger and A. Zhiboedov, *Gravitational memory, BMS supertranslations and soft theorems*, [arXiv:1411.5745](https://arxiv.org/abs/1411.5745).
