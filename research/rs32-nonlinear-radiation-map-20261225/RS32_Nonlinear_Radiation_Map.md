# Recursive Einstein–Scalar Geometry: Constraint Analyticity, Odd-Amplitude Radiation, and Null-Infinity Limit Obstructions

**Ilakkuvaselvi Manoharan** · ORCID [0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) · 25 December 2026

RS-32 research preprint · CC BY 4.0 · AI-generated research and manuscript (ChatGPT); independent expert and author review pending. Not peer reviewed.

## Abstract

We advance the RS-31 constrained perturbative construction by deriving an analytic initial-data map, explicit fourth-order conformal and ADM-mass coefficients, and local fixed-time parameter differentiability for the interacting Einstein–scalar equations. A relative-smallness test explains why the existing Schwarzschild-reference global-stability theorem cannot simply be invoked for these scalar-only small-amplitude data. We isolate two independent null-infinity obstructions: time-integrated sources whose mass escapes to times of order the inverse amplitude squared, and an amplitude-dependent logarithmic optical delay. A bounded linear scattering/radiation operator yields a sufficient integrable derivative-envelope criterion. Conditional on a common asymptotic frame and a fifth-order remainder, exact reflection symmetry cancels the fourth-order coefficient in the odd amplitude difference, improving its size from fourth to fifth order. We derive distinct waveform and band-power separation conditions, including an exact equal-power counterexample. Full global differentiability of the coupled interacting radiation map and nonlinear Bondi-news existence remain open.

## 1. Model and uniform recursive inputs

In units $G=c=1$ and signature $(-,+,+,+)$ take

\[
G_{ab}=8\pi T_{ab},\quad \square_g\phi=V'(\phi),\quad
V(x)=m^2x^2/2+\gamma x^3/(1+x^2),\quad |\gamma|\le m^2/6.
\]

Here $m>0$, and $T_{ab}$ is canonical scalar stress-energy. RS-31 [1] established the rational-force bounds and a nonzero outgoing linear radiation coefficient of a constrained cubic Taylor system for selected symmetric Fourier packet data, not the full nonlinear Bondi news. In this paper, use a real recursive family $f_n$ with uniform Schwartz seminorms and $f_n\to f_\infty$ in Schwartz topology, for instance

\[
 f_n(x)=\chi(x)\left(f_0(x)+\sum_{j=1}^n 2^{-j^2}\cos(2^j k\cdot x)\right)
\]

with a fixed smooth compact cutoff $\chi$, fixed smooth $f_0$ on its support and a fixed spatial vector $k$. Each derivative cost is at most a fixed constant times $2^{j s}$ for derivative order $s$; hence every fixed seminorm is summable uniformly. The separate RS-31 Fourier-packet family can also be chosen uniformly Schwartz (compact smooth Fourier profiles with uniformly bounded derivatives). Choose the nonzero family with $\inf_n\|f_n\|_2>0$ when discussing relative smallness.

Use time-symmetric constrained data $\phi_0=\epsilon f_n$, $\phi_1=K=0$, $h=\psi^4\delta$, $\psi\to1$. Here the amplitude $\epsilon$ is signed, and $n$ is a discrete refinement index, not a physical time. Results in different data families are not automatically simultaneous.

## 2. RS-32A: exact analytic constraint chart and global-stability obstruction

Set $L=(-\Delta)^{-1}$, the positive Newton potential with kernel $(4\pi|x-y|)^{-1}$. Define

\[
a=\pi|\nabla f_n|^2,\quad b=\pi m^2 f_n^2,\quad c=2\pi\gamma f_n^3.
\]

With scalar norm in the physical metric, the Hamiltonian constraint is exactly

\[
 \psi=1+L\left[\epsilon^2a\psi+
        \left(\epsilon^2 b+\frac{\epsilon^3 c}{1+\epsilon^2 f_n^2}\right)\psi^5\right].
\]

The momentum constraint is zero. This follows from $R(\psi^4\delta)=-8\psi^{-5}\Delta\psi$ and $R=16\pi(\psi^{-4}|\nabla\phi_0|^2/2+V(\phi_0))$.

**Theorem 1 (actual constraint analyticity, uniform in refinement).** For a common sufficiently small amplitude disk $|\epsilon|<\epsilon_0$, the initial conformal factor has a convergent analytic expansion in $C_b(\mathbb R^3)$, with uniform bounds and convergence of the coefficient functions as $n\to\infty$. For real $\epsilon$ it is positive and satisfies the exact constraints; it is smooth in space. In particular,

\[
\psi_n=1+\epsilon^2 U_n+\epsilon^3 W_n+\epsilon^4 Z_n+O(\epsilon^5),
\]
\[
 U_n=L(a+b),\quad W_n=Lc,\quad
 Z_n=L[(a+5b)U_n].
\]

*Proof.* For bounded $u$ and any Schwartz coefficient $A$,

\[
\|L(Au)\|_\infty\le C(\|A\|_\infty+\|A\|_1)\|u\|_\infty
\]

by splitting the kernel at distance one. Uniform coefficient norms are finite. On the complex ball $\|\psi-1\|_\infty\le1/2$, the denominator stays away from zero if $|\epsilon|\sup_n\|f_n\|_\infty<1/2$. The polynomial $\psi^5$ is Lipschitz with constant $5(3/2)^4$. The right side maps the ball into itself with uniform contraction at most $1/2$ when $\epsilon_0$ is decreased, since the coefficient sizes are $O(|\epsilon|^2)$. Iterates starting at one are analytic in $\epsilon$, converge uniformly on the disk and uniformly on each smaller closed disk; Banach-valued Weierstrass convergence gives analyticity. Reality and uniqueness follow from the contraction. Smooth spatial regularity follows by local elliptic bootstrapping; sources have uniform rapid decay since $\psi$ is bounded and smooth, and differentiation of the equation gives uniform local higher derivative bounds on smaller amplitude disks. Continuity in $f_n$ follows from the same contraction and convergence of the coefficients in $L^1\cap L^\infty$; Cauchy's integral formula gives uniform convergence of their amplitude derivatives on smaller disks.

Inserting the degree-four polynomial on the right, $\psi^5=1+5(\psi-1)+O((\psi-1)^2)$, while the rational correction to $\epsilon^3 c$ starts at order five. Thus the coefficients are those shown. The residual is $O(|\epsilon|^5)$ uniformly in the bounded norm, and the actual solution differs by at most twice the residual. Equivalently use Cauchy's estimate for the analytic series. This is a genuine nonlinear elliptic construction; it is not a dynamical stability theorem.

**ADM-mass expansion.** Write $S=\epsilon^2 a\psi+(\epsilon^2 b+\epsilon^3 c/(1+\epsilon^2 f_n^2))\psi^5$. Uniform rapid decay ensures $\psi=1+(4\pi r)^{-1}\int S+O(r^{-2})$, with the needed differentiated asymptotic expansion. The ADM mass in the conformally flat end is therefore

\[
M_n(\epsilon)=\frac{1}{2\pi}\int S
 =\epsilon^2 M_{2,n}+\epsilon^3 M_{3,n}+\epsilon^4 M_{4,n}
       +O(|\epsilon|^5),
\]
\[
(M_2,M_3,M_4)=\frac{1}{2\pi}
 \int (a+b,\ c,\ (a+5b)U_n)\,d^3x .
\]

The remainders are also uniform in the source $L^1$ norm. $M_2>0$ for nonzero $f_n$, and the assumed uniform $L^2$ lower bound gives $M_2$ a positive floor. Thus $M_n\asymp\epsilon^2$ uniformly for sufficiently small nonzero $\epsilon$. The coupling-odd coefficient $M_3$ need not vanish, and its sign is set by $\gamma\int f_n^3$.

**A precise obstruction to a direct global theorem invocation.** LeFloch–Ma [2, Definition 2.6, Theorem 2.7, (2.16b), (2.19), (2.21)] admit general potentials with quadratic leading behavior, but their particular Schwarzschild-reference smallness parameter satisfies a relative bound $d<c_0\epsilon_*$, where the reference example has $\epsilon_*=M_{ref}$. The scalar norm alone obeys $d\ge c|\epsilon|$. For a reference mass comparable to the ADM mass above, $M_{ref}\le C\epsilon^2$, the inequality would force $c\le c_0 C|\epsilon|$, false for sufficiently small nonzero amplitudes. This rules out that direct matching strategy, not all choices of reference or the possibility of global stability. A nonvanishing reference scale changes the problem and must satisfy its own constraint, decay, and light-bending hypotheses. The quadratic-potential comparator theorem of Ionescu–Pausader [3] does not by itself cover the new scalar force. Absolute-small-data interacting global stability for this branch is still open.

## 3. RS-32B: actual fixed-time differentiability, global gate

**Theorem 2 (local smooth amplitude path).** For every fixed compact causal subdomain contained in a common local existence interval, the Einstein–scalar solution of these smooth constraints, in a fixed wave-coordinate construction, is differentiable in signed amplitude through order five in any prescribed finite local Sobolev norm, upon taking sufficiently many bounded higher initial derivatives. The bounds hold uniformly in $n$ on a sufficiently small common amplitude interval. In particular finite-time Taylor remainders through degree four are $O(|\epsilon|^5)$ there.

*Argument.* Use the standard local Cauchy theory for smooth quasilinear wave systems in wave gauge [4]. Initial lapse/shift can be fixed (lapse one and shift zero on the slice), with their time derivatives determined from the wave-coordinate condition, smoothly in the constrained initial data. The gauge constraints propagate by the Bianchi identity and scalar equation. The principal coefficients are smooth functions of a uniformly Lorentzian metric, and the rational scalar force is smooth. Restrict to a common domain of dependence, or use local Sobolev norms on larger balls; this avoids treating a $1/r$ metric tail as ordinary unweighted global $L^2$. Local uniform high-norm bounds and a common lifespan follow from the standard energy construction and uniform high initial norms. For a smooth one-parameter path, differentiate the first-order hyperbolic system with respect to amplitude. At order $j$, the differentiated unknown has a linearized principal part, with forcing that is a finite sum of products of lower amplitude derivatives and spatial/time derivatives of the original fields. Each parameter differentiation can be controlled with one additional spatial derivative in reserve. Energy estimates for the difference quotients, then induction on $j=1,\ldots,5$, give existence and boundedness in the lower Sobolev orders (start with arbitrarily high initial regularity); use continuous dependence in those orders to pass from difference quotients to the linearized equations. Uniformity follows from the same high-norm bounds, lower hyperbolicity margin and compact domain. The Banach Taylor formula now applies. This argument concerns local domains and finite times, and supplies no time-uniform bound as the domain reaches infinity.

For the metric reflection comparison, $V_{-\gamma}(-x)=V_\gamma(x)$. The constraint chart obeys $\psi(-\epsilon,\gamma)=\psi(\epsilon,-\gamma)$, and uniqueness of the reduced evolution gives $g(-\epsilon,\gamma)=g(\epsilon,-\gamma)$ and $\phi(-\epsilon,\gamma)=-\phi(\epsilon,-\gamma)$ with the same coordinate conventions. This is an exact relation when both solutions exist; it is not a symmetry of $\phi$ at fixed coupling.

## 4. RS-32C: exchange of limits and a necessary optical correction

**Theorem 3 (sufficient derivative-envelope criterion).** Let $H=\dot H^1\times L^2$ be wave energy space, $S(t)$ its unitary free evolution in a consistent energy normalization, and $\mathcal R:H\to Y=L^2(\mathbb R\times S^2)$ a bounded forward linear radiation map [5]. For a projected forced wave, with data $D_n(\epsilon)$ and effective forcing $F_n(t,\epsilon)$, define

\[
X_n(\epsilon)=D_n(\epsilon)+\int_0^\infty S(-t)(0,F_n(t,\epsilon))\,dt,
\qquad N_n(\epsilon)=\mathcal R X_n(\epsilon).
\]

Assume $D_n$ is $C^5$ in $H$ with uniform bounds; the effective $F_n$ is $C^5$ in $\epsilon$ as an $L^2_x$-valued function for almost every $t$, and

\[
\|\partial_\epsilon^j F_n(t,\epsilon)\|_2
   \le B_j(1+t)^{-1-\nu},\quad 0\le j\le5,\quad \nu>0
\]

uniformly in $n,\epsilon$ (separate integrable envelopes also suffice). Then $X_n,N_n$ are $C^5$ in amplitude, all derivatives commute with the time integral, and the tail after $T$ in derivative order $j$ is at most $\|\mathcal R\|B_j(1+T)^{-\nu}/\nu$ for the radiation. Proof: unitarity bounds the Bochner integrands; dominated convergence applies successively to difference quotients by the mean-value integral; integration of the envelope yields the explicit tail. If the derivatives converge on finite time intervals in the integrated norm, uniform tails imply convergence at each derivative order as the cutoff $n\to\infty$. This is a concrete sufficient criterion in an energy model, not an identification of the nonlinear Einstein Bondi map with a free wave operator. The actual short-range effective source, correct nonlinear radiation extraction, and common asymptotic gauge must be established for the Einstein system.

**Counterexample 1 (late-time concentration).** Choose smooth $\chi$ supported in $(1,2)$ with integral one. Set $b(t,\epsilon)=\epsilon^5\chi(\epsilon^2 t)$, with $b(t,0)=0$. For each finite $t$, $b$ vanishes on a neighborhood of amplitude zero; all amplitude derivatives there are zero. Yet $\int_0^\infty b(t,\epsilon)dt=\epsilon^3$ for every signed nonzero amplitude. Thus differentiating the integrand at zero and taking the infinite-time limit can disagree even at cubic order. Pointwise finite-time regularity cannot replace a uniform integrable envelope.

**Counterexample 2 (long-range optical delay).** Asymptotically Schwarzschild wave-coordinate analyses use a logarithmic correction to radial optical distance [6]. In areal Schwarzschild coordinates $r_* = r+2M\log(r/(2M)-1)$ up to a mass-dependent additive constant. The leading large-$r$ shift is $2M\log r$. A simplified waveform in uncorrected retarded time $u=t-r$ is

\[
 H_{\epsilon,R}(u)=\epsilon^2 B(u-2M_2\epsilon^2\log R).
\]

For nonzero compactly supported $B\in H^1(\mathbb R)$ and $M_2>0$, at every fixed $R$, $H_{\epsilon,R}=\epsilon^2B-2M_2\epsilon^4\log R\,B'+o_R(\epsilon^4)$ in $L^2$ as $\epsilon\to0$. There is no uniform fourth-order coefficient as $R\to\infty$ (assuming $B'\ne0$); for fixed nonzero amplitude, its norm is constant but its translates escape every compact interval, hence weakly tend to zero and cannot converge strongly. In particular, taking $R$ exponentially large in $\epsilon^{-2}$ makes the shift order one. Translation back by the optical delay removes this model obstruction exactly. This is not an assertion that the actual dynamical optical function equals this static model; it demonstrates why the common Bondi frame must be constructed first. A finite-radius analysis in Minkowski $u$ cannot justify the fourth derivative of the true radiation map.

## 5. RS-32D/E: stronger odd reflection criterion

**Theorem 4 (conditional fifth-order news separation).** Let $Y$ be a real Hilbert space of radiative waveforms in a common asymptotic rest frame, for example a bounded band projection of Bondi news. Assume global solutions exist and their news is $C^5$ in signed amplitude with uniform fifth derivative bound $K$, and known Taylor coefficients through cubic; let

\[
 N_n(\epsilon)=\epsilon^2 B_n+\epsilon^3 A_n+\epsilon^4 C_n+R_n(\epsilon),
 \qquad \|R_n(\epsilon)\|\le C|\epsilon|^5,quad C=K/120 .
\]

Assume a nonzero floor $\inf_n\|A_n\|\ge a_*>0$ (for the RS-31 packet Taylor system this is a separate coefficient calculation; actual nonlinear identification remains a hypothesis). At fixed $\gamma$, compare $\epsilon$ and $-\epsilon$; equivalently compare opposite couplings with the same positive scalar amplitude and compatible initial data and frame. For $\epsilon>0$,

\[
 N_n(\epsilon)-N_n(-\epsilon)=2\epsilon^3 A_n+
                R_n(\epsilon)-R_n(-\epsilon),
\]
\[
 \|N_n(\epsilon)-N_n(-\epsilon)\|
        \ge 2\epsilon^3\|A_n\|-2C\epsilon^5.
\]

Thus $C\epsilon^2\le a_*/2$ implies a gap at least $a_*\epsilon^3$. At least one member has nonzero news with norm at least $a_*\epsilon^3/2$. More generally it suffices to bound the odd-part residual by $2C\epsilon^5$; existence of the entire fourth coefficient is unnecessary for this latter algebraic implication. The fourth-order term cancels exactly. This improves the RS-31 conditional $O(\epsilon^4)$ error without claiming a new nonlinear PDE estimate. Proof: the Banach Taylor integral remainder has the stated $K/5!$ bound; subtract and apply reverse triangle. The vector-space parity and remainder inequalities are in Lean. Uniformity of $K$ and matching $A_n$ in the actual nonlinear Bondi map remain decisive obligations.

A local $C^5$ result (Section 3) is insufficient for the theorem, as the two counterexamples demonstrate. One possible analytical route is to construct corrected optical coordinates, derive energy estimates for parameter-differentiated reduced Einstein equations, show decay of their renormalized radiative sources in a common frame, and match the cubic coefficient via the criterion of Section 4.

## 6. RS-32F: observational distinguishability is not waveform difference

Let $P$ be a bounded real orthogonal projection onto a specified measured band and nuisance complement in the same convention. Absorb $P$ into $A,B,C,R$ and write energy $E_\pm=\|N(\pm\epsilon)\|^2$ (fixed positive physical normalization omitted). If $\|B\|,\|A\|,\|C\|$ are uniformly bounded and $\|R\|\le C_0\epsilon^5$, expansion gives

\[
 E_+-E_-=4\epsilon^5\langle B,A\rangle+
                   4\epsilon^7\langle C,A\rangle+O(\epsilon^7).
\]

The remainder bound follows from $2\|P_\pm\|\|R_\pm\|+\|R_\pm\|^2$ with $P_\pm=\epsilon^2 B\pm\epsilon^3 A+\epsilon^4 C$, hence the entire error beyond the leading term is bounded by $K_E\epsilon^7$ for $0<\epsilon\le1$, where $K_E=4\|C\|\|A\|+4C_0(\|B\|+\|A\|+\|C\|)+2 C_0^2$ suffices. If $|\langle B,A\rangle|\ge b_*>0$, then $K_E\epsilon^2\le2b_*$ yields an energy difference at least $2b_*\epsilon^5$. No such overlap is asserted for the physical packet family.

Nonzero waveform difference alone does **not** imply different energy: take $B=0$, $R=C=0$, $A\ne0$, then $N_+=-N_-$ with equal power; even $B\perp A$ gives equal quadratic-plus-cubic energy. Band energy with a fixed asymptotic rest frame is invariant under pure supertranslations and spatial rotations for a whole rotationally invariant frequency band, not under arbitrary boosts [7]. A nuisance projection or detector response must be separately specified and need not be rotation invariant. With deterministic additive measurement-error radius $\sigma$, two template balls are disjoint if $\|PN_+-PN_-\|>2\sigma$. This is an exact norm-space sufficient condition, not an inferred detector sensitivity. The coupling sign with scalar-sign reversed yields the same geometry; thus unmatched conventional models can reproduce the recursive-labelled solution. Observational identification requires physically specified models, matching nuisance parameters, calibrated instruments and data. No detector data or astrophysical signature is claimed.

## 7. RS-32G: verification and reproducibility

The cumulative Lean module extends the RS-31 certificate with 31 new restricted theorems, including the exact rational remainder, quintic expansion and conformal residual coefficient, fixed-point norm estimates, relative-smallness obstruction, odd-amplitude cancellation and fifth-order norm margin in arbitrary real normed spaces, bounded linear operator transfer, optical-phase separation, equal-power counterexamples, and noise-ball exclusion. **Verification:** [canonical pinned Lean CI passed](https://github.com/ilakkmanoharan/mathlib4/actions/runs/51804571895), 31 new and 393 cumulative unique declaration axiom reports, no sorryAx or custom axioms. [Canonical review PR](https://github.com/ilakkmanoharan/mathlib4/pull/11). The continuum analytic implicit construction, hyperbolic PDE estimates, differentiated Bochner integral and optical/Bondi extraction are mathematical derivations in this text, not formally verified Einstein equations.

The accompanying standalone Python audit implements a scalar contraction benchmark using the same amplitude polynomial, checks the predicted fifth-order residual, tests the late-time concentration identity, the translated Gaussian overlap and the odd fifth-order waveform and band-energy margins. The scalar contraction benchmark replaces the Newton operator by a one-dimensional positive scalar multiplier, so it is not a solver of the Hamiltonian constraint. The Gaussian translations are synthetic, not numerical relativity or observations. With scalar multiplier 0.5 and inputs $(a,b,c,f)=(0.3,0.4,0.1,0.7)$ the coefficients are $(U,W,Z)=(0.35,0.05,0.4025)$ and the predicted fifth coefficient is 0.1205; the signed error divided by amplitude to the fifth power falls from 0.19759 at 0.1 to 0.12502 at 0.00625. All six residual bounds pass at 70-digit arithmetic. The escaping-source integrals reproduce the signed cubic values, and the synthetic energy-gap ratio approaches 2.56, matching $4\langle B,A\rangle$. These are reproducibility checks of the reductions, not evidence of actual gravitational-wave radiation.

## Conclusion

RS-32 supplies an actual analytic nonlinear constraint chart, uniform local amplitude differentiability, and concrete obstructions to commuting large-radius or infinite-time limits with amplitude differentiation. The central new conditional reduction is that the even quartic term cancels, so the odd radiation comparison needs a fifth-order remainder and admits a sharper error margin. The full interacting global spacetime, uniformly differentiable nonlinear radiation map, and measured distinguishability are not proved. The next gate is an absolute-small-data interacting stability estimate together with an optical-frame-corrected uniform integrable derivative budget or another equivalent nonlinear scattering estimate.

## References

1. I. Manoharan, Recursive Einstein–Scalar Cauchy Data, RS-31 (2026), AI-assisted working preprint. [DOI 10.5281/zenodo.25631843](https://doi.org/10.5281/zenodo.25631843).
2. P. G. LeFloch and Y. Ma, *Nonlinear stability of self-gravitating massive fields*, arXiv:1712.10045, Definition 2.6, Theorem 2.7. <https://arxiv.org/abs/1712.10045>
3. A. D. Ionescu and B. Pausader, *The Einstein–Klein–Gordon coupled system: global stability of the Minkowski solution*. <https://arxiv.org/abs/1911.10652>
4. Y. Choquet-Bruhat, *Introduction to General Relativity, Black Holes, and Cosmology*, Oxford, 2015, Ch. VIII, local Cauchy theory. [Oxford chapter](https://academic.oup.com/book/56195/chapter/443488559).
5. D. Baskin and A. Sá Barreto, *Radiation fields for semilinear wave equations*, linear energy radiation map, Sec. 2. [Paper](https://www.math.purdue.edu/~sabarre/Papers/rfslw.pdf).
6. H. Lindblad, *On the asymptotic behavior of solutions to the Einstein vacuum equations in wave coordinates*, arXiv:1606.01591, Sec. 4. <https://arxiv.org/abs/1606.01591>
7. A. Strominger and A. Zhiboedov, *Gravitational memory, BMS supertranslations and soft theorems*. <https://arxiv.org/abs/1411.5745>
