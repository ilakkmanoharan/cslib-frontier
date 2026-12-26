# Arithmetic record excursions and exact near-neutral cycle lattice strips (GFG-10P-R7-D5E-R-F/G)

Ilakkuvaselvi Manoharan · Independent Researcher, Naperville, Illinois, USA · ORCID 0009-0008-8073-5416 · 25 December 2026. AI-assisted research preprint, not peer reviewed.

**Abstract.** We give a conditional joint record-gap/height obstruction for injective positive-integer itineraries, exact affine cylinder displacement constraints, and a Euclidean floor-sum sieve for near-neutral competing cycles. Numerical bounds are rigorous necessary conditions, not assertions of cycle existence. The universal record-gap upper bound, unrestricted competing-cycle exclusion, and full analytical Lean formalization remain open.

## 1. Assumptions and definitions

Use the reconstructed positive-integer residue-affine maps T(mq+r)=a_r q+b_r of the previous paper [1], with positive slopes lambda_r=a_r/m, intercepts c_r, and input correction d_r=c_r/lambda_r. Include shortcut Collatz separately. A realized word has slope product G. Assume the certified adaptive packing premises of [1], giving for an injective orbit a bound V(N)<=K N^beta on the number of visited positive states at most N, and a uniform reciprocal tail bound K1 A^(-delta), where beta<1 and delta=1-beta>0. These are conditional mathematical inputs, not new kernel proofs. Set C*=max_r min(|c_r|,|d_r|) and Q=4 C* K1. The two-sided correction estimate is valid above 2C*. For any nonneutral word of positive length L, the logarithmic-form separation from [1] gives |log G| >= (1/2) exp(-H)(E L)^(-H), for effective constants H,E.

Let z_i denote recursively defined future minima, which exist and tend to infinity by positivity and injectivity. D=D(B,2B) is the largest difference of consecutive future minima in the complete bracket from the last minimum below B to the first above 2B. Consider only bridges between successive minima both in [B,2B], with gap d_i=z_(i+1)-z_i, and length L_i in map steps. Distinct bridges have disjoint input time intervals. Let M be the largest state visited during these interior bridges (if none, set M=0). The interior width W=sum d_i is at least B-2D; if the right side is nonpositive this bound is vacuous.

## 2. Aggregate positive-pressure excursion charging (R-F1)

Write epsilon_i=log(z_(i+1)/z_i)-log G_i. All intervening states are at least B. Applying the two-sided correction of [1] to every step, each state pays at most twice, as input and endpoint. For B>=2C*,
$$
\sum_i |\epsilon_i|\leq Q B^{-\delta}.
$$
Call a bridge good when log G_i>0 and |epsilon_i|<=D/B. If log G_i<=0 then log(z_(i+1)/z_i)<=|epsilon_i|, and d_i<=z_(i+1) log(z_(i+1)/z_i)<=2B|epsilon_i|. If log G_i>0 but the error threshold fails, d_i<=D<B|epsilon_i|. These discarded classes are disjoint, hence their combined width is bounded by 2B times the *single* total error budget. The good width is at least (B-2D-2Q B^(1-delta))_+, with x_+=max(x,0). Since each gap is at most D, the number of good bridges is at least this expression divided by D.

For good bridges, log G_i<=log(1+d_i/z_i)+|epsilon_i|<=2D/B. Nonzero pressure separation then implies
$$
L_i\geq E^{-1}\left(\frac{e^{-H}B}{4D}\right)^{1/H}.
$$
The disjoint input intervals of all good bridges fit among the at most K M^beta orbit states up to M. Combining,
$$
K M^\beta\geq\frac{(B-2D-2QB^{1-\delta})_+}{D E}\left(\frac{e^{-H}B}{4D}\right)^{1/H}.
$$
This aggregate theorem improves a bound using the worst error independently on every excursion. It applies uniformly on the certified class, including signed and neutral branches. Neutral words are discarded by the same charge, not assumed impossible.

**Corollary.** Along unbounded scales satisfying D=O(B^gamma), 0<=gamma<1, and M=O(B^kappa), necessarily
$$
\kappa\beta\geq(1-\gamma)(1+1/H).
$$
Indeed the numerator in the preceding bound is at least B/2 for sufficiently large scales, and compare powers of B. In particular linearly confined excursions force gamma>=1-beta H/(H+1). With the admissible parameters beta=1-s+eta/q, choose eta/q<(1-s)/H; this threshold is strictly greater than the earlier packing exponent s. Thus simultaneous small gaps and bounded excursion height are excluded in a stronger region than by the earlier gap-only argument. If D=o(B), the inequality quantitatively lower-bounds M given D, or lower-bounds D given M. The constants may be enormous.

**Limitation.** This is not the conjectured universal upper bound on D. A sparse increasing sequence such as z_i=2^i, not asserted to be a realized orbit, already obeys a sublinear count bound and bounded successive ratios but has large gaps. Upper packing and bounded ratios alone cannot prove R-F. Remaining obligations require arithmetic constraints on actual excursions rather than a generic count argument.

## 3. Exact cylinder displacement and Collatz return structure (R-F2)

For a realized residue word with arithmetic cylinder modulus M_w, its exact endpoint step is E_w=G_w M_w, a positive integer. If x,y are corresponding starting and ending states, translate both by t along the cylinder: x'=x+M_w t and y'=y+E_w t, for admissible integer t. Consequently
$$
(y'-x')-(y-x)=(E_w-M_w)t.
$$
When G_w is nonneutral, each prescribed integer gap occurs for at most one t, and any interval of displacement width D admits at most 1+floor(D/|E_w-M_w|) translations. Neutral words have constant displacement; this argument makes no exclusion claim for them. This necessary restriction holds for every feasible cylinder, regardless of its position along an orbit.

For shortcut Collatz, any future minimum x>1 must satisfy x=3 mod 4: even x and x=1 mod 4 have descent within one and two steps respectively. For two successive future minima x<y, if the bridge is one step its gap is (x+1)/2. If longer, the last predecessor exceeds y by future-minimum minimality and injectivity, hence the last step must be even, with predecessor 2y. In particular every gap smaller than (x+1)/2 requires a peak at least 2y. These constraints supply exact local arithmetic, not a bound on every excursion height.

## 4. Euclidean lattice strip for competing cycles (R-G1)

For primitive shortcut cycles of period p, odd count o and minimum A, the exact multiplicative identity gives
$$
0<p\log 2-o\log 3\leq o/(3A).
$$
This is a strictly positive pressure gap because equality of powers of 2 and 3 is impossible for positive p. Use certified outward rational lower and upper brackets l2,u2,l3,u3 for the logarithms, scaled by S=10^48 (atanh series with geometric remainder, as in [1]). Every candidate lies in
$$
\frac{3A l_2}{3A u_3+S}p\leq o\leq\frac{u_2}{l_3}p.
$$
For closed strip slopes a<=b the number of lattice pairs with 1<=p<=P is exactly
$$
P+\sum_{p=1}^{P}\lfloor bp\rfloor+\sum_{p=1}^{P}\lfloor-ap\rfloor.
$$
An affine-offset version replaces bp and ap by the two affine endpoints. This is exact for the outward strip, not for the true cycle condition. Evaluate each sum by Euclidean division: normalize slope and intercept by integer division, add the resulting triangular and linear terms, then exchange numerator and denominator via lattice reciprocity until the remainder is zero. This takes logarithmically many Euclidean stages, independent of the number of periods scanned. Binary search on the monotone cumulative count gives the first outward-strip candidate. The full integer implementation and brute force cross-checks are in the research packet.

**Results.** With the independently replayed prior cutoff 10 billion, the method reproduces 11 pairs through p=1,000,000, first p=301,994. Using the distinct published computational result of Barina [2] that every positive seed below 2^71 converges, take the weaker minimum floor A=2^71. The first outward-strip candidate becomes p=114,208,327,604, o=72,057,431,991. This excludes shortcut periods through 114,208,327,603 conditional on that published floor. Exactly 42 pairs remain through 10^12, 40,537,377 through 10^15, and 40,537,374,148,460 through 10^18. These are candidate pairs, not competing cycles. Stronger cycle bounds already exist in the literature; the contribution here is the exact reusable counting procedure, not a claimed best-known period bound.

For 30 reconstructed two-slope maps, use the signed R-E per-residue correction bounds from [1] to form two rational affine inequalities. Intersect with 0<=o<=p and count the resulting rational strip using the same Euclidean method. Reproduce the earlier 100,000-period pair counts and extend the exact count to 10^12. For Deleted Cells d=9 and d=10 the first candidate periods are 194,221 and 644,745, excluding all competing periods through 194,220 and 644,744 in their declared clocks. The other catalogued results are machine-readable; no universal cycle exclusion follows.

## 5. Odd-run pressure strip (R-G2)

Partition a competing shortcut cycle into R maximal cyclic runs of consecutive odd states. There must be both odd and even states in a nontrivial cycle. Within a run initiated at z>=A, its j-th state is at least (3/2)^j z. Hence its sum of log corrections is strictly smaller than sum_(j>=0) 1/(3z)(2/3)^j=1/z. Summing,
$$
0<p\log2-o\log3<R/A.
$$
For a prescribed cap R0 this replaces the lower strip by o>=(p l2-R0 S/A)/u3. We count this wider run-only strip without additionally intersecting the earlier per-odd-step lower slope; each count is conservative. At the published minimum floor 2^71 and p<=10^20, R0=10 yields zero candidate pairs. R0=91 yields four, first p=7,354,673,373,747,273,033; R0=1000 yields 39, first p=630,118,245,525,664,765. This is a finite exclusion at fixed run cap and period cap. Existing stronger exclusions for small numbers of local minima (e.g. [3]) must be distinguished from these necessary pressure strips; no novelty claim is made for ruling out those small-run classes.

## 6. Verification and open obligations

The packet supplies eight independent regression tests, 31,232 exact word/translation checks and 4,096 rational aggregate-charge cases. It includes eight Lean declarations for single and aggregate budget charges, duration, combined finite height capacity, gap translation, positive cycle correction, and Collatz last-step and modulo-4 facts. Check the exact CI receipt before describing these declarations as kernel verified. The analytical proof of pressure separation, real-log endpoint charging, uniform packing theorem, Euclidean floor-sum correctness, and their full integration are *not* yet kernel-formalized.

R-F universal record-gap upper bound: OPEN. R-G unrestricted competing-cycle exclusion: OPEN. Full analytical Lean formalization: OPEN. Next proposed work: exploit cylinder displacement and endpoint constraints jointly across many interior bridges, and combine the cycle pressure strip with exact cyclic parity/modulus fixed-point integrality. No claim that Collatz or universal convergence of all 60 maps is proved.

## References

[1] Manoharan, Arithmetic pressure separation, coefficient-to-descent transfer, and pointwise record packing (2026), https://doi.org/10.5281/zenodo.25637969

[2] D. Barina, Improved verification limit for the convergence of the Collatz conjecture, J. Supercomputing (2025), https://doi.org/10.1007/s11227-025-07337-0

[3] C. Hercher, There are no Collatz m-cycles with m<=91, arXiv:2201.00406 (2022).

Source: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40 (research PR, not a proof of universal convergence).
