---
title: "Differentiated Einstein–Bianchi Flux Budgets and a Cubic Resonant Source Calculation"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "December 25, 2026"
geometry: margin=0.85in
fontsize: 10pt
colorlinks: true
---

**RS-36 research preprint.** CC BY 4.0. AI-generated research and manuscript (ChatGPT), following the author's research program. Independent author and mathematical review pending. Not peer reviewed. Restricted mathematical results and an explicitly open nonlinear stability conjecture.

## Abstract

We derive the exact Weyl-divergence current for the interacting Einstein–scalar system, separate the commuted scalar flux identity from its geometric multiplier errors, and give a weighted transport/small-gain criterion for propagation of RS-35's focusing budgets. We establish stability of inverses in a uniformly small optical map model and a quantitative nonresonance bound for the quadratic massive scalar self-interaction. A cubic signed-frequency calculation includes all three possible choices of singleton in the selected formal transverse-traceless scalar-stress channel: two terms add with the same sign and the third projects to zero. This establishes a nonzero resonant *source symbol* in the Minkowski perturbative model, not actual Bondi news. We construct an explicit recursively refined, spatially nonspherical, constrained initial-data family and recover the RS-32 cubic ADM mass coefficient with a positive floor. We isolate the hypotheses needed to transfer the perturbative source to a differentiable radiation map at null infinity. Full uniform global Einstein–Bianchi estimates and the physical radiative existence theorem remain open.

## 1. Equations and conventions

Use signature $(-,+,+,+)$ and $G=c=1$. The equations are
$$R_{ab}=8\pi(\nabla_a\phi\nabla_b\phi+V(\phi)g_{ab}),\quad \square_g\phi=V'(\phi),$$
with $V(x)=m^2x^2/2+\gamma x^3/(1+x^2)$, $m>0$, $|\gamma|\le m^2/6$. Because $|x|/(1+x^2)\le1/2$, $V(x)\ge(m^2-|\gamma|)x^2/2\ge0$. The smooth data family has a signed amplitude $\epsilon$ and a recursive refinement index $n$. The common global optical frame and global small-data developments for this interacting family are goals, not assumptions silently imported from the massive quadratic-potential literature [1–3]. The background theorems of Ionescu–Pausader [3] include modified scattering and weak curvature peeling for their specified massive system; they do not automatically give differentiated estimates for this different potential and refinement family.

## 2. RS-36A: exact Bianchi source and a weighted propagation reduction

Define $u_a=\nabla_a\phi$, $H_{ab}=\nabla_a\nabla_b\phi$, $Q=u_a u^a$. In dimension four define the Schouten tensor $P_{ab}=(R_{ab}-Rg_{ab}/6)/2$. Trace reversal gives $R=8\pi(Q+4V)$ and hence
$$P_{ab}=4\pi\left[u_a u_b+\left(V/3-Q/6\right)g_{ab}\right].$$
Fix the curvature convention with contracted Bianchi identity $\nabla^a C_{abcd}=\nabla_c P_{db}-\nabla_d P_{cb}$. This yields the **exact Weyl-divergence current**
$$\nabla^a C_{abcd}=4\pi\{u_d H_{cb}-u_c H_{db}+g_{db}A_c-g_{cb}A_d\},$$
where $A_c=(V'(\phi)u_c-H_{ce}u^e)/3$. Proof: differentiate the Schouten tensor, use $\nabla g=0$ and Hessian symmetry; the $H_{cd}u_b$ terms cancel. This current has scalar-gradient–Hessian and potential-gradient products, not a bound on free Weyl data. In any orthonormal Lorentz frame use the positive Euclidean component norm; contractions have bounded numerical operator norms. Thus the current is bounded by a dimension-only constant times $|u|(|H|+|V'|)$. Differentiation in parameter produces Leibniz products of differentiated components in the actual frame, including the derivative of the frame/connection where relevant. The divergence operator differentiation introduces connection variation and metric variation terms. In particular one cannot estimate the differentiated Weyl tensor from Ricci alone, since homogeneous vacuum Weyl curvature remains.

**Weighted transport lemma.** Suppose a component $Z$ in a parallel positive-norm frame solves
$$\partial_s Z+(p/s)Z=F,\quad s\ge s_0>0$$
(or satisfies the corresponding energy inequality). With weight exponent $w$, energy $\mathcal H=s^w|Z|^2$, and $d=p-w/2>0$, direct differentiation and Young's inequality yield
$$\mathcal H'+d\,s^{w-1}|Z|^2\le d^{-1}s^{w+1}|F|^2.$$
Integrate on $[s_0,T]$ and discard $\mathcal H(T)\ge0$. Consequently a finite weighted forcing integral gives a uniform flux bound. For the RS-35 Weyl target take $w=4+2\delta$ so the flux weight is $s^{3+2\delta}$; for scalar take $w=2+2\delta$. The required damping rates are strictly $p>2+\delta$ and $p>1+\delta$, respectively. These are **sufficient component estimates**, not asserted coefficients of all null Bianchi or scalar equations. Angular derivative couplings, other curvature components and commutators must be treated in a coupled energy. In particular the displayed transport lemma cannot be applied verbatim to a component with weaker damping. The strictly positive gap is essential: a homogeneous solution at $p=w/2$ gives a logarithmically divergent weighted flux.

**Coupled small-gain lemma.** If nonnegative finite-cutoff Weyl and scalar flux norms obey $X_T\le a+bY_T$, $Y_T\le c+dX_T$, with nonnegative constants independent of $T,n,\epsilon$ and $bd<1$, substitution gives
$$X_T\le\frac{a+bc}{1-bd},\qquad Y_T\le\frac{c+da}{1-bd}.$$
This is a concrete quantitative criterion for joint propagation rather than two circular assumed estimates. The algebra is independent of how the inequalities are derived. The full source commutators and independent initial free-Weyl energy must be controlled to establish those inequalities. A uniform stronger weight yields uniform weaker tails by the RS-35 Cauchy–Schwarz argument. Establishing such a coupled system with the required weights, especially with angular $H^2$ and parameter derivatives, remains open.

## 3. RS-36B: commuted scalar flux

The canonical stress satisfies $\nabla^a T_{ab}=(\square_g\phi-V'(\phi))\nabla_b\phi=0$. For a multiplier $X$ the current $J^a=T^a{}_b X^b$ obeys $\nabla_a J^a=T^{ab}\pi^X_{ab}$ with $\pi^X_{ab}=(\nabla_a X_b+\nabla_b X_a)/2$. Since $V\ge0$, the stress has nonnegative energy flux for future causal vectors. In particular $T_{kk}=(k\phi)^2$. A divergence-theorem estimate on a finite null slab, with a multiplier for which the outgoing boundary term controls the desired scalar derivative, bounds that flux by initial energy, other boundary fluxes and the bulk deformation/error integral; it does not automatically supply the extra radial weights.

For a first amplitude variation $\psi=\partial_\epsilon\phi$ in fixed coordinates, let $h^{ab}=\partial_\epsilon g^{ab}$, $B^c{}_{ab}=\partial_\epsilon\Gamma^c{}_{ab}$. Variation of the scalar equation gives exactly
$$ (\square_g -V''(\phi))\psi=-h^{ab}H_{ab}+g^{ab}B^c{}_{ab}u_c.$$
For the commuted massive equation $(\square_g-m^2)\psi=S$, the quadratic massive stress has divergence $S\nabla_b\psi$. Hence the corresponding multiplier identity has an additional source $S X\psi$. Higher derivatives are generated by differentiating the displayed equation; terms include the full highest metric derivative, differentiated connection and nonlinear potential. If the differentiated weighted forcing and initial budgets from section 2 hold uniformly up through the desired order in actual common frames, they yield the scalar flux target. The coupled uniform bound for the actual Einstein–scalar evolution is not proved here; finite-time commutation by itself is not a global uniform estimate.

## 4. RS-36C: a common-label inverse criterion

A useful exact model is $F_n(x)=x+d_n(x)$ on a Banach coordinate domain equal to the whole Banach space, with $\operatorname{Lip}(d_n)\le q<1$ uniformly. For a target $y$, the map $x\mapsto y-d_n(x)$ is a contraction, proving global bijectivity. Also $\|F_n(x)-F_n(z)\|\ge(1-q)\|x-z\|$. If $\sup_x\|d_n(x)-d_m(x)\|\le\eta_{nm}$ then
$$\|F_n^{-1}(y)-F_m^{-1}(y)\|\le \eta_{nm}/(1-q)$$
by subtracting the two inverse equations. The identical comparison works with signed amplitudes. For $C^1$ maps the inverse derivative is $(I+Dd_n)^{-1}$ with norm at most $(1-q)^{-1}$ by the Neumann series. Combine a suitable coordinate-domain version with RS-35's global angular sphere criterion to control a common retiming and angular identification, provided the geometric maps are actually constructed with these small Lipschitz margins. The theorem on the whole Banach space does not imply surjectivity on a truncated optical chart. Uniform radial and time-label control, no intersections and actual continuation of a common foliation remain obligations.

## 5. RS-36D: massive quadratic normal form and a cubic resonance

Write $E_p=\sqrt{m^2+|p|^2}$. For momenta $p,q$, elementary squaring gives $E_p E_q\ge m^2+|p||q|$ since the difference of their squares is $m^2(|p|-|q|)^2$. Thus
$$E_p+E_q-E_{p+q}\ge\frac{3m^2}{E_p+E_q+E_{p+q}}>0.$$
Proof: subtract the squared energies and use $p\cdot q\le |p||q|$. Every quadratic KG phase with two positive and one negative energy can be reduced to this inequality by permuting and reversing the momenta; all-positive signs have no cancellation. The inverse massive quadratic divisor costs at most one polynomial input-frequency power (with constants depending on $m$). This controls the *free* KG quadratic self-interaction normal-form denominator, not the entire gravitational weak-null system. In combination with RS-35's wave-output soft estimate it identifies two distinct nonresonant steps; it cannot divide by a genuinely zero cubic phase.

**Explicit selected cubic symbol.** Expand a formal perturbation about Minkowski with $\phi=\epsilon\phi_1+\epsilon^2\phi_2+\cdots$ and no order-one metric perturbation. The quadratic scalar equation in the convention $\partial_t^2-\Delta+m^2$ is $(\partial_t^2-\Delta+m^2)\phi_2=-3\gamma\phi_1^2$. For pair frequencies $(\Omega,P)$ the particular solution denominator is $m^2+|P|^2-\Omega^2$. Consider distinct unit-amplitude modes $(e,p),(e,q),(-E_r,-r)$ with $p=(a,0,0)$, $q=-p$, $r=(0,0,R)$, $e^2=m^2+a^2$, $R=(4e^2-m^2)/(4e)$, $E_r=(4e^2+m^2)/(4e)$. The total frequency and momentum are $(R,-r)$: exactly massless and nonzero. For polarization $P_+=\mathrm{diag}(1,-1,0)$, the order-three scalar stress contraction comes from $P_+^{ij}(\partial_i\phi_1\partial_j\phi_2+\partial_i\phi_2\partial_j\phi_1)$; trace terms drop. Metric corrections to stress start at order four under this formal ordering.

There are three singleton choices in the coefficient of the product of the three distinct mode amplitudes. The singleton $-r$ is killed by transversality. For singleton $p$, the pair $(q,-r)$ has denominator $D=m^2+|q-r|^2-(e-E_r)^2=2eE_r-m^2=3m^2/2+2a^2$; the pair particular-solution coefficient is $-6\gamma/D$. Since $-p^T P_+(q-r)=a^2$, the projected contribution is $-12\gamma a^2/D$. Singleton $q$ gives exactly the same value. Therefore the selected stress coefficient is
$$\boxed{\mathcal C=-24\gamma a^2/(3m^2/2+2a^2).}$$
For $m=1,a=3/4$, $e=5/4,R=21/20,E_r=29/20$, this equals $-36\gamma/7$. It is nonzero for $a\gamma\ne0$. This calculation includes all singleton choices for the specified product in the particular-solution scalar-stress source, rather than merely showing that one factor is nonzero. Conjugate modes supply the corresponding reality relation. The on-shell cubic phase is transverse in $R$ (derivative $-1-R/E_r$); the projected coefficient persists on a sufficiently small patch of its resonant manifold. Smooth compactly supported nonnegative Fourier test amplitudes localized to this patch yield a nonzero restricted coarea integral, by continuity of the sign and positive surface measure. Such an integral is a selected multilinear symbol test. Plane waves are not decaying initial data; neither the symbol nor the packet test proves the total retarded, constrained solution yields nonzero Bondi news. In particular homogeneous second-order choices, all other channels, geometric retiming, constraint/gauge terms and the full radiation extraction must still be accounted for. The full resonant weak-null and quasilinear energy problem remains open.

## 6. RS-36E: differentiation and scattering

In a common Banach radiative space let $F_{n,T}(\epsilon)$ be the finite-cutoff corrected output. Suppose its derivatives through order $k$ have uniform Cauchy time tails, and the finite-time family converges through order $k$ uniformly on a compact amplitude interval. For $T',T''\ge T$, compare $F_{n,T'}^{(j)}$ and $F_{m,T''}^{(j)}$ through the common cutoff $T$. The norm difference is at most the sum of two tail budgets and the finite-time refinement difference. Completeness gives uniform joint limits $L_j$. Integrate $F_{n,T}^{(j)}$ from amplitude $0$ to $\epsilon$ and pass to the uniform limit in the Banach fundamental theorem of calculus. This identifies $L_j$ as the derivative of $L_{j-1}$. The result is a rigorous conditional differentiability theorem, including mixed refinement/time limits.

The optical identification from section 4, actual flux and nonlinear source estimates from sections 2–5, and a bounded geometric comparison with invariant Bondi news would supply its hypotheses. The required global estimates and comparison are not established here. A perturbative coefficient at fixed time is not automatically the coefficient at future null infinity.

## 7. RS-36F: explicit nonspherical constraint data and limits of interpretability

Here we give an explicit instantiation of the RS-32 conformal chart [2], not a new general constraint theorem. Let $\beta(z)=\exp[-1/(1-|z|^2)]$ for $|z|<1$ and zero otherwise. Take a positive anisotropically rescaled bump $f_0(x)=\beta(x_1,2x_2,3x_3)$. For $j\ge1$ let $c_j=(2+2^{-j},0,0)$, $r_j=2^{-j-4}$, and
$$f_n=f_0+\sum_{j=1}^{n}2^{-j^2}\beta((x-c_j)/r_j).$$
The small supports are disjoint, contained in a fixed compact ball and outside the first bump. For every fixed derivative order $k$, the series of $C^k$ bounds is summable because $2^{-j^2}r_j^{-k}$ is summable, so $f_n$ converges in every $C^k$ and in Schwartz topology. The field is nonspherical, nonnegative, and $\int f_n^3\ge\int f_0^3>0$.

On an initial slice set $K=0$, scalar normal momentum zero, $\phi=\epsilon f_n$, $g_{ij}=\psi^4\delta_{ij}$. The momentum constraint is zero, and the Hamiltonian constraint becomes
$$-\Delta\psi=\pi\epsilon^2|\nabla f_n|^2\psi+2\pi V(\epsilon f_n)\psi^5\equiv S_n(\psi).$$
The normalized Newton map $\psi\mapsto1+(4\pi)^{-1}\int S_n(\psi)(y)/|x-y|\,dy$ is a contraction on $\|\psi-1\|_\infty\le1/2$ for sufficiently small $|\epsilon|$, uniformly in $n$. Indeed the support is fixed, the supremum Newton kernel integral over it is finite, the source sup norm is $O(\epsilon^2)$ there, and its Lipschitz constant on $[1/2,3/2]$ is $O(\epsilon^2)$. The contraction yields $\psi=1+O(\epsilon^2)>0$; elliptic regularity yields smoothness and the Newton expansion at infinity. Analyticity for the small amplitude interval follows by the analytic implicit function theorem on the same bounded-function space (derivative of $\psi-1-N(S_n)$ at zero amplitude is the identity). Thus these are exact spatially inhomogeneous, asymptotically flat constrained data. The data are not asserted to produce global scattering.

In standard asymptotically flat normalization $M_{ADM}=(2\pi)^{-1}\int S_n(\psi)$; inserting $\psi=1+O(\epsilon^2)$ yields
$$M_{ADM}=\frac{\epsilon^2}{2}\int (|\nabla f_n|^2+m^2 f_n^2)+\gamma\epsilon^3\int f_n^3+O(\epsilon^4).$$
The cubic coefficient, already identified generally in RS-32, has a uniform nonvanishing lower magnitude here when $\gamma\ne0$. This is a cubic **ADM energy** effect, not Bondi radiation. An ADM mass difference can occur between signed initial data even without any gravitational-wave difference; it also does not distinguish recursion from a conventional Einstein–matter model containing the same data. The data and the source-symbol example above are separate constructions; no theorem connecting them to a nonzero Bondi coefficient is claimed.

## 8. RS-36G: certificates and reproducibility

**Lean verification:** [Canonical CI passed](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51851649818) on commit `ef0132cb76e8c79cb7e4fb2d2e67e12c98a6e1c1`. All 22 new restricted lemmas and 482 cumulative unique declaration axiom reports were checked; no admitted proofs or custom axioms in the reports. The verified reductions include the weighted Young inequality, coupled small-gain bounds, inverse-map comparisons, massive product and phase gaps, constrained-data scalar algebra, and the selected cubic denominator, sum and nonvanishing. The first CI run passed the initial 18 lemmas; the second added and passed four. All 780 synthetic checks pass at 60-digit precision after detecting and correcting the initial denominator simplification. The formal certificates do not verify tensor calculus, constraint existence, nonlinear scattering or Bondi news.

The numerical script tests exact algebraic identities, weighted transport for homogeneous solutions, sharp small-gain scalar models and massive phase/source formulas. It does not evolve Einstein's equations or use detector observations. The separate audit distinguishes formal proofs of real/norm inequalities from analytic arguments not formalized in Lean.

## 9. Open conjecture and next milestones

For the explicit data family (or a suitable Fourier-localized constrained family), prove uniform differentiated Einstein–Bianchi estimates in a noncircular common optical gauge, with summable tails and renormalized resonant terms. Establish the actual scattering-map differentiability and construct a nonzero **invariant cubic Bondi-news** coefficient. The restricted symbol calculation narrows the cancellation problem, but it is not an existence proof for physical cubic radiation. Matched-model separation must specify a comparator excluding equivalent solutions and account for calibration and gauge. No astrophysical detection is claimed.

## References

1. I. Manoharan, *Null Tidal Budgets, Soft-Frequency Estimates and Obstructions to Cubic Bondi Radiation* (RS-35), 2026. https://doi.org/10.5281/zenodo.25638691.
2. I. Manoharan, *Recursive Einstein–Scalar Geometry: Constraint Analyticity, Odd-Amplitude Radiation, and Null-Infinity Limit Obstructions* (RS-32), 2026. https://doi.org/10.5281/zenodo.25633577.
3. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon Coupled System: Global Stability of the Minkowski Solution*, Annals of Mathematics Studies 213, Princeton University Press, 2022. https://arxiv.org/abs/1911.10652. https://doi.org/10.23943/princeton/9780691233055.003.0007.
