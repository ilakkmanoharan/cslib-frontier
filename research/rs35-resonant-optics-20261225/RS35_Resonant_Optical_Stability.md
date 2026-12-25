---
title: "Null Tidal Budgets, Soft-Frequency Estimates and Obstructions to Cubic Bondi Radiation"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**RS-35 research preprint.** CC BY 4.0. AI-generated research and manuscript (ChatGPT), following the author's requested research program; independent mathematical and author review pending. Not peer reviewed. This is a collection of exact identities, restricted estimates, counterexamples and conditional reductions, not a proof of global coupled Einstein-scalar scattering.

## Abstract

We refine the optical and frequency budgets of RS-34 [1] in the Einstein system with an interacting massive scalar. The exact null Einstein contraction determines the trace of the optical tidal matrix, but not its Weyl shear; differentiated scalar flux and a stronger weighted angular Weyl flux give explicit sufficient focusing budgets. A global angular-map criterion replaces a local chart injectivity check by an intrinsic sphere result under a small ambient derivative bound. We remove the fixed positive output-frequency cutoff for a selected massive-pair normal-form channel in three spatial dimensions: the inverse soft phase costs one power of the output frequency and polynomial input weights, and this loss is locally square-integrable. We specify the remaining high-output, quasilinear, weak-null and resonant estimates. Explicit cubic mass-shell resonances are transverse, yet spherical symmetry and an even potential forbid universal nonzero odd news. A restriction of the matched-model class is necessary for observable separation. The seven milestones are addressed with proofs, precise hypotheses and an audit of the open implications; full global stability and unconditional Bondi-news differentiability remain unresolved.

## 1. Model and scope

Adopt signature $(-,+,+,+)$, $G=c=1$, and
$$G_{ab}=8\pi T_{ab},\qquad \square_g\phi=V'(\phi),\qquad V(x)=m^2x^2/2+\gamma x^3/(1+x^2),$$
where $m>0$ and $|\gamma|\le m^2/6$. The stress is $T_{ab}=\nabla_a\phi\nabla_b\phi-g_{ab}((\nabla\phi)^2/2+V(\phi))$. The trace reversal gives
$$R_{ab}=8\pi(\nabla_a\phi\nabla_b\phi+V(\phi)g_{ab}).$$
The RS-32/34 constrained family has signed amplitude $\epsilon$, index $n$ and common small-data, localized scalar profiles. Assume smooth finite-time developments only when using geometric identities and uniqueness; their existence on a specified uniform global domain is not established here. The massive Einstein-Klein-Gordon theory of Ionescu and Pausader [2] proves small-data global stability, modified scattering, weak peeling and geodesic asymptotics for its specified system. It is relevant background, not automatic verification for this rational interacting potential, signed-amplitude differentiability or uniform refinement estimates.

## 2. RS-35A: differentiated null tidal flux

Let $k$ be an affinely normalized outgoing null tangent, $s\ge s_0>0$ its affine parameter, and $e_A$ a parallel orthonormal screen in a common family identification. Fix curvature sign so $J''=-\mathcal T J$, with $\mathcal T_{AB}=R(e_A,k,e_B,k)$. The four-dimensional Weyl decomposition gives
$$\mathcal T_{AB}=\alpha_{AB}+\tfrac12R_{kk}\delta_{AB}
=\alpha_{AB}+4\pi(k\phi)^2\delta_{AB},$$
where $\alpha_{AB}=C(e_A,k,e_B,k)$ is trace free. In particular $R_{kk}=8\pi(k\phi)^2\ge0$. Neither the potential term nor the trace part controls the Weyl tensor. The null energy condition alone supplies no upper bound on the tidal matrix or its unsigned shear.

**Proposition 1 (differentiated budget).** Let $X=k\phi$ and $X_j=\partial_\epsilon^j X$ in the actual common affine frame, including the derivative of the tangent, field evaluation and frame identification. Set
$$F_j=\left(\int_{s_0}^\infty s\,|X_j|^2ds\right)^{1/2},\quad W_j=\int_{s_0}^\infty s\,\|\partial_\epsilon^j\alpha\|ds.$$
For $0\le j\le5$,
$$\int_{s_0}^\infty s\,\|\partial_\epsilon^j\mathcal T\|ds
\le W_j+4\pi\sum_{i=0}^j\binom ji F_iF_{j-i}.$$
Proof: apply the product rule, operator-norm triangle inequality and Cauchy-Schwarz in the measure $s\,ds$. This is exact for each null ray where the frame identification is defined. In particular $W_0+4\pi F_0^2<\log 2$ gives the RS-34 local nonconjugacy criterion. For uniform differentiated Jacobi transport, require the right side finite uniformly on the family, and uniform vanishing tails (bounded integrals alone do not imply uniform tails).

**Proposition 2 (weighted flux upgrade).** For $\delta>0$, if $\mathcal E_j=\int_{s_0}^\infty s^{3+2\delta}\|\partial_\epsilon^j\alpha\|^2ds<\infty$, then
$$\int_S^\infty s\,\|\partial_\epsilon^j\alpha\|ds
\le \mathcal E_j^{1/2}S^{-\delta}/\sqrt{2\delta},\quad S\ge s_0.$$
This follows by Cauchy-Schwarz after writing the integrand as $s^{(3+2\delta)/2}\|\partial_\epsilon^j\alpha\|\,s^{-(1+2\delta)/2}$. Scalar flux tails similarly follow from $\int s^{1+2\delta}|X_j|^2ds<\infty$, with rate $S^{-2\delta}$ for each squared norm and product. For a uniform angular bound one may take $H^2(S^2)$ in the weighted Weyl norm on each common sphere, apply Sobolev embedding and then the same radial argument. A mere sphere-average energy without angular control is not a pointwise ray bound. The strong weights and differentiated fluxes are target estimates; their propagation from the full Einstein-Bianchi and scalar equations, without loss of derivatives or circular use of the optical foliation, is open.

## 3. RS-35B: a global sphere criterion

Let $f:S^2\to S^2$ be $C^1$, and write $d(\omega)=f(\omega)-\omega$ in the ambient Euclidean $\mathbb R^3$. Suppose
$$\sup_{\omega\in S^2}\|D d(\omega)|_{T_\omega S^2}\|\le\eta<2/\pi.$$
**Theorem 3.** $f$ is a global $C^1$ diffeomorphism and the chord distances satisfy
$$(1-\pi\eta/2)|x-y|\le |f(x)-f(y)|\le(1+\pi\eta/2)|x-y|.$$
Proof: for $x,y\in S^2$, integrate $Dd$ along a minimizing great-circle arc of length $\theta\in[0,\pi]$. The chord is $2\sin(\theta/2)\ge 2\theta/\pi$, so $|d(x)-d(y)|\le(\pi\eta/2)|x-y|$. The two bounds follow by the triangle and reverse triangle inequalities. The derivative restricted to the tangent has lower bound $1-\eta>0$, so $f$ is a local diffeomorphism. Its image is open by local invertibility and closed by compactness; the connected sphere makes it surjective. Injectivity follows from the positive chord lower bound. If $f$ is $C^k$, the inverse is $C^k$. For a family with uniform $C^{k+1}$ bounds, uniform margin and common $C^k$ convergence, inverse convergence in $C^k$ follows by the inverse equation and differentiation in charts. This establishes global angular *map* invertibility, not automatically a global optical spacetime foliation. The radial/retarded-time labels, initial sphere, common angular identification and actual smallness bound still need to be constructed. In particular a no-conjugate-point criterion alone does not prove global nonintersection.

## 4. RS-35C: soft-output normal form in three dimensions

Use the massive dispersion $E_p=\sqrt{m^2+|p|^2}$ and opposite-sign phase $\Phi=|k|-E_p+E_q$ with $k=p-q$. Let $P=\max(|p|,|q|)$, $E_*=\sqrt{m^2+P^2}$. The RS-34 difference gap implies, for $k\ne0$,
$$|\Phi|\ge |k|\,\frac{m^2}{E_*(E_*+P)}.$$
The absolute value also covers the exchanged sign. Consequently $|\Phi|^{-1}\le C_m(1+|p|+|q|)^2/|k|$ for a finite constant depending only on $m>0$.

**Theorem 4 (soft-output estimate).** Consider a chosen bilinear channel
$$Q(t,k)=\int e^{it\Phi}\frac{M(k,p)u(t,p)\overline{v(t,p-k)}}{i\Phi}\,dp,$$
where $|M|\le C(1+|p|+|q|)^d$, $d\ge0$. Define $U(p)=(1+|p|)^{d+2}|u(p)|$ and $V(q)=(1+|q|)^{d+2}|v(q)|$. Assume both weighted functions lie in $L^2(\mathbb R^3)$. Since $1+|p|+|q|\le(1+|p|)(1+|q|)$, Cauchy-Schwarz in $p$ gives
$$|Q(t,k)|\le C C_m |k|^{-1}\|U(t)\|_2\|V(t)\|_2.$$
In three dimensions $\int_{|k|\le\kappa}|k|^{-2}dk=4\pi\kappa$. Thus
$$\|Q(t)\|_{L^2(|k|\le\kappa)}\le CC_m\sqrt{4\pi\kappa}\|U(t)\|_2\|V(t)\|_2.$$
This removes the hard lower output-frequency cutoff for this selected phase and norm, uniformly as the cutoff tends to zero. The zero mode itself has not been divided by; it is a null set in Lebesgue $L^2$, not a prescription for the Coulomb/ADM component. On $|k|>\kappa$, use Young's convolution inequality if one weighted input also lies in $L^1$, obtaining $CC_m\kappa^{-1}\|U\|_2\|V\|_1$, or the swapped assignment. An input-frequency tail above $P_0\ge1$ is controlled by a factor $(1+P_0)^{-a}$ if the corresponding input has $a>0$ additional weighted powers, splitting the two possible high-input regions and applying the same estimates. The bound does not prove decay of profiles or their time derivatives.

For time derivatives of the normal-form amplitude replace $u,v$ by time-differentiated pairs using the product rule. For signed-amplitude derivatives use the finite Leibniz sum in fixed free phases. The resulting estimate controls the soft component of the RS-34 primitive and remainder if the weighted products have vanishing and time-integrable tails respectively. Differentiating a modified phase introduces additional terms; it is not covered by treating it as fixed. A time-resonant zero output, pure wave interactions and the Einstein quasilinear source require separate analysis.

**Cubic resonance remains.** For positive frequencies $p=(a,0,0)$ and $q=(-a,0,0)$, $e=\sqrt{m^2+a^2}$, take $r=(0,0,R)$ with
$$R=(4e^2-m^2)/(4e),\qquad E_r=(4e^2+m^2)/(4e).$$
Then $R>0$, $E_r^2-R^2=m^2$, and with output $k=p+q-r=-r$ the signed phase $2e-E_r-|k|=0$ exactly. Varying $R$ with $p,q$ fixed gives derivative $-1-R/E_r<0$, proving transversality. For $a\ne0$ the TT projection of $p\otimes q+q\otimes p$ relative to $k$ has diagonal entries $(-a^2,a^2,0)$ and is nonzero. This is a kinematic candidate only: the complete third-order source contains multiple terms, propagators and initial data, so a nonzero tensor factor does not establish a nonzero total resonant integral or actual Bondi news. Related mass-shell calculations already occur in RS-30; here the transversality is explicitly isolated.

## 5. RS-35D: weak-null and high-frequency closure

A representative triangular logarithmic system is $\partial_s U=0$, $\partial_s V=U^2+R(s)$ with $s=\log(1+t)$, $U=U_0$. Its solution is
$$V(t)=V(0)+U_0^2\log(1+t)+\int_0^{\log(1+t)}R(\sigma)d\sigma.$$
Even with $R=0$, the unrenormalized second component is unbounded when $U_0\ne0$. Subtracting the explicit logarithmic term yields a convergent corrected variable if $R\in L^1(ds)$, equivalent to integrability of $R(\log(1+t))/(1+t)$ in $t$. Parameters and refinement must have uniform remainder tails. This is a model for the weak-null mechanism, not an asserted identification of the Einstein asymptotic system. A failure to remove such leading terms cannot be repaired by the fixed-frequency gap alone.

For actual quasilinear energy estimates, if $a^{\mu\nu}$ is the coefficient and $\partial^I$ is a coordinate derivative, the commutator is exactly
$$[\partial^I,a^{\mu\nu}\partial_\mu\partial_\nu]h
=\sum_{0<J\le I}\binom IJ(\partial^J a^{\mu\nu})\partial^{I-J}\partial_\mu\partial_\nu h.$$
One must separate low-high and high-low pieces and use the principal variable-coefficient energy rather than bound the top differentiated $a\partial^2h$ as a free semilinear forcing. If after extracting leading log terms the resulting nonnegative energy satisfies $E'\le c(1+t)^{-1}E+f$, then
$$(1+t)^{-c}E(t)\le E(0)+\int_0^t(1+s)^{-c}f(s)ds.$$
This follows from the integrating factor. Polynomial growth is not uniform boundedness of the original energy. If a selected amplitude has derivatives bounded by $(1+t)^{-1-\nu}(1+\log(1+t))^j$ with $\nu>0$, their integrals converge: writing $x=\log(1+t)$ gives $e^{-\nu x}(1+x)^j$, whose tail is an explicit finite exponential-polynomial sum by integration by parts. The exact bounds for the actual reduced Einstein equations, including commuted Bianchi equations, near-resonances, high frequencies and constraint propagation, are not established.

## 6. RS-35E: joint convergence and the missing implication

A sufficient closure package consists of: (i) an actual common optical family and uniform differentiated ray/sphere fluxes from section 2; (ii) the global angular criterion with control of the remaining labels; (iii) uniform time and refinement tails for all renormalized source channels in a complete radiative norm; (iv) finite-time convergence through the relevant derivatives; and (v) geometric comparison with Bondi news in a common rest-frame/retiming convention. Then RS-33/34's uniform derivative-limit argument yields joint convergence and differentiability through the given derivative order. For a Cauchy sequence, the basic two-cutoff bound is $\|F_n(T')-F_m(T'')\|\le b(T)+\|F_n(T)-F_m(T)\|+b(T)$ whenever $T',T''\ge T$ and both uniform tails are bounded by $b(T)\to0$. Apply it to each parameter derivative in the complete function space. This is conditional: an actual global PDE bound is not a consequence of the abstract criterion. In particular existence and scattering for a single solution do not automatically imply five amplitude derivatives or uniform differentiated refinement tails.

## 7. RS-35F: limits on nonzero invariant radiation

**Proposition 5 (spherical obstruction).** In a spherically symmetric asymptotically flat development admitting a Bondi news tensor, rotational invariance at each point forces the news to vanish. The stabilizer acts as rotations of the tangent plane. A symmetric trace-free $2\times2$ tensor invariant under a quarter-turn has equal diagonal entries and opposite off-diagonal entry, hence it is zero. Rotationally symmetric initial data and uniqueness preserve symmetry. Thus a claim of universal nonzero cubic news for all recursive profiles is false; spatially varying radial profiles may be recursively structured and still have zero news. This statement is conditional only on existence of the news for the development in question; Minkowski itself is an exact zero-news solution.

**Proposition 6 (even-potential obstruction).** If $\gamma=0$ and the signed family is chosen so that the geometry and scalar momentum data transform under $\phi\mapsto-\phi$ exactly as the equations do, uniqueness gives isometric metrics for $\epsilon$ and $-\epsilon$. In a common symmetry-respecting geometric extraction, the radiation map is even. Its odd difference is zero; if it is three times differentiable, its cubic Taylor coefficient is zero. For nonzero $\gamma$, the simultaneous flip $(\phi,\gamma)\mapsto(-\phi,-\gamma)$ preserves the stress and equations, but does not imply evenness at fixed nonzero $\gamma$. A successful example therefore needs explicit nonspherical data, nonzero asymmetry and proof that all cubic terms survive geometric extraction.

**Proposition 7 (model-class obstruction).** Let $\mathcal O$ be an observation map from Einstein-matter solutions, including gauge reduction and detector response. If a conventional comparator class contains the same physical solution as the recursive parameterization, the infimum of $\|\mathcal O(g)-\mathcal O(\tilde g)\|$ over comparators is zero. No observation can discriminate two parameterizations of the same solution. Positive separation requires an explicitly restricted, independently motivated comparator class and a uniform positive lower bound after optimizing nuisance parameters. The RS-34 retiming projection addresses one nuisance direction, not the entire observational inverse problem.

## 8. RS-35G: formal certificates and validation

The Lean companion formalizes restricted identities and inequalities (not differential geometry or coupled PDEs): null contraction and nonnegativity, trace splitting, weighted products, angular chord margins, soft inverse-phase algebra and radial weight cancellation, renormalized differences and growth obstruction, cubic mass-shell algebra, transversality bound, rotation-invariant trace-free zero, even response and matched-model zero gap. **Verification:** [Lean CI passed](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51831530150), commit `e3b2bfb95a5122db95d3d1c9d05e8a31ac732a25`, 21 new lemmas, 460 cumulative unique axiom reports, and no admitted proofs or custom axioms in the successful run. The initial CI run failed on two notation errors, corrected in the passing commit. The separate audit records the evidence. The deterministic synthetic audit passed all 560 formula checks at 60-digit precision and evaluates these formulas, the angular distance bound for explicit smooth sphere rotations, soft-volume scaling and representative weighted tails. Neither the audit nor the Lean module simulates nonlinear general relativity or establishes physical radiation.

## Conclusion

The main progress is the exact differentiated tidal reduction and the local square-integrability of the massive-pair inverse soft phase, together with a global angular-map criterion. The decisive remaining challenge is propagation of weighted differentiated Weyl fluxes and weak-null renormalized source estimates from actual coupled initial data. Nonzero cubic Bondi radiation must be an existence or genericity statement for a properly specified nonspherical family, not a universal assertion. A physically distinct observation requires exclusion of equivalent conventional models. We do not claim to solve global interacting Einstein-scalar stability or verify any observation.

## References

[1] I. Manoharan, *Nonspherical Optical Transport and Frequency-Localized Gravitational Normal Forms* (RS-34), 2026. https://doi.org/10.5281/zenodo.25637823.

[2] A. D. Ionescu and B. Pausader, *The Einstein-Klein-Gordon Coupled System: Global Stability of the Minkowski Solution*, Annals of Mathematics Studies 213, Princeton University Press, 2022. https://doi.org/10.23943/princeton/9780691233055.003.0001. Main theorems: https://doi.org/10.23943/princeton/9780691233055.003.0007.

[3] A. D. Ionescu and B. Pausader, *On the global regularity for a Wave-Klein-Gordon coupled system*, arXiv:1703.02846, 2017. https://arxiv.org/abs/1703.02846.

