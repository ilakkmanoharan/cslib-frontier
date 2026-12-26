# GFG-10P-R7-D5E-R: Arithmetic pressure separation, coefficient-to-descent transfer, and pointwise record packing

Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), LemmaPilot / FractalDynamicsAtlas, 25 December 2026 CT. AI-assisted research preprint, not peer reviewed. **Universal near-neutral cycle exclusion and universal forced packing violation remain open.** This note proves restricted analytic and arithmetic implications, strengthens finite certificates, and identifies the missing universal record-gap bound.

## 1. Two-sided endpoint correction (R-A)

Use the residue-affine map T(mq+r)=a_r q+b_r, a_r>0, preserving positive integers. Put lambda_r=a_r/m, c_r=b_r-a_r r/m, d_r=c_r/lambda_r. For a realized update x to y we have the two exact identities
$$
y=\lambda_r x+c_r,\qquad
\frac{y}{\lambda_r x}=1+\frac{d_r}{x}=\frac{1}{1-c_r/y}.
$$
Suppose both x,y>=A>0. For d_r>=0 the logarithm of the correction is nonnegative and at most d_r/A; if c_r<A it is also at most c_r/(A-c_r). For d_r<0 it is nonpositive and its magnitude is at most |c_r|/A and, when |d_r|<A, at most |d_r|/(A-|d_r|). These follow by integrating the derivative of log on the relevant interval. Take the better valid bound in each residue. This is important when a_r/m is very small: a large input-normalized correction can correspond to a small endpoint-normalized correction.

Let C*=max_r min(|d_r|,|c_r|). If the complete length-L segment stays at least A>=2C*, then choosing the smaller correction at each step yields
$$
\left|\log(x_L/x_0)-\log G_w\right|\le 2C_*L/A.
$$
This finite bound requires no moment premise, divergence or distinctness. If using the D5E uniform reciprocal estimate sum_{x in S} 1/x<=K1 A^(-delta) for a primitive cycle or injective tail above A, each state can be charged at most twice (one input and one endpoint occurrence per distinct segment). Thus for a segment of length at most one primitive period, or any injective tail segment,
$$
\left|\log(x_L/x_0)-\log G_w\right|\le 4C_*K_1A^{-\delta}.
$$
One may also use the previous all-input or all-endpoint charge alone, with the corresponding max norm and factor 2. The D5E reciprocal estimate remains conditional on the previously certified adaptive packing premise. The local two-sided estimate does not.

## 2. Diophantine pressure separation and ordering (R-B)

Write the slope product using fixed positive rational generators gamma_j and integer exponents b_j satisfying |b_j|<=E L. One possible choice is the distinct numerator ratios a/a0 and a0/m, with E=1: the exponent on a0/m is L and the others are occurrence counts. Another is the prime-exponent representation, using a finite prime set and maximum absolute valuation per step E. Remove generators equal to 1. Let t be their number, h_j an integer at least max(logarithmic height of gamma_j, |log gamma_j|, 0.16). For rational gamma_j the logarithmic height is log max(numerator,denominator), so the bit length of that maximum suffices.

By the explicit bound for nonzero products of algebraic numbers minus one deduced from Matveev's logarithmic-form theorem [1,2], with field degree 1, an integer conservative exponent is
$$
H=2\cdot30^{t+3}t^5\prod_{j=1}^t h_j.
$$
For every realized non-neutral word of positive length L, taking B=E L>=1 gives
$$
|G_w-1|\ge e^{-H}(EL)^{-H},\qquad
|\log G_w|\ge \tfrac12 e^{-H}(EL)^{-H}.
$$
If some exponents vanish, apply the bound to the nonzero-exponent subset; the chosen H dominates its constant. The second inequality uses log(1+v)>=v/2 for 0<=v<=1, log 2>=1/2 for v>=1, and -log(1-v)>=v for 0<=v<1.

Combining R-A and R-B proves **arithmetic window-order rigidity**: if C*>0, A>=2C*, and
$$
A>4C_*e^H E^H L^{H+1},
$$
then a non-neutral word of length L has endpoint above its start exactly when G_w>1, and below exactly when G_w<1. This is an ordinary mathematical consequence of the cited real-logarithm theorem, not a Lean formalization of Matveev. If C*=0, the order is exact without a size restriction. Neutral words are not covered by the order comparison. In particular every future-minimum state of a hypothetical injective orbit, sufficiently large relative to the horizon, must survive all coefficient tests of lengths at most a constant times its size raised to 1/(H+1). The exponent is positive but very small: the conservative integer H for shortcut Collatz is 6,220,800,000.

For any primitive cycle the full cycle word is square-admissible. The earlier R7-A denominator-pressure theorem under the certified fractional moment premise gives G_w^b<=d^{qb}rho^{qL}, d the reduced denominator of G_w. If G_w=1, then d=1, impossible since rho<1. Thus neutral products are excluded for cycles in all 60 certified reconstructed maps and shortcut Collatz, not merely the all-unit/nonnegative-correction subclass. This conclusion is conditional on that premise. Combining non-neutrality with window order gives an explicit polynomial upper bound on the cycle minimum A in terms of period p (when C*>0):
$$
A\le\max(2C_*,4C_*e^HE^H p^{H+1}).
$$
In the C*=0 case the cycle must have G_w=1, contradicting the moment premise. The power-law bound is effective but conservative; it does not bound p independently of A. The earlier D5E uniform total-pressure estimate also yields a polynomial lower bound on p as a function of A, with larger map-dependent constants. These are necessary restrictions, not global exclusions.

## 3. Pointwise arithmetic lower packing and forced large gaps (R-C)

Let a hypothetical injective positive-integer orbit have future-minimum states z_0<z_1<..., defined recursively by taking the least state of the forward tail strictly after the time of the preceding minimum. Such minima exist uniquely, occur at increasing times, and tend to infinity: positive integers are well ordered and injectivity gives only finitely many states in each bounded interval. Each z_{i+1}<=T(z_i), since the latter is among the eligible future states. For any fixed tail floor A and J>=max(2,max_r lambda_r(1+C/A)), where C=max|d_r|, we obtain z_{i+1}<=J z_i. Consequently every spatial interval [U,V] beyond the first future minimum has k future minima satisfying
$$
k>\frac{\log(V/U)}{\log J}-1
$$
when V>U. Indeed choose the last minimum strictly below U and the first strictly greater than V; the k+1 steps between them have ratios at most J. This lower bound is pointwise, not a natural-density average.

A stronger **gap-dependent arithmetic lower packing bound** follows from the same complete bracket. Let D(U,V) be the largest of those k+1 positive integer differences. Their sum is strictly greater than V-U, so
$$
\boxed{k>\frac{V-U}{D(U,V)}-1.}
$$
There is no generic assumption about independent visits. This is a lower count for realized orbit states with an exactly defined arithmetic gap.

To link it to high adaptive pressure, take [U,V]=[B,2B], with N=B+1, for sufficiently large B. At every future minimum z in this interval the entire future stays above z. Its adaptive stop length is at most D0 log N by D5A, with D0 a map constant. Since any fixed power of log N is eventually smaller than B, R-B applies to the whole stop word (using A=z). If its slope were strictly less than 1 it would force a descent, impossible. Hence every such point has adaptive gain >=1, including a possible neutral word. The D5B packing premise gives the upper count k<=K0 N^(1-s), where s>0 is the prior strengthened exponent. Combining gives
$$
\boxed{D(B,2B)>\frac{B}{1+K_0(B+1)^{1-s}}.}
$$
Thus some bracket gap at every sufficiently large dyadic scale has size at least a constant times B^s. Any proposed divergent orbit whose complete bracketing gaps are uniformly O(B^gamma) with gamma<s, or o(B^s), is excluded. The conclusion is conditional on the certified adaptive pressure premise but pointwise in the actual orbit. This is a new restricted lower-packing/upper-packing contradiction. It cannot exclude an orbit with larger gaps, possibly much larger than B^s. The logarithmic lower count alone is compatible with the sublinear upper count. The missing universal result is an arithmetic upper bound on actual record gaps sufficiently strong to contradict this inequality, or a different lower-packing mechanism.

## 4. Exact transfer of the earlier 10-billion coefficient sieve (R-D)

Use shortcut Collatz T(x)=x/2 for even x and (3x+1)/2 for odd x. For a word of length p and o odd steps, G=3^o/2^p. If all inputs remain at least A, then
$$
\frac{x_p}{x_0}\le\frac{3^o}{2^p}\left(1+\frac{1}{3A}\right)^o.
$$
No distinctness or periodicity assumption is needed. For each 1<=p<=447, let o_max be the largest integer o with 3^o<2^p. At A=27,114 the following strict integer inequality was independently replayed for every such p:
$$
3^{o_{\max}}(3A+1)^{o_{\max}}<2^p(3A)^{o_{\max}}.
$$
The expression on the left relative to the denominator increases with o, so this covers all contracting words of these lengths. If any seed n>=27,114 has a prefix coefficient failure by step 447, it must also have experienced a genuine descent by that step: otherwise all inputs are at least n, and the displayed product inequality forces the endpoint below n.

The Phase IX exact residue sieve was replayed: a complete 2^20 residue partition covers every positive seed through 10 billion, with 9,739,379,888 excluded by the initial coefficient prefix, 260,620,112 candidates checked, 3,741,585,688 post-prefix updates, no unresolved at horizon 512 and maximum surviving horizon 446. The 513-entry integer odd-count table is independently checked for all positive entries by comparisons of 2^p and powers of 3. Together with the previous direct shortcut scan through 300 million, the transfer and strong induction establish target entry for **every positive seed through 10,000,000,000**. This is a new transfer of already-computed coefficient evidence to true rank exit; it is not a claim of improving the best published Collatz verification bounds. The scan and integer product comparisons are externally replayable arithmetic, not kernel proof of billions of computations.

## 5. Exact near-neutral period sieve (R-E)

For a hypothetical competing primitive shortcut cycle, its minimum A is now >10 billion. The exact identity for its full cycle gives, with 0<o<p,
$$
0<p\log2-o\log3
=\sum_{i:\,x_i\text{ odd}}\log(1+1/(3x_i))
\le o/(3A).
$$
For fixed p, the strongest candidate for passing this test is the largest o with 3^o<2^p, because the left side decreases and the right side increases as o increases. We bound log2 and log3 using rational atanh-series intervals with geometric remainder (64 terms after range reduction), rounded outward at scale 10^48. Each lower bound on the gap gives an integer upper bound on A by rational division, with no floating point comparisons. Sweep all p<=1,000,000: 999,989 possible periods excluded, first unresolved p=301,994 with o=190,537; every competing primitive shortcut period through 301,993 excluded. Eleven candidate periods remain in this finite sweep. Near-neutrality is only a necessary condition and none of these candidates is asserted to be a real cycle.

For a two-slope residue map with numerator values a<b, let o be the number of b occurrences in period p. Define B0=log(m/a), R0=log(b/a). The negative log-pressure is p B0-o R0. For A above the previously verified seed cutoff (10 million per reconstructed map), R-A gives signed per-occurrence intervals [l_a,u_a] and [l_b,u_b], taking the worst residue of the indicated group and using both the input and endpoint floor. Thus
$$
(p-o)l_a+o l_b\le p B_0-o R_0\le(p-o)u_a+o u_b.
$$
Exact interval arithmetic gives a conservative integer interval for o; an empty interval excludes that period. Use the same rational logarithm brackets, with binary range reduction for every argument. The sign of each coefficient in the two linear inequalities is handled explicitly. Across the 30 reconstructed maps with exactly two numerator values, the sweep p<=100,000 excludes 2,992,588 out of 3,000,000 map/period pairs. In particular Deleted Cells d=9 and d=10 each exclude every competing period through 100,000 in their declared clocks; other rows have individual finite restrictions. This is not a census of actual cycles or a claim of optimal historical bounds.

## 6. Checks, limitations, and next arithmetic target

The exact window audit samples 32 large seeds and 12 prefix lengths for each of 60 reconstructed rules plus shortcut: 23,424 exact product checks, including 2,370 strict-increase and 20,980 strict-decrease certificates; 74 neutral-slope cases do not assert pressure-order equivalence. The code records an integer Matveev constant per rule and exact finite period filters. Seven regression tests independently exercise log enclosures, exact odd-count comparisons, transfer, product-order bounds, endpoint signed bounds and the record-bracket count. The source GFG10PR7D5ER.lean contains five discrete supporting declarations; CI, not source text, determines kernel status. Neither Matveev's theorem nor the full analytical adaptive frontier is kernel-formalized here.

To reproduce: in experiments, compile gfg10pr7d5er_lift_sieve.cpp with C++17 -O3, run with argument 10000000000, compare gfg10pr7d5er_lift_evidence.json; run python3 gfg10pr7d5er.py and compare gfg10pr7d5er_evidence.json; run python3 -m unittest -v test_gfg10pr7d5er.py. Dependencies are prior catalogue and D5E evidence. 
**Open:** D5E-R unrestricted elimination of near-neutral products in realized non-target cycles, and pointwise arithmetic exclusion of the remaining large record gaps. The finite period candidates must satisfy the full fixed-point/residue word equation, not just pressure. A universal lower packing violation still requires a bound or contradiction beyond the gap-dependent inequality. The Collatz conjecture is not proved.

References: [1] E. M. Matveev, An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II, Izv. Math. 64 (2000), 1217–1269, https://doi.org/10.1070/IM2000v064n06ABEH000314. [2] Czech Mathematical Journal 70 (2020), Lemma 2.1, explicit product-minus-one form, https://dmlcz-proxy.ics.muni.cz/bitstream/handle/10338.dmlcz/148055/CzechMathJ_70-2020-1_17.pdf . Prior D5E preprint https://doi.org/10.5281/zenodo.25637508 ; review https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40 .
