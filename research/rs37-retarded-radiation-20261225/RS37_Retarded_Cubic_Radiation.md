---
title: "Constrained Frequency Packets and Nonzero Retarded Cubic Einstein–Scalar Wave Scattering"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**RS-37 research preprint.** CC BY 4.0. AI-generated mathematical investigation and manuscript (ChatGPT), following the author's research program. Independent author and mathematical review pending; not peer reviewed. The finite-order retarded wave theorem below is not a global nonlinear Einstein–scalar or Bondi-news theorem.

## Abstract

We connect RS-36's selected on-shell cubic stress symbol to an explicit class of spatially nonspherical, time-symmetric, asymptotically flat constrained data. In the Minkowski perturbation hierarchy with vanishing first-order metric perturbation, we construct frequency packets with both momentum and temporal signs correctly included, solve the second-order massive Klein–Gordon equation with zero Cauchy data, and analyze all cubic source channels at a nonzero output frequency. The homogeneous correction at second order is nonresonant at this output. The resonant particular source exhibits a sign-definite symmetrized multiplier on a transverse resonance surface. Using time-evenness, Abel regularization and energy scattering of the retarded linear transverse-traceless wave, we prove a nonzero cubic *perturbative scattering datum*. This is stronger than a single plane-wave coefficient test and remains weaker than a nonzero cubic Bondi-news coefficient of the exact nonlinear evolution. We formulate the differentiated Einstein–Bianchi closure and geometrical radiation-map hypotheses necessary for that transfer. Exact arithmetic certificates and synthetic tests support the restricted calculations.

## 1. Model and research question

Use signature $(-,+,+,+)$ and $G=c=1$. Let
$$R_{ab}=8\pi(\nabla_a\phi\nabla_b\phi+V(\phi)g_{ab}),\quad \square_g\phi=V'(\phi),$$
$$V(s)=m^2s^2/2+\gamma s^3/(1+s^2),\quad m>0,\quad 0<\gamma\le m^2/6.$$
In particular $V\ge0$, $V'(0)=0$ and $V''(0)=m^2$. Negative $\gamma$ can be treated by reversing the sign of the field. Set $m=1$ for the explicit packets; the massive frequency construction scales with $m$. The exact evolution uses a signed initial-data parameter $\epsilon$. The perturbation notation uses coefficients of powers, not derivatives divided incorrectly by factorials: $\phi=\epsilon\phi_1+\epsilon^2\phi_2+\cdots$, $g=\eta+\epsilon^2h_2+\epsilon^3h_3+\cdots$. It is consistent to set $h_1=0$ for the data below in a gauge without a free linear metric perturbation.

Our central conjecture is the existence of a common geometrically normalized Bondi frame in which the small-data nonlinear radiation map for these data is three times differentiable and its cubic coefficient is nonzero. The classical global stability and modified scattering theory for Einstein–Klein–Gordon [1] does not automatically supply this amplitude differentiability for the interacting potential, nor all recursive refinement estimates. We do not assert that it does.

## 2. RS-37A: energy hierarchy and closure target

The Schouten current derived in RS-36 [2] gives, in dimension four, with $u=\nabla\phi$, $H=\nabla^2\phi$ and $A_c=(V'u_c-H_{ce}u^e)/3$,
$$\nabla^a C_{abcd}=4\pi(u_dH_{cb}-u_cH_{db}+g_{db}A_c-g_{cb}A_d).$$
The sign convention is $\nabla^a C_{abcd}=\nabla_cP_{db}-\nabla_dP_{cb}$. Derivatives in the amplitude bring both Leibniz terms in the current and commutator terms from the differentiated covariant divergence and moving frame. For the actual nonlinear hierarchy, a Bel–Robinson energy estimate must also bound Weyl components not determined by the Ricci tensor. It is not sufficient to bound the matter source alone.

**Conditional finite hierarchy lemma.** Suppose nonnegative absolutely continuous cutoff energies $E_j(t)$, $0\le j\le J$, satisfy
$$E'_j\le a(t)E_j+b_j(t)+\sum_{i<j}c_{ji}(t)E_i,$$
with nonnegative integrable $a,b_j,c_{ji}$ on $[0,\infty)$, uniformly in the cutoff and refinement index. Suppose $E_j(0)\le M_j$. Define recursively $K_0=e^{\|a\|_1}(M_0+\|b_0\|_1)$ and
$$K_j=e^{\|a\|_1}(M_j+\|b_j\|_1+\sum_{i<j}\|c_{ji}\|_1 K_i).$$
Integrating the scalar inequality with factor $e^{-\int_0^t a}$ and inducting on $j$ yields $E_j(t)\le K_j$. If differences satisfy the same triangular estimate with initial errors and $L^1$ forcing tending to zero, the corresponding recursive $K_j$ tend to zero. This proves time-uniform Cauchy control in the energy norms *provided the quoted hierarchy holds*. A bound of size $a(t)\sim1/t$ at infinity is not integrable and may cause polynomial growth; replacing it by an integrable coefficient requires a proved null structure or a renormalized energy. Producing this estimate for the coupled, quasilinear Einstein–Bianchi system, with optical derivatives, is still open in this program.

## 3. RS-37B: constrained localized initial data

Take $a=3/4$, $p=(a,0,0)$, $r=(0,0,R)$, $R=21/20$, $e=E(p)=5/4$, $e_r=E(r)=29/20$, and $E(k)=(1+|k|^2)^{1/2}$. Choose an even radial nonnegative smooth bump $b$ strictly positive near zero, supported in a sufficiently small ball. Define
$$F(k)=b(k-p)+b(k+p)+b(k-r)+b(k+r).$$
The Fourier convention is inverse transform $\int e^{ix\cdot k}F(k)\,dk$, absorbing positive normalization into $F$. The supports are disjoint and small. The real Schwartz function $f=\mathcal F^{-1}F$ is nonspherical (its Fourier support is not rotation invariant). If a recursively refined profile is desired, add smooth even bumps inside these same four neighborhoods with amplitudes chosen to bound each of the first $j$ Schwartz seminorms of the $j$th increment by $2^{-j}$. Choose nonnegative increments and maintain positivity near the centers. This gives Schwartz convergence and a uniform common support; it does not prove a dynamical fractal law.

Prescribe $\phi|_0=\epsilon f$, $n\phi|_0=0$, $K_{ij}=0$, $g_{ij}|_0=\psi^4\delta_{ij}$. The momentum constraint vanishes. The Hamiltonian constraint becomes
$$-\Delta\psi=\pi\epsilon^2\psi|\nabla f|^2+2\pi V(\epsilon f)\psi^5,\quad \psi\to1.$$
On the closed ball $\|\psi-1\|_\infty\le 1/2$ consider the Newton-potential map $\psi=1+(-\Delta)^{-1}[\pi\epsilon^2\psi|\nabla f|^2+2\pi V(\epsilon f)\psi^5]$. Its right hand side differs from 1 by $O(\epsilon^2)$ in sup norm, and its Lipschitz constant is $O(\epsilon^2)$ there. Indeed both coefficient functions are bounded by $C_N\epsilon^2(1+|x|)^{-N}$ for any fixed $N$, and convolution of this bound with $1/(4\pi|x|)$ has finite sup norm (split into $|x-y|<1$ and the complement). The fifth power is Lipschitz on the ball. For sufficiently small amplitude the map preserves the ball and is a contraction. The fixed point is positive, tends to 1, has $O(|x|^{-1})$ decay of its perturbation, and is smooth by local elliptic regularity. The parameter-dependent contraction is smooth in amplitude near zero (equivalently use the Banach implicit function theorem at $\psi=1,\epsilon=0$); $\psi-1=O(\epsilon^2)$. The bounds are uniform for the refined family with controlled seminorms. These are exact constrained initial data, not yet a theorem of uniform global evolved spacetimes.

## 4. RS-37C: complete cubic perturbative retarded source

The first scalar is the massive free Cauchy solution
$$\widehat\phi_1(t,k)=F(k)\cos(E(k)t).$$
At order two, $L_m\phi_2=-3\gamma\phi_1^2$, $L_m=\partial_t^2-\Delta+1$, with both initial values zero. Each signed temporal input has amplitude $F(k)/2$. If two inputs have momenta $u,v$ and signs $\sigma,\tau\in\{-1,1\}$, write $\omega=\sigma E(u)+\tau E(v)$ and
$$D(u,v;\sigma,\tau)=1+|u+v|^2-\omega^2.$$
For equal signs $D\le-3$, since the sum of two future massive vectors has squared mass at least 4 (use $E(u)E(v)-u\cdot v\ge1$). For opposite signs $D\ge1$, since $|E(u)-E(v)|\le |u+v|$ by the Lipschitz bound for $E$ and its evenness. Thus the particular solution $\Phi$ obtained by dividing each pair's forcing by $D$ is nonsingular. It is even in time, smooth, and frequency compact. The exact second-order solution is
$$\phi_2(t)=\Phi(t)-\cos(t E(D_x))\Phi(0).$$
Here $E(D_x)=\sqrt{1-\Delta}$; the second term is indispensable for zero Cauchy values. No arbitrary homogeneous scalar data are introduced.

At order three, spatial TT extraction of the linearized Einstein equations about flat space gives
$$\left(\partial_t^2-\Delta\right)H_3=16\pi\Pi_{TT}(D_x)\left(\partial_i\phi_1\partial_j\phi_2+\partial_i\phi_2\partial_j\phi_1\right)=S_3.$$
Here the spatial TT projection at nonzero $k$ removes traces and components along $k$. Why these are all the terms: because $h_1=0$, nonlinear pure-metric terms begin at degree four; the metric times quadratic scalar stress begins at degree four; potential and metric-trace terms are killed by the linear spatial TT projection. Scalar-metric coupling first appears in the order-three scalar equation, too late to contribute to the order-three stress. The initial spatial perturbation is conformally flat, so its order-three TT part vanishes, and time symmetry ($K=0$) gives zero initial TT velocity in an initial zero-shift chart. The longitudinal and trace constraints do not supply extra cubic TT free data. This is a statement about the Taylor coefficient equations in the chosen flat-background identification, not a claim that the nonlinear Bondi extraction is its linear TT projection.

**Perturbative scattering lemma.** For any Sobolev order $s$, $\phi_2$ is uniformly bounded in $H^s$: its particular Fourier amplitude is bounded by a constant times the convolution of two compactly supported $|F|$, and its homogeneous correction is bounded by the same estimate. The free compact smooth massive packet has $\|\nabla\phi_1(t)\|_\infty\le C(1+t)^{-3/2}$ by the standard stationary-phase estimate for the massive phase in three dimensions (the Hessian is uniformly positive on the compact momentum support, and the nonstationary part is controlled by integration by parts). Boundedness of the TT multiplier on $L^2$ gives $\|S_3(t)\|_2\le C(1+t)^{-3/2}$, integrable on $[0,\infty)$. The zero-data retarded wave has a free future scattering state in energy norm, by Duhamel and the unitarity of the free energy propagator. Its scattering velocity is
$$v_+=\int_0^\infty \cos(t|D_x|)S_3(t)\,dt\quad\text{in }L^2.$$
Indeed the free state at time zero is the limit of the inverse free propagation applied to the forced solution at time $T$. Duhamel controls the error of this approximation by the forcing tail. In particular $v_+$ equals the strong limit obtained by inserting $e^{-\lambda t}$ as $\lambda\downarrow0$ (dominated convergence). This constructs a complete retarded cubic wave, not just a resonant stress symbol.

## 5. RS-37D: all contributing channels near the chosen output

Let $k_0=-r$, and choose a smooth real polarization $P(k)$ transverse and trace-free near $k_0$ with $P(k_0)=\mathrm{diag}(1,-1,0)$. Contract $S_3$ with this polarization. The second-order homogeneous correction pairs with the massive first-order wave. Two massive frequencies cannot sum or differ to equal a nonzero null frequency with the corresponding momentum: equal signs have strictly timelike sum, opposite signs have spacelike difference except the zero difference. For fixed output near $k_0\ne0$ and compact input supports the absolute frequency gap is uniformly positive. Its Abel cosine scattering contribution therefore vanishes as $\lambda\downarrow0$.

For the particular term, the momentum triples that can sum near $k_0$ have centers in precisely the multisets $\{p,-p,-r\}$ and $\{r,-r,-r\}$. To see this, the net count along the $p$-axis must vanish while the net count along the $r$-axis is $-1$; there are only three entries. Choose the support radii and output neighborhood small enough to exclude every other center sum. For the first multiset the signed temporal sums are $\pm2e\pm e_r$ and $\pm e_r$; only $2e-e_r=R$ and its negative are characteristic. For the second, sums are $\pm e_r$ or $\pm3e_r$; none are characteristic. The discarded channels have a positive uniform phase gap, by compactness and continuity. This finite enumeration includes the negative-momentum packets required by reality, and all signs of the time-symmetric first-order field.

For the characteristic positive-frequency assignment $(p,+),(-p,+),(-r,-)$, the contribution from the singleton $-r$ is zero at the centers by transversality. The singleton $p$ has pair denominator
$$D=1+a^2+R^2-(e-e_r)^2=21/8,$$
and the pair $(-p,-r)$ contributes coefficient $-6\gamma/D$ after both orderings. The two stress orderings contribute the multiplier $2a^2$; the singleton $-p$ has the same multiplier and denominator. Summing the three singleton choices, with unit complex mode amplitudes, gives
$$C_0=-24\gamma a^2/D=-36\gamma/7.$$
The actual packet amplitudes multiply this expression by a common factor $1/8$ and the positive Einstein normalization $16\pi$. Equivalently, in an integral over one fixed ordering of the three distinct packet neighborhoods, sum all six permutations and both stress orderings before taking the limit. This is the continuous symmetrized multiplier $C(u,v,k-u-v;k)$. The third singleton need not vanish away from the center, but the total $C$ remains strictly negative (e.g. bounded above by $-18\gamma/7$ before the common positive constants) in a sufficiently small neighborhood. The time-reversed sign assignment has the identical multiplier. No cancellation from the discarded channels is possible in the limiting cosine transform, as established next.

## 6. RS-37F: nonzero full perturbative scattering datum

**Theorem (restricted, finite-order retarded transfer).** For $\gamma>0$ and sufficiently narrow frequency packets of Section 3, the perturbative retarded cubic wave of Section 4 has $v_+\ne0$ in energy space. In fact its polarization component is nonzero when paired with a nonnegative frequency test supported in a neighborhood of $k_0$.

**Proof.** Use a smooth nonnegative test $\chi$ compactly supported near $k_0$, positive at $k_0$. In the complete Fourier expression for $P(k):\widehat S_3(t,k)$, pair each temporal assignment with its reversal; the even time factors become cosines. For every such term the Abel cosine time integration uses
$$\int_0^\infty e^{-\lambda t}\cos(t|k|)\cos(t\Omega)\,dt
=\tfrac12\left(\frac{\lambda}{\lambda^2+(|k|-\Omega)^2}+\frac{\lambda}{\lambda^2+(|k|+\Omega)^2}\right).$$
The kernels are nonnegative. The nonresonant terms vanish by the uniform gap and $\lambda/(\lambda^2+d^2)\le\lambda/d^2$. All pair amplitudes and integration domains are bounded. This also proves that the second-order homogeneous correction contributes zero to this test, without dropping it from the solution.

For the mixed packets, write $w=k-u-v$ and $d=E(u)+E(v)-E(w)-|k|$. At $(u,v,k)=(p,-p,-r)$, $d=0$ and
$$\partial_{u_z}d=0-R/e_r=-21/29\ne0.$$
The implicit function theorem therefore permits replacing $u_z$ by $d$ in a small product neighborhood, with positive finite Jacobian density. Shrink the support radii to ensure this nonvanishing derivative throughout the contributing mixed neighborhoods, using the symmetrized ordering where $u$ is near $p$. The kernel $\lambda/(\lambda^2+d^2)$ converges to $\pi\delta_0(d)$ in the distribution sense: substitute $d=\lambda z$ and apply dominated convergence to smooth compactly supported test densities. After change of variables its limiting contribution against $\chi(k)F(u)F(v)F(w)$ is a signed surface integral with factor $C$, inverse absolute phase derivative and positive constants. The surface passes through an interior point where all factors except $C$ are strictly positive; it has a relatively open nonzero-measure patch of that sign. Elsewhere in the contributing support $C<0$ and all other weights are nonnegative. The reverse temporal assignment gives the same sign. Thus the limiting tested integral is strictly negative. Taking the limit is justified both by this local phase-coordinate computation and the strong $L^2$ limit of the Abel scattering velocity in Section 4. Consequently $v_+$ is nonzero. QED.

The result does not require using a plane wave as initial data, ignoring the second-order homogeneous solution, or ignoring channels in the target neighborhood. It is restricted to the displayed third-order flat perturbation hierarchy. It does not assert an independently gauge-invariant nonlinear waveform or that the exact coupled solution has a nonzero third derivative of its Bondi news. The constraint construction supplies initial jets; the theorem uses these jets without obtaining a globally convergent power series in $\epsilon$.

## 7. RS-37E: the remaining nonlinear radiation-map step

Let $N_T(\epsilon)$ denote a geometrically extracted news-like cutoff radiation map in a common Bondi-normalized chart (including amplitude-dependent optical corrections). Let $Y$ be a fixed radiation Banach space. The requisite theorem must construct global small-data solutions with uniform estimates and exhibit $N_T\in C^3([-\epsilon_0,\epsilon_0];Y)$ with the maps and their first three amplitude derivatives Cauchy uniformly as $T\to\infty$. Under these explicit hypotheses the limiting map $N$ is $C^3$ and $\partial_\epsilon^j N=\lim_T\partial_\epsilon^jN_T$ for $j\le3$: use the Banach-valued fundamental theorem of calculus three times, taking uniform limits of the derivatives in the integral identity and using the convergence at a base point. Merely pointwise convergence is insufficient.

In this frame one must also show that the cubic extracted datum equals the linear radiation of the Section 6 solution plus explicitly controlled extraction/optical terms. Because the free wave energy scattering state is nonzero, a linear radiation functional detecting it can be sought using the free radiation transform; the nonlinear Bondi map is not automatically that transform. Suppose a continuous real test $\ell$ detects a nonzero linear datum $B$, and the nonlinear coefficient has the form $B+Q$ with $|\ell(Q)|<|\ell(B)|$. Then $\ell(B+Q)\ne0$. With Taylor coefficient conventions, the third derivative is six times the coefficient. Establishing the required frame, uniform derivative estimates and remainder bound is the remaining central obstacle. No norm or comparator is assumed to remove physical gauge or coordinate effects by fiat.

**Distinguishability.** Recursive refinement provides a family of solutions/initial data, not a new Einstein–matter law. A comparator containing the identical physical data and equations reproduces the same invariants; recursion alone is not empirically distinguishable. A model-selection claim must restrict the comparator, choose invariant observables, account for nuisance parameters, and use calibrated data. No detector measurements or observational predictions are validated here.

## 8. RS-37G and evidence register

The attached Lean module contains restricted algebraic certificates for the mass shell, pair divisor gaps, signed-frequency exclusions, full center coefficient, sign persistence, Abel kernel bounds, and transfer inequalities. The [canonical Lean CI run](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51861216407) passed on commit `df1ee675c2db9d12f36ce77f3f56e9a1efe3c167`, verifying 20 new RS-37 declarations (502 cumulative unique declaration axiom reports; only standard Lean axioms, no admitted or custom axioms in the audit). The first run failed a single Abel-kernel normalization goal; it was corrected and the complete module was rerun successfully. See the source-packet audit for exact evidence. The continuum PDE, Newton contraction, coarea theorem and scattering-map differentiability are analytical arguments/reductions, not Lean-formalized continuum results. The Python audit enumerates exact rational center configurations and tests the perturbative sign and phase numerically; it is synthetic, not observational evidence. The audit passes 145 exact checks (72 ordered signed center cases, 12 characteristic assignments), 1,000 local perturbation samples and 200 phase-root samples. In the sampled mixed-channel tests the largest symmetrized coefficient for unit coupling is approximately −5.1294, the largest phase derivative is −0.7231 and the minimum off-shell gap is 0.3977. These values are checks of the analytic argument, not a substitute for it.

- RS-37A: conditional triangular energy estimate; fully coupled hierarchy open.
- RS-37B: explicit constrained nonspherical frequency-packet construction; global nonlinear propagation open.
- RS-37C: complete third-order perturbative TT source, zero-data massive correction and retarded wave scattering.
- RS-37D: channel enumeration, off-shell exclusion, sign and phase-coordinate argument at a specified output neighborhood.
- RS-37E: conditional uniform differentiation theorem; actual globally differentiable geometrical radiation map open.
- RS-37F: nonzero full retarded cubic *perturbative* scattering datum; actual invariant Bondi-news coefficient open.
- RS-37G: restricted Lean algebra certificates; full nonlinear geometric formalization open.

## 9. Next testable objective

RS-38 should prove a third-order geometric radiation extraction theorem in an amplitude-dependent common optical frame, with quantitative control of the retiming and frame terms, so that the perturbative scattering datum established here can be identified with a nonzero nonlinear Bondi-news derivative. A separate analytic task is a global differentiated Einstein–Bianchi estimate for the interacting potential with uniform refinement norm control. Neither is resolved by the finite-order nonvanishing result.

## References

1. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*, arXiv:1911.10652. https://arxiv.org/abs/1911.10652. Background under its own hypotheses.
2. I. Manoharan, *Differentiated Einstein–Bianchi Flux Budgets and a Cubic Resonant Source Calculation*, RS-36 preprint, Zenodo (2026). https://doi.org/10.5281/zenodo.25641709. Prior unreviewed research program.
3. L. Hörmander, *The Analysis of Linear Partial Differential Operators I*, Springer (1983), oscillatory integrals and stationary phase. Background tool, not a proof of the nonlinear conjecture.
