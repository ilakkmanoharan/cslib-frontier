# Analytical reductions

## 2. Two overlapping blocks

For parent $B$ with fixed exterior let $A_1,A_2$ cover $B$. In its conditional Hilbert space set $P_i f=\mathbb E[f\mid B\setminus A_i]$, orthogonal projections. Restrict to centered functions and let $r=\|P_1P_2\|\in[0,1]$. This equals maximum absolute centered correlation of unit functions in the two ranges, by the characterization of projection norm. For $S=P_1+P_2$,
$$\|Sf\|^2\le(1+r)(\|P_1f\|^2+\|P_2f\|^2)=(1+r)\langle f,Sf\rangle.$$
The cross term is bounded by $2|\langle P_1f,P_2f\rangle|\le r(\|P_1f\|^2+\|P_2f\|^2)$. Cauchy–Schwarz gives $\|Sf\|\le(1+r)\|f\|$ (including zero). Hence
$$(1-r)\operatorname{Var}(f)\le
\mathbb E\operatorname{Var}(f\mid B\setminus A_1)+\mathbb E\operatorname{Var}(f\mid B\setminus A_2).$$
The two-block loss is $(1-r)^{-1}$ for $r<1$; no independence is assumed.

## 3. Multiscale recursion

Define $\mathcal D_B(f)=\mathbb E_\nu\operatorname{Var}(f\mid B^c)$. Condition on $B^c$, assume the bound $r_B$ uniformly (essentially) over boundary, and average:
$$\mathcal D_B\le(1-r_B)^{-1}(\mathcal D_{A_1}+\mathcal D_{A_2}).$$
Iterate along a finite covering tree, allowing repeated block labels. If root is the full variable set,
$$\operatorname{Var}_\nu(f)\le\sum_{\ell\text{ leaf}}\left(\prod_{B\text{ ancestor of }\ell}(1-r_B)^{-1}\right)\mathcal D_\ell(f).$$
Suppose each level $j$ has $r_B\le r_j\le r_*<1$ and $\sum_j r_j\le R$. Since $-\log(1-r)\le r/(1-r_*)$, the products are bounded by $e^{R/(1-r_*)}$. If each leaf label appears at most $M$ times and the terminal inequality $\sum_{\ell\text{ distinct}}\mathcal D_\ell\le K\mathcal B$ holds for a nonnegative form $\mathcal B$, then
$$\operatorname{Var}_\nu(f)\le MK e^{R/(1-r_*)}\mathcal B(f).$$
Exact overlap accounting is required. Random covers also work if path weights and leaf loads are bounded after averaging; linearity gives the same integrated inequality. For physical time $\tau$, separately assume a variance-preserving correspondence between the neutral transfer functions $g$ and Gibbs observables $f$, and $\langle g,(I-P^b)g\rangle_\pi\ge k\mathcal B(f)$ for $b=\lceil\tau/a\rceil$. Then physical gap is at least $k/[MK e^{R/(1-r_*)}]$. The correspondence and comparison are indispensable, not automatic. Alternatively run the projection estimate directly under the ground-state measure, controlling its conditional laws.

## 4. Influence certificate and counterexample

For exteriors $X,Y$ in the two projection ranges under the parent conditional law, suppose $d\nu_{XY}=q\,d(\nu_X\otimes\nu_Y)$. Mean-zero unit $u(X),v(Y)$ have correlation $\int uv(q-1)d(\nu_X\otimes\nu_Y)$. Cauchy–Schwarz gives
$$r\le\min\{1,\|q-1\|_2\}.$$
Summable conditional chi-square square roots uniform over boundaries and scales therefore suffice; this is a strong conditional criterion, not a weak-coupling assertion.

Actual Wilson conditional laws factorize across parts with no common plaquette after fixing all separator links, because their exponential terms and Haar factors split. Independence need not persist after integrating the separator. For unbiased sign $S$, let sign bits $X,Y$ be conditionally independent given $S$, with $\Pr(X=S)=\Pr(Y=S)=1-\epsilon$. Then $\mathbb E[XY]=(1-2\epsilon)^2\to1$ despite full support for $0<\epsilon<1/2$. Thus local conditional independence is not uniform mixing. Strong-coupling Dobrushin bounds cannot be extended to large $\beta$ merely by extrapolation.

## 5. Reproducibility and next steps

Lean checks discrete aggregation and scaled comparison only. Exact rational tests check the covariance counterexample, recursion products and multiplicity. Choose physical separator thickness; prove conditional maximal-correlation estimates or energy-weighted replacements for gauge-invariant observables, track overlap and boundary effects, and derive physical transfer/Gibbs comparison uniformly along $\beta(a)$. These actual Wilson inputs remain open.
