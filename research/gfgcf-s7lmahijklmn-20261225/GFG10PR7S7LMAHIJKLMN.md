---
title: Arithmetic Last-Exit Barriers and Multiscale Strict-Survivor Packing
author: Ilakkuvaselvi Manoharan (research project owner)
orcid: 0009-0008-8073-5416
date: 2026-12-25
status: AI-assisted working preprint; independent mathematical review pending
---
## Abstract

We give a pressure-free finite return-barrier reduction for positive-integer dynamical systems and exact arithmetic algorithms for last-exit interval packing, joined reverse-record paths and induced finite return graphs. Every injective orbit beginning below height X has a last exit from [1,X], hence an initial state whose next L iterates all exceed X for every finite L. Emptiness of this candidate set at cofinal heights excludes every injective orbit. For genuine strict survivor values, the logarithmically weighted coverage of record-height intervals yields an additional pointwise obstruction sharper than unweighted density. A finite return graph classifies actual strict survivors, not merely finite-horizon candidates, under a certified return barrier. Across 61 clocks (60 reconstructed maps including ordinary Collatz, plus the shortcut clock), we certify 237 finite barriers, classify 1,015,845 positive-seed obligations in exact finite return graphs with zero strict survivors, and verify 122 period-independent competing-cycle thresholds and covers for thirteen and fourteen expanding steps. The unrestricted sparsity and convergence questions remain open. Source, exact arithmetic evidence, and Lean proof/checker status accompany the preprint.

## 1. Setting and preceding cardinality theorem

Let T map positive integers into positive integers, with designated forward-invariant target cycle C. Let P consist of positive seeds outside C whose entire subsequent orbit lies outside C and strictly exceeds the seed. For X a positive integer let H_P(X) count P intersect [1,X]. The preceding L-M theorem established that any injective target-avoiding orbit, under T(x) at most Rx for a fixed R>1, admits consecutive strict future-record values v_i with v_i<v_(i+1) at most Rv_i. They belong to P; hence H_P(X) obeys the exact integer-power bound

$$
X<R^{H_P(X)}v_0.
$$

Indeed, otherwise the first H_P(X)+1 distinct record values would all be at most X, contradicting the definition of H_P. This proof applies at every positive integer height X, without a floor convention. Taking real logarithms gives

$$
\log X < H_P(X)\log R+\log v_0.
$$

For every epsilon>0 the hypothesis that there exist arbitrarily large integer X with H_P(X) at most epsilon times log X is therefore incompatible with an injective target-avoiding orbit. Taking epsilon=1/(2 log R) and X>v_0 squared yields a contradiction. The accompanying Lean formalization uses the prior record-value injection, a finite-set cardinality inequality, real logarithms and this epsilon formulation instead of an opaque limit operator. Its reported kernel-check status is separate from the mathematical statement.

## 2. Last-exit theorem and a genuinely finite certificate

For height X and L>=1 define Q_L(X) to consist of positive integers x at most X for which every iterate from 1 through L strictly exceeds X. For X at least the maximum of C, these iterates automatically avoid C. Let Q_infty(X) be the intersection over all L. The sets are finite and nested.

**Theorem 1 (last exit).** If an orbit f(t) is injective and f(0) at most X, there is a time t with f(t) at most X and f(j)>X for every j>t. Proof: the set of times with f(t) at most X has at most X elements by injectivity, is nonempty, and hence has a maximum. The value f(t) belongs to Q_infty(X), so it belongs to every Q_L(X).

**Corollary 2 (finite return barrier).** If Q_L(X) is empty for some positive L, each x in [1,X] returns to this interval at a positive time at most L. The induced first-return map is well-defined on a finite set. Iterating first returns yields a repeated value, so every original orbit starting in [1,X] is eventually periodic. This conclusion needs neither a pressure bound nor a competing-cycle hypothesis.

**Corollary 3 (cofinal barrier criterion).** If arbitrarily large integer levels X admit an L with Q_L(X) empty, all positive seeds are eventually periodic. If competing cycles are separately excluded, every orbit enters C. Conversely, under convergence to C every X at least max C admits a finite return barrier: choose the largest first-return time among the finitely many seeds in [1,X]. Thus cofinal barriers together with cycle exclusion are a necessary and sufficient convergence criterion. The corollary is not an assertion that such barriers exist cofinally.

## 3. Logarithmic coverage and multiscale arithmetic packing

Write F(n) for the minimum of the positive-time infinite suffix of the orbit of n. For n in P, F(n)>n. If a target-avoiding orbit is injective, its consecutive strict future-record values satisfy v_(i+1)=F(v_i). Therefore the integer intervals [v_i,v_(i+1)-1] partition the integers from v_0 onward. Equivalently, their real logarithmic-height intervals partition [log v_0,infinity).

Define weighted capacity at integer X at least v_0 by

$$
W_P(X)=\sum_{n\in P,\ n\leq X}\log\frac{\min(F(n),X+1)}{n}.
$$

**Theorem 4 (weighted coverage).** An injective target-avoiding orbit implies

$$
W_P(X)\geq\log((X+1)/v_0).
$$

Proof: the terms indexed by the consecutive future records at most X telescope to the right side; all other terms are nonnegative. In particular, a lower limit of W_P(X)/log X strictly below one rules out every escaping injective orbit. Since F(n) at most T(n) at most Rn, W_P(X) at most H_P(X) log R; the previous unweighted obstruction follows. Weighted capacity may be a more economical sufficient test when many possible record heights have very small future gain.

For a finite L, put F_L(n)=min of the first L iterates and let P_L be finite strict survivors through L, including target avoidance. Then F_L decreases to F, and P_L decreases to P. Consequently the finite weighted capacity W_L defined using P_L and F_L upper-bounds W_P. Its logarithmic intervals cover a level X exactly when there is a candidate x at most X with its first L iterates all greater than X, provided X contains C. This is Q_L(X), and it can be counted without logarithms. The joint thresholds X_1,...,X_k for the same initial seed reduce to x at most the smallest threshold and every iterate greater than the largest threshold. Exact absence at any single height certifies the return barrier. A sequence of finite certificates at bounded heights, however large, is not a cofinal proof.

## 4. Exact affine constraints and reverse-chain composition

The catalogue maps are residue-affine rules T(mq+r)=a_r q+b_r. An exact trajectory cell of length j has T^j(x)=(A_j x+B_j)/D_j on an itinerary progression. For a last-exit candidate the constraints are x at most X and A_j x+B_j>D_j X for every 1<=j<=L. They intersect the itinerary congruence to give a bounded arithmetic progression of feasible seeds. The algorithm carries x=x_0+Hq and y=y_0+dq with 0<=q<N. Splitting by q modulo m/gcd(d,m) fixes the next residue, then the inequality next(y)>X clips a prefix of the new progression. All arithmetic is integer, with no assumptions of unit multipliers. The child progressions are disjoint in source and partition exactly those seeds satisfying the extended prefix. Repeating the construction yields an exact count of Q_L(X).

For reverse productive-gap path composition, write two local gap cells as x=a+hq, y=b+dq and y=c+kp, z=e+fp, with q,p nonnegative and optional upper caps. Compatibility is precisely gcd(d,k) dividing c-b, followed by intersection of the finite or infinite parameter ranges. If compatible, shared values y=y_*+Mq with M=lcm(d,k) yield a composite source and terminal progression with integer strides hM/d and fM/k, respectively. A negative cap or incompatible congruence is an exact obstruction. Iterating this composition gives exact multiscale reverse-gap path cells. Joint terminal-root compatibility for any family follows by intersecting their image progressions and ranges. These are certificates about local paths; only a true strict-survivor terminal makes every consecutive local edge a genuine reverse-record edge. In particular, finite compatible paths do not certify infinite survivor status.

For a true terminal in P, distinct branches at a prescribed reverse depth are disjoint because each genuine strict survivor has a unique forward next-record value (until a competing cycle is reached). Thus root packing in a finite interval can be bounded by the total available distinct genuine-source vertices divided by any separately certified minimum branching factor. No uniform minimum branching assumption on P is established. The prior mean inverse-degree theorem cautions against inferring it from the catalogue's finite residue statistics.

## 5. Exact classification of genuine survivors by a return graph

Assume Q_L(X) empty and X contains C. Define U(x)=T^r(x), where r is the least positive return time with T^r(x) at most X. This is a well-defined finite deterministic map on [1,X], and every omitted intermediate state exceeds X. Let m_U(x) be the minimum of every state on the U-orbit of x, including x. It can be computed by SCC decomposition: assign the minimum of each terminal cycle to its vertices, then propagate backward by taking the smaller of the vertex and its successor's minimum. Similarly compute whether a U-orbit enters C by marking the target cycle and propagating its basin indicator.

**Theorem 5 (exact genuine packing).** For x in [1,X], x belongs to the infinite strict survivor set P if and only if its return-map orbit avoids C and m_U(U(x))>x. Proof: intermediate original iterates between returns are strictly greater than X, hence greater than x and outside C. All other positive-time original iterates are exactly the positive-time U iterates. Avoidance and strict inequality are therefore equivalent. This classifies P on the whole finite interval, not an approximation by finite-prefix survivor sets.

The exact audit used four nominal levels (256, 1024, 4096, 16384), raised when necessary to contain C and deduplicated, across the 61 clocks. All 237 resulting finite levels have an empty Q_L(X) within L<=512; maximum actual horizon is 384. The progression algorithm executed 157,796 splits at those levels. Independent direct simulation cross-checked the complete horizon-count sequence for one small interval in every clock. At each clock's largest certified level (16384, or 32805 when required by the target cycle), classification of the full finite return map gives 1,015,845 seed obligations, all in its target basin, exactly 61 terminal cycles (one per clock) and zero genuine strict survivors. The maximum first-return lag is 384. The maximum observed intermediate excursion height is 35,550,696. This does not constrain P at arbitrarily large heights.

The reverse-path audit exhaustively compared all local-cell pairs for 52 clocks with at most 80 cells and used deterministic sampled pairs for the remaining clocks. It checks 13,851 pairs, of which 9,081 are compatible and 4,770 incompatible, and 68,319 exact progression membership comparisons. It verifies direct orbit composition on compatible sampled source states. These computations are reproducible deterministic tests, not a claim of unrestricted multi-prefix incompatibility.

## 6. Period-independent exclusion at thirteen and fourteen expanding branches

The earlier rational profile method gives endpoint ratio bounds for a hypothetical competing cycle all of whose states are at least N. A fixed expanding-step count fixes a finite ceiling for the number of contracting branches; neutral branches, when present, have no adjacent neutral successors and hence are also bounded. Endpoint ratio products must contain one. Prime-deficit arithmetic excludes profiles without a strictly positive certified prime deficit. For 120 cases the prior exact rational histogram enumeration and pruning excluded every compatible profile above a derived threshold; these cases apply to 60 of the 61 clocks at each expansion count. The two Menger cases were accelerated as described below and subsequently independently confirmed by the original exact rational search.

For Menger sponge (ID 11), we accelerated the same ratio-profile reasoning using certified outward-rounded fixed-point products. Each positive rational interval is rounded downward/upward with common scale S=2^48. Multiplying intervals uses integer 128-bit intermediate products and floor/ceiling rounding; each resulting interval contains the original product. Enumerate all expanding histograms of the fixed size and sort by upper product; suffix minima of lower products allow exact conservative reciprocal intersection queries for each contracting histogram. Enumerate the latter in nondecreasing branch-index order down to the certified maximum contracting count, stopping only when even the largest expansion upper product multiplied by the current contracting upper product is below one. All remaining contracting upper ratios are below one. The absence of any overlap is a sound exclusion even without the prime-deficit filter. Neither floating point nor approximate logarithm comparisons are used. The resulting threshold is 2^30 for both counts, with 223,604 and 354,071 visited profile nodes, respectively.

The exact C interval-progression verifier independently certifies descent or target entry for every seed below each threshold. The cover uses integer affine progression splitting, detects overflow and unresolved singleton simulation explicitly, and verifies complete coverage. A repeated threshold cover may be reused; counts below are with multiplicity, not distinct seeds. All 122 cases pass: 1,169,121,811 seed obligations for thirteen and 1,388,006,459 for fourteen, totaling 2,557,128,270; 12,639,671 compressed nodes, 8,964,014 singleton leaves, maximum depth 3280. The prior catalogue exclusions through twelve and these certificates through fourteen require no cycle-period cap. Competing cycles with fifteen or more expanding branches remain unexcluded. All results refer to the archived reconstructed map definitions, not arbitrary residue-affine maps.

## 7. Formal verification, limitations and next decisive obligation

The Lean source imports the preceding tail-minimum and record-height proof, then proves the finite counting inequality, the real logarithmic bound, the epsilon/subsequence exclusion, last-exit existence, strict survivor membership for actual iterates, return-barrier exclusion of injectivity, and conditional convergence under actual log-sparsity and cycle exclusion hypotheses. The first kernel run exposed tactic errors in the sparsity corollary; a corrected and extended source is submitted for checking. At packaging time the revised checker is pending. The separate checker receipt gives current evidence; do not infer full kernel verification from source presence. Weighted coverage, arithmetic path composition and the C certificates are ordinary mathematical proofs with exact computational implementations, not fully kernel-formalized. No unrestricted convergence conjecture is used as an axiom.

M-N4 remains open: neither finite return barriers nor arithmetic path compatibility control their behavior at arbitrary heights. The new sufficient obligation is the existence of a cofinal sequence of heights at which exact finite last-exit candidates vanish. Equivalently, the interval certificates must establish at least one arbitrarily large uncovered threshold. A separate unrestricted cycle-exclusion argument remains mandatory. This shifts attention to deterministic finite certificates with exact infinite semantics rather than natural density or finite survivor approximation.

## References and reproducibility

[1] I. Manoharan, Reverse Productive-Preimage Trees and the Logarithmic Survivor Cardinality Obstruction, 2026, DOI 10.5281/zenodo.25643840.

[2] I. Manoharan, Generalized Functional Graph Convergence Framework, LemmaPilot and FractalDynamicsAtlas, December 2026.

[3] FractalDynamicsAtlas PR 48, https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/48, canonical research branch and Lean verification receipts.

AI-assisted mathematical development, implementation and manuscript drafting under the research project's direction; independent human mathematical review and venue review have not been completed. This preprint is a partial research result, not a proof of the Collatz conjecture.
