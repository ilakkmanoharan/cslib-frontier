---
title: "Nonspherical Optical Transport and Frequency-Localized Gravitational Normal Forms"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.83in
fontsize: 10pt
colorlinks: true
linkcolor: blue
urlcolor: blue
---

**RS-34 research preprint.** CC BY 4.0. AI-generated research and manuscript (ChatGPT), following the author's proposed research direction; independent mathematical and author review pending. Not peer reviewed. Restricted and conditional reductions, not a proof of full coupled Einstein-scalar scattering.

## Abstract

Building on RS-33, we derive an exact nonspherical outgoing optical Hamiltonian by solving the null quadratic for the radial covector in corrected coordinates. Under explicit short-range coefficient and domain hypotheses we prove uniform finite-order characteristic convergence and a local nonintersection margin. A weighted tidal-curvature budget from the screen Jacobi equation supplies a separate, invariant local no-conjugate-point condition. We construct an exact nonspherical optical function in flat spacetime by translating the cone vertex; this counterexample separates angular optical effects from physical curvature. For radiative sources we derive quantitative nonresonance gaps for wave-Klein-Gordon phases and a null-symbol cancellation for wave-wave phases, leading to an explicit frequency-localized normal form and differentiated time-tail budgets. Resonant gravitational, low-frequency and frequency-tail interactions are not disposed of by these estimates. Finally, an explicit fiberwise projection removes tangent supertranslation ambiguity from a candidate cubic radiation coefficient. A nonzero projected coefficient would imply a matched-frame odd-amplitude gap conditional on actual nonlinear news extraction and a fifth-order remainder. We do not establish that the full interacting Einstein-scalar system satisfies these hypotheses.

## 1. Model, notation and RS-33 interface

Work with signature $(-,+,+,+)$ and $G=c=1$. The Einstein-scalar equations are
$$G_{ab}=8\pi T_{ab},\qquad \square_g\phi=V'(\phi),\qquad V(x)=m^2x^2/2+\gamma x^3/(1+x^2),$$
where $m>0$ and $|\gamma|\le m^2/6$. Use the RS-32 time-symmetric constrained family with signed amplitude $\epsilon$, refinement index $n$, and uniformly Schwartz scalar profiles converging in Schwartz topology. RS-33 [1] establishes a radial Schwarzschild normalization and absolute-integrability or primitive criteria for convergence, but not full coupled global differentiability. In what follows all constants claimed uniform must be independent of $n$ and $\epsilon$ on a common compact amplitude interval. The mass $M_n(\epsilon)=O(\epsilon^2)$ is the ADM mass of the input family, not a prescribed time-dependent field.

## 2. RS-34A: outgoing nonspherical Hamiltonian

In a local exterior angular chart write $x=(w,\theta^1,\theta^2)$, $r$ the radial coordinate, and use $w=t-(r-R_0)-2M_n(\epsilon)\log(r/R_0)$, for fixed $R_0>0$. Regard the transformed inverse metric $g^{\mu\nu}$ as given. For a covector $p=(p_r,P)$, $P=(p_w,p_1,p_2)$, set
$$A=g^{rr},\qquad B=g^{ri}P_i,\qquad C=g^{ij}P_iP_j,\qquad \Delta=B^2-AC,$$
where $i,j$ range over the three $x$ coordinates (summation convention). The null equation is $A p_r^2+2B p_r+C=0$. In flat corrected retarded coordinates $A=1$, $B=-p_w$ and $C=r^{-2}\gamma^{AB}p_Ap_B$ with the inverse sphere metric $\gamma^{AB}$. The branch connected to the outgoing radial solution has
$$p_r=\frac{C}{-B+\sqrt\Delta},\qquad H(r,x,P)=-\frac{C}{-B+\sqrt\Delta}.$$
This rationalized expression also works when $A=0$ provided $B<0$ and $\Delta>0$. Indeed $(A p_r+B)=-\sqrt\Delta$, and substitution gives the quadratic identically. If $B\le-b<0$ and $AC\le b^2/2$, then $\Delta\ge b^2/2$ and $|p_r|\le |C|/b$. This is an exact local reduction for any inverse metric in the indicated branch, not merely a spherically symmetric ansatz.

The Hamilton-Jacobi equation for the optical label $u$ is $\partial_ru+H(r,x,\partial_xu)=0$ with boundary label $u(R_0,x)=w$. The characteristic equations are
$$x'=H_P,\qquad P'=-H_x,\qquad u'=P\cdot H_P-H=0.$$
The last identity follows because $H$ is positively homogeneous of degree one in $P$ on the chosen cone. The eikonal gradient is recovered from an initially exact Lagrangian section $(x,du_0)$ while its base projection is invertible: varying an initial label gives $d(u)=P\cdot dx$, since differentiation of the Hamilton equations gives the standard action-variation formula. Thus the reconstructed $u$ solves the full local eikonal equation, including angular covectors.

**Exact nonspherical flat counterexample.** Let $a(\epsilon)$ be a smooth translated vertex, $|a|\le R_0/2$. In Minkowski space $u=t-|r\omega-a|$ is null outside that vertex even when $a\ne0$ and depends on angle. Relative to the flat retarded time,
$$r-|r\omega-a|=\omega\cdot a-
\frac{|a|^2-(\omega\cdot a)^2}{|r\omega-a|+r-\omega\cdot a}.$$
The denominator is at least $r$ for $r\ge R_0$, so the residual has magnitude at most $|a|^2/r$. On a compact amplitude interval with uniformly bounded derivatives of $a$, differentiating the rationalized residual gives fifth-order amplitude tails $O(1/r)$ (the denominator is bounded below by $r$; after dividing by $r$ its derivatives are bounded). The asymptotic angular shift $\omega\cdot a$ need not vanish, yet curvature and Bondi news of Minkowski space both vanish. Nontrivial angular optical structure alone is not evidence of physical gravitational radiation.

## 3. RS-34B: angular flow and invariant local focusing

**Theorem 1 (conditional phase-space transport).** Work on nested coordinate domains, with initial labels in a compact convex subchart $K$ and initial $P=(1,0,0)$. Suppose a compact phase-space neighborhood of this initial section lies in a region $-B\ge b>0$, $\Delta\ge d>0$. Assume a collar of thickness $h>0$ and a bound $\|F(r,\cdot)\|\le K_0r^{-1-\delta}$, where $F=(H_P,-H_x)$, $\delta>0$, and $K_0R_0^{-\delta}/\delta<h$. Require uniform bounds through order six on the mixed $(x,P,\epsilon)$ derivatives of $F$ by $K_jr^{-1-\delta}$. These follow, for example, if all mixed derivatives through order seven of $C$ are $O(r^{-1-\delta})$, $A,B$ and their derivatives are bounded, and the two branch margins hold. The small integrated displacement prevents exit from the neighborhood. By ODE continuation all characteristics exist for $r\ge R_0$ and
$$\|Z(r)-Z(\infty)\|\le K_0r^{-\delta}/\delta,\qquad Z=(x,P).$$
The variational derivative solves $J'=D_Z F\,J$ with identity initial matrix for the phase flow. Hence $\|J\|\le e^L$ and $\|J-I\|\le e^L-1$, where $L=\int_{R_0}^\infty\sup\|D_ZF\|dr$. Repeated parameter differentiation gives at every order through five a linear equation with the same coefficient and a finite sum of integrable terms times bounded lower derivatives. Induction gives uniform bounds and $O(r^{-\delta})$ derivative tails for $Z$; uniform derivative convergence gives a $C^5$ limit. The initial covector is constant on $K$, so the projected Jacobian obeys $\|D_{x_0}x-I\|\le e^L-1$. If $L<\log 2$, integrating along segments in $K$ gives
$$ (2-e^L)|x_0-y_0|\le |x(r;x_0)-x(r;y_0)|\le e^L|x_0-y_0|.$$
This applies also at infinity. The base projection is injective and locally invertible on the interior, giving the optical solution on its image. On common compact subsets of the projected interiors, inverses converge with derivatives through order five; the extra derivative bound controls composition at top order. A finite angular atlas with transition matching would be needed for a global sphere construction. The theorem is not an estimate of the actual coupled metric; the stated short-range and collar assumptions must be checked in that solution.

**Theorem 2 (tidal budget, local caustic exclusion).** Along an affinely parametrized null geodesic, let $J(s)$ be the $2\times2$ screen Jacobi matrix in a parallel transported orthonormal screen, solving $J''=-\mathcal T(s)J$ (curvature sign consistent with this equation), $J(s_0)=s_0I$, $J'(s_0)=I$, $s_0>0$. Here $\mathcal T_{AB}=R(e_A,k,e_B,k)$ in the chosen convention. Suppose
$$K=\int_{s_0}^\infty v\|\mathcal T(v)\|\,dv<\log 2.$$
Integrating twice and writing $Y(s)=J(s)/s$ gives
$$Y(s)=I-\int_{s_0}^s(1-v/s)v\mathcal T(v)Y(v)\,dv.$$
Gronwall yields $\|Y\|\le e^K$, $\|Y-I\|\le e^K-1$, since the integral of the nonnegative majorant times its cumulative exponential is $e^K-1$. Thus for each screen vector $z$,
$$s(2-e^K)|z|\le |J(s)z|\le se^K|z|.$$
The area factor is bounded between $s^2(2-e^K)^2$ and $s^2e^{2K}$, and no conjugate point occurs along this normalized congruence on the interval. This is a geometric local criterion based on tidal curvature, invariant under constant orthogonal screen changes. It is not a global no-crossing theorem. Affine normalization and initial expansion are part of its hypotheses.

The limit $Y_\infty=I-\int_{s_0}^\infty v\mathcal T(v)Y(v)dv$ exists by dominated convergence, and
$$\|Y(s)-Y_\infty\|\le e^K\left[\int_s^\infty v\|\mathcal T(v)\|dv+\frac1s\int_{s_0}^s v^2\|\mathcal T(v)\|dv\right].$$
If $\|\mathcal T(v)\|\le C v^{-2-\delta}$, these terms are $O(s^{-\delta})$ for $0<\delta<1$, $O((1+\log s)/s)$ at $\delta=1$, and $O(1/s)$ for $\delta>1$ (with fixed $s_0$). The same estimates for amplitude derivatives up to five follow by differentiating the Volterra equation, if the corresponding differentiated curvature bounds hold in a common affine identification; each derivative solves the same Volterra equation with lower-order integrable forcing. The full system has not yet supplied the required differentiated tidal budget. These bounds exhibit a quantitative target for the coupled Einstein equations.

## 4. RS-34C: constructive frequency-localized normal forms

Let $E(p)=\sqrt{m^2+|p|^2}$ and $k$ be a spatial wave vector. Quadratic scalar-source interactions in the wave profile have phases of the form $\pm |k|\pm E(p)\pm E(q)$ with the appropriate spatial momentum relation. Results below isolate the phase denominators; tensor symbols and profile norms are treated separately.

**Theorem 3 (massive-pair gap).** For same temporal signs with $k=p+q$,
$$E(p)+E(q)-|p+q|\ge\frac{4m^2}{E(p)+E(q)+|p+q|}.$$
Indeed $E(p)E(q)-p\cdot q\ge m^2$ by Euclidean Cauchy-Schwarz applied to $(m,p)$ and $(m,q)$, and expanding the squared total energy gives the claim. For opposite signs write the spatial momentum as $k=p-q$ after reversing the signed-frequency convention. If $|p|,|q|\le P_*$, put $E_*=\sqrt{m^2+P_*^2}$. Along the segment between these points $|\nabla E|\le P_*/E_*$, hence
$$|k|-|E(p)-E(q)|\ge \frac{m^2|k|}{E_*(E_*+P_*)}.$$
The second estimate is sharp in the limit of parallel high-frequency inputs with tiny difference. On fixed compact frequency sets with $|k|\ge\kappa>0$ both mismatches have a positive uniform lower bound; for the same-sign case one can use $4m^2/(2E_*+2P_*)$. There is no uniform bound as the frequency cutoff grows and the difference-wave output tends to zero. This explains why soft modes cannot be discarded.

For wave-wave interactions with $a=|p|,b=|q|$, $k=|p+q|$, $c=(p\cdot q)/(ab)$, $a,b>0$,
$$(a+b-k)(a+b+k)=2ab(1-c).$$
The phase vanishes for aligned parallel inputs. With opposite temporal signs, $k=|p-q|$ and
$$(k-|a-b|)(k+|a-b|)=2ab(1-c).$$
The scalar classical null form $Q_0(\partial f,\partial g)=\eta^{\alpha\beta}\partial_\alpha f\partial_\beta g$ on two positive-frequency plane waves has symbol of magnitude $ab(1-c)$, so off the same-sign resonant set,
$$\frac{ab(1-c)}{a+b-k}=\frac{a+b+k}{2}.$$
This quotient has a continuous value at a nonzero collinear pair. The analogous opposite-sign expression is $(k+|a-b|)/2$ where the denominator is nonzero. Thus the angular null factor cancels this phase divisor for this symbol; no such cancellation is proved for every weak-null gravitational term. On an annulus separated from zero frequency, the pure wave interactions away from collinearity also have a uniform phase margin. This is a selected normal-form channel, not the entire Einstein reduced nonlinearity.

**Theorem 4 (normal form on a fixed nonresonant frequency region).** Let the Fourier profile source in a selected channel be
$$f(t,k,\epsilon)=\int e^{it\Phi(k,p)}\chi(k,p)b(t,k,p,\epsilon)dp,$$
with fixed smooth compact cutoff $\chi$, parameter-independent free phase, and $|\Phi|\ge\lambda>0$ on its support. Absorb the symbol and products of profiles into $b$. Assume sufficient regularity and mixed $L^2_k L^1_p$ bounds so the integrals exist. Define
$$Q=\int e^{it\Phi}\frac{\chi b}{i\Phi}dp,\qquad G=-\int e^{it\Phi}\frac{\chi\partial_t b}{i\Phi}dp.$$
There is the exact identity $f=\partial_t Q+G$, proved by differentiation. The division costs at most $1/\lambda$ in $L^2_kL^1_p$. Where a specific null factor cancels the phase, use the bounded quotient directly, provided the symbol and phase agree on the channel. With factorized $b$ and a bounded symbol, the needed mixed norm follows from convolution Young bounds, e.g. $\||u|*|v|\|_2\le\|u\|_2\|v\|_1$. This integration by parts in time is the conventional quadratic normal form [2,3]; here it supplies explicit quantitative cutoffs and tests for the RS family.

The fully coupled reduced Einstein equations in wave gauge contain metric quadratic terms, quasilinear terms and scalar stress. At fixed finite time on a smooth signed-amplitude expansion with $h=g-\eta=O(\epsilon^2)$ and $\phi=O(\epsilon)$, pure metric products $h\partial^2 h$ and $(\partial h)^2$ begin at fourth order. Metric corrections to quadratic scalar stress also begin at fourth order. Thus at cubic order the scalar-stress cross term from first- and second-order scalar profiles is the relevant matter channel (plus initial metric cubic data and the potential/trace terms, whose TT trace projection vanishes on flat space). This algebraic hierarchy does not bound the fourth and higher terms uniformly as time grows. Actual nonlinear radiation requires controlling all gravitational interactions; existing global-stability frameworks use much more than a division by the free phase [2,3].

## 5. RS-34D/E: differentiated source tails and joint convergence

**Theorem 5 (localized differentiated tail).** For each $j\le5$ assume the normal-form amplitude and its time derivative obey, in $L^2_kL^1_p$,
$$\|\chi\partial_\epsilon^jb(t)\|\le C_j(1+t)^{-\mu},\qquad \|\chi\partial_t\partial_\epsilon^jb(t)\|\le D_j(1+t)^{-1-\nu},$$
for $\mu,\nu>0$. Then $\|\partial_\epsilon^j Q(T)\|_2\le C_j\lambda^{-1}(1+T)^{-\mu}$ and $\|\partial_\epsilon^j G(t)\|_2\le D_j\lambda^{-1}(1+t)^{-1-\nu}$. The infinite-time integral converges with derivative tail
$$\lambda^{-1}[C_j(1+T)^{-\mu}+D_j(1+T)^{-\nu}/\nu].$$
For a null-symbol channel the quotient bound replaces $\lambda^{-1}$. Fixed cutoffs ensure no derivative of the free phase in $\epsilon$; if the amplitude-dependent modified phase is used, additional time or logarithmic factors must be accounted for. The exact theorem is not an estimate of the actual profile derivatives.

Decompose the full source into controlled channels plus an omitted remainder (near resonance, low outputs, high frequencies, weak-null and quasilinear pieces). A sufficient closure is an independently verified uniform tail for the latter, e.g. $\sup_{n,\epsilon}\|\partial_\epsilon^j\int_T^{T'}f_{\mathrm{rem}}\|_X\le b_j(T)\to0$ for all $T'\ge T$, or an additional matched normal form. Merely estimating the cutoff channels does not imply the remainder condition, and taking the cutoff to infinity can blow up $\lambda^{-1}$. If optical pullback, bounded extraction into waveform space and all source envelopes converge on finite intervals and the stated uniform tails hold, RS-33's complete-space tail theorem yields joint $C^5$ convergence as time and refinement tend to infinity. Differentiation is justified by uniform convergence of derivatives on compact amplitude intervals. This is still a conditional radiation-map theorem: the actual nonlinear Bondi extraction and remainder budget remain to be established.

## 6. RS-34F: cubic news modulo infinitesimal retiming

Assume, in a fixed common rest frame, a genuine waveform $N_n(\epsilon)=\epsilon^2 B_n+\epsilon^3 A_n+O(\epsilon^4)$ with a uniform fifth-order odd remainder as in RS-32/33. On $\mathcal H=L^2(\mathbb R_u\times S^2;\mathbb R^d)$ use $B_{n,u}\in\mathcal H$. Under a first-order pure angular retiming $u\mapsto u-\epsilon a(\omega)$ with bounded $a$, the cubic coefficient changes by $-a(\omega)B_{n,u}$. Let $b=B_{n,u}$ and define
$$c(\omega)=\begin{cases}\displaystyle\frac{\langle A_n(\cdot,\omega),b(\cdot,\omega)\rangle_{L^2_u}}{\|b(\cdot,\omega)\|_{L^2_u}^2}&\text{if }\|b(\cdot,\omega)\|_2>0,\\0&\text{otherwise.}\end{cases}$$
The projection $P_b A_n=A_n-cb$ is well-defined in $\mathcal H$ by Cauchy-Schwarz. Fiberwise orthogonality yields
$$\|A_n-a b\|_2^2=\|P_b A_n\|_2^2+\|(c-a)b\|_2^2.$$
The closed tangent subspace here is the closure of bounded measurable multiples of $b$, since truncation of $c$ converges in the weighted square norm. Hence $\|P_bA_n\|$ is invariant under bounded first-order angular retimings; it may be zero even when $A_n\ne0$. It is not an invariant under arbitrary amplitude-dependent boosts, rotations or a general change of physical model. If the physical coefficient can be identified and $\inf_n\|P_b A_n\|\ge a_*>0$, then the projected odd-amplitude difference has norm at least $2a_*|\epsilon|^3-2C|\epsilon|^5$. The norm is invariant under fixed unitary transformations of the common rest-frame data applied simultaneously to the coefficient and nuisance subspace. Actual nonzero projected Bondi news is an open PDE and asymptotic matching problem. Synthetic examples only test the algebra.

## 7. RS-34G: formal certificates and synthetic audit

The companion Lean module covers algebraic optical discriminants, outgoing root identities and bounds, homogeneity and injectivity conditions, focusing norm margins, the Jacobi kernel, massive and wave phase identities, cancellation of the classical null factor on a nonzero phase, normal-form divisor bounds and projection-error inequalities. It does not formalize the continuum geodesic flow, the Jacobi equation, the full frequency-space PDE, or Bondi news. **Verification:** [Lean CI passed](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51826478309) on commit `deeadbe5318898a2efe15386450cba04ad115708`; 23 new and 439 cumulative unique declaration axiom reports, no admitted proofs or custom axioms. The file uses the standard Lean axioms only.

The reproducibility script tests the outgoing branch, translated-cone residual, phase gap, collinear cancellation and a two-dimensional analytic tidal example. At 60-digit precision, all 386 deterministic checks passed: 60 outgoing-root cases, 100 translated-cone cases, 160 massive/wave phase cases, 24 diagonal Jacobi cases, 12 normal-form integrals, and 30 retiming projections. The largest optical equation residual was below $2\times10^{-62}$ and the largest wave-phase identity residual below $4.3\times10^{-59}$ (finite roundoff checks only). These are synthetic tests, not an evolution of the Einstein equations or detector observations.

## Conclusion and exact remaining gate

RS-34 converts radial optical transport into a nonspherical local Hamiltonian and isolates a curvature-weighted focusing budget. It constructs a frequency-localized normal form for nonresonant channels and a classical null-symbol cancellation, and defines an explicit retiming quotient for the cubic coefficient. The critical unresolved step is to prove uniform differentiated optical and tidal budgets and a complete resonant/low-frequency/quasilinear source decomposition for the actual interacting constrained Einstein-scalar solutions. Neither this paper nor its formal algebraic certificates establish global coupled stability, a nonzero physical Bondi coefficient, or a distinct observational signature of recursion.

## References

1. I. Manoharan, *Optically Renormalized Einstein-Scalar Radiation: Uniform Radial Transport, Source Budgets, and the Global Differentiability Gate* (RS-33, 2026), [doi:10.5281/zenodo.25637519](https://doi.org/10.5281/zenodo.25637519).
2. A. D. Ionescu and B. Pausader, *The Einstein-Klein-Gordon coupled system: global stability of the Minkowski solution*, [arXiv:1911.10652](https://arxiv.org/abs/1911.10652), esp. improved energy estimates and normal forms.
3. P. G. LeFloch and Y. Ma, *Nonlinear stability of self-gravitating massive fields*, [arXiv:1712.10045](https://arxiv.org/abs/1712.10045).
4. H. Lindblad, *On the asymptotic behavior of solutions to the Einstein vacuum equations in wave coordinates*, [arXiv:1606.01591](https://arxiv.org/abs/1606.01591).
