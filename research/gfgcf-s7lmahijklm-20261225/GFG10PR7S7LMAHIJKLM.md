---
title: Reverse Productive-Preimage Trees and the Logarithmic Survivor Cardinality Obstruction
author: Ilakkuvaselvi Manoharan (research project owner)
date: 2026-12-25
status: AI-assisted working preprint; independent review pending
---
## Abstract

For positive-integer residue-affine dynamical systems, we derive exact inverse record-gap cells, a conditional tree amplification theorem, and simultaneous image-progression compatibility. A new cardinality theorem is independent of pressure: any injective target-avoiding orbit with bounded one-step growth produces at least logarithmically many distinct strict persistent survivors below height X. Thus a sublogarithmic strict-survivor bound would exclude every injective exceptional orbit, including critical and irregular ones. Computing all gap cells through catalogue-specific finite horizons gives 84,391 cells in 61 clocks (60 reconstructed systems plus shortcut Collatz), with mean reverse degree strictly less than one in every clock. This identifies an obstruction to unconditional uniform branching. The sublogarithmic upper bound and unrestricted convergence remain open. Eleven- and twelve-expansion cycle certificates are completed for all 61 clocks without a cap on cycle period. Restricted Lean sources and exact reproducibility evidence accompany the manuscript.

## 1. Definitions and forward record envelope

Let T map positive integers to positive integers and C be a forward-invariant target cycle. Define the strict persistent survivor set P as the positive integers n outside C for which every future T-iterate is strictly greater than n and lies outside C. Write S for the weak persistent survivor set (non-strict inequality), so P is contained in S. For an injective infinite target-avoiding orbit x_t, a strict record is a time i for which x_i is strictly smaller than every later orbit value. Every infinite tail has a minimum by well-ordering of the natural numbers, attained at exactly one time by injectivity. If i is a record, choose j as the unique time attaining the minimum of the tail strictly after i. Then j is the next record: no time strictly between i and j can be a record because x_j is smaller. The process never terminates. Every record value belongs to P.

For the residue-affine form T(mq+r)=a_r q+b_r, with positive multipliers and positive outputs, there is a finite constant R>1 such that T(x) is at most Rx for every positive x. One may take R=1+max_r a_r+max_r |b_r|. We use this bound rather than any pressure hypothesis.

## 2. A new pointwise cardinality theorem (L-M4 reduction)

**Theorem 1 (bounded multiplicative gaps).** Assume the preceding growth bound and an injective target-avoiding orbit. Let v_0,v_1,... be its strict future-record values in time order. Then

$$
v_k < v_{k+1} \leq T(v_k) \leq Rv_k.
$$

Indeed, the next suffix minimum is at most the first value in its suffix. Therefore v_k is at most v_0 R^k. This statement requires no bound on the elapsed time between the records, no positive drift, and no probability assumption.

**Corollary 2 (logarithmic lower bound).** Put H_P(X)=|P intersect [1,X]|. For X at least v_0, all records with k at most the floor of log(X/v_0)/log R lie below X. Hence

$$
H_P(X) \geq 1+\left\lfloor\frac{\log(X/v_0)}{\log R}\right\rfloor.
$$

In particular, the lower limit of H_P(X)/log X is at least 1/log R. The same holds for the weak persistent survivor count H_S(X). The result is stronger than the prior K-L implication from positive record density: only injectivity and avoidance are required. A sufficient arithmetic objective is even liminf H_P(X)/log X = 0. The stronger conjecture H_S(X)=o(log X) therefore eliminates all injective target-avoiding orbits. If competing cycles are separately excluded, this proves convergence: a nonconvergent deterministic orbit either repeats (and enters a competing cycle) or is injective. This is a conditional reduction, not a proof of the proposed upper bound. A zero-density set can still contain a geometric sequence.

**Refinement.** If maximum asymptotic affine slope is s>1, take any R>s on sufficiently large states; the records are unbounded so discard a finite prefix and let R decrease to s. The lower limit is at least 1/log s. For s at most one, the same reasoning with every R>1 gives an infinite lower limit, provided an injective orbit exists.

## 3. Exact reverse productive-preimage cells (L-M1)

A finite residue word w has an exact affine expression T^k(x)=(Ax+B)/D, D=m^k, on one itinerary congruence cylinder. The local gap predicate is x<y=T^k(x) and y<T^j(x) for every interior time. Intersecting these strict affine inequalities with the itinerary class gives an exact input progression x=x0+Hq, with integer q from zero to a finite cap Q or with no upper cap. On this progression the terminal image is

$$
y=y_*+dq,\qquad y_*=(Ax_*+B)/D,\qquad d=AH/D.
$$

Both y0 and d are integers (on a singleton cell d is the integer stride of the underlying itinerary congruence). For a prescribed terminal value y, this cell supplies an inverse iff d divides y-y0 and the quotient is in its parameter range. The unique inverse is x0+H(y-y0)/d. This works for non-unit residue multipliers and bounded cells; no modular invertibility assumption beyond the actual forward congruence solver is needed.

**Theorem 3.** If y is a true strict persistent survivor, every inverse satisfying a local gap predicate is in P and its unique next record is y. The local inequalities ensure all states before the terminal state exceed the initial one; the strict future-record assumption at y handles the entire later orbit. Since C is invariant and y lies outside C, the earlier segment cannot hit C. The interior points cannot be strict records because y is smaller. Two different local words cannot give the same parent x at a prescribed y: determinism fixes the word and if one were longer, its interior would include the earlier occurrence of y, contradicting strictness. A true-root reverse tree therefore has no duplicated vertices across branches or levels; forward record successor is unique and each reverse edge strictly decreases the positive value. A finite root not known to belong to P gives local candidates, not a proof of survivor status.

## 4. Branching amplification and its arithmetic limitation (L-M2)

**Theorem 4.** For a true strict survivor root y, if every reverse-record vertex at depth j<d has at least b_j distinct productive children, the number of strict survivors at most y is at least

$$
1+\sum_{l=1}^d\prod_{j=0}^{l-1}b_j.
$$

Proof: children of distinct vertices cannot coincide by the unique forward record successor, and each edge strictly decreases value. A vertex cannot occur at two different depths because it reaches the same root in a unique number of record-successor steps. Induction gives the level bounds. If local word lengths are bounded by K, every child is at least its parent's value divided by R^K. Thus if b>=2 children are guaranteed for all strict survivors above Y, all levels through floor(log(y/Y)/(K log R)) satisfy the branching assumption (use strict threshold with one level removed at equality). This yields a polynomial lower bound in y, incompatible with a sufficiently strong sparsity exponent. The uniform minimum-degree assumption is not established.

**Exact mean degree.** Let I be a finite family containing all local gap cells through a fixed word horizon. A cell with unbounded image progression contributes density 1/d to the sum of incoming degrees, while a bounded image contributes zero asymptotic density. Distinct local words cannot supply duplicate inverse states at a fixed root. Hence the limiting average degree over roots up to X equals the exact rational sum of 1/d over unbounded cells. The fraction of zero-degree roots has lower limit at least 1 minus this sum whenever the sum is less than one, by elementary counting. This is a statement about all root integers, not about their conditional distribution within P.

The exact catalogue audit uses K=3 for modulus at most 8, K=2 for modulus at most 81, and K=1 otherwise. It derives 84,391 cells, 78,493 unbounded images, and verifies mean reverse degree strictly less than one in all 61 clocks, with maximum 10581/11810. As a result a uniform positive inverse degree on all sufficiently large integers through those horizons is false. This does not show that actual persistent survivors have zero reverse degree; sparse survivor roots can lie in exceptional progressions. In particular this calculation does not establish a sublogarithmic bound.

## 5. Simultaneous image congruence incompatibility (L-M3)

Any prescribed family of cells can share terminal value only if their congruences y=y_i (mod d_i) are compatible. The generalized Chinese remainder theorem says compatibility is equivalent to gcd(d_i,d_j) dividing y_i-y_j for every pair. When compatible, there is one congruence class modulo the least common multiple of the strides. Intersect it with the maximum lower bound and minimum finite upper bound of all their parameter ranges. It is nonempty exactly when the smallest member at least the lower bound is no greater than the upper bound (or the latter is unbounded). This is an exact deterministic joint root certificate, with no seed search, applicable also to mixed non-unit clocks.

reverse_cells.py independently verifies 427 root inverse sets by brute local iteration, 21,334 joint-membership tests and detects incompatible sampled pairs in 59 clocks. It records a zero one-step inverse residue class for each clock and examples of incompatible cells. The finite horizon is explicit; no sample purports to certify infinite record membership.

## 6. Eleven- and twelve-expansion cycle exclusion (L-M5)

For fixed number e of expanding branches, the prior exact rational slope-profile method derives a threshold for any competing cycle minimum; contractions and neutral branches are bounded in terms of e for sufficiently large minimum. Prime-deficit separation excludes a neutral total rational product. The histogram argument checks exact endpoint-to-input ratio intervals without enumerating all orders, so it can exclude every period with those expansion counts. Below the derived threshold, the independent C arithmetic-progression verifier certifies each initial state by descent or target entry. Its split preserves the exact disjoint progression, and a failed coverage or overflow is not a successful check.

The final release records all 122 threshold-and-cover cases (61 clocks at each expansion count). There are 1,418,256,595 seed obligations at eleven expanding steps and 1,347,285,739 at twelve, totaling 2,765,542,334 with multiplicity, discharged by 12,425,365 compressed nodes. The maximum threshold is 1,073,741,824 for Menger sponge (ID 11) at both expansion counts; its shared cover is reused with multiplicity. Both certificates pass for all clocks. A threshold alone is not a cycle exclusion: both the threshold and compressed cover must succeed. Exact results apply only to the archived reconstructed rules and covered expansion counts; no unbounded expansion-count exclusion is obtained. Expansion counts greater than twelve remain open. See the reproducibility record for counts.

## 7. Formal gap-budget reduction (L-M6)

For a short grouped record gap with x<y, D y=A x+B, positive D<=Q, A unequal to D and 2|B|<=x, the integer inequality forces A>D: otherwise D(y-x)=(A-D)x+B is negative. In fact A>=D+1, yielding D(y-x)>=x/2 and hence 2Qy>=(2Q+1)x. The logarithmic gain is at least log(1+1/(2Q))>0. For the finitely many grouped words of duration at most K, one can choose common Q and a sufficiently large x to dominate all offsets. The earlier prime-deficit condition rules out A=D for grouped words of sufficient length. A group with duration at least K+1 instead consumes at least K+1 units of time.

Write g_i for group durations, h_i for log record height, with h nondecreasing, and lambda>0 for the uniform short-group log gain. Summing the event-wise alternatives gives

$$
n\leq\frac{\sum_{i<n}g_i}{K+1}+\frac{h_n-h_0}{\lambda}.
$$

This is the analytical core of the prior catalogue-specific tradeoff. The supplied Lean source formalizes the record-value injection, reverse gap, integer quantum and real group inequality; the separate verification file records the actual checker outcome. Prime-deficit certificates, common threshold extraction, and the full real-logarithmic catalogue assembly are separate mathematical steps, not asserted as kernel verified unless checked. No new axiom is proposed.

## 8. Conclusion and next decisive obligation

The pointwise cardinality lower bound is now independent of positive pressure and of bounded time gaps. The reverse degree audit establishes why neither finite branching nor low average density by itself can prove the necessary upper bound.

**Next decisive conjecture:** arithmetic-compatible sublogarithmic strict-survivor cardinality, or, more weakly, a subsequence on which H_P(X)/log X tends to zero. This requires bounding actual infinite survivors, not a finite-horizon survivor census. A separate unrestricted competing-cycle obstruction remains mandatory. Further work should exploit the intersection between the exceptional inverse-degree residue classes and true record-successor arithmetic; it must not presume a uniform conditional branching number on P.

## References and reproducibility

[1] Manoharan, I., Productive Record-Cell Graphs, Joint Congruence Obstructions, and Ten-Expansion Cycle Exclusion, December 25, 2026, FractalDynamicsAtlas PR 48 (prior research packet).

[2] Manoharan, I., Generalized Functional Graph Convergence Framework, LemmaPilot / FractalDynamicsAtlas, December 2026.

[3] Reproduce exact reverse cells with reverse_cells.py and grouped arithmetic with cycles_11_12.py and cylinder_descent.c; see README, verification log and source packet. The catalogue definitions are reconstructed; 61 clocks include ordinary and shortcut Collatz separately. AI-assisted mathematical investigation, implementation and manuscript. Independent human mathematical review and publication-venue review have not been completed. No full Collatz or catalogue convergence proof is claimed.
