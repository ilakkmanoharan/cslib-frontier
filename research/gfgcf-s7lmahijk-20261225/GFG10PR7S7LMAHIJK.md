---
title: "Exact Future-Minimum Cells, Density-Height Equivalence, and Eight-Expansion Cycle Exclusion"
author: "Ilakkuvaselvi Manoharan (research project owner)"
date: "25 December 2026"
---

**AI-assisted working preprint; not peer reviewed.** Universal convergence is not established. The results below distinguish ordinary mathematical proofs, exact finite computation, and Lean supporting declarations.

## Abstract

For a residue-affine positive-integer map under a uniform prime-deficit certificate, we prove that the lower asymptotic density of strict future minima is zero if and only if the lower exponential growth rate of an infinite injective orbit is zero. The converse uses a partition into bounded-duration groups of successive records, whose nonneutral slope products force uniform multiplicative gains at sufficiently large states. We characterize the exact arithmetic-progression cells for consecutive future minima conditional on the terminal state being a strict future minimum. Their displacement sequences are explicit integer progressions. A positive-density record family forces a fixed productive finite word at positive upper density; its normalized displacement has simultaneous positive real and vanishing prime-adic limits under supercritical pressure. An explicit modulus-six countermodel demonstrates that prime deficits, separation above growth, negative uniform mean log slope and a designated positive target cycle are not sufficient for universal record-density exclusion outside the catalogue. Finally, all 61 reconstructed clock definitions pass period-independent seven- and eight-expansion cycle exclusion by 448,507,350 exact seed-threshold checks with multiplicity.

## 1. Definitions and prior hypotheses

Let $T(mq+r)=a_rq+b_r$ for $0\leq r<m$, where $m\geq2$, all multipliers $a_r$ are positive and the map preserves positive integers. Write $x_t=T^t(n)$, $s_r=a_r/m$, $c_r=b_r-a_rr/m$ and $P_t=\prod_{j<t}s_{r_j}$ with $r_j=x_j\bmod m$. Then $x_{t+1}=s_{r_t}x_t+c_{r_t}$. The previous record [1] certifies uniform prime deficits on the residue overgraph, including non-unit branches. Let $b$ be any certified block length with positive prime deficit. For every realized block of length $k\geq b$, the reduced slope denominator is divisible by a prime, so its product is not one.

Let $F=\{t:x_{t+k}>x_t\ \forall k\geq1\}$, $R(N)=|F\cap[0,N)|$, $\delta=\liminf R(N)/N$ and $\gamma=\liminf \log x_N/N$. An injective positive-integer orbit tends to infinity: any finite range can be visited only finitely many times. Thus its suffix minimum is attained uniquely and the strict future-minimum times form an infinite sequence.

## 2. J-K1: exact local record-gap cells

Fix a nonempty realized residue word $w$ of length $k$. Let $(A_j,B_j,D_j)$ be the exact prefix coefficients, with $D_j=m^j$ and $T^j(x)=(A_j x+B_j)/D_j$ on its cylinder. The joint congruence solver yields one exact residue class $x\equiv r\pmod H$ or the empty set.

**Theorem 1 (record-gap cell).** For an injective orbit, times $t$ and $t+k$ are successive strict future minima if and only if $t+k$ is a strict future minimum and the finite local block satisfies

$$x_t<x_{t+k}<x_{t+j}\quad(1\leq j<k).$$

The second inequality is vacuous for $k=1$. Necessity: every earlier intermediate state is larger than the terminal suffix minimum, with equality excluded by injectivity. If an intermediate state were smaller than the terminal minimum, the smallest such intermediate state would itself be a strict record (because the terminal state is a strict future minimum), contrary to consecutiveness. Sufficiency: the intermediate states exceed the terminal state and cannot be strict future minima, while all future values exceed the initial state.

For the selected word the local inequalities become

$$ (A_k-D_k)x+B_k>0, $$

$$ (A_jD_k-A_kD_j)x+B_jD_k-B_kD_j>0.$$

Intersecting all these linear constraints with positive integers and the joint congruence class gives an exact progression cell, possibly empty, finite or unbounded. Its least feasible element is $x_*$. Write $A=A_k,B=B_k,D=D_k$. The displacement $\Delta=T^k(x)-x$ at $x=x_*+Hq$ is exactly

$$\Delta=\Delta_*+\frac{(A-D)H}{D}q.$$

Both coefficients are integers: the cylinder realizes every admissible positive seed and $D/\gcd(A,D)$ divides $H$. When $A\ne D$, the displacement lattice has nonzero stride. If $A=D$, translation must be handled separately; the certified deficit excludes this for $k\geq b$. All statements refer to *conditional* record gaps, not a certificate that the endpoint is an infinite strict future minimum.

The exact solver implements interval intersection, congruence membership, and displacement transport. A local-gap test is compared with independently iterated orbit values. For finite suffix records the sampled prefix was truncated before its first repeated state; otherwise duplicate terminal values could invalidate a strict intermediate inequality.

## 3. J-K2 and J-K4: quantitative density-height equivalence

**Theorem 2 (record-count lower bound).** Put $v_t=\min_{j\geq t}x_j$. The sequence $v_t$ is nondecreasing and $v_{t+1}>v_t$ exactly when $t\in F$. Let $G>0$ be any uniform bound for positive one-step log gains (for instance $G=\log(1+\max_r s_r+\max_r |c_r|)$). On a rise, $v_t=x_t$ and $v_{t+1}\leq x_{t+1}$; off a rise the gain is zero. Therefore

$$\log v_N-\log v_0\leq G R(N).$$

For every $N$, choose $j_N\geq N$ attaining $v_N$. Since log height is nonnegative, $\log x_{j_N}/j_N\leq\log v_N/N$. This gives $\gamma\leq G\delta$. In particular, zero lower record density implies subexponential subsequence growth without invoking positive lower pressure.

**Theorem 3 (short groups force a growth quantum).** Fix an integer $K\geq b$. Group successive strict record gaps in nonoverlapping groups containing $b$ gaps each, so the length of every group is at least $b$. Let $C_K$ bound the absolute accumulated real affine offset for every block of at most $K$ steps; it is finite by the finite branch set. For a group of duration $k\leq K$, its slope is $A/m^k\ne1$. If the slope were below one, it would be at most $1-m^{-K}$. Once $x>2C_Km^K$, the endpoint would be smaller, contradiction. Thus the slope exceeds one and is at least $1+m^{-K}$. For every sufficiently late short group,

$$ x_{t+k}\geq (1+(2m^K)^{-1})x_t. $$

Let $\lambda_K=\log(1+(2m^K)^{-1})$. Up to time $N$, the number of completed long groups is at most $N/(K+1)$, since each has duration at least $K+1$. The number of completed short groups after the fixed threshold is at most $\log x_N/\lambda_K$: their record heights increase multiplicatively, long groups preserve monotonicity, and the last completed record is no larger than $x_N$. Counting the bounded initial and final incomplete groups gives

$$ R(N)\leq bN/(K+1)+b\log x_N/\lambda_K+O_K(1). $$

Along a subsequence attaining the lower exponential growth rate,

$$\delta\leq b/(K+1)+b\gamma/\lambda_K.$$

In particular $\gamma=0$ implies $\delta\leq b/(K+1)$ for every $K$, hence $\delta=0$. Together with Theorem 2 this proves the equivalence $\delta=0\ \Leftrightarrow\ \gamma=0$. The argument requires no probabilistic independence and applies to non-unit maps. The equivalence itself is not a proof that either quantity vanishes on all catalogue trajectories.

## 4. J-K3: recurrent productive words and dual arithmetic limits

Suppose $\delta>0$. Choose $K$ so that $1/(K+1)<\delta/(2b)$. The group count and long-duration budget imply a positive lower linear count of completed short groups. Only finitely many words have length at most $K$, so at least one productive word $w$ occurs at positive upper time density among these disjoint groups (not necessarily positive lower density for a single word). Its slope $S=A/D>1$ and all sufficiently large starts lie in the exact cell of Theorem 1.

Under the prior pressure-height theorem [1], positive lower growth implies $h_t=x_t/P_t\to H_\infty>0$ in the reals. The normalized displacement at each occurrence of this fixed word is

$$z_t=(x_{t+k}-x_t)/P_t=(S-1)h_t+B/(DP_t).$$

It converges in the reals to $(S-1)H_\infty>0$ along the occurrence times. At any certified prime, the integral displacement gives $v_p(z_t)\geq d_p\lfloor t/b_p\rfloor$, using $P_t=A_t/m^t$. The exact progression and simultaneous limits constrain the same normalized arithmetic observable. They are compatible across different completions and do not themselves establish a contradiction.

## 5. Local-global obstruction: an exact non-catalogue countermodel

The missing argument must genuinely use catalogue-specific arithmetic, not only prime deficit, separation from growth, negative uniform mean log slope and a designated target cycle. Define a positive-integer map modulo six with arrays

$$a=(8,1,8,1,8,1),\qquad b=(0,1,4,1,6,1).$$

On even inputs $T(2y)=2\lceil4y/3\rceil$ for positive $y$, so every even seed stays even and grows at least geometrically by $4/3$. The orbit is injective, for every even seed $F=\mathbb N$, and $\delta=1$. On odd input $1$, $T(1)=1$. Every branch multiplier is coprime to three, and the uniform three-adic deficit is one per step; its log separation rate is $\log3>(6/5)\log(4/3)$. The uniform residue-average log slope is negative since $8^3<6^6$. Thus these structural premises alone do not exclude positive-density future minima. This is an illustrative map outside the reconstructed catalogue; it is not a counterexample to Collatz or any listed catalogue conjecture. The invariant even subset is explicit, and further pointwise lifting/reachability information is indispensable.

## 6. J-K5: all-period seven- and eight-expansion cycle exclusion

Use the earlier slope-profile sieve [1]. If a cycle has minimum at least $N$, each actual ratio $T(x)/x$ lies in an exact rational interval for its slope class. The absence of consecutive neutral slopes implies that the number of neutral steps is at most the number of nonneutral steps. The cyclic product equals one; for a fixed strict expansion count $e$ the product of maximum expanding, neutral and contracting ratios gives a finite upper bound on strict contraction count once $N$ is large enough. Hence no period cap is assumed. Enumerate all slope histograms under that derived bound, retaining only those whose interval product contains one and whose periodic prime deficits are compatible. Increase $N$ until none remain.

For each of 61 clock definitions and each of seven and eight strict expansions, the rational sieve yields a threshold; then check every smaller positive seed by exact strong induction. The C checker uses unsigned 128-bit multiplication, verifies the target cycle, and rejects zero, overflow or step-cap exhaustion rather than counting them as successes. All 122 cases passed. Seven expansions: 42,968,811 checks, maximum threshold 33,554,432 (Menger sponge). Eight expansions: 405,538,539 checks, maximum threshold 268,435,456 (Menger sponge). Total 448,507,350 checks counted with multiplicity. The maximum finite-check state was 1,687,842,485,636; maximum descent-or-target latency 3,280. Together with preceding certified exclusions, a competing cycle must have at least nine strict expansions and at least one strict contraction per least period. Unrestricted expansion counts remain open.

The local gap audit additionally passed 32,940 exact word-membership comparisons, 4,557 finite-record gap checks, 4,557 displacement checks and 4,338 prime-deficit group checks. These finite observations are regression evidence only, not a claim of infinite record membership or universal descent.

## 7. J-K6: Lean scope and next research objective

The accompanying Lean 4.19 source constructs a minimum of every infinite natural-valued suffix using well-ordering, defines a noncomputable suffix envelope, proves that rises coincide with strict future records, and derives a quantified linear lower record count for an arbitrary natural-valued height with bounded gains and a linear lower bound. It also formalizes the exact affine displacement-difference identity and finite long-duration/short-gain counting budgets. GitHub Actions run 51851507096 passed the Lean build and seven-declaration axiom audit, with no sorryAx. The checked declarations use propext and Quot.sound, and Classical.choice where required. See the separate CI record. Real logarithmic analysis and the equivalence in Theorem 3 are not yet fully formalized. No universal convergence theorem is asserted.

**Next conjecture (J-K-L): Catalogue-Compatible Productive Record-Cell Recurrence Exclusion.** Prove that no realized infinite injective survivor has a positive-density family of disjoint consecutive record groups with bounded durations and nonneutral expanding block slopes. Equivalently it is sufficient to rule out positive upper density of occurrences of each fixed productive gap-group word at true strict future-minimum anchors (a potentially stronger requirement). The countermodel specifies why the needed certificate must incorporate catalogue-specific exact lifting or invariant-set elimination. Finite candidate cells and finite suffix records are necessary tools, not substitutes for that infinite condition. Independent unrestricted mixed-cycle exclusion remains required.

## References

[1] I. Manoharan, Prime-Adic Height Separation, Tilted Future Records, and Six-Expansion Cycle Exclusion (2026), AI-assisted working preprint. https://sci-layer.vercel.app/articles/gfgcf-prime-adic-height-records ; https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/47 . This work extends the preceding framework and makes no assertion of peer review or priority of the standard suffix-envelope construction.
