# Localized midpoint affinity, exterior screening, and hidden collective charge on Wilson lattices

Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), LemmaPilot. December 25, 2026. AI-assisted research and formalization draft; not independently refereed.

**Scope.** This advances YM-53B.7d-H2-W-L by proving a volume-independent *fixed-cutoff* local affinity estimate on the interacting SU(2) Wilson ground history, a strong-coupling exterior-screening theorem for midpoint observations, an exact multiscale affinity budget, a positive reversible countermodel separating local affinity from collective mixing, and a conditional gap passage theorem for YM-54/55. The running-coupling uniform physical-block estimate, interacting neutral/charged gaps, and continuum Yang–Mills construction remain open. This is not a mass-gap proof.

## 1. Local center transport: a finite-energy theorem on the interacting measure

Work on a finite rectangular spatial torus, all spatial periods at least three, with integer time and the temporal-gauge SU(2) Wilson transfer. Write V(U)=1-Re Tr(U)/2, so 0<=V<=2. The finite free-end temporal cylinder has probability density proportional to exp(-beta S) against product normalized Haar, with spatial plaquette factors and temporal nearest-time pairs (half spatial weights at the two ends). Each interior spatial-link variable belongs to at most four spatial plaquettes and two temporal pairs. The ground-history finite marginals are the limits of marginal laws of free-end cylinders as both ends recede: the continuous strictly positive compact transfer T=D K D has a simple Perron eigenvalue, and its normalized powers converge to the Perron projection. This argument uses the actual interacting transfer rather than a free-field replacement.

Fix a terminal time b and a set S of k spatial links at that slice. Let F_S multiply these links by the nontrivial central element -I, leaving other coordinates unchanged. F_S is involutive, product-Haar-preserving, and equivariant under simultaneous spatial gauge transformations: central factors commute with both endpoint gauge rotations. Put mu=the actual ground history and nu=(F_S)_*mu. For any cylinder containing b in its interior, changing k variables changes at most 6k factors, each by at most 2 in Wilson deficit. Thus the two cylinder densities have ratio in [exp(-M),exp(M)], M=12 beta k. The corresponding measure inequalities pass to ground-history finite marginals by weak convergence (first on continuous nonnegative tests, then by regularity); they extend to the full history sigma-algebra by a monotone class argument. No localization property of the Perron eigenfunction is assumed.

For any observation Y supported on a finite block of coordinates, the pushforward measures satisfy the same likelihood-ratio bounds. Let E be any exterior observation fixed by F_S, including observations of earlier times and gauge-invariant functions of unchanged coordinates. Then mu_E=nu_E. Disintegrating the two-sided measure inequalities gives, for common almost every e, exp(-M)<=d nu(Y|e)/d mu(Y|e)<=exp(M). This holds without a worst-case assumption on the boundary gauge orbit. For complete raw coordinate boundary conditions in finite cylinders it also holds pointwise, by positive densities.

**Lemma 1 (sharp bounded-ratio affinity).** If R=dq/dp is in [exp(-M),exp(M)] and E_p R=1, then

    A(p,q)=E_p sqrt(R) >= sech(M/2).                         (1)

Proof. For M>0 put t=exp(M/2). The chord of sqrt(r) between t^-2 and t^2 lies below sqrt(r). Its value at r=1 is 2t/(1+t^2)=sech(M/2). Integrate the chord using E_p R=1. M=0 gives equality. The two-point law supported at both ratio endpoints attains the bound.

Consequently the **actual Wilson local marginal affinity** obeys

    A(mu_Y,nu_Y) >= sech(6 beta k),
    A(mu(Y|e),nu(Y|e)) >= sech(6 beta k) a.e.                (2)

Both constants are independent of transverse volume and temporal-cylinder length, at fixed beta and k. For an observation of a physical block whose terminal links meet a global center cut, choose S to be exactly the cut links on which the observation depends. Its law under the localized map equals its law under the global terminal twist, because the observations have identical pointwise transformed values. Include only exterior observations which are unchanged by both transformations, or assert (2) solely for the marginal Y. In particular a joint observable of *all* twisted transverse winding lines is not covered with fixed k. This is consistent with the preceding global rectangular obstruction.

At physical scale k=k(a) can grow and beta(a) tends to infinity. The bound (2) then need not be uniform. It establishes finite-energy locality, not renormalized weak-coupling overlap.

## 2. Exterior-history screening for midpoint laws at fixed strong coupling

On a finite free-end cylinder let p, q be the original and locally transformed Wilson densities. Their normalized geometric mean m=sqrt(pq)/A is itself a Gibbs density: its exponent is the arithmetic mean of the original and transformed actions, since F_S preserves Haar. The transformed factors have the same variable supports and range [0,2]; take two sets of factors with half weights. The original, transformed, and microscopic midpoint laws thus obey a common Dobrushin influence bound D_ij=beta times the summed weights of factors containing i and j, i != j. (Changing j produces log-likelihood oscillation <=4 beta times the shared weights, and the normalized likelihood-ratio total variation bound is tanh of one-quarter of that oscillation.) Both row and column sums are at most alpha=14 beta. The variable interaction graph connects variables sharing a factor. This proof is unaffected by the sign of the center twist.

Assume alpha<1. If A is a set of local coordinates and the conditioned exterior coordinate set E is at graph distance at least r>=1 from A, then for any two assignments to E the conditional laws on A have TV distance at most

    delta_r = min(1, |A| alpha^r/(1-alpha)).                 (3)

Indeed maximal-coupled random-scan Gibbs updates on the remaining coordinates bound equilibrium mismatch probabilities by the geometric influence series sum_{n>=1}D^n. Terms connecting A to E start at n>=r; sum each row and use a union bound. This argument compares arbitrary assignments to E without a regularity assumption on an effective ground-state interaction. Positive finite-cylinder conditional densities give a canonical version; the integrated joint-law inequality and the mixture comparison to the unconditional law pass to fixed finite observations in the ground-history limit. For an infinite exterior, increasing finite sigma-fields and martingale convergence give the corresponding almost-everywhere conditional comparison. No claim about all null boundary assignments in the infinite history is required.

There are two different midpoint laws. Let E be unchanged by the local map, and Y be a finite local observation of A. With conditional laws p_e=mu(Y|e), q_e=nu(Y|e), define

    w_e(dy) = sqrt(p_e q_e)(dy)/A(p_e,q_e).

This is the conditional midpoint for the **projected pair** (E,Y). It is not generally the projection of the microscopic midpoint. If p_e,q_e and p_f,q_f each differ in TV by at most delta_r, then against a common dominating measure

    ||sqrt(p_e q_e)-sqrt(p_f q_f)||_1
        <= sqrt(2 TV(p_e,p_f)) + sqrt(2 TV(q_e,q_f)).

This follows by the triangle inequality and Cauchy-Schwarz, since each square-root probability density has L2 norm 1 and its Hellinger distance squared is <=2 TV. Normalizing two nonnegative densities of masses at least eta changes their TV distance by at most their L1 difference divided by eta. Taking eta=sech(6 beta k) from (2) proves

    TV(w_e,w_f) <= min(1, 2 sqrt(2 delta_r)/eta).            (4)

The conditional comparison to an unconditional observation law (mix the backgrounds in each original law before forming its midpoint) obeys the same estimate. At the coarse level the midpoint exterior distribution is mu_E, since mu_E=nu_E. The marginal exterior law of the microscopic midpoint is instead proportional to mu_E(de) A(mu(.|e),nu(.|e)), and its Radon-Nikodym derivative relative to mu_E lies in [eta,1/eta]. More generally, for any observation O, the projected microscopic midpoint equals the geometric-mean observation law multiplied by the conditional residual affinity and renormalized. Therefore replacing one midpoint law by the other without an explicit residual factor is invalid.

The bounds (3)-(4) hold for the genuine Wilson finite law and its stationary marginals in the stated strong-coupling range, independently of exterior volume. For dyadic exterior distances r_j=2^j, j>=0, the series of the RHS of (4) is finite, since 0<alpha<1 and |A|,k fixed. This is a summable **remote-boundary sensitivity** estimate, not a proof of the entropy losses of fine-scale refinement or a weak-coupling result. At alpha>=1 the argument is empty. At fixed physical distance r~1/a it is useful only if a uniform effective renormalized influence bound and block-size prefactors can first be established.

## 3. Exact multiscale affinity loss and a quadratic log-ratio budget

For two laws on a standard Borel space and nested measurable observations O_0,...,O_J (each previous observation a function of the next), let P_j,Q_j be the observed marginal laws, A_j=A(P_j,Q_j)>0, and omega_j the normalized geometric mean of P_j,Q_j. Disintegrating one refinement gives

    A_(j+1) = A_j E_(omega_j) r_j,
    r_j(o)=A(P_(j+1)|o,Q_(j+1)|o).
    A_J = A_0 product_(j<J)(1-d_j),
    d_j=E_(omega_j)(1-r_j).                                (5)

This follows by Fubini, since the geometric mean splits into marginal and conditional densities. All midpoint laws here refer to the corresponding projected pair, not a fixed original law at every scale. No independence between levels is used.

If A_0>=eta_0>0, d_j<=d_*<1, and sum d_j<=D, then because -log(1-d)<=d/(1-d_*) for 0<=d<=d_*,

    A_J >= eta_0 exp[-D/(1-d_*)].                           (6)

This also extends uniformly to arbitrary finite truncations of an increasing observation filtration. If the observations generate the full target sigma-field, affinities converge to the final affinity: take densities p,q relative to (P+Q)/2; conditional expectations converge in L1 and the square-root densities converge in L2 by |sqrt(x)-sqrt(y)|^2<=|x-y|. The affinity integrals converge by Cauchy-Schwarz.

**Lemma 2 (quadratic budget).** On each parent fiber, suppose the refined log likelihood ratio has oscillation <=b_j(o), i.e. the conditional ratio is obtained by normalizing a positive unnormalized ratio whose essential log-range has width b_j(o). Then the normalized log ratio lies in [-b_j(o),b_j(o)], since its mean density ratio is one. By (1), r_j(o)>=sech(b_j(o)/2). Jensen's inequality in (5) gives

    -log A_J <= -log A_0 + sum_(j<J) E_(omega_j) log cosh(b_j/2)
             <= -log A_0 + (1/8) sum_(j<J) E_(omega_j) b_j^2. (7)

The last inequality follows by integrating tanh x<=x for nonnegative x. Here oscillation concerns the *refined likelihood on the fiber*, not the total bare Wilson action norm. A useful sufficient weak-coupling target is uniform A_0 and sum E b_j^2<=8K; deterministic b_j<=B 2^(-epsilon j) gives K<=B^2/[8(1-2^(-2epsilon))]. This is a precise alternative to requiring a uniform total signed action cost across all scales.

**What must be proved on the renormalized Wilson trajectory.** Construct the observations to retain physical-scale block data and precisely the collectively charged labels needed by the sector energy form. Show a nonvanishing seed affinity, verify midpoint-conditioned renormalized log-ratio oscillations or averaged losses as in (5)-(7), and control the tail uniformly as a->0 and V->infinity. The local screening theorem in Section 2 alone does not give those fiber oscillations: it concerns changes in far boundary assignments and does not bound new likelihood separation when revealing an internal collective label.

## 4. Hidden collective charge: local marginals are insufficient

The following strictly positive reversible positive-semidefinite finite kernel is an obstruction to deriving a collective gap from arbitrary local affinities alone. It is **not** a Wilson lattice.

For n>=2, take X={0,1}^n, uniform stationarity, parity chi(x)=(-1)^(sum x_i), and epsilon in (0,1/2). From x, resample y uniformly in the parity class of x with probability 1-epsilon and in the other parity class with probability epsilon. Equivalently

    P(x,y)=2^(-n)[1+(1-2 epsilon)chi(x)chi(y)].

The spectrum is 1 on constants, 1-2 epsilon on chi, and 0 on the orthogonal complement. All entries are positive. Flip one bit of y as a terminal Z2 twist; chi changes sign. For any proper subset of terminal bits, the observed terminal marginal conditional on *any full initial x* is exactly uniform: the missing bit pairs even and odd completions. Hence all proper terminal block affinities under the twist, even with the initial state known, are 1. But the complete pair laws have affinity 2 sqrt(epsilon(1-epsilon)), and the charged gap is 2 epsilon. Setting epsilon=a^2 on a->0 produces gap 2a^2, smaller than order a; the neutral centered gap is 1. For b=ceil(tau/a) the charged eigenvalue (1-2a^2)^b tends to 1, so physical-duration contraction fails. The same proper-block invisibility holds for P^b. Thus local marginal affinity, perfect neutral mixing, and positivity do not suffice unless collective information is included.

A valid sufficient localization route is to choose O_J to resolve the *complete finite sector observable*: the neutral orbit pair and the relative center increment used in the stationary compressed transition form. Apply (5)-(7) to that observable, not an irrelevant block marginal. Its affinity lower bound e^(-M) yields overlap >=1-sqrt(1-e^(-2M))>=e^(-2M)/2 by Cauchy-Schwarz. The identity and energy comparison in SignedTransportCongestion.md then give mean charged loss ell_chi>=C_chi(z)e^(-2M)/2 for a center element z with chi(z)!=1, provided the compression is center-equivariant and the neutral/relative-increment factorization holds.

For clarity, if B_0>0 is the physical-duration neutral gap and charged energy D_chi obeys Var(|F|)<=D_chi/B_0 and E d|F|^2<=D_chi with 0<=d<=1 and E d=ell_chi>0, the weighted triangle inequality gives

    gap_chi >= [ B_0^(-1) + (1+B_0^(-1/2))^2/ell_chi ]^(-1). (8)

Proof: put H=|F|, m=EH. Then sqrt(ell_chi)m<=||sqrt(d)H||+||sqrt(d)(H-m)||<=sqrt(D_chi)(1+B_0^(-1/2)); add Var(H)<=D_chi/B_0. The minimum over finitely many center characters and the neutral gap is positive if their lower bounds are uniform. This is conditional on the true compressed Wilson energy estimates and the renormalized affinity of the complete sector observable. Center-trivial groups still require the neutral gap; finite center labels do not automatically control all holonomy modes. The countermodel shows why the collective tail in (7) cannot be discarded.

## 5. YM-54/55: conditional spectral-gap passage, not a construction

Suppose finite-cutoff physical Hilbert spaces have normalized vacuum Omega_a, nonnegative self-adjoint H_a, and uniform centered contraction

    ||exp(-tau_a H_a)|_(Omega_a^perp)|| <= q<1,
    tau_a -> tau>0.                                        (9)

Assume a continuum reflection-positive correlation limit has been constructed with a dense positive-time test-vector space D, vacuum Omega, and a strongly continuous self-adjoint contraction semigroup T(t)=exp(-tH) with H>=0. For every vector in D (including its centered part), assume compatible finite-cutoff representatives with convergence of Hilbert norms, vacuum inner products, and semigroup quadratic forms at tau_a to those at tau. For v centered, set v_a'=v_a-<Omega_a,v_a>Omega_a. From (9),

    <v_a', exp(-tau_a H_a) v_a'> <= q ||v_a'||^2.

The assumed convergence gives <v,T(tau)v><=q||v||^2 on the dense centered test space. Since T(tau) is bounded and positive, this extends to all v in Omega^perp, which is invariant by vacuum preservation. The spectral theorem implies

    spectrum(H|_(Omega^perp)) subset [ -log(q)/tau, infinity). (10)

For every centered v,w and t>=0, |<v,T(t)w>|<=exp(-t Delta)||v||||w||, Delta=-log(q)/tau. In particular the zero-energy eigenspace is exactly the vacuum line. A nonzero continuum centered vector, witnessed by a strictly positive limiting norm, gives nontriviality, separately from the gap lower estimate.

Reflection positivity passes to each finite list of limiting smeared correlation Gram entries, because a finite nonnegative quadratic form remains nonnegative under entrywise convergence. It alone does not construct the continuum theory. The missing YM-54 tasks are tightness/distributional regularity of renormalized local curvature observables, nontriviality, Euclidean covariance, the required field content and compatible short-distance behavior, control of finite-volume and cutoff limits, and translation/stress-tensor identification. YM-55 additionally needs the hypotheses for reconstruction, local relativistic fields and semigroup form convergence. The original problem requires nontrivial Yang-Mills in four dimensions for any compact simple gauge group, not merely a Hilbert space with a gapped operator. Neither (9) nor these convergence/identification hypotheses are proved by this work.

## 6. Milestones and verification boundary

- YM-53B.7d-H2-W-L1: PROVED analytically at fixed beta and finite link support: localized volume-uniform affinity (1)-(2); OPEN for fixed physical-scale blocks along beta(a)->infinity.
- L2: PROVED analytically at fixed strong coupling: midpoint screening (3)-(4), including distinction of projected and microscopic midpoint laws; OPEN for renormalized weak coupling and growing blocks.
- L3: PROVED analytically: multiscale loss and quadratic log-ratio criteria (5)-(7); summable remote screening at fixed strong coupling. OPEN: uniform interacting conditional budget on the actual running trajectory.
- L4: PROVED analytically: exact hidden parity countermodel, conditional neutral/charged estimate (8). OPEN: genuinely uniform actual interacting collective, neutral, rare-sector and charge-resolving refinement estimates.
- YM-54/55: PROVED as a conditional gap-passage theorem (9)-(10); actual continuum identification, reconstruction, nontriviality and universal compact-simple-group theory remain OPEN.
- YM-32 and YM-33: earlier author-owned exact H2 candidates were checker-accepted and publicly archived. Different contributors' official submissions #368505 and #369410 are now merged (December 25, 2026); neither is the author's private candidate. Do not duplicate. The physical H1s remain open.

Supporting Lean source contains only discrete/finite algebra certificates, not formalizations of the Wilson Gibbs law, affinity integrals, or continuum reconstruction. Exact rational and finite enumerative regression tests exercise the bounds and parity countermodel; they are not numerical continuum Wilson experiments. Lean verification status is recorded separately from the manuscript and only updated on an observed exact audit. No official upstream proof submission is made by this conditional research draft.

## References and provenance

1. A. Jaffe and E. Witten, Yang-Mills Existence and Mass Gap, official problem description, Clay Mathematics Institute, https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf .
2. Encyclopedia of Mathematics, Osterwalder-Schrader axioms, https://encyclopediaofmath.org/wiki/Osterwalder%E2%80%93Schrader_axioms (reconstruction context).
3. Internal predecessor: MidpointWilsonObstruction.md, SignedTransportCongestion.md, MultiscaleWilsonBounds.md, MicroscopicCollectiveGap.md, under LemmaPilot PR #73. The present results use the actual finite-cylinder interaction range, an elementary likelihood-ratio chord, conditional comparison, disintegration, and spectral theory. No theorem of uniform weak-coupling screening is invoked.
