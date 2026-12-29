# Arithmetic lift exclusion: finite lift-budget certificates and gain-occupation obstructions

**Ilakkuvaselvi Manoharan** · ORCID 0009-0008-8073-5416 · 24 December 2026 (Central time)

Phase IX, FDA-C2-R · AI-assisted research draft (ChatGPT GPT-6.2). Not peer-reviewed. Neither unrestricted lift exclusion nor unrestricted cycle exclusion is proved.

## Abstract

For strict coefficient-surviving shortcut Collatz parity rays, we give a finite branching reduction in the number of binary representative lifts rather than in the magnitude of the seed. A node's first coefficient failure bounds all possible locations of its next lift. An exact endpoint-based arbitrary-precision enumeration exhausts all admissible nodes through eight lifts (11,155,705 at depth eight); no node at these depths survives beyond horizon 633. Thus every coefficient-surviving word of length 634, and in particular every infinite coefficient-surviving ray, has at least nine nonzero lifts in its first 634 positions. This rules out every fixed positive representative with at most eight ones in the binary expansion of n-1, regardless of its magnitude, as an infinite coefficient survivor from that starting point. A separate residue sieve excludes every fixed representative through ten billion by horizon 447, cross-checking the previous 100-million frontier. We also extend the previous record-growth obstruction to all low-gain visits: a fixed-integer survivor must satisfy entropy-scale bounds on the total occupation of each gain sublevel and stronger summability inequalities. Consequently infinitely many lifts are forced for symbolic rays violating these inequalities. The all-depth induction step remains unresolved.

## 1. Definitions

Let T(n)=n/2 for even n and (3n+1)/2 for odd n, for positive integers n. For a binary word w define o_j=sum_(i<j) w_i, alpha=log(2)/log(3), G_j=3^o_j/2^j, and D_j=log G_j (natural logarithms unless otherwise specified). Strict coefficient survival through L means G_j>1 for every 1<=j<=L. For j>0 equality cannot occur by prime factorization.

Every length-L parity word determines exactly one least positive representative r_L in [1,2^L]. This is the classical parity vector theorem: the two representative lifts differ by 2^L, and their L-step endpoints differ by the odd integer 3^o_L, so they have opposite next parities. Start with r_0=1. For b_L in {0,1},

    r_(L+1) = r_L + 2^L b_L,
    r_L = 1 + sum_(j<L) 2^j b_j.

Thus if the ray is realized by a fixed positive integer n, r_L=1+((n-1) mod 2^L), and b_L is exactly digit L of n-1 in base two. Conversely, if the b_L have finite support, r_L stabilizes at a positive integer n and all finite prefixes of its true orbit agree. FDA-C2-R is the assertion that every infinite coefficient-surviving ray has infinitely many nonzero lifts.

Phase VIII proved the equivalence of this assertion with exclusion of divergent positive-integer orbits: in a nonrepeating orbit the multiplicative correction remains bounded, so D_j tends to infinity; any attained future minimum of D starts a coefficient-surviving tail, with such minima arbitrarily late. Conversely any fixed positive integer strict coefficient survivor has no eventual cycle: a positive cycle of length p with a odd inputs has affine equation 2^p x=3^a x+C with C>0, so its cycle coefficient is <1. Repetition of the cycle would drive D to minus infinity. A nonrepeating positive integer orbit tends to infinity. This equivalence does not exclude nontrivial cycles.

## 2. Finite lift-depth exhaustion theorem

Define h(r) as the first positive j where the true parity prefix of r fails strict coefficient survival; h(r)=infinity if there is none. Let a node (r,L) represent a coefficient-surviving prefix of length L with exactly d nonzero lifts, where L is one more than the last lift index (root (1,0) with d=0). A node is admissible precisely if h(r)>L. For a node with h(r) finite, every surviving extension through h(r) must have its next lift at some

    L <= j < h(r).

Indeed, if all b_i=0 on [L,h(r)-1], the representative at h(r) is still r, whose h(r)-bit word fails. A next lift at j gives the uniquely specified child (r+2^j,j+1). Keep it only if h(r+2^j)>j+1. This enumerates every surviving extension whose next lift exists, with no a priori bound on seed magnitudes. The binary positions of r-1 ensure distinct nodes from distinct ordered lift histories.

**Finite certificate theorem.** Suppose the above recursion from (1,0) exhausts all admissible nodes through lift depth k, and every such node has h(r) finite. Let H_k be the maximum of these h(r) over depths 0 through k. Every coefficient-surviving word of length H_k has at least k+1 nonzero lifts amongst positions 0..H_k-1. In particular every infinite coefficient survivor has at least k+1 lifts.

Proof: Suppose a surviving length-H_k word has d<=k lifts. Starting at root, each next lift must precede the current failure time as long as the word survives through that time; all failure times encountered are <=H_k. Thus each of its successive lift nodes occurs in the enumerated tree, and each is admissible. At its final node (r,L), no lift occurs through horizon H_k. The representative remains r through that horizon, so the word fails at h(r)<=H_k, a contradiction. QED.

In particular every n with binary digit count popcount(n-1)<=k is excluded as a fixed infinite coefficient survivor from that seed, independent of how high its nonzero digits are. This is not a claim that that seed must reach 1: finite coefficient failure from a starting value is not necessarily integer descent and does not settle the later orbit.

**Exact next-lift recursion (efficient implementation).** At a node or along its zero-lift continuation keep x=T^j(r), o=o_j. If the next digit b_j=1, use x'=x+3^o before applying the next parity branch. This gives the child's endpoint and odd count without recomputing the shared prefix. The no-lift continuation keeps x, then applies T. The strict test is 3^odd>2^(j+1), performed against an integer threshold independently calculated from exact powers. Both the alternative lift and the no-lift choice are checked at the parent's failure step; the former may survive even though the latter fails.

## 3. Computation and verification

The source lift_depth.cpp uses GMP arbitrary-precision integers. The direct reference lift_depth.py recomputes the shortcut parity word of each actual integer representative from scratch. Independently calculated thresholds have no floating-point rounding. A cap of 4096 is an explicit unresolved-case guard: if any node reaches it without failure, that level and all deeper levels are not certified. None did at depths 0..8.

Admissible nodes (depth 0 to 8): 1, 1, 2, 4, 101, 1697, 29552, 555983, 11155705. The maximum first coefficient failure horizons at these levels respectively are 2, 4, 7, 59, 137, 214, 365, 552, 634. The direct Python reference reproduced all node counts, maximum horizons and unresolved counts through depth 7. The endpoint algorithm additionally verified depth 8, and the independently implemented direct GMP audit recomputing every actual seed parity matched its complete JSON output byte-for-byte, including all depth-eight counts and maximum horizons. The certificate proves:

    sum_(L=0)^633 b_L >= 9

for every strict coefficient survivor through horizon 634. No seed-size cutoff is imposed on this statement. A depth-eight representative can have hundreds of binary digits. This is a finite computational theorem justified by the exact exhaustive algorithm and finite certificate theorem, not a complete Lean verification of the large computation.

Separate residue sieve: for K=20, enumerate all 2^20 least positive representatives and retain exactly the 27,328 whose first 20 coefficients survive. Every omitted residue fails by horizon 20, and a retained class r+q*2^20 has exact endpoint T^20(r)+q*3^o_20. Test the remaining horizons for every seed <=B in the retained classes. This covers all integers in [1,B] via a disjoint partition and produces exact minimum representatives for every nonempty surviving horizon in that range.

For B=10^10, 9,739,379,888 integers are excluded by prefix alone and 260,620,112 remaining candidates are tested (3,741,585,688 post-prefix shortcut steps, no overflow, zero unresolved at cap 512). The exact minimum representatives for horizons 376..394, 395..397, 398..432 and 433..446 are respectively 217740015, 1200991791, 1827397567 and 2788008987. Hence m_447>10^10. This certifies that an infinite survivor whose representative is <=10^10 at any L<447 must lift before horizon 447. It does not assert that m_L tends to infinity. Files sieve-100m.json, sieve-1b.json and sieve-10b.json include the full frontier within each range. The first exactly matches the previous Phase VIII record sequence. The verification script checks all threshold inequalities and each frontier witness's first failure independently.

## 4. Gain-occupation theorem: beyond record maxima

We establish another sufficient condition for infinitely many lifts, this time applicable to entire symbolic profiles with repeated low-gain visits even when the running record is huge.

Assume an infinite coefficient survivor from a fixed positive integer n. Write x_j=T^j(n). By Section 1 the states are distinct. Let F(X) be the number of orbit states <=X. The elementary Phase IV orbit-compression argument yields absolute constants C,K with

    F(X) <= C X^theta / sqrt(1+log X),  theta=H_2(alpha)=0.949955527188...,
    x_j=n G_j E_j,   1<=E_j<=exp(K).                       (1)

For completeness: over [1,2^k], the length-k parity correspondence is bijective. When 4*3^o<=2^k, the k-step affine image is at most 2^(k-1), because the additive term is at most 3^o and the slope contributes at most 3^o. Since T^k is injective on this nonrepeating orbit,

    F(2^k) <= F(2^(k-1)) + #{words w : 4*3^o(w)>2^k}.

The latter binomial upper tail begins at alpha*k+O(1); the ratios of successive terms are uniformly less than one for large k because alpha>1/2. Stirling bounds the tail by O(2^(theta*k)/sqrt(k)), and geometric summation gives (1)'s first inequality, with C enlarged for small X. Since theta<1, the dyadic shell sum of reciprocals of the distinct states converges with an absolute bound. The exact product E_j=product_(odd i<j) (1+1/(3x_i)) has log bounded by one third of this sum, giving the second inequality. These are established entropy-compression ingredients, not new priority claims.

**Occupation bound.** For every u>=0,

    #{j>=0 : D_j<=u} <= C_n exp(theta*u)/sqrt(1+u).       (2)

Indeed D_j<=u implies x_j<=n exp(K+u), so distinctness and (1) bound the count. Constants depend on the seed, not on u. The lower bound on the square-root denominator follows from n>=1 and K>=0. This counts all time indices, not just record times or initial segments.

**Quantile exclusion.** If for some epsilon>0 and arbitrarily large N a positive fraction (bounded below by eta>0) of the first N indices of an infinite coefficient survivor satisfy

    D_j <= (log N)/theta + (1/(2 theta)-epsilon) log log N,

then it cannot have a fixed positive integer realization. Applying (2) to the threshold gives O_n(N/(log N)^(theta*epsilon)) indices, which is o(N). In particular fixed-seed survivors must lie above the pointwise barrier D_j=(log j)/theta+(1/(2 theta)-epsilon)log log j outside a set of natural density zero: the threshold is eventually increasing and the finitely many initial indices do not affect density.

In parity-excess coordinates this barrier's leading coefficient is 1/(theta log 3)=0.958191410624... and the log-log coefficient approaches 1/(2 theta log 3)=0.479095705312... from below. It applies even when large record spikes make every maximum-based criterion inconclusive.

**Summability exclusion.** Every fixed positive-integer survivor satisfies, for all p>theta and all q>1/2, respectively,

    sum_(j>=0) exp(-p D_j) < infinity,
    sum_(j>=0) exp(-theta D_j)/(1+D_j)^q < infinity.     (3)

To see this use the disjoint bins k<=D_j<k+1 for integer k>=0. By (2) their counts are at most C'_n exp(theta*k)/sqrt(1+k). Multiplication by the maximum weight in each bin bounds the two series by a convergent geometric-weighted series and a convergent p-series of exponent q+1/2, respectively. Thus any strict survivor violating either (2), the quantile exclusion, or one of the summability conclusions in (3) necessarily has infinitely many lifts. These are restricted arithmetic lift exclusions, not probabilistic assertions about parity sequences. They still allow symbolic profiles with sufficiently fast persistent growth.

## 5. Formalization scope and next decisive obligation

LiftBudget.lean provides standalone finite-window/count interfaces and a small kernel-checkable seven-bit exhaustive certificate. It does not establish the 634-bit computational certificate in Lean, nor the analytic occupation bound in Lean. See the Atlas PR's CI result for formal verification status.

**FDA-C2-R-LP — Lift propagation obligation.** Whenever an admissible lift node (r,L) has finite h(r), show that every admissible child r+2^j, L<=j<h(r), also has finite h. The root has h(1)=2. Induction would then prove finite exhaustion of every lift depth, and the finite certificate theorem would give sum b_L=infinity without presuming a positive integer orbit is random. Equivalently, find any inductive, finite majorant for the failure horizons at each successive lift depth. The observed maxima 2,4,7,59,137,214,365,552,634 do not establish a recurrence or a universal bound. Proving the propagation obligation is precisely the missing arithmetic step; the finite chain alone cannot establish it.

The alternative route is to derive an unavoidable violation of (2) or (3) for every eventually-zero lift sequence with a strict coefficient-surviving parity ray. Neither route is complete. FDA-C3 unrestricted cycle exclusion also remains open.

## References and provenance

- Phase VIII: [coefficient survival and lift coordinates](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/38), and Phase IV: [entropy-scale orbit compression](https://github.com/ilakkmanoharan/ilak-conjectures/pull/8).
- J. C. Lagarias, *The 3x+1 Problem and Its Generalizations*, especially [behavior of the stopping time function](https://www.cecm.sfu.ca/organics/papers/lagarias/paper/htmlo/node4-an.shtml). Classical parity coding and coefficient stopping time background; no novelty claim for these.
- Standard binomial entropy and Stirling estimates. No priority claim for the underlying compression/sparsity methods.
- Code/proof drafting and audit assistance: ChatGPT GPT-6.2. Research draft, separate from any completed proof or venue acceptance.
