---
title: Productive Record-Cell Graphs, Joint Congruence Obstructions, and Ten-Expansion Cycle Exclusion
author: Ilakkuvaselvi Manoharan (research project owner)
date: 2026-12-25
status: AI-assisted working preprint; unrestricted convergence remains open
---
## Abstract

We construct exact existential transition graphs for unbounded productive future-record gap cells in 60 reconstructed positive-integer residue-affine systems and an additional shortcut Collatz clock. The graphs have 78,482 productive cells and 3,114,511,253 logical transitions, compressed to 157,116 stored edges. Two explicit three-cell chains have pairwise compatible transitions but no common integer lift. A finite-cylinder escape theorem excludes all nonempty residue-periodic invariant expanding survivor sets of arbitrary modulus under the earlier certified fractional-moment estimates. Nevertheless every clock has arbitrarily long realizable finite productive patterns; finite graph cycles and arithmetic density estimates cannot alone exclude a single exceptional positive integer. A logarithmic cardinality target isolates the remaining pointwise challenge. An exact compressed arithmetic-progression descent cover excludes competing cycles with exactly nine or ten expanding steps, independently of period; 597,261,246 seed obligations are discharged with multiplicity by 4,301,227 cover nodes. We supply Lean sources for finite arithmetic and the real-logarithmic transfer; their verification status is tracked separately. No unrestricted convergence or K-L4 theorem is claimed.

## 1. Model and prior input

For $m\geq 2$, let $T(mq+r)=a_rq+b_r$ with positive integer multipliers and positive-integer outputs. The catalogue is the 60 reconstructed rules in audit.py (ordinary Collatz plus 59 fractal-inspired maps), together with the shortcut Collatz clock. A fixed word $w$ of length $k$ gives $T^k(x)=(Ax+B)/D$ with $D=m^k$. Its realized positive seeds are exactly one congruence cylinder or the empty set, by intersecting the prefix residue constraints. In the unit case the word modulus is $m^k$.

For an injective infinite positive orbit $x_t$, a strict future minimum is a time $t$ with $x_t<x_{t+j}$ for every positive $j$. A gap word between consecutive strict minima satisfies $x_0<x_k$ and $x_k<x_j$ for $0<j<k$. These finite inequalities imply consecutive infinite records only conditional on the terminal state being an infinite strict future minimum. This distinction is essential.

The preceding GFG-10D exact rational fractional-moment certificates bound the limiting proportion of seeds whose length-$L$ multiplier product is at least one by $\rho^{\lfloor L/b\rfloor}$, with $b\leq14$, $\rho\leq9986186/10000000$ across the 60 maps. They also bound survivor density. For shortcut Collatz the exact one-step upper square-root moment is at most 967/1000: the two square roots are at most 708/1000 and 1225/1000, by squaring, and their average is below 967/1000. Conditioning uses exact finite cylinder frequencies, not probabilistic independence of the orbit. The previous density-height equivalence under prime-deficit separation is the ordinary-mathematics input for the present pressure reduction.

## 2. Exact productive cells and compressed graph (K-L1)

A productive cell is a nonempty unbounded record-gap cylinder with $A>D$. Intersect the itinerary cylinder with the finite linear inequalities above. Write its seed progression as $E=\{x_*+Hq:q\geq0\}$. The exact terminal image progression is $y_*+dq$, where $y_*=(Ax_*+B)/D$ and $d=AH/D$ are integers. Thus for another unbounded cell $F$ of residue $s$ modulo $K$, an existential transition is equivalent to

$$
\gcd(d,K)\mid (s-y_*).
$$

This is necessary by subtraction and sufficient by generalized CRT: if two positive-stride progressions are compatible their intersection is unbounded, hence contains values above both lower endpoints. An edge is existential, not universal. It records one possible realization of the pair, not a unique next record or a shared witness through a path.

Group target cells by their modulus $K$. For each occurring divisor $g=\gcd(d,K)$ create auxiliary vertices labelled $(K,g,s\bmod g)$. A source connects to the vertex for its image residue and every such vertex connects to its compatible target cells. Each two-edge path corresponds to exactly one logical edge. The auxiliary graph preserves reachability between cells and its SCC decomposition records possible recurrent cell classes. This is an exact compressed representation, not a sampling approximation.

We include all productive cells of lengths at most three for the 27 clocks with modulus at most eight; all lengths at most two for 24 further clocks with modulus at most 81; and length one for the remaining ten large-modulus clocks. All 61 graphs contain cyclic SCCs; 78,466 cells lie in cyclic SCCs. There are 129 auxiliary vertices, 3,114,511,253 logical edges and 157,116 stored edges. The independently computed joint CRT agrees with the graph on 6,100 deterministic sample pairs; 5,490 additional exact simulations check joint cell membership. The scope is finite in word length but exact and unbounded in cell seed size.

## 3. Finite-cylinder escape: all finite moduli (K-L2)

**Theorem.** Assume the certified multiplier-product density bound from Section 1. For every modulus $M\geq1$ and residue $r$, there exist a length $L$, a nonempty congruence subprogression of $r$ modulo $M$, and a finite threshold such that every seed in the subprogression above that threshold strictly descends by time $L$. One may choose any $L$ with $\rho^{\lfloor L/b\rfloor}<1/M$.

**Proof.** The arithmetic class has density $1/M$. The finite-length event that the product of slopes is at least one has density less than $1/M$. Hence some seed in the class has a word whose coefficient $A<D$. The entire realized word cylinder intersects the original class in an unbounded progression (generalized CRT). Every sufficiently large seed in this progression satisfies $T^L(n)<n$, since $(D-A)n>B$. Its period can be chosen as a divisor of $\mathrm{lcm}(M,m^L)$; using precisely that common multiple is also valid. The proof is independent of any bound on $M$.

**Corollary.** No nonempty full residue class, finite union of unbounded congruence classes, or infinite ultimately periodic subset can be contained in the persistent-survivor set. More generally, that set contains no positive-natural-upper-density subset, from the previous survivor-density theorem. Any nonempty finite-union expanding arithmetic subset invariant under an everywhere-defined productive local record return, with no target-cycle visit, is impossible: its successive strictly increasing record values and intermediate values would remain above its initial seed. A finite such invariant set is already impossible by strict increase. This excludes arithmetic trapping sets of every finite modulus, including any finite congruence partition refinement, not arbitrary sparse arithmetic sets. It is not a pointwise theorem: a singleton can lie in all nested finite-horizon survivors while all densities tend to zero.

The earlier modulus-six even-invariant countermodel fails the certified fractional-moment bound: even seeds are a class of density 1/2 surviving every horizon. Negative uniform log-slope and prime deficit alone are insufficient. The stronger certified product-density estimate is used essentially.

## 4. Joint multi-record arithmetic (K-L3)

For a specified consecutive chain of local record-gap words, let $t_i$ be the starting time of its i-th cell, whose congruence and interval are $x_{t_i}\equiv r_i\pmod {H_i}$ and $l_i\leq x_{t_i}\leq u_i$. The exact joint constraints on the original seed are

$$
A_{t_i}n+B_{t_i}\equiv D_{t_i}r_i\pmod {D_{t_i}H_i}.
$$

Intersect the whole-word itinerary class with every linear congruence (solve by a gcd test and modular inverse), and intersect the pulled-back linear inequalities for the interval bounds. This yields one exact progression intersected with an interval, or the empty set. The congruence part alone is compatible iff every solved pair of congruences has matching residues modulo the gcd of its moduli. The interval must also contain a member of the joint progression. For unbounded productive cells the additional lower inequalities never obstruct an otherwise nonempty joint congruence. These are deterministic simultaneous certificates for specified chains without any seed search.

**Menger sponge (ID 11).** The productive cells with words (5,12), (14), (5,3) have the first pair starting at $25+2000q$, and the second pair starting at $6474+8000q$. The first two words send their starts to $86+6084q$. The third cell requires residue 205 modulo 400. The former progression is 2 modulo 4; the latter is 1 modulo 4. Both graph edges exist, but no triple exists. The actual pair lifts are different.

**Two-by-five Cantor product (ID 17).** Words (1,8), (1), (1) similarly have pair seed progressions $71+500q$ and $81+100q$. The first two send their starts to $134+676q$, an even progression; the third requires residue 1 modulo 10. Again both edges exist and the exact triple is empty. These two incompatibilities are supplied as standalone Lean propositions. Their arithmetic coefficients are independently derived by the exact script.

## 5. What finite graph recurrence does not prove (K-L4)

Each fractal map has an expanding branch with multiplier coprime to the branch modulus, as verified by the catalogue audit. Repeating this branch yields a nonempty cylinder at every length: changing a previous lift by its word modulus varies the next residue bijectively. On every finite such cylinder, all sufficiently large seeds strictly increase for the specified duration. Ordinary Collatz uses the productive odd-even word (1,0), equivalent to the shortcut odd branch. Therefore every clock possesses arbitrarily long jointly realizable productive local record patterns. This proves an obstruction to a universal finite word-length exclusion, not a positive integer divergent orbit: as length grows, the seed can change. A true infinite record requires its terminal state to be a future minimum on the whole infinite orbit.

The prior prime-deficit theorem excludes any repeating realized productive word forever: the affine recurrence with slope greater than one and a uniform nontrivial denominator cannot be lifted indefinitely by a fixed integer unless it is the rational fixed point, which is incompatible with strict expansion. This does not exclude aperiodic recurrence at positive density along a single orbit. Likewise, the two forbidden triples eliminate particular paths, not all cyclic SCCs. We explicitly leave K-L4 open.

**New sufficient logarithmic cardinality criterion.** Let $S_\infty$ be the set of persistent-survivor seeds, and $H(X)=|S_\infty\cap[1,X]|$. For a target-avoiding injective orbit, every strict future-minimum value belongs to this set and these values are distinct. The affine growth bound gives constants $C>0,R>1$ (depending on the starting seed and map) with $x_t\leq CR^t$. Hence

$$
R_F(N)\leq H(CR^N),
$$

where $R_F$ counts strict future minima before time $N$. If $H(X)=o(\log X)$, then even the upper record density vanishes. Conversely, if the lower record density is positive, then $H(X)$ is bounded below by a positive constant times $\log X$ for all sufficiently large $X$: use $N=\lfloor \log(X/C)/\log R\rfloor$ and monotonicity. This is a deterministic pointwise reduction to a global counting statement on the *infinite* survivor set. The existing power-law sparsity bounds are far weaker than sublogarithmic cardinality. No sublogarithmic estimate is proved here. It gives a measurable target more stringent than zero natural density, and would eliminate the positive-pressure injective class under the established density-height equivalence.

## 6. Period-independent nine- and ten-expansion cycle certificates (K-L5)

The previous slope-profile argument bounds the possible contraction count once the number of expanding branches is fixed and the minimum cycle state is sufficiently large. Neutral branches cannot be consecutive in these definitions, so their count is at most the total number of nonneutral branches. The uniform prime deficit excludes a neutral total rational product in any realized cyclic word. Exact rational lower and upper bounds on endpoint-to-input ratios for all states at least $N$ then exclude all admissible ordered multiplier histograms when no profile can contain one in its interval of possible products. Order is relaxed only to an overapproximation, so exclusion remains sound. This produces a finite *derived* minimum-state threshold without a period cap. We replay the earlier implementation of this argument with expansion counts nine and ten, and all 122 threshold cases succeed.

To discharge the smaller-state obligation, the new C checker carries a progression of initial seeds $n=n_0+hq$ and their simultaneous image $y=y_0+dq$ for a bounded integer parameter range. It removes precisely the parameters with $y<n$ by one linear inequality. The remaining parameters split disjointly by $q$ modulo $m/\gcd(d,m)$, making the next branch constant. It propagates the initial and current progressions exactly to each child. Singleton leaves simulate until strict descent or target entry. Each node either discharges a disjoint range or splits it into such children; by induction its total coverage is exact. A non-target cycle's minimum cannot descend, so verified descent for all smaller seeds excludes it. Every overflow, iteration-cap event, or mismatch of the total coverage is an error, not a successful certificate.

Across the 61 clocks, nine-expansion thresholds discharge 289,906,419 initial-seed obligations using 2,130,922 compressed nodes; ten-expansion thresholds discharge 307,354,827 obligations using 2,170,305 nodes. Total 597,261,246 obligations (with multiplicity), 4,301,227 nodes and 2,927,596 singleton leaves. The maximum threshold is 268,435,456 (Menger sponge); the maximum checker depth is 3280. These are exact finite certificates, not a sampled orbit census, and exclude any periods having exactly nine or ten expanding branches in the reconstructed definitions. Combined with the previous exclusions, any competing cycle must have at least eleven expanding branches. No upper bound on the number of expanding branches of arbitrary cycles is proved.

## 7. Formalization boundary (K-L6)

The source GFG10PR7S7LMAHIJKL.lean includes concrete modular contradictions, a general progression-intersection obstruction and a finite count-capacity lemma. RealDensityHeight.lean imports Mathlib and the previous infinite Nat suffix-minimum construction, defines the real log envelope and an epsilon formulation of zero normalized lower rate, and formalizes the transfer in both directions with an explicit quantitative bounded-gap tradeoff hypothesis in the converse. It also supplies the equivalence between the affine-constant epsilon formulation and the ordinary epsilon subsequence formulation. The prior mathematical argument derives the tradeoff from prime deficit and sufficiently large record states; that arithmetic assembly is not formalized here. Consult the accompanying verification record for actual build status. Sources alone are not kernel verification. No new axiom is postulated; no proof of K-L4 is asserted.

## 8. Research significance and next step

K-L1 and K-L2 are resolved in the exact finite-word and finite-modulus senses stated. K-L3 yields exact multi-cell certificates and two explicit impossibilities but not every infinite chain. K-L5 is extended to ten expanding steps with no period cap. K-L6 separates the real analytic implication from the catalogue-specific arithmetic hypothesis. K-L4 remains the decisive question: rule out positive-density recurrence of productive words anchored at actual infinite records. A sufficient next objective is the Sublogarithmic Persistent-Survivor Cardinality Conjecture, $H(X)=o(\log X)$, for each reconstructed clock. It is stronger than necessary and may be difficult; it is not presented as a proof. Independently, cycle exclusion with eleven or more expanding branches remains open. All results concern the archived reconstructed definitions, not independent confirmation of all original catalogue statements.

## References and reproducibility

[1] Manoharan, I., GFG-10: exact arithmetic-compatible survivor-density decay and descent audit, LemmaPilot / FractalDynamicsAtlas, 24 December 2026 (prior AI-assisted research note, corrected catalogue PR 25).

[2] Manoharan, I., Exact Future-Minimum Cells, Density-Height Equivalence, and Eight-Expansion Cycle Exclusion, 25 December 2026, FractalDynamicsAtlas PR 48. Prior mathematical input and exact verification evidence.

[3] This packet: audit.py, record_graph.py, record_graph.json, cycles_9_10.py, thresholds.json, cylinder_descent.c, run_cycle_cover.py, cycle_cover.json, test_kl.py, Lean files and the reproduction workflow. All computations use exact integer or rational arithmetic; the clock definitions are reconstructed, not externally certified. AI-assisted derivation and drafting; independent mathematical review requested. Neither peer review nor upstream integration is claimed.
