---
title: "Odd Spatial Tail Cancellation and Quantitative Tested Radiation Extraction in Recursive Einstein–Scalar Geometry"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.8in
fontsize: 10pt
---
**RS-40 research preprint.** Independent Researcher, Naperville, Illinois, USA. CC BY 4.0. AI-generated investigation and manuscript (ChatGPT), in the author's research program; independent author and mathematical review pending. Not peer reviewed. Theorems below distinguish the exact nonlinear initial constraint, exact transport identities, linear flat extraction, and conditional nonlinear estimates. No claim of global nonlinear radiation existence or detection.

## Abstract

We improve RS-39's odd ADM mass cancellation to cancellation of every spatial moment of the odd constraint sources through degree seven, with the corresponding conformal metric coefficients Schwartz. This yields a signed spatial-tail estimate with a rapidly decaying cubic part and a ninth-order Coulomb remainder. In exact Einstein–scalar evolution, the affine null Raychaudhuri equation reduces the area density to a nonnegative-coefficient scalar Volterra equation; explicit weighted budgets imply local nonfocusing, radial tail rates, and signed stability, without assuming the full geometry is Schwarzschild. We also establish a quantitative weak radiation-field identification for annulus-localized transverse-traceless (TT) free waves, using a polynomial angular test and an outgoing derivative. The opposite stationary point cancels exactly at leading order, giving an inverse-radius tested error for energy data without differentiating the Fourier amplitudes. For a forced wave, an integrable source tail supplies a second explicit error term. Finally a signed-tail diagonal theorem improves the RS-39 threshold from $p<kd$ to $(3-q)p<kd$ for a signed cutoff error of order $e^qR^{-d}$, $2\le q\le3$. When differentiated radial-tail bounds yield $q=3$, there is no finite upper restriction on $p$. Establishing those estimates for the exact coupled solution and identifying its nonlinear Bondi extraction remain open.

## 1. Setting and the exact signed initial geometry (RS-40A/B)

Take $G=c=1$, signature $(-,+,+,+)$, $m=1$, $0<\gamma\le1/6$, and
$$ V(s)=s^2/2+\gamma s^3/(1+s^2),\qquad R_{ab}=8\pi(\nabla_a\phi\nabla_b\phi+V(\phi)g_{ab}). $$
The scalar equation is $\square_g\phi=V'(\phi)$. Use the time-symmetric conformally flat initial data of RS-37/39: $\phi=ef$, normal derivative and second fundamental form zero, $g_{ij}=\psi_e^4\delta_{ij}$, where
$$ -\Delta\psi_e=q_e=\pi e^2\psi_e|\nabla f|^2+2\pi V(ef)\psi_e^5,\qquad \psi_e\to1.$$
The Fourier transform of real Schwartz $f$ is supported in four radius-$\delta$ balls centered at $\pm(3/4,0,0)$ and $\pm(0,0,21/20)$. Write $\psi_e=1+\sum_{j\ge2}e^j\psi_j$ and $q_e=\sum_{j\ge2}e^jq_j$. RS-39 [3] establishes analytic dependence in the sup norm and weighted Schwartz-source sup norms via the small contraction, and $\mathrm{supp}\,\widehat q_j\subset jS$, the $j$-fold Minkowski sum of the four-ball support $S$. For odd $j$, a sum of $j$ centers cannot be zero; its norm is at least $3/4$. Thus each odd $j$ with $j\delta<3/4$ has a positive gap around the origin.

**Theorem 1 (all odd spatial moments vanish to a prescribed finite degree).** With $\delta<3/28$, for $j=3,5,7$ and any multi-index $\alpha$,
$$ \int x^\alpha q_j(x)\,dx=0,\qquad \psi_j\in\mathcal S(\mathbb R^3). $$
Indeed $q_j$ is Schwartz and its Fourier transform is zero on an open neighborhood of the origin. All derivatives there vanish, giving the moment identities by Fourier differentiation. The unique decaying solution is the Newton convolution; in frequency space it equals $|\xi|^{-2}\widehat q_j(\xi)$, a smooth compactly supported function because the support avoids zero. Its inverse Fourier transform is Schwartz. The same argument works for any finite odd degree obeying the gap condition. This is stronger than cancellation of the ADM monopole.

**Corollary 1 (signed spatial tail).** For small $|e|$, each fixed $N$, and $r=|x|$,
$$ |\psi_e-\psi_{-e}|\le C_N|e|^3(1+r)^{-N}+C|e|^9(1+r)^{-1}, $$
$$ |\nabla(\psi_e-\psi_{-e})|\le C_N|e|^3(1+r)^{-N}+C|e|^9(1+r)^{-2}. $$
To justify the remainder, apply analytic Taylor bounds to the source in a weighted sup norm $\sup_x(1+|x|)^M|q(x)|$, with $M>5$. The odd difference through degree seven is $2\sum_{j=3,5,7}e^j q_j$ with remainder bounded by $C|e|^9(1+|x|)^{-M}$. A Newton convolution of a function with this bound is at most $C'|e|^9/(1+r)$; its first derivative is at most $C'|e|^9/(1+r)^2$. For $r\ge2$, split into $|y|\le r/2$, $|x-y|\le r/2$, and the remaining domain; the first and third have kernel bounded by $C/r$ or $C/r^2$, while the middle uses the source bound $O(r^{-M})$ and the locally integrable kernels $1/|x-y|$ and $1/|x-y|^2$. For bounded $r$ the same convolution is uniformly bounded. The individual Schwartz coefficients give the first terms. Since $\psi_\pm$ and their gradients are uniformly bounded, the same form follows for the signed difference of $\psi_\pm^4$, by factoring the fourth powers and differentiating (using the usual $O((1+r)^{-2})$ gradient bound for each). This theorem is about the exact nonlinear initial constraint, not the tail of the evolved metric.

The exact local family in a common smooth gauge satisfies $\partial_e g|_0=0$ when the first metric and gauge initial jets vanish: the first stress variation vanishes and the homogeneous linearized Einstein equation has zero data. The coefficient equations up to order three therefore have linear metric operators and constrained scalar sources, as in RS-37. It does not follow that the third derivative of the global scattering map exists. In particular, a Schwartz odd initial jet does not exclude a long-range cubic radiative field generated by the matter source later.

## 2. Exact null focusing and conditional optical stability (RS-40A/B/C)

Let $L$ be an affinely parametrized, hypersurface-orthogonal outgoing null geodesic field on a regular optical domain. In a local transverse chart let $A(s)$ denote the area density of the transported screen and $a(s)=\sqrt{A(s)/A_\mathrm{ref}}$ a local area scale (not necessarily the areal radius of an entire sphere). Use the expansion $\theta=\partial_s\log A=2a'/a$ and let $\widehat\chi$ be the trace-free null second fundamental form. Raychaudhuri in four spacetime dimensions is
$$ \theta'=-\theta^2/2-|\widehat\chi|^2-R_{LL}. $$
The exact Einstein equation gives $R_{LL}=8\pi(L\phi)^2$, independently of $V$, because $g(L,L)=0$. Substitution yields the exact identity
$$ a''=-Q a,\qquad Q=\tfrac12|\widehat\chi|^2+4\pi(L\phi)^2\ge0. $$
The null shear is not determined by $\phi$; the Weyl curvature enters its evolution. This identity must not be treated as a bound on the full energy hierarchy.

**Theorem 2 (scalar optical closure under an actual curvature budget).** Normalize $a(s_0)=s_0$, $a'(s_0)=1$ for $s_0\ge1$ in the model or at a compatible anchor on the specified ray. Suppose $b=\int_{s_0}^\infty sQ(s)\,ds<1$. On the positive regular interval the Volterra formula is
$$ a(s)=s-\int_{s_0}^s(s-v)Q(v)a(v)\,dv. $$
Since $a''\le0$, $a\le s$. Hence $1-b\le a'(s)\le1$ and $(1-b)s\le a(s)\le s$. These estimates prevent a zero of the area scale along the regular ray and extend the scalar ODE across any finite regular coefficient interval. They do not establish existence of a global optical foliation or exclude different-generator crossings. Further $a'\to v_\infty=1-\int_{s_0}^\infty Q(v)a(v)\,dv\ge1-b$, and
$$ |a'(s)-v_\infty|\le\int_s^\infty vQ(v)\,dv, $$
$$ |a(s)/s-v_\infty|\le\int_s^\infty vQ(v)\,dv+s^{-1}\int_{s_0}^s v^2Q(v)\,dv. $$
The latter follows by writing $a(s)/s=1-\int_{s_0}^s Q(v)a(v)\,dv+s^{-1}\int_{s_0}^s vQ(v)a(v)\,dv$. If $Q(v)\le C v^{-2-\alpha}$ with $\alpha>0$, the derivative error is at most $C s^{-\alpha}/\alpha$. The normalized area-scale error is $O(s^{-\alpha})$ for $0<\alpha<1$, $O((1+\log s)/s)$ for $\alpha=1$, and $O(s^{-1})$ for $\alpha>1$. This proves an explicit tail map for the stated curvature power, not that the coupled solution satisfies it.

**Signed comparison.** Pull two regular rays into the same affine/angle normalization and assume the same anchor. If $b_+<1$, $Q_\pm\ge0$ and $b_-<1$, put $D=\int_{s_0}^\infty v|Q_+-Q_-|dv$. Subtract the integral equations, use $a_-\le v$ and take the supremum of $|a_+-a_-|/s$ on finite intervals:
$$ \sup_{s\ge s_0}|a_+(s)-a_-(s)|/s\le D/(1-b_+). $$
The term $D$ is bounded by actual shear and scalar-flux product budgets. Pointwise in the common frame,
$$ |Q_+-Q_-|\le\tfrac12(|\widehat\chi_+|+|\widehat\chi_-|)|\widehat\chi_+-\widehat\chi_-|+4\pi(|L\phi_+|+|L\phi_-|)|L\phi_+-L\phi_-|.$$
A naive absolute scalar difference is first order, so this estimate alone is only second order. To recover a cubic signed budget one must factor squares more carefully: if $L\phi_\pm=\pm e F+e^2H+O(e^3)$ in a weighted norm, the difference of squares is $4e^3 FH+O(e^4)$. The shear starts at metric order two in a common second-order optical frame. These expansions require uniform differentiated estimates on the actual geometry, not merely constraint mass matching.

For angular and polarization control, RS-39's screen Jacobi and parallel transport relations apply unchanged. E.g. if $\|\mathcal R(s)\|\le C s^{-2-\alpha}$ with $\int s\|\mathcal R\|<1/2$, then the matrix $D(s)/s$ converges with the same rate template as the area scale. If a relative angular-flow generator $X$ and polarization skew generator $P$ have tails $\int_s^\infty(\|X\|_{C^1}+\|P\|)\,dv\le C s^{-\beta}$, the angular map is uniformly bi-Lipschitz on its common domain and its displacement and relative screen rotation have $O(s^{-\beta})$ tails. This uses finite integrated $C^1$ flow bounds and orthogonal parallel transport in local bundle charts. A second-order amplitude bound on the integrands yields second-order frame differences. The hypotheses concern a common normalization, not arbitrary amplitude-dependent supertranslations or boosts.

The radial mass-log comparison from RS-39 is unchanged: subtraction of $2M_\pm\log r$ for each sign is necessary even when $M_+-M_-=O(e^9)$. In a nonspherical exact spacetime the mass-log-subtracted optical transport residual (including angular drift) must be controlled; the Schwarzschild identity is not an exact eikonal solution there. If that residual is $O(r^{-1-\beta})$, its primitive has $O(r^{-\beta})$ tail. This supplies an explicit target for RS-40B, not a proof of the requisite decomposition.

## 3. Quantitative tested flat radiation identification (RS-40E)

Work first on Minkowski space and fix an annulus $0<\rho_0\le|\xi|\le\rho_1<\infty$. Let the positive-frequency part of the free tensor wave be
$$ w_+(t,x)=(2\pi)^{-3/2}\int a(\xi)e^{i x\cdot\xi-i t|\xi|}\,d\xi, $$
with $a$ square-integrable, annulus-supported and TT relative to $\xi$ (trace zero and $a(\xi)\xi=0$). Physical real fields add the conjugate part. Let $T(\omega)$ be a smooth polynomial ambient tensor test on the outgoing sphere (trace-free tangential testing can be included by the polynomial projection $\Pi_\omega$ to tangential trace-free tensors). Let $\eta(u)$ be a smooth compactly supported time test in $[-U,U]$. Use an outgoing derivative rather than $R\partial_t w$ alone:
$$ J_R(w_+) = \int_{-U}^U\int_{S^2}\eta(u)T(\omega):\tfrac R2(\partial_t-\partial_r)w_+(R+u,R\omega)\,d\omega du. $$
The plus-frequency convention is chosen so $\partial_t-\partial_r$ passes an outgoing $F(t-r)/r$ with limiting derivative $F'$. For $\xi=\rho\vartheta$, $z=\omega\cdot\vartheta$, the angular phase is $e^{iR\rho(z-1)}$ and the derivative symbol is $-i\rho(1+z)$. The ring average $G_\vartheta(z)=\int_0^{2\pi}T(\omega(z,\varphi))d\varphi$ is a polynomial in $z$ (odd powers of transverse coordinates average to zero and even powers produce powers of $1-z^2$). Its degree and derivative bounds through order two are uniform in $\vartheta$. Define $H_\vartheta(z)=(1+z)G_\vartheta(z)$; then $H(-1)=0$, $H(1)=4\pi T(\vartheta)$.

**Theorem 3 (tested outgoing extraction).** For $\lambda=R\rho$, integration by parts twice gives
$$ \int_{-1}^1 e^{i\lambda(z-1)}H(z)dz=\frac{H(1)}{i\lambda}+E_\lambda, $$
$$ |E_\lambda|\le\lambda^{-2}(|H'(1)|+|H'(-1)|+\int_{-1}^1|H''(z)|dz). $$
This holds componentwise for tensors, by retaining the upper endpoint from the first integration; the lower endpoint is zero because of the outgoing derivative's $1+z$ symbol. Multiplication by $-iR\rho/2$ gives the leading factor $-H(1)/2=-2\pi T(\vartheta)$ and a uniform $O(1/(R\rho))$ error. Let $\widehat\eta(\rho)=\int\eta(u)e^{-iu\rho}du$. With $c=(2\pi)^{-3/2}$ this proves
$$ J_\infty(w_+)=-2\pi c\int a(\xi):T(\xi/|\xi|)\widehat\eta(|\xi|)d\xi,$$
$$ |J_R-J_\infty|\le C(\eta,T,\rho_0,\rho_1)R^{-1}\|a\|_{L^2}. $$
The error follows by Cauchy–Schwarz on the finite annulus; no angular or radial derivatives of $a$ are required. The limit is the tested outgoing TT news in the flat radiation convention, up to the stated normalization. At the outgoing endpoint the tangential TT projection fixes the TT tensor. The incoming endpoint would not cancel for $R\partial_t$ alone. Taking the conjugate yields the real-field statement. Smooth polynomial tests (together with compactly supported time tests) separate nonzero band-localized real radiation distributions, by density of polynomial spherical harmonics and compact smooth time tests. In particular, if the RS-37/38 nonzero perturbative datum persists in an annulus, a real separating test exists. This is a quantitative identification of the **flat linear** radiation observable; it is not a construction of the nonlinear geometric Bondi extractor.

**Forced version.** Suppose $w$ satisfies the flat forced wave equation after a fixed annular multiplier, and has a free scattering state $w_\mathrm{out}$ in energy with
$$ \|\partial(w-w_\mathrm{out})(t)\|_2\le \int_t^\infty\|F(v)\|_2dv=E_\mathrm{tail}(t). $$
This follows from Duhamel and unitarity of the energy evolution if the projected source has integrable $L_t^1L_x^2$ norm. For each fixed $t=R+u$, pair Fourier representations of $w_t$ and $\nabla w$ with the angular test. Integration by parts once in the ring average gives $R|\int_{S^2}e^{iR\rho z}T(\omega)d\omega|\le C_T/\rho$; the same holds with an additional factor $\omega_j$ for the radial derivative. Both endpoints are now permitted; this is a bounded estimate, not the cancellation limit. Cauchy–Schwarz on the annulus gives a uniform bound of the tested functional by the energy norm, even when the source remainder varies with $u$. Consequently
$$ |J_R(w)-J_\infty(w_\mathrm{out})|\le C[R^{-1}\|a_\mathrm{out}\|_2+E_\mathrm{tail}(R-U)]\quad(R>U+1). $$
If $\|F(t)\|_2\le C(1+t)^{-1-\sigma}$ for $\sigma>0$, the tested tail exponent is $d_\mathrm{flat}=\min(1,\sigma)$. Mere integrability does not give any positive algebraic exponent: $1/[(t+2)\log^2(t+2)]$ has tail $1/\log(t+2)$. This is why the exact source decay, not simply scattering existence, matters. Restricting the observable to a fixed band is a deliberate choice and does not imply a rate for unfiltered full energy radiation.

## 4. Cutoff growth and signed-tail mechanism (RS-40D/E/F)

The uniform boundedness of the flat tested finite-radius operator just proved means that the **operator itself** costs no positive cutoff power on the fixed annulus. If an underlying differentiated forcing for a fourth-order remainder is bounded by $C(1+t)^{-1+\sigma}$, the corresponding flat Duhamel energy bound grows at most $C'(1+t)^\sigma$ for $\sigma>0$, or $C'\log(2+t)$ for $\sigma=0$. For a test at $t=R+u$, this gives a cutoff exponent $p=\sigma$ (or any positive loss for the logarithm), provided the initial remainder is bounded and the expected amplitude factor is present. For exact nonlinear extraction, more generally if the relevant energy obeys $E'\le a(1+t)^{-1}E+C(1+t)^{-1+\sigma}$, multiplication by $(1+t)^{-a}$ and integration gives growth order $\max(a,\sigma)$ with a logarithmic factor at equality. This derives an exponent *from* explicit assumed energy inequalities, not the inequalities for the full Einstein–Bianchi commutator system.

The most significant improvement is that one need not first bound each signed radiation tail separately. Fix a common normalized real radiation test or Banach-valued map $N_R(e)$. Suppose the radial transport has $\partial_R N_R(e)=S_R(e)$ in that frame and $S_R'(0)=0$ (amplitude derivative), with $\|\partial_e^3 S_R(e)\|\le C R^{-1-d}$ uniformly for both signs and sufficiently small $|e|$. Taylor's formula with integral remainder through order two cancels the constant and even powers:
$$ \|S_R(e)-S_R(-e)\|\le C|e|^3R^{-1-d}/3.$$
Integrating the difference from $R$ to infinity gives a signed tail $C|e|^3R^{-d}/(3d)$. This explicitly reduces the sought amplitude improvement to a third differentiated *radial* source estimate, which need not be a uniformly bounded fourth derivative of the full radiation map. The transport must include all area, angle, retiming, screen and nonlinear Einstein source terms. Independently subtract the mass logarithm for each sign. A bound on the third derivative of a single Ricci term does not supply this source estimate. Existence of each actual news limit remains a separate requirement; integrability of a difference alone only constructs a signed limit.

**Theorem 4 (intermediate signed-tail threshold).** Suppose measured or estimated quantities in a common radiation space obey
$$ \|(N_R(e)-N_R(-e))/(2e^3)-B_R\|\le C e^kR^p,\quad \|B_R-B\|\le L R^{-d}, $$
$$ \|(N(e)-N(-e))-(N_R(e)-N_R(-e))\|\le 2D e^qR^{-d}, $$
with $0<e\le1$, $k,d>0$, $p\ge0$, and $2\le q\le3$. Let $h=3-q$; division and triangle inequality give error at most $C e^kR^p+D e^{-h}R^{-d}+L R^{-d}$. If $p>0$ and $hp<kd$, select
$$ s=(k+h)/(p+d),\qquad R=e^{-s},\qquad \nu=(kd-hp)/(p+d)>0. $$
The first two exponents are both $\nu$, and $sd=\nu+h\ge\nu$, hence the error goes to zero at rate $O(e^\nu)$. For $p=0$ the same choice works, and the rate is $k$; no upper restriction on $s$ is needed. For $q=2$ this recovers RS-39. For $q=3$, $h=0$ and every finite $p\ge0$ works; $\nu=kd/(p+d)>0$. For $hp\ge kd$ with $h>0$, the two generic power envelopes cannot both vanish for any power cutoff, since $sd>h$ and $sp<k$ would imply $hp<kd$. This is not a counterexample to convergence itself.

If the actual linearized geometric extraction is identified with the nonzero perturbative radiation field via a common frame and the tested margin is $|\ell(B)|>0$, the positive rate proves $|\ell(N(e)-N(-e))|/(2e^3)>0$ for sufficiently small $e$. At least one sign has nonzero radiation. A fixed invertible BMS transformation does not annihilate a nonzero news tensor; comparing amplitudes requires the same rest-frame/alignment. The comparison does not imply that a recursively constructed family lies outside ordinary Einstein–scalar solutions or produces a distinguishable astrophysical signal. The signed-tail improvement makes the hypotheses more targeted, but they have not been proved for the exact coupled system.

## 5. Milestones and falsification tests (RS-40G)

- RS-40A: exact contracted Einstein optical focusing and strengthened nonlinear initial tail theorem; global differentiated Weyl–scalar energy hierarchy remains open.
- RS-40B: exact affine area identity and conditional tail/continuation bound; full mass-renormalized optical atlas, eikonal estimates and absence of crossings remain open.
- RS-40C: signed Volterra stability and rate criteria for curvature/angle/polarization transport; actual common-frame estimates remain open.
- RS-40D: uniform annular tested flat extraction operator and energy-growth exponent from specified inequalities; nonlinear differentiated energy and extraction bounds remain open.
- RS-40E: proved $R^{-1}$ tested flat outgoing radiation identification and forced tail exponent $\min(1,\sigma)$ under source decay. Nonlinear geometric identification remains open.
- RS-40F: proved conditional intermediate signed-tail threshold, including no power obstruction when $q=3$; actual nonlinear Bondi persistence open.
- RS-40G: restricted Lean candidates for algebraic gaps, optical scalar budgets, signed threshold and noncancellation; reproducible synthetic checks. No candidate proof is certified until actual kernel elaboration and axiom audit. RS-39's canonical fork workflows were disabled and a fresh successful RS-40 run has not been observed. The exact continuum mathematical arguments are not Lean formalizations.

The reproducible audit passed 35,793 exact arithmetic and synthetic numerical checks. Numerical tests exercise rational gap and exponent inequalities, focusing-model integrals and endpoint cancellation on polynomial angular test functions. They are synthetic, not numerical relativity or detector data. The proposed nonlinear proof should first establish the third differentiated common-frame radial extraction residual with an integrable tail; if this succeeds, any finite power growth of the cutoff remainder is admissible. Independently verify the linear geometric extraction identity for the actual gauge, and all continuum arguments herein before claiming a physical result.

## References

1. I. Manoharan, *Constrained Frequency Packets and Nonzero Retarded Cubic Einstein–Scalar Wave Scattering*, RS-37, Zenodo, 2026. https://doi.org/10.5281/zenodo.25642765 (unreviewed).
2. I. Manoharan, RS-38, *Second-Order Frame Protection and Nonzero Linear Radiation from Recursive Einstein–Scalar Cubic Scattering*, Zenodo, 2026. https://doi.org/10.5281/zenodo.25643319 (unreviewed).
3. I. Manoharan, RS-39, *Odd-Order ADM Mass Matching and Conditional Optical Closure for Recursive Einstein–Scalar Radiation*, Zenodo, 2026. https://doi.org/10.5281/zenodo.25643726 (unreviewed).
4. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon Coupled System: Global Stability of the Minkowski Solution* (2022), arXiv:1911.10652, https://arxiv.org/abs/1911.10652. The existing massive Klein–Gordon theorem provides important context and is not invoked as a proof of the interacting-potential differentiated estimates here.
5. H. Lindblad, *On the asymptotic behavior of solutions to Einstein's vacuum equations in wave coordinates*, arXiv:1606.01591, https://arxiv.org/abs/1606.01591. Vacuum optical asymptotics background.
