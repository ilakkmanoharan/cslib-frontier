# Mathematical reductions

## 1. Reconstruction contract

Assume a nontrivial Euclidean theory satisfying a specified rigorous Osterwalder-Schrader axiom set sufficient for reconstruction, including the requisite distribution regularity/growth, Euclidean invariance, reflection positivity, symmetry/locality, and clustering or other hypotheses for the desired vacuum properties. Assume the resulting positive Hamiltonian $H$, unique vacuum $\Omega$, strongly continuous time translation $e^{-tH}$ and local gauge-invariant field algebra satisfy the required axiomatic quantum field theory on $\mathbb R^4$. These are not consequences of finite Gram positivity alone. The relation of local operators with renormalized gauge-invariant curvature polynomials and expected short-distance properties must also be established.

## 2. Dense-core spectral transfer (55-T)

Let $H_n\ge0$ and normalized vacua $\Omega_n$ be finite-cutoff physical Hamiltonians and let $t_n\to\tau>0$. Suppose for all centered $v_n$,
$$\langle v_n,e^{-t_nH_n}v_n\rangle\le q\|v_n\|^2,\quad 0<q<1.$$
Assume a dense centered test core $\mathcal C\subset\Omega^\perp$ has approximate vectors $v_n$ whose norm, vacuum components and time-$t_n$ quadratic forms converge consistently. Center using the finite vacua (the convergent vacuum inner products ensure the norm and form limits). For every $v\in\mathcal C$ take the limit and obtain
$$\langle v,e^{-\tau H}v\rangle\le q\|v\|^2.$$
The semigroup is bounded, so density extends the inequality to the full orthogonal complement. By the spectral theorem, for any $0<\epsilon<-\tau^{-1}\log q$, the spectral projection onto energies below $-\tau^{-1}\log q-\epsilon$ on the centered space must vanish: a nonzero vector there would have form at least $q e^{\tau\epsilon}\|v\|^2$, contradiction. Therefore
$$\operatorname{spec}(H|_{\Omega^\perp})\subset[-\tau^{-1}\log q,\infty).$$
With the positive nontriviality witness from 54-N, the centered spectrum is not empty and contains finite-energy spectral mass. In fact, if normalized positive-time autocorrelation is $\ge r>0$, then there must be spectral mass below any $R>-t^{-1}\log r$; this shows the physical mass is finite as well as bounded below when all hypotheses hold.

## 3. Link to L5F and new reductions

Assuming the predecessor's finite-cutoff comparison $g_b\ge\theta B_b$ with uniform $\theta>0$, the neutral estimate of E3-C and the direct charged comparison of D3-P or D3-F give a uniform $B_b\ge B>0$ if they control the complete physical compressed space, not merely selected labels. Thus $q=1-\theta B$ is a physical-time contraction independent of $a,V$. L5F's $B_1(a,V)\ge \theta Ba/(2\tau)$ remains conditional. If the gauge group has trivial center, the full neutral estimate is required. Different groups may have different strictly positive constants.

A uniform discrete-cutoff gap is not even well-defined in physical units without the time calibration. For instance $P_a$ with centered eigenvalue $1-a^2$ has finite strict gap $a^2$, but for $a=1/N$ and duration $t=1$ the factor $(1-1/N^2)^N\ge1-1/N\to1$. Contrast $1-ca$ with $c>0$, whose duration-one contraction tends to $e^{-c}$. Finite-cutoff positivity and a strict gap alone are insufficient.

## 4. Independent obstacles and next gate

Even if 55-T is applied, the hard existence theorem must establish a relativistic, local, nontrivial theory with the physical gauge dynamics, not simply a gapped abstract Markov model. In particular 54-C requires scale-uniform renormalized correlator bounds and a compatible infinite-volume limit, 54-N requires a nonzero physical vector with finite energy, and the full reconstruction assumptions must be verified. A positive gap for unrelated finite models or a finite-dimensional synthetic semigroup does not solve the Clay problem. This is an explicit conditional implication, not a claim of independent mathematical acceptance.

