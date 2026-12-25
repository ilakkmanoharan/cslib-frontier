# GFG-10P-R7-D5: Depth-normalized adaptive pressure packing and local residence time

Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), LemmaPilot / FractalDynamicsAtlas, 2026-12-25 CT. AI-assisted working research, not peer reviewed. **Universal adaptive pressure-packing violation remains open.** This note proves restricted new consequences of the previously certified R7-D operator, rather than assuming the sought arithmetic bridge.

## 1. Setup and hypotheses

Use the positive-preserving residue-affine map T(mq+r)=a_r q+b_r, a_r>0, m>=2. For a realized finite word w, denote its exact arithmetic cylinder modulus by M_w, its positive multiplicative coefficient by G_w, and its endpoint spacing by E_w=G_w M_w>=1. Fix the previously certified block length b, integer q>0, rational 0<sigma<1 and 0<rho<1. The R7-D premise is the conditional block inequality
$$
\sum_{u:\,u\text{ extends }w\text{ by }b}
\frac{M_w}{M_u}\left(\frac{G_u}{G_w}\right)^{1/q}
\left(\frac{M_u}{M_w}\right)^\sigma\le\rho.
$$
All statements below depending on this inequality are conditional on a valid certificate. R7-D computed such certificates for 60 reconstructed maps and the shortcut Collatz map. Catalogue provenance and the operator's full analytical formalization remain subject to independent review.

## 2. Depth-normalized stopped frontier (D5A)

For block depth h=|w|/b define L(w)=rho^(-h) G_w^(1/q) M_w^(sigma-1). Multiplying the premise by L(w)/rho shows that the sum of L over its block children is at most L(w). If a node is terminal, hold its weight fixed instead of refining it. Finite induction, starting at root weight 1, gives
$$
\boxed{\sum_{w\in\mathcal T_N}\rho^{-|w|/b}G_w^{1/q}M_w^{\sigma-1}\le1.}
$$
Here T_N is the prefix frontier at the first block boundary with M_w>=N, N>=2. It is finite: at depth h the individual normalized weight is <=1, so E_w>=1 yields M_w^(1+1/q-sigma)>=rho^(-h). Since 1+1/q-sigma<=2, take k=ceil(1/(1-rho)), d=ceil(log_2 N). The elementary Bernoulli inequality gives rho^(-k)>=(1+k(1-rho)/rho)>=2, hence every word stops by H_N=2bkd steps. This is a conservative exact integer horizon, not an empirical stopping cutoff. Each terminal modulus lies in [N,m^b N). The recurrence and bound use no random-orbit assumption.

## 3. Translated interval and stronger exponent (D5B)

Let I=[A,A+N-1] with A>=1. Any two distinct integers in I differ by strictly less than N; therefore at most one can belong to any terminal cylinder. For an arbitrary set of distinct starts J in I, the associated terminal weights sum to at most 1. In particular, if each has gain G_w>=g>0 and depth h>=h0,
$$
\boxed{|J|\le \rho^{h_0}(m^bN)^{1-\sigma}g^{-1/q}.}
$$
The bound is spatially translation invariant: N is interval cardinality, not the maximum start. It retains depth information absent from the previous unnormalized bound. Every terminal word satisfies m^(bh)>=M_w>=N; thus rho^h<=N^(-delta) for delta=-ln(rho)/(b ln m). A smaller rational improvement suffices:
$$
\xi=\frac{1-\rho}{b\lceil\log_2m\rceil} >0,
\qquad s=\sigma+\xi.
$$
Indeed -ln(rho)>=1-rho and ln m<=ceil(log_2 m), so xi<=delta. Hence
$$
\boxed{|J|\le (m^b)^{1-\sigma}g^{-1/q}N^{1-s}.}
$$
This is not an optimized new operator, but a strict salvage of contraction slack from the existing exact certificate. For the 60 reconstructed maps the rational s are strictly larger than their R7-D sigma, all s<1; minimum s is approximately 0.0043172891249166475. Shortcut Collatz s is about 0.05001087300937986, ordinary direct s about 0.04423855235195270. The former marginally strengthens our previous internal shortcut exponent; not a claim of an improvement on the best published Collatz results. The prior shortcut-to-ordinary transfer must be independently accounted for.

## 4. Finite local residence theorem (D5C)

Write lambda_r=a_r/m and c_r=b_r-a_r*r/m. Put C=max_r max(0,c_r/lambda_r). On any segment of positive states staying above A, T(x)<=lambda_r*x*(1+C/A). Multiplying along a realized word of length t gives
$$
G_w\ge\frac{x_{i+t}}{x_i}(1+C/A)^{-t}.
$$
This finite inequality does **not** rely on the R6 global affine correction or on a divergent orbit. Suppose ell consecutive states are distinct and all belong to I. For each of the first max(ell-H_N,0) states the adaptive stop remains entirely in that segment, so G_w >= [A/(A+N-1)]*(1+C/A)^(-H_N). Applying the translated frontier bound gives
$$
\boxed{
\ell\le H_N+(m^b)^{1-\sigma}N^{1-s}
\left[\frac{A+N-1}{A}(1+C/A)^{H_N}\right]^{1/q}.}
$$
For translated relative bands A>=N-1, N>=2, this yields ell=O_T(N^(1-s)) uniformly in A and initial seed. The constants depend on the fixed map/certificate: H_N=O_T(log N), (A+N-1)/A<=2, and (1+C/A)^H_N<=exp(C H_N/A) stays bounded, while log N is absorbed by the positive power 1-s. This excludes arbitrarily long injective residence plateaus in narrow relative spatial bands, even far from the origin. Equivalently each such segment must have span at least order ell^(1/(1-s)) (with constants). It does not exclude rapidly escaping or highly oscillatory itineraries. The same argument counts nonconsecutive distinct starts with complete adaptive windows staying in the band, without counting a terminal suffix.

## 5. Conditional global compression and obstruction (D5D)

For an injective orbit satisfying the prior R6 correction x_(i+L)/x_i<=K G_(i,L), use the proof of R7-D4 but substitute the strengthened exponent s. For eta in (0,min(1,qs)), count all states <=N with adaptive gains >=N^(-eta) by the translated bound; other endpoints are <=K N^(1-eta). At each fixed stopping time the endpoint map is injective; there are at most H_N possible times. This gives V(N)<=C_0 N^(1-s+eta/q)+H_N V(floor(K N^(1-eta))). Strong induction as in R7-D4 yields V(N)=O_{n,epsilon}(N^(1-s+epsilon)). Future minima and bounded future-drawdown starts satisfy the stronger O_n(D^(1/q) N^(1-s)) count. All global conclusions retain the R6 analytical premise.

**Why D5 is not proved:** all inequalities are upper bounds on realized starts. A universal violation would require a lower bound of incompatible size: for some A,N,g,h0, more than rho^h0 (m^b N)^(1-sigma) g^(-1/q) distinct starts in [A,A+N-1] with those depth/gain properties (or a two-sided centered packing violation). Injectivity and supercritical growth alone do not give such a lower bound. For example, a synthetic sequence 2^i has bounded one-step growth but only O(log(N+1)) points in any interval of size N and cannot violate a power-law count merely on that basis; it is not asserted to realize any of the certified residue systems. The arithmetic admissibility requirement, not sparse abstract growth alone, must be used. A sufficiently sparse hypothetical orbit remains compatible with the density restrictions. D5E (unrestricted force of a forbidden overlap), R7-E (irregular supercritical pressure exclusion), R7-F (full Lean formalization), and unrestricted competing cycle exclusion are open.

## 6. Reproducible finite work

Run from experiments: python3 gfg10pr7d5.py and compare to gfg10pr7d5_evidence.json; python3 -m unittest -v test_gfg10pr7d5.py. The audit derives rational exponent improvements from R7-D evidence, tests translated intervals at origins 1, 1000037, 1000000000019 and cardinalities 2,7,19, verifies uniqueness, uniform horizon, local correction and outward-rounded rational normalized weight bounds. Across the 60 reconstructed maps the audit checked 540 translated intervals and 5,040 terminal words; shortcut Collatz adds 9 intervals and 84 terminal words. All checks passed. Four independent regression tests exercise slack arithmetic, complete small shortcut frontiers on translated periods, exact one-step affine upper bounds, and horizon/no-collision. The Lean source GFG10PR7D5.lean contains four supporting natural-number declarations; kernel status must be taken from actual CI, not inferred from source. No full measure, exponent, logarithmic, or recurrence proof is kernel-verified by these helpers.

References: GFG10PR.md (R6), GFG10PR7D.md, https://doi.org/10.5281/zenodo.25630113; review PR https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40. No complete Collatz proof, no general universe geometry claim.
