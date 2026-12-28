# Analytical reductions

## 2. Conditional Haar variance

For link $e$ in $p$, condition on all other links. Density relative to Haar is proportional to $\exp(\beta\sum_{q\ni e}s(U_q))$. Six geometric plaquettes touch the link; each term lies in $[-1,1]$, so normalized density is at least $e^{-12\beta}$. Given other links, $U_p$ is a left/right translate of the link or its inverse and Haar is invariant. For real $t$,
$$\int (B_p-t)^2d\nu(U_e\mid U_{e^c})\ge e^{-12\beta}\int(1-s(g)-t)^2dg.$$
Taking infimum over $t$ and using total variance gives
$$v_{a,V}=\operatorname{Var}(B_p)\ge e^{-12\beta}\sigma_G^2>0.$$
This passes to spatial plaquette marginals of increasing periodic Euclidean time at fixed spatial cutoff when the ground-state transfer limit identifies those marginals, by bounded continuity of the plaquette and square. It is not uniform as $\beta\to\infty$. Center and normalize under the spatial ground marginal: $F=(B_p-\mathbb E B_p)/\sqrt v$, a physical mean-zero unit vector. For $k\ge2$,
$$\mathbb E|F|^k\le2^{k-2}v^{1-k/2}\le2^{k-2}(e^{-12\beta}\sigma_G^2)^{1-k/2}.$$
This deteriorates for $k>2$. Point normalization is not a continuum renormalization or uniform-integrability proof. A candidate smeared field needs consistent smearing, normalization, covariance and suitable test seminorm bounds.

## 3. Spectral nonvanishing

Let $P_a$ be the positive self-adjoint ground transfer, $F_a$ a centered physical unit vector. The spectral theorem gives $C_a(n)=\langle F_a,P_a^nF_a\rangle=\int_{[0,1]}\lambda^n d\eta_a(\lambda)$ for probability $\eta_a$. Nonnegative, nonincreasing, and log-convex by Cauchy–Schwarz, $C_a(n)^2\le C_a(n-1)C_a(n+1)$ for $n\ge1$. If for $n_a=\lceil\tau/a\rceil$ one proves $C_a(n_a)\ge c>0$, then for $m\ge n_a$, Jensen on $x^{m/n_a}$ gives $C_a(m)\ge C_a(n_a)^{m/n_a}\ge c^{m/n_a}$. For smaller $m$, monotonicity gives at least $c$. Thus for $m_a=\lceil t/a\rceil$, fixed $t>0$,
$$\liminf C_a(m_a)\ge c^{\max(1,t/\tau)}.$$
A witness prevents total disappearance of the normalized mode. Mass gap instead requires uniform upper decay of all centered modes; the witness does not prove it.

## 4. Persistence of connected correlation

Suppose real smeared variables $(X_a,Y_a)$ at separated physical tests converge jointly in distribution and $\sup_a\mathbb E(|X_a|^{2+\eta}+|Y_a|^{2+\eta})<\infty$ for some $\eta>0$. Hölder gives uniform $(1+\eta/2)$ moment of $X_aY_a$. Products and each variable are uniformly integrable. Bounded continuous truncation, weak convergence, and removal of truncations show convergence of $\mathbb E X_a$, $\mathbb E Y_a$, and $\mathbb E X_aY_a$ to the corresponding limit moments (limit integrability follows by bounded truncation as well). A uniform positive lower bound on connected covariance then passes to the limit. For complex tests use real/imaginary parts. This is a finite-test criterion, not joint compactness of all fields.

Counterexample: $Z_n=\sqrt n$ or $-\sqrt n$ each with probability $1/(2n)$, zero otherwise. Mean zero and variance one, $Z_n\Rightarrow0$, yet $\mathbb E|Z_n|^{2+\eta}=n^{\eta/2}$. Identical copies have covariance one at every cutoff and zero in the limit. Uniform second moments alone do not suffice.

## 5. Reproducibility and next steps

Exact rational tests check Jensen at integer ratios and rare-event moments; Lean checks discrete moment and error budgets only. Construct gauge-invariant smeared operators with justified counterterms; prove fixed-time positive spectral witness, uniform test seminorm and higher moments, consistent tightness and nontrivial continuum correlation. No such actual continuum field is constructed here.
