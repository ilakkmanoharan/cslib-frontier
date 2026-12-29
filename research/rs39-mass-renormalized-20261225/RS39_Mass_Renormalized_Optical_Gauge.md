---
title: "Odd-Order ADM Mass Matching and Conditional Optical Closure for Recursive Einstein–Scalar Radiation"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**RS-39 research preprint.** Independent Researcher, Naperville, Illinois, USA. CC BY 4.0. AI-generated investigation and manuscript (ChatGPT), following the author's research program; independent author and mathematical review pending. Not peer reviewed. The exact initial constraint theorem below is distinct from the open global nonlinear evolution problem.

## Abstract

For the four compact momentum packets used in RS-37 we prove exact cancellation of all selected odd Taylor coefficients of the ADM mass of the nonlinear conformal Einstein–scalar constraint solution. The support exclusion arises because a zero sum of the packet centers requires an even number of inputs. For packets of radius less than $3/28$ in the unit-mass example, the quadratic, quartic and sixth-order mass terms may remain, but the first, third, fifth and seventh coefficients vanish, and the two signed masses differ by $O(\epsilon^9)$. The mass-renormalized radial Schwarzschild correction then differs by $O(\epsilon^{11})$ uniformly in radius. On finite regular optical domains we derive the second- and third-order eikonal transport directly by differentiating the exact equation. A weighted Jacobi integral criterion gives quantitative local nonfocusing and stability of the normalized screen map. A chain-rule bound and a diagonal cutoff theorem reduce nonlinear cubic radiation persistence to explicit growth and tail inequalities. These results do not establish the estimates for the full coupled global dynamics, the physical Bondi-news coefficient or observational distinguishability.

## 1. Model and normalization

Use signature $(-,+,+,+)$, $G=c=1$, scalar mass $m>0$ and the interacting potential
$$V(s)=\frac{m^2s^2}{2}+\frac{\gamma s^3}{1+s^2}, \qquad 0<\gamma\le m^2/6.$$
The equations are $R_{ab}=8\pi(\nabla_a\phi\nabla_b\phi+V(\phi)g_{ab})$ and $\square_g\phi=V'(\phi)$. In particular $V\ge0$ since $|s|/(1+s^2)\le1/2$. RS-37 [1] constructs time-symmetric constrained data and a nonzero retarded cubic TT scattering velocity for the flat-background coefficient equations. RS-38 [2] obtains nonzero energy-space linear radiation and a conditional second-order frame-protection criterion. We use coefficients of powers of $\epsilon$ rather than derivatives; the third derivative is six times the third coefficient when it exists. All radiative comparisons require a fixed common rest/angular frame. The known global Einstein–Klein–Gordon results [3] are context, not a proof of the differentiated global estimates for this potential and this family.

Set $m=1$ for the packet centers. In three momentum coordinates put $p=(3/4,0,0)$ and $r=(0,0,21/20)$. Let $S$ be the union of four closed balls of radius $\delta$ about $p,-p,r,-r$, and $f$ be real Schwartz, with smooth Fourier transform supported in $S$, as in RS-37. Use even, nonnegative bumps positive at the centers for the prior radiation argument. Choose $\delta$ also sufficiently small for that argument; no quantitative lower bound uniform as $\delta\to0$ is asserted.

## 2. RS-39A: exact constrained mass and odd-frequency exclusion

Prescribe $\phi|_0=\epsilon f$, $n\phi|_0=0$, $K_{ij}=0$, spatial metric $g_{ij}|_0=\psi_\epsilon^4\delta_{ij}$. Here $\delta_{ij}$ denotes the Euclidean metric, not the packet radius. The momentum constraint vanishes and the Hamiltonian constraint is
$$-\Delta\psi_\epsilon=q_\epsilon=\pi\epsilon^2\psi_\epsilon |\nabla f|^2+2\pi V(\epsilon f)\psi_\epsilon^5, \qquad \psi_\epsilon\to1.$$

The Newton map $\psi\mapsto1+G*q_\epsilon(\psi)$, $G(x)=1/(4\pi|x|)$, is a contraction on $\|\psi-1\|_\infty\le1/2$ for sufficiently small $|\epsilon|$. Indeed the coefficients of $\psi$ and $\psi^5$ are bounded by $C_N\epsilon^2(1+|x|)^{-N}$ for any $N$; the convolution of that weight against $G$ is uniformly bounded for $N>3$, by splitting at $|x-y|=1$. The polynomial powers are Lipschitz on the ball. This yields a positive real solution, $\psi-1=O(\epsilon^2)$, smooth by elliptic regularity. The nonlinear map is analytic also on a small complex amplitude disk with $|\epsilon|\|f\|_\infty<1$, since the potential denominator stays away from zero. The contraction or analytic implicit function theorem gives analyticity in $L^\infty$ at zero; the source map is analytic in each weighted sup norm with the same fixed sufficiently small disk (bounds may depend on the weight). The source has rapid decay, so its Newton potential has asymptotics $\psi=1+a/|x|+O(|x|^{-2})$ with the corresponding first derivative expansion, $a=(1/4\pi)\int q$. By substituting $g_{ij}=\psi^4\delta_{ij}$ in the ADM flux, the exact energy is $M=2a$; ADM momentum vanishes by $K=0$. Thus
$$M(\epsilon)=\frac1{2\pi}\int q_\epsilon=\frac{\epsilon^2}{2}\int\psi_\epsilon|\nabla f|^2+\int V(\epsilon f)\psi_\epsilon^5.$$
This analytic quantity is determined by the full nonlinear constraint, not a freely chosen mass parameter.

Write $\psi=1+\sum_{n\ge2}\epsilon^n\psi_n$. At second order,
$$-\Delta\psi_2=\pi(|\nabla f|^2+m^2f^2).$$
The quadratic ADM coefficient is $M_2=\frac12\int(|\nabla f|^2+m^2f^2)>0$ for nonzero $f$. The cubic coefficient is $M_3=\gamma\int f^3$. Since the potential has no quartic term, the fourth coefficient is
$$M_4=\frac12\int\psi_2(|\nabla f|^2+5m^2 f^2)>0.$$
Positivity follows from the positive Newton kernel and the nontrivial nonnegative source. These integrals are finite by Schwartz decay and boundedness of $\psi_2$.

**Theorem 1 (selected odd ADM coefficients vanish).** For every odd integer $n$ for which $n\delta<3/4$, $M_n=0$.

Proof. The sum of $n$ packet centers is $(3/4)(a-b)e_x+(21/20)(c-d)e_z$, where $a,b,c,d$ count the four possible centers and $a+b+c+d=n$. If both coordinate differences are zero, $n=2(a+c)$ is even. Otherwise the norm is at least $3/4$. The sum of the $n$ within-packet errors has norm at most $n\delta$, so $0\notin nS$ when $n$ is odd and $n\delta<3/4$. Here $nS$ is the $n$-fold Minkowski sum, not scalar dilation.

Inductively the spatial Fourier support of $\psi_j$ is contained in $jS$ as a tempered distribution. Indeed every coefficient of $q_\epsilon$ is a finite sum of products of derivatives of $f$ and earlier $\psi_k$ with total degree $j$. The potential has a convergent scalar Taylor series; a term of order $l$ supplies $f^l$. Derivatives preserve support, products of smooth functions with compactly supported Fourier distributions have support in the sum of their Fourier supports, and constants have support at zero. The coefficient sources are Schwartz: the $f$ factors are rapidly decreasing and the other compact-Fourier-support factors are smooth with at most polynomial growth of their derivatives. The Newton potential of each coefficient source has Fourier transform $\widehat q_j/|k|^2$ in a convention with multiplier $|k|^2$ for $-\Delta$; the singularity is locally integrable in dimension three. It has no support outside $jS$. The decaying Newton solution introduces no homogeneous polynomial. This proves the induction, including the base $j=2$. At an excluded odd degree $q_j$ is Schwartz with Fourier transform zero at the origin; hence $\int q_j=0$, so $M_j=0$. This argument concerns the exact analytic mass coefficients of the constraint solution. QED.

For any fixed integer $J\ge1$, if $(2J+1)\delta<3/4$, all odd coefficients through degree $2J+1$ vanish and
$$M(\epsilon)-M(-\epsilon)=O(|\epsilon|^{2J+3}).$$
In particular $\delta<3/28$ and $J=3$ give order nine. No assertion of exact equality for all amplitudes or of arbitrarily high matching for a *fixed* nonzero packet radius is made. With fixed degree and uniformly Schwartz-bounded recursive refinements supported in the same $S$, the small-amplitude convergence radius and Taylor remainder bounds can be taken uniform by the common weighted contraction estimate. Nonvanishing of the radiation for such a family must separately preserve a packet margin.

**Relation to global Einstein–Bianchi energy closure.** In the normalized local solution gauge, the metric has no linear jet: choose zero first-order gravitational initial data and a smooth gauge with no first-order gauge perturbation; the first variation solves homogeneous linearized gravity and vanishes by uniqueness. Consequently the second and third Ricci jets are linear metric operators forced by the respective coefficients of the scalar stress. Metric self-interaction starts at order four. This is consistent with RS-37's cubic TT hierarchy. It is not global differentiated energy control. In particular the Schouten/Bianchi current controls matter contributions but not freely propagating Weyl curvature, and recovering time-uniform optical estimates still requires a coupled weighted energy and commutator argument as in RS-38. Exact mass control removes one explicit long-range datum; it does not establish the global decay of radiative curvature.

## 3. RS-39B: mass-subtracted optical corrections

For any nonnegative masses $M,N$ with $2M,2N\le R_0/2$, in the Schwarzschild radial model the residual derivative after removing the mass logarithm is
$$F_M(R)=\frac{4M^2}{R(R-2M)}, \qquad D_M(R)=\int_{R_0}^{R}F_M(s)\,ds.$$
The exact difference is
$$F_M(s)-F_N(s)=\frac{4(M-N)[s(M+N)-2MN]}{s(s-2M)(s-2N)}.$$
The bracket is nonnegative (since $s\ge2M$) and at most $s(M+N)$, while the denominator is at least $s^3/4$. Consequently
$$|F_M(s)-F_N(s)|\le \frac{16(M+N)|M-N|}{s^2},$$
$$\sup_{R\ge R_0}|D_M(R)-D_N(R)|\le \frac{16(M+N)|M-N|}{R_0}.$$
The corresponding tail beyond $R$ is bounded by the same numerator divided by $R$. Substitution of the actual constraint masses with $\delta<3/28$ yields a uniform order-eleven signed difference, $M(\pm\epsilon)=O(\epsilon^2)$ and $M(\epsilon)-M(-\epsilon)=O(\epsilon^9)$. This concerns only the radial comparison model, not the full nonspherical geometry. Crucially even an order-nine uncanceled mass difference multiplies $\log R$, so the mass logarithm must still be subtracted separately for each solution.

**Finite-domain geometric eikonal jet.** In a smooth exact family on a regular finite optical domain, with $g_\epsilon=\eta+\epsilon^2 h_2+\epsilon^3h_3+O(\epsilon^4)$ and normalized outgoing eikonal $u_\epsilon=t-R+\epsilon u_1+\epsilon^2u_2+\epsilon^3u_3+\cdots$, solve $g_\epsilon^{ab}\partial_a u_\epsilon\partial_b u_\epsilon=0$ with amplitude-independent boundary values on a noncharacteristic transverse anchor. Let $L=\partial_t+\partial_R$ and raise indices of $h_j$ with $\eta$. The inverse coefficients through degree three are $-h_j^{ab}$ because metric quadratic terms have degree at least four. Since $\eta^{ab}\partial_b(t-R)=-L^a$, coefficient extraction gives
$$L u_1=0,\qquad L u_j=-\tfrac12 h_j(L,L),\quad j=2,3,$$
where the boundary condition implies $u_1=0$. In a finite domain with smooth characteristic flow before caustics the eikonal solution and these jets follow from smooth ODE dependence; no first-order retiming is generated by the dynamics in that normalization. If $h_j(L,L)=4M_j/R+b_j$ along the background rays, then
$$L(u_j+2M_j\log(R/R_0))=-b_j/2.$$
For the packets, $M_3=0$. Uniform convergence of the normalized coefficient at infinity follows if the residual $b_j$ has a uniform integrable ray envelope. The full metric decomposition and such an envelope are not proved here; compare the vacuum optical asymptotics in [4]. This finite-domain transport identity is directly derived from the exact eikonal, not a prescription of dyadic sampling or a proof of a global optical atlas.

## 4. RS-39C: Jacobi and polarization stability under a weighted curvature budget

Along a regular affinely parametrized outgoing null generator, write the transverse Jacobi equation in a parallel screen basis as $D''(s)=-\mathcal R(s)D(s)$, where the sign convention is included in $\mathcal R$ [5]. Use the flat-normalized anchor $D(R_0)=R_0 I$, $D'(R_0)=I$; the affine parameter $s$ need not be areal radius. Allow initial errors by adding their normalized affine contribution to the estimates below. Integration yields
$$D(s)=sI-\int_{R_0}^{s}(s-v)\mathcal R(v)D(v)\,dv.$$
If $b=\int_{R_0}^{\infty} v\|\mathcal R(v)\|\,dv<1/2$, set $S_T=\sup_{R_0\le s\le T}\|D(s)/s\|$. The integral equation gives $S_T\le1+b S_T$, hence
$$\left\|D(s)/s-I\right\|\le\frac b{1-b},\quad
\frac{1-2b}{1-b}|x|\le |D(s)x/s|\le\frac{|x|}{1-b}.$$
This establishes invertibility of the normalized screen differential and excludes a focal point along the specified generator. It does not exclude intersections of different generators globally. The limit is $D(s)/s\to I-\int_{R_0}^{\infty}\mathcal R(v)D(v)\,dv$ by dominated convergence because $\|D(v)\|\le v/(1-b)$; the error is bounded by
$$\frac1{1-b}\left[\int_s^\infty v\|\mathcal R(v)\|\,dv+\frac1s\int_{R_0}^{s}v^2\|\mathcal R(v)\|\,dv\right].$$
If $b\le K\epsilon^2$ uniformly, the deviation and the limiting deformation are second order. For initial $D(R_0)/R_0-I$ and $D'(R_0)-I$ with sum of norms $a$, analogous estimates give $(a+b)/(1-b)$ instead of $b/(1-b)$, and invertibility for $a+2b<1$.

Screen polarization must be compared by bundle identifications, not by assuming a globally smooth orthonormal pair on the sphere. On each chart let the relative screen rotation obey $P'=A P$ with $A$ skew-symmetric and $P(R_0)=I$. Orthogonality follows by differentiating $P^TP$. If $\int\|A\|\le c$, then $\|P-I\|\le c$ by integrating $P'$; if $c=O(\epsilon^2)$ the polarization error is second order. For a smooth global angular flow on $S^2$ generated by a time-dependent tangent vector field with integrable $C^1$ norm, standard flow estimates give a limit with uniformly bounded forward/inverse Lipschitz constants (bounds $\exp\int\|\nabla X\|$), and uniform displacement at most $\int\|X\|$. A second-order $C^1$ budget controls the angular map. With uniform convergence of the flows and inverse maps, the limiting map is bijective; stronger smooth convergence requires corresponding derivative bounds. The flow, transport connection and curvature budget must all be established for the exact coupled solution. A local no-focal-point result alone does not construct the global angular flow.

## 5. RS-39D: extraction chain rule and diagonal cutoff theorem

Let $F_R$ be a geometrically normalized cutoff extraction considered as a smooth map from a metric neighborhood in a Banach space into the common radiation space $Y$. Assume $F_R(\eta)=0$, and include smooth optical-coordinate and frame operations in the map (or explicitly in its metric-dependent arguments). For a finite regular cutoff write $g_\epsilon=\eta+\epsilon^2h_2+\epsilon^3h_3+E_R$, with $\|g_\epsilon-\eta\|\le K_R\epsilon^2$, $\|E_R\|\le M_R|\epsilon|^4$. If $\|DF_R(\eta)\|\le L_R$ and the second derivative is bounded by $H_R$ on the segment, Taylor's formula gives
$$F_R(g_\epsilon)=\epsilon^2 A_R+\epsilon^3 B_R+\widetilde E_R,$$
$$A_R=DF_R(\eta)h_2,\quad B_R=DF_R(\eta)h_3,\qquad
\|\widetilde E_R\|\le (L_RM_R+H_R K_R^2/2)|\epsilon|^4.$$
Thus no *nonlinear extraction* quadratic term contributes to degree three when the first metric variation vanishes. This does not identify the linearized extraction map with the flat TT radiation transform; that is a separate geometric limit to prove. Smoothness of a finite-range extraction does not bound these constants uniformly. If the composed map is five times differentiable, with cutoff-dependent fifth derivative bound, its signed odd quotient improves to a second-order remainder after the fourth coefficient cancels.

**Theorem 2 (diagonal criterion).** Suppose for $R\ge1$, $0<e\le e_0$ and both signs, a normalized exact radiation map $N$ has cutoff approximants $N_R$ and
$$\|N(\pm e)-N_R(\pm e)\|\le D e^2 R^{-d},\qquad
\|B_R-B\|\le L R^{-d},$$
and the odd cutoff quotient satisfies
$$\left\|\frac{N_R(e)-N_R(-e)}{2e^3}-B_R\right\|\le C e^k R^p,$$
where $d,k>0$ and $p\ge0$. The latter holds with $k=1$ for a fourth-order bound as above growing as $R^p$, and with $k=2$ for a fifth-order signed Taylor remainder growing as $R^p$. Subtract the two signed cutoffs, divide by $2e^3$, and apply the triangle inequality:
$$\left\|\frac{N(e)-N(-e)}{2e^3}-B\right\|\le C e^k R^p + D e^{-1}R^{-d}+L R^{-d}.$$
If $p<kd$, choose $s$ satisfying $1/d<s<k/p$ for $p>0$, or any $s>1/d$ for $p=0$, and set $R=e^{-s}$ for $0<e\le1$. All three exponents $k-sp$, $sd-1$ and $sd$ are positive, so the exact odd quotient converges to $B$. For $p>0$ the first two terms balance at $s=(k+1)/(p+d)$, giving rate $(kd-p)/(p+d)>0$. For $p\ge kd$ no choice of a power-law cutoff makes both generic bounds tend to zero (this is an obstruction to the estimate, not a counterexample to convergence). A better signed-tail estimate $O(e^3 R^{-d})$ would remove the $e^{-1}$ loss and permit any sufficiently small positive $s$. This result only establishes the odd cubic coefficient, not three continuous derivatives of the full nonlinear map.

This makes explicit a route that can tolerate growing cutoff constants, unlike an assumption of uniform fourth-order Taylor remainders. The full coupled PDE and geometric radiation estimates needed to supply exponents remain open.

## 6. RS-39E/F: quantitative persistence and invariant model comparison

Let $B_0$ be the nonzero linear radiation datum rigorously constructed in the RS-37/38 perturbative model. Fix a bounded real linear radiation test $\ell$ with $b_0=|\ell(B_0)|>0$; for instance the real Hilbert inner product with $B_0/\|B_0\|$, with unit norm. Assume the geometric linearized cutoff extraction tends to $B$ and $|\ell(B)-\ell(B_0)|\le q<b_0$. Theorem 2 gives the finite-amplitude lower bound
$$\frac{|\ell(N(e)-N(-e))|}{2e^3}\ge b_0-q-\|\ell\|\left(Ce^kR^p+De^{-1}R^{-d}+LR^{-d}\right).$$
For a power cutoff with $p<kd$ the right side is positive at sufficiently small $e>0$. This implies at least one of the two exact news fields is nonzero if the stated hypotheses hold. It does not assert that either field has been constructed globally or that the signed cubic coefficient is a new physical law. The exact mass matching reduces one potential odd long-range error but does not itself bound $q$ or the optical-tail constants.

Frame: a fixed invertible BMS transformation cannot turn a nonzero field into zero. Comparison of the signed amplitudes uses a common alignment or an independently bounded second-order relative frame in the sense of RS-38; arbitrary amplitude-dependent shifts may mix coefficients. Use a fixed frequency band and transported angular basis or rest frame; unqualified numerical frequency is not boost invariant.

For comparison to a *specified* restrictive model class, suppose its value of the same aligned signed observable is at most $\tau$ in magnitude, and the lower bound for this family exceeds $\tau$ after including error and nuisance bounds. That gives disjoint predicted intervals, not an observed detection. A class containing identical Einstein–scalar solutions with the same admissible initial data cannot be separated by recursion alone. No actual detector data are used, no source sign reversals of astrophysical systems are asserted possible, and no physical model-selection outcome is claimed.

## 7. RS-39G: reproducibility and exact scope

The attached candidate Lean extension is designed to certify discrete odd center-count incompatibility, integer/real center separation reductions, norm perturbation exclusion, mass parity algebra, radial difference and denominator/numerator estimates, Jacobi scalar small gain and abstract norm nonfocusing, signed fifth-order scalar error, existence and obstruction of the diagonal exponent window, and noncancellation inequalities. It does not prove Fourier support of continuum constraints, ADM mass identities, Jacobi transport in an actual metric, the eikonal PDE, or the nonlinear radiation map. These are separate analytic arguments or hypotheses. At preparation time the canonical GitHub Actions checker was disabled on the fork, so the 24 new declarations are pending a successful Lean elaboration and axiom audit. No new kernel verification is claimed in this revision. The synthetic audit evaluates exact rational count configurations, radial identities/bounds, representative Jacobi ODEs and diagonal rates; it is not numerical relativity or detector validation.

- RS-39A: exact constrained mass Taylor coefficients and odd support theorem; global differentiated Einstein–Bianchi energy closure open.
- RS-39B: explicit mass-renormalized radial difference and local eikonal jet; full nonlinear optical foliation open.
- RS-39C: conditional weighted screen-map and polarization estimates; global angular construction open.
- RS-39D: finite-domain extraction chain rule and diagonal cutoff convergence criterion; physical cutoff hypotheses open.
- RS-39E: quantitative finite-amplitude signed noncancellation conditional on the geometric transfer; physical nonlinear cubic coefficient open.
- RS-39F: invariant comparison conditions and model inclusion obstruction; observational selection open.
- RS-39G: restricted formal certificates and reproducible synthetic audit.

## 8. Next gate

RS-40 should derive a cutoff growth exponent $p$ and optical radiation tail $d$ satisfying $p<kd$ for an exact Einstein–scalar solution in a mass-renormalized common frame, while proving the linearized extraction tends to the TT radiation field and bounding all angular/polarization errors. Directly discharge each inequality rather than prescribe a radiation margin. The precise exponent criterion and the exact ADM odd-mass cancellation substantially narrow the remaining tasks, but do not solve the nonlinear Bondi problem.

## References

1. I. Manoharan, *Constrained Frequency Packets and Nonzero Retarded Cubic Einstein–Scalar Wave Scattering*, RS-37, Zenodo (2026), https://doi.org/10.5281/zenodo.25642765 (unreviewed).
2. I. Manoharan, *Second-Order Frame Protection and Nonzero Linear Radiation from Recursive Einstein–Scalar Cubic Scattering*, RS-38, Zenodo (2026), https://doi.org/10.5281/zenodo.25643319 (unreviewed).
3. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*, arXiv:1911.10652; Princeton University Press (2022), https://doi.org/10.23943/princeton/9780691233055.001.0001.
4. H. Lindblad, *On the asymptotic behavior of solutions to Einstein's vacuum equations in wave coordinates*, arXiv:1606.01591, https://arxiv.org/abs/1606.01591. Vacuum background; not a result for the current matter potential.
5. *Accurately computing weak lensing convergence*, MNRAS Letters 486, L41, https://academic.oup.com/mnrasl/article/486/1/L41/5475653, section 2 (Jacobi and optical tidal equation convention).
