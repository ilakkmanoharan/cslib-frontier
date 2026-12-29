# Phase-Renormalized Recursive Einstein–Scalar Geometry: Global Comparison, Cubic Null Resonance, and Horizon Flux

**Ilakkuvaselvi Manoharan** · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · 25 December 2026

Research preprint, RS-30 (CC BY 4.0). AI-generated research and manuscript (ChatGPT); independent expert and author review pending. No peer review or detector validation claimed.

## Abstract

We investigate recursive, spatially inhomogeneous constraint data for Einstein gravity coupled to a massive real scalar with a rational cubic interaction. We construct a uniformly small smooth family satisfying the constraints and obtain an unconditional global nonlinear stability **comparison in the quadratic-potential case**, by explicitly matching a published Einstein–Klein–Gordon theorem. For nonzero rational coupling, phase-renormalized energy and curvature difference estimates identify the global analytic obligations. In the flat scalar/linearized-gravity perturbation expansion, we exhibit an exact cubic nonzero transverse-traceless null resonance, and extend the source to localized smooth Fourier wave packets using a submersion and sign argument. A synthetic coarea quadrature reproduces the nonzero source. Spherical dynamical horizon estimates yield a weighted integrated scalar-flux bound. These statements do not establish a global interacting Einstein–scalar solution with a measured gravitational waveform or a recursion-specific observational signature.

## 1. Model

Use signature (-,+,+,+) and units G=c=1. The action is
\[
S=\int \left(R/(16\pi)-\tfrac12 g^{ab}\partial_a\phi\partial_b\phi-V(\phi)\right)\sqrt{-\det g}\,d^4x,\qquad
V(x)=m^2x^2/2+\gamma Q(x),\quad Q(x)=x^3/(1+x^2).
\]
Assume $m>0$ and $|\gamma|\le m^2/2$. From $2|x|\le1+x^2$ follows $V(x)\ge m^2x^2/4$. Its derivative is $V'=m^2x+\gamma F(x)$ where $F=x^2(3+x^2)/(1+x^2)^2=3x^2+O(x^4)$. The Einstein–scalar equations are $G_{ab}=8\pi T_{ab}$ and $\square_g\phi=V'(\phi)$, with the canonical stress tensor. In particular $T_{ab}l^al^b=(l^a\partial_a\phi)^2\ge0$ for null $l$.

## 2. RS-30A: uniform recursive constrained initial data and global comparator

Take a real $C_c^\infty$ cutoff $\chi$ in a fixed ball, and
\[
\phi_N=\epsilon\chi(x)\sum_{j=1}^N2^{-j^2}\cos(2^j k\cdot x),\quad
\pi_N=0,\quad K_N=0,\quad h_N=\psi_N^4\delta.
\]
For fixed derivative order $s$, every term is bounded by $C_s2^{-j^2+js}$. For $j\ge s$, successive terms have ratio $2^{-2j-1+s}\le2^{-j-1}$. Thus the scalar is uniformly $O_s(\epsilon)$ in every fixed weighted Sobolev norm and its tail is supergeometrically small. The Hamiltonian constraint and trivial momentum constraint read
\[
-\Delta\psi_N=a_N\psi_N+b_N\psi_N^5,\quad
a_N=\pi|\nabla\phi_N|^2,\quad b_N=2\pi V(\phi_N),\quad\psi_N\to1.
\]
The Newton operator $L f=(4\pi)^{-1}\int |x-y|^{-1} f(y)dy$ maps bounded compactly supported functions to bounded functions. Put $A_N=\|L a_N\|_\infty,\ B_N=\|L b_N\|_\infty$. Both are $O(\epsilon^2)$ uniformly. On $1\le u\le2$, the map $T_Nu=1+L(a_Nu+b_Nu^5)$ maps the ball to itself if $2A_N+32B_N\le1$, is positive, and has Lipschitz factor $q_N=A_N+80B_N$. Impose the stronger uniform condition $2A_N+32B_N\le1/4$; then $q_N\le5/8$ and for any approximate fixed point or parameter difference with residual $\rho$, $\|u-v\|_\infty\le(8/3)\rho$ whenever the residual inequality holds. The complete closed subset of continuous bounded functions has the unique fixed point by Banach contraction. Elliptic regularity, product differentiation and compact support yield $\|\partial^\alpha(\psi_N-1)\|_\infty=O_\alpha(\epsilon^2)$ and convergence in every fixed regularity order (first use the fixed-point stability and then local Schauder estimates on the common compact source region). The Newton multipole expansion outside twice the support gives $\partial^\alpha(\psi_N-1)=O_\alpha(\epsilon^2 r^{-1-|\alpha|})$; the differences have the same symbol bounds with a vanishing coefficient by convergence of source derivatives and moments. This gives a limiting smooth constrained initial data set for both zero and nonzero $\gamma$.

**Published global comparison (mass normalized to one, $\gamma=0$).** Ionescu–Pausader, Theorem 1.3 of [1], assumes the constraints and an absolute smallness condition (1.2.5), not smallness relative to ADM mass. With the scalar normalization $\Psi=\sqrt{8\pi}\phi$, the equations and constraints coincide at $m=1,\gamma=0$. The scalar data are compact and uniformly small in their finite weighted Sobolev norms; $K=\pi_N=0$. The metric perturbation $f_N=h_N-\delta$ has symbol decay $\partial^\alpha f_N=O_\alpha(\epsilon^2\langle x\rangle^{-1-|\alpha|})$. To check their fractional-wave norm, decompose into smooth spatial dyadic shells of radius $R=2^j$. Estimates of each rescaled shell and repeated integration by parts give
\[
|\partial_\xi^\beta\widehat f_N(\xi)|\lesssim_\beta
\epsilon^2 |\xi|^{-2-|\beta|},\quad 0<|\xi|\le1,
\]
because a shell contributes $O(\epsilon^2 R^{2+|\beta|}(1+R|\xi|)^{-L})$ and the sum splits at $R\approx|\xi|^{-1}$. At high frequency the same shell estimate yields arbitrary inverse powers by choosing $L$ sufficiently large. For $\alpha_*=1/2+\delta/4>1/2$, derivatives of $\xi^\eta|\xi|^{\alpha_*}\hat f_N$ up to order $|\beta|\le|\eta|\le 3$ have worst low-frequency exponent $\alpha_*-2$, square integrable in three dimensions. Distributional derivatives agree with these functions (boundary terms vanish since each preceding degree is at least $\alpha_*-1>-1$ at relevant steps). The exact wave norms in [1], Definition 1.2 and (1.2.5), are therefore uniformly $O(\epsilon^2)$, including the high finite Sobolev index. For sufficiently small common $\epsilon$, every cutoff level and its limit are within the theorem. This applies also to nonradial $\chi$ and nonzero $k$. [1] then gives future geodesic completeness, global harmonic-gauge regularity and decay for this quadratic comparator. This invokes a prior theorem; it is not a new general stability proof.

The nonzero rational interaction does not appear in the equations of [1]. The general-potential LeFloch–Ma framework [2] includes cubic corrections but its relative-smallness/light-bending hypotheses remain unmatched for the unmodified small-amplitude RS-28 family; the later harmonic-decay theorem [3] also imposes relative smallness. Uniform constrained data are not automatically globally admissible for $\gamma\ne0$. This is the primary outstanding A obligation.

## 3. RS-30B: phase-renormalized convergence

Let scalar interaction profiles $z_N(t,\xi)$ obey $\partial_t z_N=i\dot\theta_N z_N+r_N$ with real $\theta_N$ and weighted complex Hilbert norm for which multiplication by a unit phase is an isometry. Put $w_N=e^{-i\theta_N}z_N$. Then $\partial_t w_N=e^{-i\theta_N}r_N$, so
\[
\sup_{t\ge0}\|w_N-w_M\|\le\|w_N(0)-w_M(0)\|
+\int_0^\infty\|e^{-i\theta_N}r_N-e^{-i\theta_M}r_M\|dt.
\]
If the initial profiles and renormalized residuals are Cauchy in these specified norms, so are the renormalized evolutions. If $\theta_N=\alpha_N(\xi)\log(1+t)$, small $\alpha_N-\alpha_M$ need not give small unrenormalized uniform error: even the scalar phases $1$ and $e^{i\delta\log(1+t)}$ have discrepancy 2 for every $\delta\ne0$ at $t=e^{\pi/|\delta|}-1$. Phase cancellation is exact in that model. No assertion that the actual interacting gravity phases obey a particular formula is made.

A discrete forced inequality $E_{n+1}\le(1+a_n)E_n+r_n$, $a_n,r_n,E_n\ge0$, implies
\[
E_n\le e^{\sum_{j<n}a_j}\left(E_0+\sum_{j<n}r_j\right)
\]
by induction; this is Lean-certified. The corresponding integral-energy estimate requires uniform integrability of the renormalized difference coefficient and forcing. It does not follow merely from stability of each individual metric. For the full rational interacting model the exact long-range phase, stability in the appropriate profile topology, and Cauchy estimates on the metric still need proof.

For the **quadratic comparator** there is a separate uniform physical-space convergence result. Theorem 6.2 of [1], with (6.1.18)-(6.1.20), gives a common absolute pointwise decaying upper bound for metric derivatives up to order two (use translations among the differentiated fields and the equation for second time derivatives if needed). The constants are uniform for the common initial smallness bound. On each finite time slab, standard quasilinear energy continuous dependence and high-regularity convergence of the above data imply convergence in $C^2_b$ in common wave coordinates; one may use finite-time difference energies for derivatives with the homogeneous fractional low-frequency control for $h$ and Sobolev embedding. For $t\ge T$, the two solutions are both bounded near Minkowski by $C\epsilon\langle T\rangle^{-\nu}$, $\nu>0$, for those derivatives. Splitting time at $T$ establishes uniform $C^2$ convergence of the family to the limiting solution. This is convergence in an absolute physical-space norm, not uniform convergence of unrenormalized Fourier scattering phases.

## 4. RS-30C: curvature convergence and boundedness

In four coordinates suppose $g,\tilde g$ and their inverses are uniformly bounded, and $\partial g,\partial\tilde g,\partial^2g,\partial^2\tilde g$ are uniformly bounded. Let $\Delta_j=\|\partial^j(g-\tilde g)\|_\infty$. Matrix inverse difference is $g^{-1}-\tilde g^{-1}=g^{-1}(\tilde g-g)\tilde g^{-1}$, hence bounded by $C\Delta_0$. In the coordinate formula $\Gamma=\frac12 g^{-1}(\partial g+\partial g-\partial g)$, subtract products to obtain $\|\Gamma-\tilde\Gamma\|\le C(\Delta_0+\Delta_1)$. Differentiate $\partial g^{-1}=-g^{-1}(\partial g)g^{-1}$ and use $R=\partial\Gamma-\partial\Gamma+\Gamma\Gamma-\Gamma\Gamma$:
\[
\|\operatorname{Riem}(g)-\operatorname{Riem}(\tilde g)\|_\infty
\le C(\Delta_0+\Delta_1+\Delta_2).
\]
Here $C$ depends only on the common bounds and coordinate dimension, with a further uniform metric factor if indices are lowered. These are common-frame component norms; they are not a Lorentzian positive definite tensor norm. Combined with the comparator above they give uniform time curvature convergence and boundedness for the quadratic family, already supported by the curvature estimates of [1]. Nonzero $\gamma$ still needs common-gauge global derivative control. Lean certifies scalar product/inverse inequalities and conformal curvature-component difference, not the continuum tensor calculus theorem.

## 5. RS-30D: exact cubic null resonance and localization

The perturbative framework is explicitly flat massive scalar normal form followed by first-order linearized gravitational radiation, not a solution of the nonlinear coupled Einstein system. Let $m=1$, $u=\varepsilon u_0+\varepsilon^2u_1+O(\varepsilon^3)$; $L=\partial_t^2-\Delta+1$, $Lu_0=0$, $Lu_1=-3\gamma u_0^2$. Let $P=(\omega,p)$, where $\omega^2-|p|^2=1$; use plane waves $e^{i(p\cdot x-\omega t)}$. Include each wave and its conjugate for a real field. For distinct signed modes $B,C$ the normal-form particular coefficient is
\[
u_{1,B+C}=\frac{-6\gamma a_B a_C}{1-[(\omega_B+\omega_C)^2-|p_B+p_C|^2]}.
\]
All pair denominators are nonzero: sums of positive mass-shell energies have invariant mass squared at least 4; differences have invariant mass squared at most 0; negative-negative sums are the time reversals. In particular there is no quadratic massive KG resonance.

Take three positive-energy shell momenta
\[
P_1=(5/4,3/4,0,0),\qquad P_2=(5/4,-3/4,0,0),
\qquad P_3=(29/20,0,0,-21/20).
\]
Their combination $K=P_1+P_2-P_3=(21/20,0,0,21/20)$ is a nonzero future null vector. In the $+z$ direction project stress onto plus polarization $e=\operatorname{diag}(1,-1,0)/2$. At order $\varepsilon^3$, the scalar stress is the sum of $\partial_i u_0\partial_j u_1+\partial_i u_1\partial_j u_0$ plus trace terms (annihilated by the projection). The split $(P_1+P_2,-P_3)$ has zero transverse momenta. The two mixed splits have denominator $D=2(5/4)(29/20)-1=21/8$ and each contributes $-6\gamma a_1a_2\bar a_3 (3/4)^2/D$. Thus
\[
T_+(K)=-\frac{18}{7}\gamma a_1a_2\overline{a_3}
\]
for the cubic coefficient (physical order $\varepsilon^3$). This is nonzero if all factors are nonzero. A resonant periodic plane-wave source does not alone imply finite radiated energy; it motivates the following localization.

**Localized source theorem at cubic order.** Let smooth nonnegative compactly supported momentum amplitudes be positive near the three centers, and include conjugate packets. Pick disjoint sufficiently small supports so that at the target $K$ only the triple with signs $(+,+,-)$ and its permutations contribute. This is possible since the only other center triples with zero transverse sum and the same longitudinal momentum use a cancelling pair and the negative third frequency, not the target positive energy. On that triple the source Fourier distribution is a pushforward under
\[
(p,q,r)\mapsto (\omega_p+\omega_q-\omega_r,p+q-r).
\]
Eliminate $r=p+q-K_{\mathrm{spatial}}$. The derivative of the energy mismatch with respect to $p_x$ at the centers is $p_x/\omega_p-r_x/\omega_r=3/5$, nonzero. By the implicit function and coarea formulas there is a smooth density locally on the target energy-momentum, integrating over five free coordinates. The TT kernel is continuous, nonzero, and strictly of one sign in a small neighborhood (all denominators are separated from zero). The remaining packet product is positive in an open portion of the resonance surface; therefore the density evaluated on the nonzero null cone is nonzero. Smooth polarization near the direction $+z$ preserves the sign. This is a genuine on-shell TT component of the localized cubic **source**.

For compact smooth Fourier packets the free scalar and its derivatives obey stationary-phase decay $O((1+|t|)^{-3/2})$; their $L^2$ norms remain bounded. The bilinear particular solution is obtained by a smooth compact-symbol multiplier (denominators bounded away from zero). Its spatial derivatives have a uniform $L^2$ bound by convolution/Cauchy–Schwarz; alternatively expand the smooth symbol on compact support as an absolutely summable separated-symbol series. This yields cubic source in $L^1_tL^2_x$ from a decaying free factor. For the forced TT wave equation $\partial_t^2 h-\Delta h=16\pi T^{TT}$, take the solution with zero incoming free-wave state from the remote past. Duhamel's energy-space scattering integral exists; its outgoing half-wave profile away from zero frequency is proportional to the time Fourier transform of the forcing at $\omega=|\xi|$. On the localized resonance patch this transform agrees with the smooth density just proved nonzero, so a nontrivial outgoing linearized wave exists at cubic order. This is a perturbative scattering result for a prescribed source using the normal-form particular scalar correction. It does not prove a full nonlinear Einstein–matter news field, or match the RS-30A constrained family to that scattering expansion. The gravitational backreaction on the scalar and homogeneous initial gravitational modes, gauge completion and higher-order errors need separate analysis. It is also not a new fundamental mechanism: ordinary self-interacting scalar matter in GR permits such couplings.

The numerical coarea quadrature integrates the localized cubic pushforward by solving the energy equation in $p_x$ and including the inverse Jacobian. For momentum halfwidth 0.025, the 40,000- and 80,000-sample runs give unnormalized densities $-2.046\times10^{-8}$ (Monte Carlo standard error $4.545\times10^{-10}$) and $-1.989\times10^{-8}$ (standard error $3.162\times10^{-10}$). At halfwidth 0.0125, the density is $-6.094\times10^{-10}$ (standard error $1.387\times10^{-11}$). All sampled active kernels are negative, and maximum root residual is below $4\times10^{-15}$. These magnitudes depend on arbitrary amplitude normalization and do not predict observable strain. It uses finite synthetic supports and random sampling with recorded seeds; it is not a kernel proof, wave detector analysis, or Einstein evolution.

## 6. RS-30E: distinguishability and identifiability

In this first-order model, holding source packets and the normal-form convention fixed while changing $\gamma$ from zero to a nonzero value changes the isolated cubic $+z$ on-shell amplitude. The matched quadratic scalar source has zero such cubic interaction coefficient, not zero total possible gravitational radiation. A noise stability margin for scalar observable $O_j$ is $|O_1-O_2|>2\sigma$ if each error is bounded by $\sigma$; Lean establishes nonintersection. The source is not yet a calibrated strain detector waveform. It is impossible to distinguish a method of representation from an exactly identical physical model using any invariant observable: if the physical metric and matter are equal, their predictions are equal. To test recursion specifically, define a narrower generative family and pre-register a comparator with the same power, masses, stresses, ordinary dynamics, initial radiation, calibration and noise model. RS-29 spectral min-max bounds remain valid; they neither imply changing topology nor provide recursion-specific spectral uniqueness. No detector data analyzed.

## 7. RS-30F: uniform horizon flux bound

This is a separate spherical black-hole branch (no gravitational radiation degrees of freedom in spherical symmetry). In double-null metric $ds^2=-\Omega^2 du\,dv+r^2d\omega^2$, Hawking mass $m_H=r(1+4\Omega^{-2}r_ur_v)/2$. The equations in RS-29 give, on a future outer marginal tube $r_v=0$, $r_u<0$, $\Omega>0$,
\[
r_{vv}=-4\pi r\phi_v^2,\quad r_{uv}=-\Omega^2(1-8\pi r^2V)/(4r).
\]
Assume strict outer margin $d=1-8\pi r^2V>0$, with $V\ge0$. The local graph $u(v)$ exists by the implicit function theorem and $u'=-r_{vv}/r_{uv}\le0$. Differentiating $m_H=r/2$ along the tube yields the exact identity
\[
\frac{dm_H}{dv}=\frac{8\pi r^2(-r_u)\phi_v^2}{\Omega^2 d}\ge
8\pi r^2(-r_u)\Omega^{-2}\phi_v^2.
\]
Here $0<d\le1$. If the exterior supplies $m_H\le M_{\mathrm{ADM}}$ throughout the tube, integration gives the uniform weighted flux
\[
\int_{v_0}^{v_1} r^2(-r_u)\Omega^{-2}\phi_v^2\,dv
\le\frac{M_{\mathrm{ADM}}-m_H(v_0)}{8\pi}.
\]
This flux is invariant under independent orientation-preserving reparametrizations of $u,v$. Along an extending tube the area is monotone and bounded; at an infinite parameter endpoint, area has a limit. For an unweighted $L^2(dv)$ bound one additionally needs a uniform positive lower bound on the weight in a fixed gauge. Finite flux alone does not establish that a global horizon exists or that its exterior is stable. Lean proves the finite sum budget and telescoping analogues, not the double-null PDE.

## 8. RS-30G: reproducibility and formal scope

Canonical proof repository: [Mathlib4 research PR 11](https://github.com/ilakkmanoharan/mathlib4/pull/11), file MathlibTest/RecursiveMetricLimit.lean on research/rs02-real-metric-limit-20261224. The 30 RS-30 Lean lemmas are restricted algebraic, recurrence and inequality certificates. [GitHub Actions run 51790359495](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51790359495) passed all 334 cumulative declaration axiom reports with only standard Lean axioms; no sorryAx or research axioms. All continuum arguments, initial data estimates, use of published theorems, localization and chart/gauge calculations are ordinary analytical arguments subject to independent review, not Lean PDE theorems. Reproduce numerical illustrations via python rs30_audit.py; outputs in rs30_results.json. The radial numerical profile uses a finite-smoothness cutoff rather than the analytical smooth cutoff and is a separate discretization check. For $N=5$, 4001 samples, $\epsilon=0.025$ and $\gamma=0.15$, the estimated contraction factor is 0.0054852 and the discrete fixed-point residual is $1.11\times10^{-16}$; the phase toy comparison has maximum uncorrected error 2 and corrected floating-point error $2.24\times10^{-16}$. These residuals measure the discretized equations, not the continuum truncation error.

## 9. Conclusion and open research gate

We separate three constructive results: (i) small constraint families and a prior-theorem-backed globally stable quadratic comparator, (ii) an explicitly nonzero on-shell cubic localized stress and outgoing TT wave in a perturbative comparison, and (iii) conditional uniform spherical marginal-horizon flux control. These have **not** been combined on a single globally stable interacting spacetime. The stronger RS-30 conjecture remains open. RS-31 should target extension of absolute-small-data global stability to the rational potential, differentiability of the retarded Einstein–scalar scattering map in coupling and data, nonzero cubic Bondi news after solving constraints and gauge, and a falsifiable matched-model test. A single nonlinear scalar-field example cannot identify recursion as a fundamental physical law.

## References

1. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*, arXiv:1911.10652v2 (2020), Theorems 1.3, 6.1, 6.2, 6.7. https://arxiv.org/abs/1911.10652
2. P. G. LeFloch and Y. Ma, *Nonlinear stability of self-gravitating massive fields*, arXiv:1712.10045, eq. (1.7), Definition 2.6 and Theorem 2.7. https://arxiv.org/abs/1712.10045
3. P. G. LeFloch and Y. Ma, *Einstein-Klein-Gordon spacetimes in the harmonic near-Minkowski regime*, arXiv:2208.08676, Theorem 1.1. https://arxiv.org/abs/2208.08676
4. RS-29 research memorandum and certificates (preceding working notes, not independent literature): https://github.com/ilakkmanoharan/SpacetimeGeometryLab/blob/research/rs-02-recursive-spacetime/research/recursive-spacetime/RS-29-Global-Nonlinear-Stability.md
