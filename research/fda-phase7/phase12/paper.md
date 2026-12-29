# Dominant splice completeness: binary lift ranks, canonical endpoint profiles, and the ten-lift exhaustion

**Ilakkuvaselvi Manoharan** · ORCID 0009-0008-8073-5416 · 24 December 2026 (Central time)

Phase XII — FDA-C2-R-LP-B-S. AI-assisted research draft (ChatGPT GPT-6.2). Not peer reviewed. Universal dominant splice completeness and unrestricted cycle exclusion remain open.

## Abstract

We derive an exact canonical-endpoint alignment formula for strict shortcut-Collatz parity words with different odd counts. Its affine replacement acts on binary lift digits, permitting weight-decreasing splices even without a magnitude decrease. A lexicographic (lift weight, magnitude) ranking gives an alternative sufficient route to exclude all positive strict coefficient survivors. We derive a separate pointwise restriction on the ternary valuation of an endpoint plus one for a hypothetical minimal survivor. An exact finite sieve identifies families reducing the binary lift count. Most decisively, a compressed, exact low-word/GMP search exhausts every canonical child through lift depth ten: 5,181,128,067 admissible depth-ten nodes, all with finite coefficient failure, maximum horizon 1,010. This extends the prior depth-nine certificate without a seed magnitude cap. The unrestricted case remains unresolved.

## 1. Statement and definitions

Let T(x)=x/2 for even positive x and T(x)=(3x+1)/2 for odd positive x. Let o_t(x) count odd steps in the first t iterates, G_t(x)=3^{o_t(x)}/2^t, and h(x)=min{t>=1:G_t(x)<1}, infinity if none. At t>0 equality G_t=1 is impossible. This is a **coefficient** failure horizon, which is distinct from the usual stopping time at which T^t(x)<x.

Phase XI proved the dominant splice transfer: if T^t(n)=T^s(m), G_s(m)>=G_t(n), and the prefix of m is strictly surviving through s, finite h(m) implies h(n)<=t+h(m)-s. In particular a strict survivor transfers strict survival to m by contraposition. A least hypothetical positive strict survivor cannot admit a dominant splice from a smaller positive integer. The stated dominant splice completeness conjecture is equivalent to absence of strict survivors: if it holds, the least survivor yields a contradiction; if strict survivors do not exist, its implication is vacuous. Earlier Phase VIII reductions identify strict-survivor exclusion with divergence exclusion, not unrestricted cycle exclusion.

Here write w_2(n) for binary popcount of n, and lambda(n)=w_2(n-1) for the number of nonzero lift digits of positive n.

## 2. Canonical endpoint interval and dyadic shift

For a parity word v of length t and odd count a, its least positive representative r lies in [1,2^t]. Write x=T^t(r), A=3^a. For every q>=0,

    T^t(r+2^t q)=x+Aq,

with identical first t parities. This follows by induction on t: a shift by 2d preserves parity and shifts the next iterate by d (even) or 3d (odd).

In fact the canonical endpoint obeys the exact invariant

    1 <= x <= A.

Start with empty word r=x=A=1. At the next parity choice, either x itself or x+A is the pre-step endpoint of the new canonical representative, because r is either retained or increased by the next binary lift 2^t. The two choices have opposite parity (A odd) and both lie in [1,2A]. The even image lies in [1,A]; the odd pre-step value is at most 2A-1 so the odd image belongs to [1,3A]. This proves the invariant for every word, including non-surviving ones.

Consequently for a fixed odd count, congruent canonical endpoints modulo A must actually coincide, because they are the unique positive representatives in [1,A].

## 3. Mixed-odd-count lift-weight theorem

Let v and w be strictly surviving words of lengths t and s, odd counts a and b<=a, canonical seeds r and u, and endpoints x and y. Put A=3^a, B=3^b, c=A/B. Assume that x=y mod B and

    A*2^s <= B*2^t.

Since 1<=y<=B, put d=floor((x-1)/B); x=y+Bd. For every q>=0 define

    n=r+2^t q,    m=u+2^s(d+cq).

Then, exactly,

    T^t(n)=x+Aq=y+B(d+cq)=T^s(m),
    G_t(n)<=G_s(m).

The gain inequality implies s<=t. Positivity and realization of both words are automatic. Also, because r-1<2^t and u-1<2^s, the low and high binary blocks are disjoint:

    lambda(n)=w_2(r-1)+w_2(q),
    lambda(m)=w_2(u-1)+w_2(d+cq).

Binary weight is subadditive under sums and submultiplicative under products: concatenate representations as sums of powers of two; multiplying two such representations gives the pairwise exponents, and normalizing carries cannot increase term count. Hence

    lambda(m) <= w_2(u-1)+w_2(d)+w_2(c)*w_2(q).

For a registered budget K and p=w_2(r-1)<=K, a sufficient uniform reduction certificate over all seeds in this cylinder with lambda(n)<=K is

    w_2(u-1)+w_2(d)+w_2(c)*(K-p) < K.                 (W)

When a=b, c=1,d=0, so the exact weight difference is w_2(u-1)-w_2(r-1), independent of q or K. The same-odd-count family can therefore give an unconditional one-rank decrement across every high-bit extension. When b<a, (W) can still hold on sufficiently sparse cylinders; this is a stronger arithmetic use of lift count than requiring m<n.

If the lower-weight budget K-1 has been exhausted, (W) proves finite failure of n even when m>=n. More generally use the lexicographic rank (lambda(n),n): if every strict survivor admits a dominant splice into a smaller rank (weight decrease, or equal weight and smaller seed), choose a least weight survivor and then least positive such seed. Its replacement must also strictly survive by Phase XI, contradicting minimality. This is a sufficient alternative to magnitude-only splice completeness, not a proof of the universal rank-decrement property.

### Explicit mixed-count cylinder

For q>=0 take

    n=3039+4096q,     m=2279+3072q.

The canonical original word 111110011010 has t=12, a=8, r=3039, x=4870. The replacement 1110111010 has s=10, b=7, u=231, y=496. Both strictly survive, and x=y+2*2187. Thus c=3,d=2 and both endpoints are 4870+6561q. The gain ratio is 4/3. Moreover

    lambda(n)=9+w_2(q),
    lambda(m)<=6+2*w_2(q).

Whenever w_2(q)<=2, the replacement has strictly lower weight, at most ten lifts. This supplies a uniform pointwise finite-failure result for an infinite class of eleven-lift seeds when the ten-lift budget is exhausted. No upper bound on q's magnitude is required. Since t-s=2, the depth-ten result below gives h(n)<=1012.

## 4. A ternary inverse-run obstruction

Let n be a hypothetical least positive strict survivor and x=T^t(n) for t>=1. All G_t(n)>1 and affine corrections are nonnegative, so x>n. Any positive strict replacement prefix reaching x with gain >=x/n forces its seed m<n, because x=G_s(m)m+C/2^s with C>0 for a nonempty strict prefix. This would contradict leastness.

In particular write x+1=3^d q for d=v_3(x+1), q>=1 coprime to 3. If d>=1, the all-odd inverse seed is m=2^d q-1. Its first d steps are odd, reach x, and its gain is (3/2)^d. Consequently a least positive strict survivor must satisfy

    (3/2)^v_3(T^t(n)+1) < T^t(n)/n       (t>=1).

Also n+1 is not divisible by 3 (the one-step odd predecessor would be smaller with higher gain). For the alternative least-weight rank, the same inverse seed obeys

    lambda(m) = d-1+w_2(q-1),

because m-1=2^d(q-1)+(2^d-2), with d-1 ones in the low block. If (3/2)^d>=G_t(n) and this weight is below lambda(n), the candidate survivor is excluded regardless of its magnitude. This is an exact pointwise obstruction across every horizon. There is no established proof forcing a positive survivor to violate it.

## 5. Exact finite lift-weight sieve

At forward horizon H=22, enumerate strict parity prefixes by the canonical-endpoint update and index potential replacements by odd count and positive endpoint residue. For each b<=a, all candidates of odd count b with gain at least the original lie at lengths s<=t. Keep length/weight Pareto minima, then apply (W); a direct failure at/before H is kept separate. The binary table is indexed by (n-1) mod 2^H. A residue with more than K low set bits is infeasible for an at-most-K-lift seed. Each kept replacement is replayed with several allowed quotients.

For K=10: 93,222 strict length-22 words; 69,447 infeasible; among 23,775 feasible survivor residues, 1,824 same-count and 1,324 mixed-count certificates, 20,627 uncovered; 25,152 sample checks. For K=11: 54,733 infeasible; among 38,489 feasible survivor residues, 3,859 same-count and 2,185 mixed-count certificates, 32,445 uncovered; 43,918 sample checks. These are exact class counts, not probabilities about actual lift children. The K=11 certified classes give h<=1031 using the ten-lift theorem (t-s<=21), for any seed with lift weight <=11 in the covered classes.

On the actual depth-ten frontier (Section 6), 1,065 nodes fail by horizon 22; 3,361,945 have same-count lower-weight certificates, and 1,562 mixed-count lower-weight certificates; 5,177,763,495 are not covered by just this weight sieve. The modest actual coverage emphasizes why extrapolating finite residue proportions is insufficient.

## 6. Full exact ten-lift exhaustion

The canonical lift tree has root (r,L)=(1,0). A finite-failure node of representative r with h(r)>L can admit its next lift only at j in [L,h(r)-1]. The child n=r+2^j shares the prefix through j; the endpoint at j is shifted by 3^{o_j(r)}, flipping parity. Keep the child precisely when its coefficient survives through j+1. Recursing over these choices is exhaustive, with distinct increasing lift positions. At a retained node, h is computed exactly or the guard cap reports unresolved. The previous independent Phase X depth-nine scans gave 235,435,908 depth-nine nodes, all h<=818.

We scan every such parent and independently count all admissible tenth lifts: 5,181,128,067. The maximum split j is 817. For full failure checks, use a compressed leaf arithmetic algorithm:

* For a child after the alternate parity step, retain its low 63 bits obtained by shifting the low 64 bits of the parent's endpoint plus the odd numerator. Unsigned wrap is reduction mod 2^64 and the division by two discards one known bit.
* A block of B steps is determined by the low B bits. Precompute its exact numerator A, additive integer C, and internal parity sequence. Replace the low word by (A*x+C)/2^B, retaining only the remaining known bits. The exact odd threshold at every interior position is tested, so the first failed step is not skipped. Threshold patterns and starting odd-count slack index a finite lookup, whose outcomes are computed from exact integer powers and bits.
* After five 12-bit blocks (60 consumed bits) or equivalent block-width configuration, if there is no failure, reconstruct the full arbitrary-precision child endpoint and apply the recorded affine blocks; continue using exact GMP blocks and a final single-step tail up to guard cap 4096. Never infer failure from the guard cap.
* Enumerate disjoint depth-four prefix subtrees in parallel; aggregate additive counts and maxima. No randomized arithmetic or floating threshold tests.

The 12-bit full scan returned 5,181,128,067 depth-ten nodes, maximum last-lift horizon 818, maximum first failure 1,010, zero unresolved. The combined count from depth zero through ten is 5,428,307,021. Among the depth-ten nodes, 4,779,624,393 failed within the low-word fast path and 401,503,674 required full GMP reconstruction. Replay at depth eight exactly reproduces the prior independent enumeration's node counts and maxima. The separate frontier count exactly matches the full scan's depth-ten node count. The alternate 10-bit-block replay reproduced the entire JSON byte-for-byte, including all level counts/maxima and fast-path/fallback counts; both consume 60 known bits before reconstructing the full endpoint. They share the lift-tree traversal, so are a block-configuration cross-check rather than wholly independent end-to-end algorithms. An independent exhaustive small-horizon sieve (H=14, both budgets) and 20,480 direct big-integer block/threshold checks also passed.

Therefore every positive integer n with lambda(n)<=10 satisfies

    h(n)<=1010.

Proof from the finite certificate: if such an n survived through 1,010, the root's finite failure forces the next nonzero lift before that failure; its actual child survives, so it is one of the enumerated children. Repeat at every finite-failure node, including depth ten (all fail by 1,010). Survival would force at least eleven nonzero lifts, a contradiction. This is not a bound on n's magnitude. Nor does it prove that all those integers reach 1, since coefficient failure of a single positive orbit need not be actual integer descent.

## 7. Formalization and reproducibility

Lean supports the canonical endpoint interval, canonical residue uniqueness, quotient alignment, additive list-of-binary-powers arithmetic, the replacement weight witness, and concrete mixed-word endpoint examples. The list representation length bound is formalized; the identification of minimum representation length with binary popcount and the complete multibillion-node enumeration are analytical/external, not kernel proofs. Nineteen supporting declarations passed [Atlas Lean CI run 51734492765](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51734492765), including the arbitrary-horizon prefix shift, endpoint gain strict-smaller bound and inverse-weight split. Their reported dependencies contain no sorryAx. See README for replay instructions. All generated large weight tables are reproducible, and the SHA-256 digests of the retained summaries check their deterministic outputs.

## 8. Revised open tasks

- **FDA-C2-R-LP-B-S1 (lexicographic completeness):** prove every least-lift-weight strict survivor admits a smaller (lift weight, seed) dominant splice. This would exclude all strict survivors.
- **FDA-C2-R-LP-B-S2 (ternary valuation bridge):** prove a least survivor must have an endpoint violating the pointwise valuation/gain or inverse-lift-weight obstruction in Section 4.
- **FDA-C2-R-LP-B-S3 (depth-eleven closure):** exhaust the finite admissible depth-eleven tree, or certify uniform weight drops beyond the ten-lift frontier. A finite next depth still does not prove all depths.
- **FDA-C3:** unrestricted nontrivial cycle exclusion remains separate and unresolved.

No claim of a complete Collatz proof or original priority is made.
