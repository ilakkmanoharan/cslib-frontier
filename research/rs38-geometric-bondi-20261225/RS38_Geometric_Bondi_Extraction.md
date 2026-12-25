---
title: "Second-Order Frame Protection and Nonzero Linear Radiation from Recursive Einstein–Scalar Cubic Scattering"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**RS-38 research preprint.** Independent Researcher, Naperville, Illinois, USA. CC BY 4.0. AI-generated investigation and manuscript (ChatGPT), following the author's research program; independent author and mathematical review pending. Not peer reviewed. Analytic reductions and restricted Lean certificates, not a fully coupled nonlinear Bondi-news theorem.

## Abstract

RS-37 exhibited constrained time-symmetric nonspherical Einstein–scalar Cauchy jets whose third-order flat retarded transverse-traceless wave has nonzero scattering velocity. We convert that result into a quantitative nonzero *linear radiation field* using the two-sided frequency radiation-energy identity. This avoids a possible cancellation between displacement and velocity scattering coefficients. We prove that a normalized Bondi supertranslation of order two in the initial-data amplitude cannot change the cubic coefficient when the news starts at order two; in contrast, first-order frame freedom mixes quadratic news into cubic news. We obtain an exact mass-log-subtracted radial optical estimate in a Schwarzschild model, a uniform cutoff Taylor extraction criterion, and spectral invariance under supertranslations in a fixed angular/rest frame. We isolate the missing nonlinear differentiated energy and geometric null-infinity identification. No physical detection or recursion-specific empirical distinction follows from the result.

## 1. Setup and precise question

Use signature $(-,+,+,+)$ and $G=c=1$. The interacting Einstein–scalar equations are
$$R_{ab}=8\pi(\nabla_a\phi\nabla_b\phi+V(\phi)g_{ab}),\quad \square_g\phi=V'(\phi),$$
$$V(s)=m^2s^2/2+\gamma s^3/(1+s^2),\quad m>0,\quad 0<\gamma\le m^2/6.$$
Use the signed initial-data family from RS-37 [1], with scalar Cauchy field $\epsilon f$, scalar normal derivative zero, $K=0$, conformal spatial metric $\psi^4\delta$ and no first-order metric perturbation. Its packet centers in the $m=1$ model are $\pm p=\pm(3/4,0,0)$ and $\pm r=\pm(0,0,21/20)$. The positive temporal assignment $(p,+),(-p,+),(-r,-)$ has sum frequency $21/20$ and output $-r$. RS-37's symmetrized particular cubic source coefficient at the center is $-36\gamma/7$ in unit complex mode amplitude convention. Its complete retarded cubic TT wave scatters in energy, and its scattering velocity has a nonzero tested component near $-r$. All use explicit flat perturbation equations, not a claimed global nonlinear Taylor expansion at null infinity.

Throughout $N(\epsilon)=\epsilon^2 N_2+\epsilon^3 N_3+o(\epsilon^3)$ denotes coefficients, so the third derivative is $6N_3$ if it exists. The target is to identify $N_3$ in a common, geometrically normalized nonlinear Bondi frame with (or quantitatively close to) the free linear radiation datum constructed below. This requires a theorem about exact solutions. Merely having compatible Cauchy jets or finite-time perturbative fields does not justify the required exchange of limits.

## 2. RS-38A: differentiated flux closure and the integrability threshold

The RS-36 Einstein–Bianchi current, in its convention, is
$$\nabla^a C_{abcd}=4\pi(u_dH_{cb}-u_cH_{db}+g_{db}A_c-g_{cb}A_d),$$
where $u=\nabla\phi$, $H=\nabla^2\phi$, $A_c=(V'u_c-H_{ce}u^e)/3$. The differentiated current, covariant divergence, commuted equations and moving-frame derivatives all contribute. Free Weyl data are not determined by matter. Accordingly, a matter flux estimate alone cannot bound the coupled hierarchy.

**Weighted closure criterion.** Let $E_j\ge0$ be absolutely continuous cutoff energies for amplitude derivatives through order $J$, with
$$E'_j\le \frac{a_j}{1+t}E_j+F_j+\sum_{i<j}c_{ji}E_i,$$
where $a_j\ge0$, $F_j,c_{ji}\ge0$, quantities are uniform in cutoff and refinement, and initial energies have uniform bounds $M_j$. Multiplication by $(1+t)^{-a_j}$ and integration shows
$$E_j(t)\le (1+t)^{a_j}\left[M_j+\int_0^t(1+s)^{-a_j}\left(F_j+\sum_{i<j}c_{ji}E_i\right)ds\right].$$
If the rescaled $F_j$ are integrable and $\int_0^\infty(1+s)^{a_i-a_j}c_{ji}(s)ds<\infty$, induction gives $E_j(t)\le C_j(1+t)^{a_j}$. This is a rigorous conditional reduction with allowed growth, not a claim that actual Einstein–Bianchi fluxes satisfy the assumed inequality.

If differentiated source terms factor as $P_i Q_{j-i}$ with $\|P_i(t)\|_\infty\le A_i(1+t)^{-3/2+\alpha_i}$ and $\|Q_{j-i}(t)\|_2\le B_{j-i}(1+t)^{\beta_{j-i}}$, their time integral is finite provided $\alpha_i+\beta_{j-i}<1/2$. Indeed the tail is bounded by
$$\int_T^\infty \|P_i Q_{j-i}\|_2 dt\le \frac{A_i B_{j-i}}{1/2-\alpha_i-\beta_{j-i}}(1+T)^{-1/2+\alpha_i+\beta_{j-i}}.$$
A finite sum retains a uniform vanishing tail if the margins are uniform. At equality the upper envelope is proportional to $1/(1+t)$ and is not integrable. Thus the differentiated weak-null and quasilinear estimates must produce a strict decay margin or a proved cancellation/renormalization. This improves the specification of the global closure target but leaves the actual PDE estimates open. Existing global stability and modified-scattering results for specified Einstein–Klein–Gordon systems [2] do not by themselves provide all these bounds for this interacting potential and differentiated common optical frame.

## 3. RS-38B: explicit normalized optical retiming model

**Mass logarithm obstruction and cancellation.** For the Schwarzschild exterior radial null model with mass parameter $M$ and fixed base radius $R_0>0$ such that $|2M|\le R_0/2$, define the travel-time correction from $R_0$ to $R\ge R_0$ by
$$T_M(R)=\int_{R_0}^{R}\left(\frac{1}{1-2M/r}-1\right)dr.$$
Do not assume $T_M$ is uniformly small just because $M=O(\epsilon^2)$: it contains $2M\log(R/R_0)$, unbounded with radius for fixed nonzero mass. Subtract that explicitly and obtain
$$D_M(R)=T_M(R)-2M\log(R/R_0)=\int_{R_0}^{R}\frac{4M^2}{r(r-2M)}dr.$$
Since $r-2M\ge r/2$, the integrand is nonnegative and at most $8M^2/r^2$. Hence
$$0\le D_M(R)\le 8M^2/R_0,\qquad
0\le D_M(\infty)-D_M(R)\le 8M^2/R.$$
For $M(\epsilon)=O(\epsilon^2)$ this remainder is uniformly order four. The exact formula is $D_M(R)=2M[\log(1-2M/R)-\log(1-2M/R_0)]$, with continuous extension at zero. Using a fixed base radius avoids a nonuniform integration constant of the form $M\log|M|$. Smooth dependence of the normalized remainder through any fixed amplitude order follows for smooth $M(\epsilon)$ on the stated region by differentiating the integrand: the differentiated integrand is dominated by $C_j/r^2$ on a compact amplitude interval. This proves a uniform radial model with the long-range term removed; it is not a construction of the coupled angular optical foliation.

**General ray criterion.** Suppose on a common parameter domain, the optical transport coefficient after mass-log removal has derivatives through order three bounded by $C_j r^{-1-\delta}$, $\delta>0$, uniformly in parameters. Then the normalized optical shifts and their derivatives converge uniformly along the rays, with tails at most $(C_j/\delta)R^{-\delta}$. Require independently that the angular map is a diffeomorphism with uniformly controlled Jacobians, no caustics in the region, and that the retarded-time normalization has no first-order amplitude variation. These are physical/extraction hypotheses, not inferred from the Schwarzschild model.

## 4. RS-38C: quantitative second-order Bondi-frame protection

The standard news in a normalized Bondi frame is the retarded-time derivative of the trace-free asymptotic metric shear. For a pure supertranslation with convention $u'=u-\alpha(\vartheta)$ and the angular frame held fixed,
$$N'_{AB}(u',\vartheta)=N_{AB}(u'+\alpha(\vartheta),\vartheta).$$
The additive angular Hessian term in the shear is independent of $u'$ and differentiates to zero. This is a change of representative of the radiation data, not a claim that BMS charges or vacua are all physically identical. See [3] for this transformation law. Lorentz transformations also change angular and frequency coordinates; the following norm invariance concerns supertranslations in a fixed rest/angular frame.

Set $Y=L^2(\mathbb R_u\times S^2)$ for tensor norms using the fixed sphere metric. For a bounded angle-dependent shift $\alpha$, define $T_\alpha N(u,\vartheta)=N(u+\alpha(\vartheta),\vartheta)$. It is an $L^2$ isometry by translation on each generator. For $N\in H^1_u L^2_\vartheta$, the fundamental theorem of calculus, translation invariance and Minkowski's inequality give
$$\|(T_\alpha-I)N\|_Y\le \|\alpha\|_\infty\|\partial_u N\|_Y.$$
The bound extends from smooth functions by density.

**Theorem (quadratic onset protects the cubic news coefficient).** Suppose $N(\epsilon)=\epsilon^2N_2+\epsilon^3N_3+o_Y(\epsilon^3)$, $N_2,N_3\in H^1_u L^2_\vartheta$, and $\|\alpha_\epsilon\|_\infty\le A\epsilon^2$. Then
$$T_{\alpha_\epsilon}N(\epsilon)=\epsilon^2N_2+\epsilon^3N_3+o_Y(\epsilon^3).$$
Proof: on the two Taylor terms the difference is bounded by $A|\epsilon|^4\|\partial_uN_2\|+A|\epsilon|^5\|\partial_uN_3\|$; the remainder preserves its norm under translation. The $o(\epsilon^3)$ term remains of that order. Thus the coefficient $N_3$ is unchanged by all such retimings. More generally, for operators $U_\epsilon$ uniformly bounded on $Y$ and $\|(U_\epsilon-I)h\|_Y\le A\epsilon^2\|h\|_X$ on a stronger space $X$ containing $N_2,N_3$, the identical proof holds. This covers appropriate controlled near-identity angular and polarization identifications if their operator bound is independently proved. A time dilation requires weighted control (e.g. $u\partial_u N$); an unweighted derivative bound is insufficient.

**Failure at first order.** For a fixed smooth $\alpha_1$ and $\alpha_\epsilon=\epsilon\alpha_1$, the strong Sobolev translation derivative yields cubic coefficient $N_3+\alpha_1\partial_uN_2$. In particular a nonzero first-order coordinate freedom can create, change, or in special cases cancel a cubic coefficient. It is not legitimate to assert gauge-independent cubic news merely from a nonzero component of a metric perturbation. A common frame must actually enforce the second-order condition, or account for this mixing. The absence of a first-order physical metric perturbation is compatible with this normalization but does not prove it globally.

## 5. RS-38D: uniform Taylor extraction at null infinity

Suppose a family of cutoff maps $N_R:[-\epsilon_0,\epsilon_0]\to Y$ is $C^3$ with common chart, and $N_R,N_R',N_R'',N_R'''$ are uniformly Cauchy on that interval. Successive applications of the Banach fundamental theorem of calculus show the limit $N$ is $C^3$ and $N^{(j)}=\lim_R N_R^{(j)}$ for $j\le3$. This argument needs convergence of the lower derivatives at a fixed base point and uniform convergence of the top derivative; the stronger stated hypothesis suffices. It is not justified by pointwise limits of the fields.

A useful alternative avoiding a full derivative-interchange assertion is a uniform Taylor remainder. Suppose
$$N_R(\epsilon)=\epsilon^2 A_R+\epsilon^3 B_R+E_R(\epsilon),\qquad
\|E_R(\epsilon)\|_Y\le C|\epsilon|^4$$
with cutoff-independent $C$, $N_R(\epsilon)\to N(\epsilon)$ for each amplitude, $A_R\to A$, $B_R\to B$ in $Y$. Passing to the limit gives the same fourth-order bound for $N$. For $\epsilon>0$,
$$\left\|\frac{N(\epsilon)-N(-\epsilon)}{2\epsilon^3}-B\right\|_Y\le C\epsilon.$$
The quadratic term cancels exactly, and the two remainder norms produce the estimate. This is a quantitative criterion for the cubic coefficient (not by itself a proof of three continuous amplitude derivatives). For a uniform third-order little-o remainder, the same quotient converges without a linear rate. If only finite-$R$ estimates with constants diverging as $R$ are known, neither conclusion follows. The main open step is a physically derived uniform nonlinear extraction estimate.

## 6. RS-38E: nonzero linear radiation field — unconditional within the RS-37 perturbation model

Let $(h,v)$ be the future free scattering state of the real tensor-valued retarded cubic TT perturbative wave in RS-37. Its energy norm is $\|\nabla h\|_2^2+\|v\|_2^2$, and $v\ne0$ by the signed-frequency packet proof. Choose a smooth real even frequency cutoff $\chi(k)=\chi(-k)$ supported in a small annulus away from zero and equal to one on a neighborhood of the detected momenta $\pm r$. The cutoff state is real, TT, finite energy, and has $\chi\widehat v\ne0$. A symmetric cutoff matters because the real field uses both signs of momentum. All statements below concern the linear radiation of its free asymptote.

Use the unitary spatial Fourier convention and the free wave spectral coefficients
$$A_\pm(k)=\frac12(\widehat h(k)\pm i\widehat v(k)/|k|),$$
so $A_+$ multiplies $e^{-it|k|}$ and $A_-$ multiplies $e^{it|k|}$. The two-sided outgoing time-frequency radiation amplitude for the rescaled time derivative, up to harmless nonzero normalization and phase, is $\rho^2 A_+(\rho\vartheta)$ at one temporal sign and $\rho^2 A_-(-\rho\vartheta)$ at the other, $\rho>0$. For smooth compactly supported frequency data away from zero this follows by stationary phase on the sphere in the Fourier representation at $x=R\vartheta,t=R+u$: the stationary point aligned with outgoing phase gives the $R^{-1}\rho^{-1}$ angular term, the other oscillates with radial phase $\pm2R\rho$ and vanishes against smooth tests by integration by parts. The extra derivative supplies a factor $\rho$. This is the flat Friedlander radiation transform [4]. The formula extends by density in the energy norm; it describes the radiation field in $L^2$, not a pointwise limit for arbitrary finite-energy states. For TT tensors the tangential projection along the outgoing direction preserves their components transverse to $k$; it does not discard the detected polarization.

Plancherel, the change $dk=\rho^2 d\rho d\vartheta$, and $|z+w|^2+|z-w|^2=2(|z|^2+|w|^2)$ give
$$\int_{S^2}\int_0^\infty \rho^4(|A_+(\rho\vartheta)|^2+|A_-(-\rho\vartheta)|^2)d\rho d\vartheta
=\tfrac12\int_{\mathbb R^3}(|k|^2|\widehat h|^2+|\widehat v|^2)dk.$$
Apply this to $\chi h,\chi v$ (the notation means applying the Fourier multiplier). The right-hand side is at least $\|\chi\widehat v\|_2^2/2>0$. Consequently the linear radiative datum has nonzero power in the selected nonzero-frequency annulus. In particular displacement scattering data cannot cancel both temporal quadratures of the detected velocity. This strengthens RS-37's perturbative scattering result: it identifies a nonzero energy-space linear radiation observable, rather than only a nonzero wave-state component. It uses a standard linear radiation-energy representation, not nonlinear Bondi extraction. The full TT wave without cutoff has nonzero radiation by the same energy identity.

**Conditional physical transfer.** Let $B$ denote the linear radiation datum just obtained in the common extraction normalization (with multiplication by the conventional nonzero shear/news factor). Assume a global nonlinear construction proves the RS-38D Taylor criterion, verifies that its cubic extracted radiative datum in the same normalization is $B+Q$, and gives $\|Q\|_Y<\|B\|_Y$. The reverse triangle inequality gives $\|B+Q\|_Y\ge\|B\|-\|Q\|>0$. If the extraction is exact, $Q=0$. Under the second-order frame-protection hypotheses of Section 4, the cubic coefficient is invariant within that normalized class. Individual components remain frame-dependent; the nonzero property is invariant under invertible fixed BMS changes with the correct tensor transformation. This is explicitly a conditional theorem about a nonlinear coefficient. Actual global coupled evolution and identification of $Q$ are not obtained here.

## 7. RS-38F: spectrum, signed-amplitude tests and comparator obstruction

A pure supertranslation multiplies the temporal Fourier news by a unit complex factor $e^{i\omega\alpha(\vartheta)}$. Therefore angularly resolved spectral power and its integral over a frequency band are invariant under such supertranslations in the fixed angular/rest frame. This is exact whenever the Fourier transform is defined in $L^2$. It does not mean that a numerical frequency band is Lorentz invariant; boosts Doppler shift frequencies. For full BMS comparisons one must normalize the rest frame or transport the band and tensor weight consistently.

The sign of the cubic field is not determined by its squared power. In a real Hilbert radiation space for an exactly truncated news $N_{\pm}=\epsilon^2 A\pm\epsilon^3 B$,
$$\|N_+\|^2+\|N_-\|^2=2\epsilon^4\|A\|^2+2\epsilon^6\|B\|^2,$$
$$\|N_+\|^2-\|N_-\|^2=4\epsilon^5\langle A,B\rangle.$$
These identities are for a truncated model; higher terms contaminate coefficients of actual power (notably the order-six interference of the quadratic and quartic coefficients). Nonzero $B$ does not imply nonzero inner product with $A$. A matched signed-amplitude **field** experiment could use the cubic quotient from Section 5, after phase and frame alignment. A single power observation is not equivalent to that experiment, and astrophysical sources cannot generally be prepared in sign-reversed pairs. No detector-data inference is made.

Recursion itself cannot be distinguished by observables if the conventional comparator includes the identical equations, potential, admissible initial data and frame-invariant observables. The same solution lies in both models. A credible distinguishability claim must specify a restricted comparator, an observable or distance on equivalence classes, noise and nuisance parameters, and prove non-overlap or evaluate controlled data. The present work provides no unique recursion-specific signature.

## 8. RS-38G: formal evidence and scope

The Lean extensions check the exact two-quadrature energy identity and its nonzero lower bound; phase-rotation energy invariance; second- versus first-order frame mixing; scalar odd quotient and quantified remainder bound; norm margin and nonzero transfer; model retiming and truncated energy interference identities. They do not formalize the continuum radiation transform, Bondi coordinates, optical transport, or Einstein–Bianchi PDE estimates. Canonical Mathlib CI passed on commit 72266312ea747507ec49ebb5a980b73bdb967c19: 23 new RS-38 declarations and 525 cumulative unique axiom reports; no sorryAx or custom axioms reported. Three radial rational-inequality certificates are included. The duplicate-declaration assembly error in an earlier expanded run was corrected and the final source rechecked. See https://github.com/ilakkmanoharan/mathlib4/actions/runs/51866939976 and the attached audit. The accompanying deterministic numerical/arithmetic tests illustrate the radial model, quadrature identity and frame estimates; all 6,505 checks passed; they are synthetic and not evidence from an actual gravitational-wave detector.

- RS-38A: conditional weighted triangular energy and strict decay-tail criterion; physical coupled closure open.
- RS-38B: exact normalized radial mass-log cancellation and conditional general optical tail; geometric angular foliation open.
- RS-38C: second-order supertranslation protection with quantitative bound and first-order obstruction.
- RS-38D: uniform differentiation and Taylor extraction criteria; nonlinear realization open.
- RS-38E: nonzero linear radiation field from the RS-37 perturbative retarded wave; full nonlinear Bondi coefficient conditional.
- RS-38F: supertranslation spectral invariance, odd-coefficient diagnostics, comparator obstruction; observational selection open.
- RS-38G: restricted algebra and norm certificates; full continuum formalization open.

## 9. Next decisive gate

RS-39 should construct a common optical/Bondi normalization directly from the exact coupled Einstein–scalar solution, prove that the mass-renormalized coordinate correction is uniformly second order in amplitude with angular derivatives, and establish the uniform third-order extraction error estimate required in Section 6. The nonvanishing perturbative radiation theorem identifies a concrete quantitative target. It does not substitute for global small-data stability or actual physical radiation measurements.

## References

1. I. Manoharan, *Constrained Frequency Packets and Nonzero Retarded Cubic Einstein–Scalar Wave Scattering*, RS-37, Zenodo (2026), https://doi.org/10.5281/zenodo.25642765. Prior unreviewed research preprint.
2. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*, arXiv:1911.10652, https://arxiv.org/abs/1911.10652. Background under its own hypotheses.
3. M. M. Riva, F. Vernizzi and L. K. Wong, *Angular momentum balance in gravitational two-body scattering: Flux, memory, and supertranslation invariance*, arXiv:2302.09065v1, equation (3.23b), https://arxiv.org/abs/2302.09065v1. The present work uses the pure supertranslation part, not a full charge construction.
4. A. Sá Barreto and J. Wunsch, *The radiation field is a Fourier integral operator*, Annales de l'Institut Fourier 55 (2005), 213–227. https://doi.org/10.5802/aif.2096. Background for the classical flat radiation transform and energy representation.
