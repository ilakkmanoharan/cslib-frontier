# Mathematical reductions

## 1. Research questions

D3.1: Is uniform overlap essential? D3.2: Can a family of short or low-congestion charge-transport cycles prove uniform coercivity directly on the stationary edge form? D3.3: Can the bound cover every character without assuming a neutral estimate?

## 2. Exact phase-holonomy comparison (D3-P)

For character $\chi$ define
$$D_\chi(F)=\tfrac12\sum_{u,v,r} w(u,v,r)|F(u)-\chi(r)F(v)|^2.$$
All sums are finite. Fix $z$ with $\chi(z)\ne1$. For each $u$ with positive $\bar\pi(u)$, choose a finite probability distribution $\nu_u$ on cycles of directed labeled edges $e_i=(u_{i-1},u_i,r_i)$ with $u_0=u_\ell=u$ and $r_1\cdots r_\ell=z$. Each traversed edge must have positive $w$. Define $n_e(\gamma)$ as its number of occurrences and
$$C=\max_{e:w(e)>0}\frac{1}{w(e)}\sum_u\bar\pi(u)\,E_{\nu_u}[\ell(\gamma)n_e(\gamma)].$$
**Theorem.** If $C$ is finite and positive, then
$$D_\chi(F)\ge\frac{|1-\chi(z)|^2}{2C}\|F\|^2_{L^2(\bar\pi)}.$$

**Proof.** Let $s_i=r_1\cdots r_i$, $s_0=1$. Telescoping the successive phased differences gives
$$\sum_{i=1}^\ell\chi(s_{i-1})[F(u_{i-1})-\chi(r_i)F(u_i)]=(1-\chi(z))F(u).$$
The phases have unit modulus. Cauchy-Schwarz bounds the squared left side by $\ell\sum_i|F(u_{i-1})-\chi(r_i)F(u_i)|^2$. Average by $\nu_u$ and then $\bar\pi(u)$. Group by directed edge, including all repeated occurrences. By definition of $C$, the result is at most $2C D_\chi(F)$. Divide by $2C$. No neutral Poincare assumption is used. For a fixed finite center, pick a separating $z$ for each nontrivial character and take the finite minimum of the resulting constants. This argument permits random paths and does not require two competing increments on any individual edge.

## 3. A second route: Fourier domination (D3-F)

Write $K_0(u,v)=\sum_r w(u,v,r)/\bar\pi(u)$ and $K_\chi(u,v)=\sum_r w(u,v,r)\chi(r)/\bar\pi(u)$. Let $T(u,v)=|K_\chi(u,v)|$. Reversibility implies $\bar\pi(u)T(u,v)=\bar\pi(v)T(v,u)$. If the row sums of $T$ are at most $1-\kappa$ for $\kappa>0$, Cauchy-Schwarz yields
$$\|K_\chi F\|^2\le (1-\kappa)\sum_{u,v}\bar\pi(u)T(u,v)|F(v)|^2\le(1-\kappa)^2\|F\|^2.$$
Thus $D_\chi\ge\kappa\|F\|^2$. The uniform cancellation requirement is local to each conditioned endpoint pair; it is sufficient, not necessary.

## 4. Falsification and examples

In the C2-O product chain, uniform charged coercivity follows exactly from its character spectrum while terminal all-coordinate overlap collapses. This proves that a direct sector estimate may succeed without global affinity. For a quotient with one orbit, a two-step cycle carrying nontrivial phase has a positive comparison if the edge weights are positive. In a family where weights of all charge-carrying edges vanish, the congestion bound may diverge; fixed-cutoff connectivity does not resolve the problem.

## 5. Wilson obligation

Construct the actual cycles or row-cancellation estimate for the physical-time compressed Wilson edge law and prove uniformly bounded congestion in scale and volume, without paths that traverse an increasing number of exceptionally rare gauge configurations. The paths above are on the quotient with known relative increments, not freely invented physical transitions. Where no uniform global charge statistic exists, the physical observable sector must be justified directly; nontrivial-center estimates alone leave neutral modes and groups with trivial center untreated.

