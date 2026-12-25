# Synchronized Image Capacity, Weighted Arithmetic Packing and Single-Expansion Cycle Exclusion
**GFG-10P-R7-S7-L-M-A-H | Heterogeneous suffix-cell capacity**

Ilakkuvaselvi Manoharan (research project owner) • AI-assisted working preprint • 25 December 2026 • Not peer reviewed

## Abstract
We strengthen heterogeneous suffix-cell certificates for residue-affine integer maps by combining exact CRT intersection, weighted Hall inequalities, explicit orbit-sparsity quotas and synchronized image capacities. Weighting alone is equivalent to the full family of unweighted Hall inequalities. Quotas and synchronized images supply independent necessary conditions. A strict catalogue-wide slope/modulus separation implies eventual singleton isolation of the first 6/11 of any realized fixed-seed prefix; this exposes a fundamental limitation of static Hall obstruction. We also prove an arbitrary-period exclusion for competing mixed cycles with exactly one strictly expanding step, using a mathematically derived contraction-count ceiling and exact slope histogram tests. All 60 reconstructed maps plus shortcut Collatz pass this restricted exclusion: 82,259 small seeds were checked against proved thresholds, not guessed period cutoffs. Universal positive-injective survivor exclusion and competing cycles with multiple expanding steps remain open.

## 1. Definitions
Let T(mq+r)=a_r q+b_r on positive integers with m≥2 and all a_r>0. Write a realized word w of length L as prefix affinities
    x_i=(A_i n+B_i)/m^i, P_i=A_i/m^i.
Fix U≥1. The prefix affine interval is
    l_i=max(1,ceil((A_i+B_i)/m^i)),
    h_i=floor((A_i U+B_i)/m^i).
The exact suffix word w[i:L] determines a cylinder r_i mod H_i by the branch CRT, as established in S7-L-M-A. Define E_i=[l_i,h_i] ∩ (r_i+H_i Z). An incompatible suffix or empty interval yields an empty cell. Any positive seed n≤U realizing w gives x_i∈E_i. All following exclusion statements are necessary for an infinite injective orbit; an arbitrary distinct finite prefix need not satisfy the future constraints.

## 2. A-H1: weighted Hall and magnitude-band capacity
For a nonnegative finite family of weights w_i, define the weighted union capacity
    W(J)=Σ_(x∈∪E_i) max({w_i:x∈E_i} ∪ {0}).
An injective representative assignment requires Σ_i w_i≤W. To see the equivalence to the ordinary family of Hall inequalities, write the finitely many distinct positive weights as 0=t_0<t_1<…<t_k and define J_j={i:w_i≥t_j}. The two sides are respectively the sums of (t_j−t_(j−1))|J_j| and (t_j−t_(j−1))|∪_(i∈J_j)E_i|. Every unweighted Hall condition therefore implies every weighted inequality. Conversely take indicator weights for a desired subset. Weighting by pressure without further restrictions does not introduce new logical information.

**Theorem 1 (quota Hall).** Partition the set of possible integer states into disjoint bands B_b. Suppose every injective orbit under consideration obeys |O∩B_b|≤q_b, with integer quotas q_b. Then for every J,
    |J| ≤ Q(J) := Σ_b min(q_b, |B_b ∩ ∪_(i∈J) E_i|).
Proof: assign each distinct x_i to its unique band. The number in that band cannot exceed either its quota or the cardinality of available states. Summing gives the inequality.

In fact these inequalities for all J are necessary and sufficient for the abstract finite representative assignment with band quotas (not for dynamical realizability). Construct a network: source→index capacity 1, index→candidate integer capacity greater than number of indices, integer→its unique band capacity 1, band→sink capacity q_b. A minimum cut that leaves index subset J on the source side must leave its neighboring integers there. Each band is optimally cut at the smaller of their count and its quota. Other indices contribute |I\J| to the cut. Integral max-flow/min-cut gives the claim. A weighted version is again the layer-cake sum of Q(J_j), equivalent to the family of quota inequalities. Weighting alone cannot replace an independent bound on q_b.

Example of strict improvement (abstract cells): E_0=E_1={1,2,3} and E_2={4,5,6,7,8}. All ordinary Hall inequalities hold. A proved hypothetical orbit quota of 1 in [1,3] forces a deficit on J={0,1}; it is not a claim that every catalogue orbit obeys that particular quota.

## 3. A-H2: exact overlap and eventual singleton isolation
For two compatible cells the intersection is a progression in the interval intersection with modulus lcm(H_i,H_j); the residues intersect iff their difference is divisible by gcd(H_i,H_j). If the common interval has width W≥0, cardinality is at most 1+floor(W/lcm(H_i,H_j)). If incompatibility or empty interval holds, the cardinality is zero. This requires no equal symbolic factors.

The previously established catalogue prime-deficit certificate gives Q_z(k)=Π_p p^(d_p floor(k/b_p)) dividing every compatible suffix cylinder modulus of length k. The earlier slope bound gives P_i≤K_g exp(g i), while Q_z(k)≥K_s^(-1)exp(β k), with positive constants and β>6g/5 in all 61 clocks. These follow from finite residue-overgraph block-product and prime-deficit bounds; the exact common-length comparison is reproduced in evidence.

**Theorem 2 (fixed-bound isolation).** For any fixed U, all nonempty suffix cells at indices 0≤i≤floor(6L/11) contain at most one integer for sufficiently large L. Indeed their interval widths are at most (U−1)P_i. Their moduli are at least Q_z(L−i). The ratio of the former bound to the latter is at most
    (U−1)K_g K_s exp(g i−β(L−i)).
For i≤6L/11 the exponent is ≤(6g−5β)L/11, strictly negative at the uniform certified separation. This proves eventual singleton isolation (for U=1 directly). On each finite prefix the sufficient test (U−1)A_i < m^i Q_z(L−i) is exact. Pair intersections are bounded by 1+floor(W/max(Q_z(L−i),Q_z(L−j))) even without knowing their exact moduli.

**Consequence and barrier.** If a positive fixed seed realizes an infinite word, then every finite selection of its states eventually has singleton suffix cells containing exactly those states. A repeated state creates an ordinary Hall deficit at a sufficiently long horizon; an injective orbit never creates one. Thus for actual fixed-seed realizations the existence of a static Hall deficit is equivalent to repetition. This also shows why the requested universal Hall violation is not an automatic corollary of prime-deficit separation, pressure, or a fixed bound on the seed. Proof of that violation for a hypothetical injective word needs independent arithmetic dynamics that would contradict realization. The increasingly singleton cells are a rigidity theorem, not themselves a contradiction.

## 4. A-H3: synchronized image capacity, genuinely stronger than static Hall
**Theorem 3.** For any nonnegative integer k, an infinite injective orbit realizing the prefix must satisfy
    |J| ≤ |T^k(∪_(i∈J)E_i)|
for every choice of J. Moreover the right side is nonincreasing in k. Proof: T^k(x_i)=x_(i+k), and the shifted indices are distinct. Determinism makes the cardinality of a finite image nonincreasing.

The exact transport is finite arithmetic. For an input progression E=[l,h] ∩ (r+H Z), split by branch residue s mod m. Compatible intersections have a class R mod M=lcm(H,m). Find first and last integers f,g of that class in [l,h]. Their images are T(f),T(g) and every intermediate image lies in the progression of stride a_s M/m (a positive integer). Thus T(E) is exactly the union of these finite output cells, including non-unit maps. Iterate and merge exact duplicate cells; count the union by inclusion-exclusion over CRT intersections. The procedure can be exponential in the number of cells; it is a witness checker, not a polynomial-time claim.

**Realizable finite-prefix example.** Ordinary Collatz, seed bound U=8, word (0,0,0), selected positions 0 and 3: E_0={8}, E_3={1}. Static Hall holds: union capacity 2. Yet T(8)=4=T(1), so the synchronized one-step image capacity is 1. This proves exclusion of an infinite injective extension of that word at U≤8. The actual orbit reaches its target cycle; no divergent counterexample is claimed.

Apply Theorem 1 to the union of images and orbit magnitude quotas to obtain the synchronized multiscale bound
    |J| ≤ Σ_b min(q_b, |T^k(∪_(i∈J)E_i)∩B_b|).
One may use separate band partitions at different k. Layer-cake weighting is available at each scale. These strengthened inequalities can detect coalescence after the observed horizon, and quota exhaustion, even when original Hall inequalities pass. On a genuinely injective orbit they all necessarily hold; their uniform future violation is not yet proved.

## 5. A-H4: explicit quantitative sparsity quotas
Use the prior GFG-10P-R6 conditional fractional-moment certificate of a q-th root product over blocks of length b, bounded by ρ<1, and the prior rational exponents δ, κ with κ(1+1/q)≤δ and κ(q+1)≤1. Its proof gives
    E[U_L^(1/q)] ≤ m^(bδ) N^(1/q−δ)
                           + C_+^(1/q) A^((b−1)/q) b/(1−ρ),
where A=max(1,max a_r/m) and C_+=max(0,max(b_r−a_r r/m)); choose L=b floor(log_(m^b) N).
The first-N image-count proof, cutoff R=N^(1−κ), periodic factor at most 2N, and injectivity of T^L on an injective orbit imply a numerical constant K satisfying
    |O∩[1,N]| ≤ K N^(1−κ),
    K=ceil(1+2(C_1+C_2)),
    C_1=m^ceil(bδ),
    C_2=ceil((C_+ A^(b−1))^(1/q)) b/(1−ρ).
All roots and rational powers used for integer bounds are rounded upward with exact integer comparisons. This deliberately conservative bound can be weak at small scales. It is conditional on the already established R6 moment proof and supplied certificate rows, not an independent re-verification of those prior moment programs.

For band B_b=[l,h], one valid quota is min(h−l+1, K ceil(h^(1−κ))). One may use a stronger image bound on the band itself: |O∩B_b|≤|T^t(B_b)| for any t, by synchronization. These quotas produce exact finite Hall certificates with no statistical assumptions. Computed K and κ for all clocks are supplied in the packet. At N=10^12 the conservative formula is strictly below N on 7 of 61 clocks. For exponentially escaping states, however, counts up to N may grow only logarithmically, below any fixed positive power law. Thus sparsity alone cannot generally force a deficit for an assumed supercritical orbit.

## 6. A-H5: arbitrary-period single-expansion competing cycles
This section substantially advances the independent cycle problem. Call a branch strict expanding if a_r>m, strict contracting if a_r<m, neutral otherwise. The prior one-sided theorem excluded competing cycles without both signs. We now exclude every competing cycle with exactly one strictly expanding step among all clocks, regardless of period.

**Theorem 4 (finite slope-count ceiling).** For a cycle with minimum ≥N, each branch ratio x'/x is between
    L_a(N) = a/m + min_(r:a_r=a)(0,m b_r−a r)/(mN),
    U_a(N) = a/m + max_(r:a_r=a)(0,m b_r−a r)/(mN).
Take U_+=max_(a>m) U_a, U_−=max_(a<m) U_a, and U_0=max(1,U_m) (1 if no neutral).
On all catalogue rules the neutral-neutral edge is impossible: for a_r=m its successor residue is b_r mod m and is not neutral. Hence a cyclic word with one expansion, d contractions and h neutrals obeys h≤d+1. Telescoping x'/x over the whole cycle gives 1, so
    1 ≤ U_+ U_0 (U_− U_0)^d.
Choose N so U_− U_0<1 and all lower bounds are positive. Therefore d has an exact finite ceiling independent of period. For a mixed-slope cycle d≥1. If the ceiling is 0, the cycle is impossible.

For remaining possibilities, enumerate all multiplier count profiles: one expansion, 1≤d≤ceiling contracting steps, and 0≤h≤d+1 neutral steps (h=0 when none exist). Products of the lower and upper ratio bounds enclose 1 for every realized cycle profile; reject a profile when the interval does not contain 1. A profile with product of multipliers equal to m^k is incompatible whenever the earlier uniform prime-deficit certificate gives Q_z(k)>1. Counts are unordered, so checking them overapproximates all admissible symbolic words. No particular period cutoff is imposed.

The exact program doubles N until the count ceiling reaches its limiting slope-only value, then continues until no possible profile survives the ratio enclosure. Every reconstructed rule and the shortcut clock terminates successfully; the largest threshold is 32,768. This is a finite exact arithmetic certificate excluding all such mixed cycles whose minimum is ≥ its map threshold, not a search over starting values above the threshold. For the remaining starts 1≤n<N, exact iteration with sound cached target entry verifies that every start reaches its designated target. The sum of these proved finite intervals is 82,259 seeds; all succeed (no seed-cap or step-cap failure). Thus none belongs to a competing cycle.

**Corollary.** Across these 61 clock definitions, any competing positive cycle must have at least one strictly contracting step and at least two strictly expanding steps per least period. This is not unrestricted mixed-cycle exclusion. More expansions can permit arbitrarily many possible count profiles as the expansion budget grows, and no uniform finite exclusion for them is established here.

## 7. Reproduction, formalization and limitations
The exact Python audit covers 9,760 cell checks, 73,200 pair-overlap checks, and 9,089 sufficient singleton checks on sampled realized prefix words across 61 clocks; these serve as regression controls rather than proof of universal injectivity. Seven regression groups independently check finite examples, exact progression transport against brute set images, capacity, roots and the catalogue cycle certificate.

The accompanying Lean file contains nine finite algebraic or list-capacity declarations for finite list subcapacity, minimum quota, aggregation, two-level weights, progression spacing and affine transport, singleton exclusion, synchronized collision and cycle-product exclusion. CI checks the declarations; only a successful run establishes verification. Neither the full flow theorem, the prior analytical sparsity proof, infinite isolation theorem, nor the entire catalogue proof is thereby formalized.

A-H1: weighted and quota Hall established. A-H2: exact overlap bounds and eventual isolation established. A-H3: synchronized multiscale capacity established as a finite sufficient obstruction; universal forced deficit remains open. A-H4: explicit conditional R6 quotas established. A-H5: all-period single-expansion competing-cycle exclusion established; general mixed-cycle exclusion open. A-H6: finite Lean kernel source provided; full analytical formalization open.

## 8. Next objective: GFG-10P-R7-S7-L-M-A-H-I
**Arithmetic-Compatible Synchronized Image Capacity Obstruction.** Seek an independent structural theorem that forces a finite synchronized image or quota capacity deficit for every putative stabilized positive-seed, supercritical injective survivor, without merely assuming failure of injectivity. Static Hall equivalence and eventual isolation clarify the burden: neither arithmetic cylinder compatibility alone nor pressure weighting alone provides this theorem. A parallel mixed-cycle objective is to bound or exclude profiles with two or more strict expansions; no fixed K result implies a uniform all-K result without an additional argument.

## References
[1] Manoharan, I., LemmaPilot/FractalDynamicsAtlas working notes, Generalized Functional Graph Convergence Framework; GFG-10P-R6 (orbit sparsity), R7-S7 (prime deficit and slope separation), R7-S7-L-M-A (joint CRT and one-sided cycles), 25 December 2026.
[2] Hall, P., On Representatives of Subsets, Journal of the London Mathematical Society 10 (1935), 26–30.
[3] Ford, L. R., Jr., and Fulkerson, D. R., Maximal flow through a network, Canadian Journal of Mathematics 8 (1956), 399–404. Standard integral max-flow/min-cut theorem used for finite quota assignment.
