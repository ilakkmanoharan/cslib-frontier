# Mathematical reductions

## 1. Research questions

C2.1: Can the center-blind seed and uniform gap force the complete twisted affinity to stay positive? C2.2: Can the actual effective conditional likelihoods be controlled in a weighted average rather than by an essential supremum? C2.3: Is global overlap necessary for charged coercivity?

## 2. Obstruction theorem (C2-O)

On $X_n=(\mathbb Z/2\mathbb Z)^n$ let $\pi$ be uniform and take independent flips of each coordinate with probability $p=1/5$. The transition on a coordinate has eigenvalues $1,3/5$. Tensor products of the functions $1$ and $(-1)^x$ diagonalize the full positive kernel; a nonempty subset of $k$ coordinates has eigenvalue $(3/5)^k$. Hence its centered spectral gap is exactly $2/5$ for every $n$.

Let $z=(1,\ldots,1)$ act by addition on states. Define pair law $w(x,y)=\pi(x)P(x,y)$ and terminal-twisted law $q(x,y)=w(x,y+z)$. Both have identical pushforwards to the pair of endpoint orbits under $z$, hence seed affinity one. In complete pair coordinates, relative increments are independent Bernoulli$(p)$ under $w$ and Bernoulli$(1-p)$ under $q$. Multiplication of the finite sums yields
$$A_n=\sum_{x,y}\sqrt{w(x,y)q(x,y)}=[2\sqrt{p(1-p)}]^n=(4/5)^n.$$
Thus $A_n\to0$ despite the uniform gap. All transition entries are positive, the global center action is free, and the operator commutes with it. Every charged function under the global flip is a linear combination of odd-degree characters and therefore itself has a gap at least $2/5$. Since $\min(w,q)\le\sqrt{wq}$ pointwise, matched overlap also tends to zero. This is a genuine obstruction to an abstract implication, not evidence that the same failure occurs for Wilson gauge theory.

## 3. Entropy-chain sufficient criterion (C2-R)

For positive finite nested projections $p_j,q_j$ of the actual pair laws, define $D_j=\sum_x p_j(x)\log[p_j(x)/q_j(x)]$. On a parent cell $x$, let $D_j^{\rm child}(x)$ be the relative entropy of conditional child laws. Directly expand the logarithm of the parent marginal times conditional likelihood; summing gives
$$D_{j+1}=D_j+\sum_x p_j(x)D_j^{\rm child}(x).$$
If the level-zero laws coincide then $D_0=0$. Write $L=\log(p_J/q_J)$. Jensen's inequality for the exponential gives
$$A_J=E_{p_J}e^{-L/2}\ge e^{-D_J/2}.$$
Consequently a uniform bound $\sum_j E_{p_j}D_j^{\rm child}\le K$ implies $A_J\ge e^{-K/2}$. The entropy weight is the current untwisted parent, unlike the midpoint budget in L5C1. This criterion is only sufficient; high entropy can coexist with positive affinity.

If a finite prefix has affinity $\eta>0$, then for remaining levels it suffices to control $\sum_j E_{\omega_j}(1-r_j)\le1-\delta$ using the exact midpoint factors of L5C1. The final lower bound is $\eta\delta$. Neither small marginal variances nor fixed-mesh positivity supplies the required tail bound. In particular in C2-O the per-coordinate entropy equals $(3/5)\log4$, which accumulates linearly despite uniformly gapped dynamics.

## 4. Actual Wilson estimate still required

The missing estimate is a bound on the conditional effective Wilson likelihoods after integrating unresolved links, with the complete final charge information. Either prove uniformly bounded cumulative conditional entropy along the chosen physical scales or prove a nonvanishing finite prefix and a strictly subunit midpoint loss on the remaining collective tail. A bound that grows with the number of revealed links is inadequate. The product counterexample motivates prioritizing D3's direct charged form rather than treating global affinity as logically necessary.

