# Recursive Einstein–Scalar Cauchy Data: Coupled Cubic Tidal Curvature, Radiation Coefficients, and Scattering Gates

**Ilakkuvaselvi Manoharan** · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · 25 December 2026

RS-31 research preprint · CC BY 4.0 · AI-generated research and manuscript (ChatGPT); independent expert and author review pending. Not peer reviewed.

## Abstract

We advance the RS-30 cubic source calculation to perturbative coefficients of constrained, time-symmetric Einstein–scalar Cauchy data. In wave coordinates the metric begins at second order in scalar amplitude, so metric feedback enters the scalar equation at third order and its anisotropic stress at fourth order. We derive a nonzero finite-time third-order transverse-traceless (TT) tidal-curvature derivative for a uniformly smooth recursively generated compact family. Separately, for symmetric Fourier packet data, the future, zero-initial-TT cubic wave coefficient has nonzero linear radiation at null infinity: a homogeneous massive-scalar correction cannot cancel the full-line null-cone source, and time symmetry gives a nonzero half-line cosine transform. We give an explicit phase-tail estimate, actual scalar energy stability on flat space, a conditional nonlinear Bondi-news transfer bound, and a supertranslation-invariant band-energy test in a fixed rest frame. Full interacting global Einstein–scalar stability, the uniform nonlinear news expansion, and recursion-specific observational identification remain open.

## 1. Setup and scope

Signature $(-,+,+,+)$, $G=c=1$. Consider the Einstein–scalar system
\[
 G_{\mu\nu}=8\pi T_{\mu\nu},\quad \square_g\phi=V'(\phi),\quad
 V(x)=\tfrac12m^2x^2+\gamma x^3/(1+x^2).
\]
Here $T_{\mu\nu}=\partial_\mu\phi\partial_\nu\phi-g_{\mu\nu}(\tfrac12g^{ab}\partial_a\phi\partial_b\phi+V)$. Use $m>0$, $|\gamma|\le m^2/6$ for convexity (RS-30 had a weaker coercivity condition). Our two explicit constrained data constructions are distinct: compact separable recursive data for finite-time tides, and rapidly decreasing symmetric Fourier packets for the outgoing cubic coefficient. Neither is a proof of a fully coupled spacetime with nonzero asymptotic Bondi news.

## 2. RS-31A: uniform convexity and actual flat scalar energy stability

Write $V'(x)=m^2 x+\gamma F(x)$, with exact identities
\[
 F(x)=\frac{x^2(3+x^2)}{(1+x^2)^2},\quad
 F'(x)=\frac{2x(3-x^2)}{(1+x^2)^3},
\]
\[
 F(x)-3x^2=-\frac{x^4(5+3x^2)}{(1+x^2)^2}.
\]
Then $0\le F(x)\le3x^2$ and $|F'(x)|\le3$: use $2|x|\le1+x^2$ and $|3-x^2|\le3(1+x^2)$. Also $|F'(x)|\le6|x|$. Thus
\[
 m^2/2\le V''(x)\le 3m^2/2,\qquad
 m^2 x^2/4\le V(x)\le 3m^2 x^2/4.
\]
The second inequality follows by twice integrating the first from zero. On Minkowski space the actual nonlinear scalar equation $\phi_{tt}-\Delta\phi+V'(\phi)=0$ has conserved positive energy
\[
 E=\int(\tfrac12\phi_t^2+\tfrac12|\nabla\phi|^2+V(\phi))\,dx,
\]
which uniformly controls $H^1\times L^2$. The globally Lipschitz $V'$ gives energy-space local well-posedness using the standard KG Duhamel contraction; continuation gives global solutions. Energy conservation follows first for smooth data and then by approximation. This is an unconditional nonlinear scalar result on fixed Minkowski space, not coupled gravitational stability.

For the coupled constraints take $\phi(0)=\epsilon f_N,\ \pi=0,\ K_{ij}=0,\ h_{ij}=\psi^4\delta_{ij}$. As in RS-30,
\[
 -\Delta\psi=\pi\epsilon^2|\nabla f_N|^2\psi+
          2\pi V(\epsilon f_N)\psi^5,\qquad\psi\to1.
\]
Uniform smooth compact or Schwartz profiles give uniform $O(\epsilon^2)$ Newton coefficients; the positive RS-30 contraction on $1\le\psi\le2$ and elliptic regularity give smooth small constrained families. Parameter differentiation yields $\psi=1+O(\epsilon^2)$ with zero first derivative. Schwartz sources have Newton multipole symbol bounds by splitting the integral into near and far regions. Standard local Einstein–matter well-posedness in wave coordinates gives a common finite interval of existence for uniformly high-regularity small data. Finite-time amplitude differentiation follows by differentiated hyperbolic difference energies with spare derivatives (at a lower regularity than the data). This is ordinary analysis invoking local Cauchy theory, not Lean PDE calculus. No time-uniform differentiability is inferred.

LeFloch–Ma [2] allows potentials of the quadratic-plus-cubic form, but Theorem 2.7 assumes admissible light-bending reference data and relative smallness (2.21). We have not matched those hypotheses for these families. Ionescu–Pausader [3] supplies absolute-small-data stability for the quadratic comparator, not nonzero rational coupling. Full interacting coupled global stability remains open.

## 3. RS-31B: quantitative modified-phase scattering reduction

Suppose interaction profiles in weighted complex $L^2$ obey
\[
 \partial_t z_N=i\dot\theta_Nz_N+r_N,\quad
 \theta_N=\alpha_N(\xi)\log(1+t),\quad
 \|r_N(t)\|\le C(1+t)^{-1-\nu},\quad \nu>0.
\]
For $w_N=e^{-i\theta_N}z_N$, multiplication by the phase is isometric and there is a scattering limit with
\[
 \|w_N(t)-w_N^\infty\|\le (C/\nu)(1+t)^{-\nu}.
\]
With $\delta_{NM}=\|\alpha_N-\alpha_M\|_\infty$ and $|e^{ia}-e^{ib}|\le |a-b|$,
\[
 \sup_{t\ge0}\|w_N(t)-w_M(t)\|
 \le\|z_N(0)-z_M(0)\|+
 \|r_N-r_M\|_{L^1_tL^2_\xi}+C\delta_{NM}/\nu^2.
\]
Indeed the phase difference costs $\delta_{NM}\log(1+t)$, and the weighted log integral is $1/\nu^2$ after substituting $s=\log(1+t)$. This is a sufficient quantitative modified-scattering criterion; actual Einstein–scalar phase, decay, and Cauchy residual estimates are not established. For two flat nonlinear scalar solutions with $\int_0^\infty(\|u\|_\infty+\|v\|_\infty)dt$ uniformly bounded, the difference energy is uniformly controlled by Grönwall using $|F'(x)|\le6|x|$. Coercivity alone does not imply this decay integral.

## 4. RS-31C: coupled Taylor coefficient and nonzero finite-time tidal derivative

Use amplitude Taylor coefficients, not raw derivatives, in common wave coordinates with no first-order metric perturbation:
\[
 g=\eta+\epsilon^2h_2+\epsilon^3h_3+O(\epsilon^4),\quad
 \phi=\epsilon u+\epsilon^2v+O(\epsilon^3).
\]
Take initial lapse 1, shift 0, and prescribe their time derivatives by the wave gauge constraints. The first metric variation solves a homogeneous linear wave with zero data. Put $L=\partial_t^2-\Delta+m^2$. Then
\[
 Lu=0,\quad Lv=-3\gamma u^2,\quad
 (u,u_t)|_0=(f,0),\quad (v,v_t)|_0=(0,0).
\]
Metric feedback enters the scalar equation first at order three and anisotropic stress first at order four. Quadratic gravitational self-interactions also start at order four. For nonzero spatial frequency let $\Pi_{TT}$ project spatial symmetric tensors onto the trace-free transverse part. It annihilates trace and longitudinal terms, giving the exact coupled cubic coefficient equation
\[
 (\partial_t^2-\Delta)h_3^{TT}=16\pi\Pi_{TT}
 (\partial_i u\partial_j v+\partial_i v\partial_j u).
\]
Initial TT displacement and velocity vanish since the initial spatial metric coefficients are conformal trace and $K_{ij}=0$ with lapse 1 and shift 0. The momentum constraint is satisfied by $\pi=0$. This coefficient is obtained from actual constrained Cauchy evolution, not arbitrary prescribed stress. It is not uniform-in-time approximation of the nonlinear evolution.

For $k=(0,0,k_z)$, $k_z>0$, take $e=\operatorname{diag}(1,-1,0)/2$. Use the Fourier convention $e^{-ik\cdot x}$ with no normalization. Write $S_3=e^{ij}(\partial_i u\partial_j v+\partial_i v\partial_j u)$. At zero time $S_3=S_{3,t}=0$, and $v_{tt}=-3\gamma f^2$. Thus
\[
 S_{3,tt}(0,x)=-6\gamma f(f_x^2-f_y^2),\qquad
 \widehat{\partial_t^4 h_3^+}(0,k)=16\pi\widehat{S_{3,tt}}(0,k).
\]
The cubic tidal component $E_3^+=e^{ij}\widehat{R^{(3)}_{0i0j}}$ is $-\tfrac12\partial_t^2\widehat h_3^+$ in this convention (longitudinal terms vanish). Consequently
\[
 \partial_t^2 E_3^+(0,k)=48\pi\gamma\int e^{-ik_z z}
       f(f_x^2-f_y^2)\,d^3x.
\]
This is invariant under order-two/three infinitesimal coordinate changes of the flat perturbation with first-order gauge fixed; an unrestricted first-order parameter-dependent diffeomorphism can relabel the third-order coefficient through the second-order curvature. This spatial TT tidal component is not by itself a finite-radius gauge-independent waveform or proof of Bondi radiation.

**Uniform recursive data.** Let $X_R(x)=\chi_R(x)e^{-ax^2}$, $Y_R(y)=\chi_R(y)e^{-by^2}$ with even smooth compact cutoff $\chi_R$ equal to one on $[-R/2,R/2]$, supported on $[-R,R]$, $a>b>0$. Define
\[
 Z_{N,R}(z)=\chi_R(z)e^{-cz^2}
 (1+\eta\sum_{j=1}^N2^{-j^2}\cos(2^jz)),\quad f_N=X_RY_RZ_{N,R}
\]
for $0<\eta<1$, $c>0$. All fixed derivatives converge by supergeometric tails and $\sum_{j\ge1}2^{-j^2}<1$. Put $X_0=\int X_R^3$, $X_1=\int X_R(X_R')^2$, and similarly $Y_0,Y_1$. The tidal integral factors as
\[
 A_R Z_N(k_z),\quad A_R=X_1Y_0-X_0Y_1,\quad
 Z_N(k_z)=\int\cos(k_z z) Z_{N,R}^3 dz.
\]
For uncut Gaussians $X_1/X_0=2a/3,\ Y_1/Y_0=2b/3$ by Gaussian integration. Dominated convergence with scaled smooth cutoffs and bounded derivatives gives $A_R>0$ for sufficiently large fixed finite $R$. Choose $0<k_zR<\pi/2$. Then
\[
 Z_N(k_z)\ge(1-\eta)^3\int\cos(k_z z)
       (\chi_R e^{-cz^2})^3dz>0
\]
uniformly in $N$. The cubic tidal derivative has a strictly positive uniform magnitude lower bound for fixed nonzero coupling. Each cubic coefficient is nonzero at sufficiently small positive time by the second time derivative. Compare opposite couplings at identical fixed scalar data to cancel the quadratic coefficient. No global time estimate follows.

Numerical separable moment quadrature for $a=1,b=0.5,c=0.8,\gamma=0.1,\eta=0.25,R=4,k_z=0.25$ gives $A_R\approx0.4936241$. For $N=1,3,5,8$ the coefficient is approximately 10.80913, 10.92539, 10.92539, 10.92539. The lower-bound expression evaluates to approximately 3.56955. Radius 5 yields close results, also with $k_zR<\pi/2$. These are floating point illustrations, not certified quadrature error bounds, Einstein simulations, or strain predictions.

## 5. RS-31D: outgoing cubic Cauchy coefficient at linear null infinity

Use different data: normalize $m=1$. Take $\hat f$ real nonnegative even smooth compactly supported in four small boxes about $(\pm3/4,0,0),(0,0,\pm21/20)$, positive near the four centers. Thus $f$ is real even Schwartz and the scalar initial velocity is zero. The constraints in section 2 apply. Free $u=\cos(t\sqrt{1-\Delta})f$ is even in time and space and contains both signed energies at each spatial center.

A quadratic normal-form particular solution $v_p$ to $Lv_p=-3\gamma u^2$ has pair denominators $1-[(\omega_B+\omega_C)^2-|p_B+p_C|^2]$. Same-sign equal-mass shell sums have invariant square at least 4 and opposite-sign sums at most 0. The denominators are bounded away from zero, so the compact smooth symbol is well defined. The correct Cauchy correction is $v=v_p+v_h$ with homogeneous KG solution $v_h$ of data $(-v_p(0),-\partial_t v_p(0))$. Both remain even in time and space, with compact spatial frequency amplitudes (the particular solution uses both signs symmetrically). The full-line cross-stress of two free massive fields has no nonzero null-cone support: same-sign sums are timelike, opposite-sign differences strictly spacelike unless identical and hence zero. This follows from the strict equal-mass hyperboloid inequality. The compact supports therefore separate these images locally on a nonzero compact null patch. The homogeneous correction cannot cancel the cubic null density of the particular correction there.

The target future null vector is $K=(21/20,0,0,21/20)$. The contributing triple of signed centers is
\[
 P_1=(5/4,3/4,0,0),\quad
 P_2=(5/4,-3/4,0,0),\quad
 -P_3=(-29/20,0,0,21/20).
\]
Exact rational enumeration of eight signed centers gives 512 ordered triples, precisely six matching permutations, with minimum other component-supremum mismatch $2/5$. Alternatively one longitudinal and two cancelling transverse modes or three longitudinal modes are spatially possible, and only the former with positive transverse energies and negative longitudinal energy matches target energy. With box halfwidth $w<(2/5)/(3\sqrt3)$, energy/momentum variation of each mode is at most $\sqrt3w$, so no other center triple contributes at $K$. Shrink supports further for strict sign of the kernel. The mixed denominators are $21/8$; the RS-30 plus-polarization kernel is $-18\gamma/7$ times the three amplitudes. After spatial momentum elimination, the energy mismatch derivative at centers is $3/5$. The implicit function and coarea formulas give a smooth nonzero full-line source Fourier density on a neighborhood of $K$ restricted to the null cone. Positive amplitudes and the strict kernel sign prevent cancellation between the identical permutation contributions.

The TT source lies in $L^1_tL^2_x$: free compact Fourier KG factors and their derivatives decay as $O(\langle t\rangle^{-3/2})$ pointwise by stationary phase, and $v_p,v_h$ have uniform derivative $L^2$ bounds from compact smooth multipliers and convolution. The zero-initial-data cubic wave thus has an outgoing energy-space scattering profile. On nonzero spatial frequencies it is proportional to
\[
 \int_0^\infty e^{i|\xi|t}\widehat S_3(t,\xi)dt
\]
(with smooth polarization near the chosen direction). Spatial inversion makes the Fourier stress real and time symmetry makes it even. Therefore the real part of the half-line profile equals half the full-line time Fourier transform on the null cone. The homogeneous part has no such component and the particular one is nonzero on an open band-angle patch. The half-line profile cannot vanish there. This is an $L^2$ frequency statement, or an identity after testing in that patch, not pointwise absolute integrability on every mode. By the linear radiation-field energy isometry [4], the cubic TT coefficient has nonzero outgoing linear radiation at future null infinity. Extending the linear coefficient equation to all times does not justify interchanging amplitude differentiation and the full nonlinear null-infinity limit.

**Recursive refinement.** Multiply each symmetric packet by $1+\eta\sum_{j=1}^N2^{-j^2}\cos(2^j\ell\cdot p)$ with fixed $\ell$ and $0<\eta<1$. This preserves time symmetry, evenness, positivity, compact supports and uniform Schwartz control; all fixed derivatives converge. The coarea sign argument gives a uniform nonzero bound on a smaller patch since amplitudes are bounded below by $1-\eta$ times the original. This is recursion of data, not spontaneous frequency selection.

**Conditional nonlinear Bondi gate.** Suppose interacting global solutions exist in a common asymptotic Bondi frame and their band-projected news admits the uniform Hilbert-space expansion
\[
 N_{\epsilon,\gamma}=\epsilon^2 B+\epsilon^3\gamma A+R_{\epsilon,\gamma},
 \qquad \|R_{\epsilon,\gamma}\|\le C\epsilon^4,
\]
with $A$ the identified nonzero cubic coefficient above. The expansion and identification are NOT established. Under these hypotheses,
\[
 \|N_{\epsilon,\gamma}-N_{\epsilon,-\gamma}\|
 \ge2|\gamma|\epsilon^3\|A\|-2C\epsilon^4.
\]
If $C\epsilon\le|\gamma|\|A\|/2$, the lower bound is $|\gamma|\epsilon^3\|A\|>0$. At least one matched news field is nonzero. The remaining obligation is a differentiable coupled scattering map with the quantitative remainder, correct homogeneous modes, asymptotic gauge, and common news identification. Finite-time expansions alone do not establish this.

## 6. RS-31E/F: invariant band energy and matched-model obstruction

In a fixed Bondi rest frame the news tensor is $N_{AB}=\partial_u C_{AB}$ on the sphere. A supertranslation $u\mapsto u+\alpha(\omega)$ shifts the news argument; shear's additional shift is independent of $u$ [5]. Unitary Fourier transformation in retarded time multiplies the news by a unit-modulus phase at each angle. The functional
\[
 \mathcal E_I(N)=(32\pi)^{-1}\int_{S^2}\int_{\nu\in I}
            |\widehat N_{AB}(\nu,\omega)|^2\,d\nu\,d\omega
\]
is nonnegative and invariant under supertranslations and sphere rotations, but boosts change frequencies and require a specified rest frame. It is positive for a nonzero band coefficient. Bondi mass loss bounds total gravitational energy by initial minus final Bondi mass with the required asymptotic regularity, nonnegative matter flux and nonnegative final mass. A band-projected comparison with noise radius $\sigma$ is distinguishable if the norm gap exceeds $2\sigma$ after projection away from explicitly matched nuisance directions. The conditional difference in section 5 has such a threshold only when its remainder and noise margins are verified. Isolated cubic radiation energy scales as $\epsilon^6\gamma^2$; interference with other radiation changes total band power.

The coupling sign is not intrinsically identifiable without matched scalar data: $V_{-\gamma}(-x)=V_\gamma(x)$ and the equations/stress map by $\phi\mapsto-\phi,\gamma\mapsto-\gamma$, producing the same metric. Opposite-sign band power need not differ. Identical constrained physical data and equations cannot be distinguished by naming one representation recursive. A falsifiable comparison must fix data, conventional comparator, nuisance projection, amplitude normalization, frame and detector response. No detector data or measured effects are claimed.

## 7. RS-31G: formal and numerical scope

The accompanying Lean file extends RS-30 with 28 restricted theorems on rational-force identities and inequalities, convexity margin, perturbative orders, TT trace cancellation and cubic tidal coefficient, error margins, discrete tail bounds and real rotation/spectral sum invariance. Verification status: passed [canonical pinned Lean CI](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51794769480) on commit 3957196d380927cacf9f88aef8cbe8d044bf7015, with 362 cumulative unique declaration axiom reports (28 new), no sorryAx or custom axioms. Canonical review: [mathlib4 research PR 11](https://github.com/ilakkmanoharan/mathlib4/pull/11). The continuum differentiated equations, constrained PDE local existence, coarea/localization, radiation-field scattering and Bondi formulas are not Lean-formalized. The exact center enumeration and floating-point separable moment/phase-tail audit are also not a numerical relativity calculation.

## Conclusion

RS-31 contributes a uniformly nonzero cubic tidal derivative for compact recursive constraints and nonzero outgoing linear radiation of the cubic Cauchy Taylor coefficient for refined symmetric Fourier data. These are separate, restricted mathematical constructions. It gives an explicit conditional threshold for a difference of genuine nonlinear Bondi news, but the entire RS-31 conjecture remains open. The decisive next gate is an absolute-small-data interacting potential theorem and amplitude-differentiable nonlinear radiation map in a common asymptotic frame.

## References

1. I. Manoharan, *Phase-Renormalized Recursive Einstein–Scalar Geometry*, RS-30, 2026. https://doi.org/10.5281/zenodo.25631025 (preceding AI-assisted working preprint).
2. P. G. LeFloch and Y. Ma, *Nonlinear stability of self-gravitating massive fields*, arXiv:1712.10045v4, theorem 2.7 and (1.7), (2.18)–(2.21). https://arxiv.org/abs/1712.10045
3. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*. https://arxiv.org/abs/1911.10652
4. D. Baskin and A. Sá Barreto, *Radiation fields for semilinear wave equations*, linear radiation field discussion. https://drbaskin.github.io/assets/pdf/rfslw.pdf
5. A. Strominger and A. Zhiboedov, *Gravitational memory, BMS supertranslations and soft theorems*, JHEP 2016, section 2. https://arxiv.org/abs/1411.5745
