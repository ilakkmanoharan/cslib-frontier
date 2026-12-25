# FDA-C2-R-LP-B-S1: Lexicographic dominant splices and sparse-tail obstructions
Research phase XIII — 2026-12-25 — Ilak research program

**Status: restricted theorems and exact computational certificates; universal conjecture OPEN.** No unrestricted Collatz proof is claimed. Arithmetic enumeration is external to the Lean kernel.

## 1. Definitions and conditional reduction

For positive integers let T(n)=n/2 if n is even and (3n+1)/2 otherwise. Let a_t(n) count the odd steps through t, G_t(n)=3^{a_t(n)}/2^t, and h(n)=inf{t>=1:G_t(n)<1}, with infinity if this set is empty. Strict survival through H means h(n)>H. The lift count is lambda(n)=wt(n-1), where wt is ordinary binary Hamming weight. R(n)=(lambda(n),n) is ordered lexicographically.

A dominant splice (n,t;m,s) requires positive m, T^t(n)=T^s(m), h(m)>s, and G_t(n)<=G_s(m). If h(m) is finite then h(n)<=t+h(m)-s: apply the common suffix through h(m)-s, multiplying the prefix gains. In particular, h(n)=infinity implies h(m)=infinity. If every infinite survivor admits a splice with R(m)<R(n), choose a survivor of least lift weight and then least integer; the splice contradicts this choice. Thus S1 implies universal finite coefficient failure. The separately established necessary condition for divergence then excludes divergent orbits; unrestricted cycle exclusion is still required.

## 2. Exact cofinal classification for bounded forward horizons

Fix H and a canonical strictly surviving representative 1<=r<=2^H. Put D=2^H, p=wt(r-1), K>p, d=K-p, and n=r+D Q where wt(Q)=d. These are exactly the weight-K seeds in the cylinder. Fix a replacement horizon bound S>=H. At each forward time 0<=t<=H write x=T^t(r), a=a_t(r), A=3^a. For each strictly surviving replacement word of length 0<=s<=S, let its unique positive canonical seed be u in [1,2^s], endpoint y=T^s(u), b=a_s(u), B=3^b. The canonical endpoint invariant 1<=y<=B follows from lifting by the odd numerator at every step (Phase XII). The prefix shift identity gives the exact matching equation
```
x+A*2^(H-t)*Q = y+B*q',   m=u+2^s*q',   q' >= 0 integer.
A*2^s <= B*2^t.
```

### Integer multiplier criterion (b<=a)

Congruence B|(x-y) is necessary and sufficient for attaining a nonnegative quotient on the cylinder: x>=1, 1<=y<=B, so an integral (x-y)/B is nonnegative. Put
```
c=A/B,  m0=u+2^s*((x-y)/B),  E=2^(s+H-t)*c.
m=m0+E*Q,   W=wt(m0-1)+wt(c)*d.
```
Then 1<=m0<=E<=D: x<=A*2^(H-t) by the canonical interval at t, and the last inequality is dominance. Binary weight is subadditive under addition and submultiplicative under multiplication by binary expansion, so lambda(m)<=W. If W<K, every Q gives rank decrement. If W=K, the same holds whenever m<n. In particular E<D yields a cofinal decrement, and E=D with m0<r yields a uniform decrement. For E<D the exact cutoff is max(0,floor((m0-r)/(D-E))+1); every exact-d tail has Q>=2^d-1, so a cutoff at most 2^d-1 certifies the entire cylinder. Gain dominance also implies s<=t whenever b<=a; all these choices therefore already occur at S=H.

### Sparse-tail necessity (including division splices)

If the criterion above fails for every nondivision candidate, no finite replacement horizon S can guarantee rank decrement uniformly for all sufficiently large Q of exact weight d while restricting the forward time to t<=H.

Proof: choose tails with arbitrarily high, mutually separated one-bits. For the finitely many compatible nondivision candidates, choose spacing exceeding every coefficient and intercept bit length. In m-1=(m0-1)+E Q the shifted copies of c are disjoint from one another and the intercept, and lambda(m)=W exactly. If W>K no such candidate decreases rank. If W=K and no cofinal criterion holds, E=D and m0>=r, so m>=n.

For a division candidate b>a, put M=3^(b-a)>1. A|(x-y) is necessary, and if it holds write C=(x-y)/A (possibly signed). Then
```
q'=(2^(H-t)*Q+C)/M.
```
Let the top bit of Q be at L and its lower part Qlo. Choose a fixed g and a sufficiently long gap such that |2^(H-t)*Qlo+C|<P=2^(L+H-t-g). Write 2^g=M k+v with 1<=v<M (M odd), and e=2^(H-t)*Qlo+C. For an integral q', M q'=P(Mk+v)+e implies Pk<=q'<P(k+1). Thus floor(q'/P)=k=floor(2^g/M). Take B0=bit_length(3^S) and g=(K+1)B0. Binary long division of 1/M in radix 2^B0 has nonzero remainder at every stage (odd M>1 cannot divide any power of two), and every digit is nonzero since 2^B0>M. The first K+1 digits occupy disjoint B0-bit blocks in k; hence wt(k)>=K+1. Consequently wt(q')>=K+1 and lambda(m)=wt(u-1)+wt(q')>K. Choose the common gaps sufficiently large for all candidates simultaneously. For each finite S there are arbitrarily large such Q; a compatible division splice cannot decrease rank. This proves the assertion.

Therefore a single cofinal nondivision witness exists if and only if the entire exact-weight cylinder can be covered cofinally by a finite dominant-splice menu with t<=H and any finite S>=H. The obstruction concerns *uniform bounded forward horizons*, not unlimited t,s, and the resistant integers need only survive H. It does not refute S1. Actual admissibility in the lift tree can eliminate these separated-tail examples.

## 3. Exact lexicographic tie family

For every integer L>=0,
```
n = 56731 + 2^(22+L)
m = 31911 + 9*2^(18+L)
t=9, s=5, a=6, b=4
T^9(n)=T^5(m)=80777+5971968*2^L
G_5(m)/G_9(n)=16/9
lambda(n)=lambda(m)=11, m<n.
```
The low shifted binary blocks have weights 10 and 9; the high blocks have weights 1 and 2 respectively and do not overlap them. Canonical residues give the strict replacement prefix through step 5. The replacement base 31911 fails at 59; if L>=41 its high shift starts at bit >=59, so h(m)=59 and h(n)<=63. Direct exact evaluation for 0<=L<=40 yields h(m)<=123, giving h(n)<=127 by transfer; the direct finite evaluations actually give h(n)<=123. Thus the whole infinite family is excluded with an explicit uniform bound, demonstrating a genuine equal-weight rank reduction.

## 4. Exact rank sieve and restricted certificates

At H=22 enumerate all 93,222 strict words. The disjoint positive-tail classification is:

- K=11: 23,775 feasible positive-tail classes, of which 1,882 decrease weight, 125 have an equal-bound smaller-magnitude certificate, and 21,768 fail the cofinal criterion. All 2,007 qualifying classes meet the cutoff uniformly. Another 54,733 words exceed weight 11 and 14,714 have zero tail.
- K=12: 38,489 feasible positive-tail classes; 4,033 weight drop, 185 lex tie, 34,271 obstructed. All 4,218 qualifying classes meet the cutoff. Another 38,496 words exceed K and 16,237 have zero tail.
- Small exhaustive independent H=14 candidate comparisons at K=10,11,12 agree with the optimized sieve for the 604, 684, and 723 feasible positive-tail words respectively.
- Sparse obstruction examples r=2047,2559,27, K=11, H=22, S=24 with gaps 1002 have minimum compatible division weight 517,1018,3020 respectively and no integer-multiplier rank decrement. Their actual first failures are 58,40,59. They are not infinite survivors.

The optimized menu keeps a Pareto record of replacement words by length, minimum canonical seed weight, and then smaller seed. For b<=a the quotient intercept depends only on b and matching y; earlier lengths with <= weight give <= W and no larger slope. At a tied length and weight the smaller canonical seed has no larger intercept. Thus discarding dominated options preserves the cofinal criterion. Zero-tail rule codes merely indicate existence/nonexistence of a stored certificate, not a full no-splice classification.

## 5. Exhausted parent frontier and partial depth-eleven exhaustion

The lift tree starts at n=1; a new set bit 2^j in n-1 is admissible only if the alternate choice at its first altered parity preserves all coefficient prefixes through j+1. Since parity prefixes depend only on low bits, if a parent has finite h, a next lift must have j<h(parent); otherwise that failure is unchanged. Each positive seed either is an admissible leaf or has an earlier failed prefix. A complete exhaustion with zero unresolved nodes at a given lift depth thus certifies all seeds up to that depth, not just seeds up to a size cutoff. At each j<h the alternate slack is tested by comparing 3^(a_j+1-w) with 2^(j+1), where w is the parent's bit at step j. This compares the actual flipped parity at that step.

The independently recomputed depth-ten frontier agrees with Phase XII: 5,181,128,067 admissible tenth-lift parents, maximum h=1010, zero unresolved under cap 4096. Counting their admissible next edges gives **117,852,498,881** distinct admissible eleven-lift children. This is a frontier count, NOT full exhaustion of the eleven-lift children. All 67,922,994 children in the positive-tail lower-weight class transfer to the previously exhausted <=10-lift class, so h<=1010+22=1032. The 5,249 children in the positive-tail lex-tie class are separately directly extracted and individually checked: 4,747 transfer with exactly equal weight and smaller seed, 502 with lower weight. Maximum h(child)=287, maximum h(replacement)=289, zero unresolved. The remaining rank-table categories and counts are in frontier11.json; they are not automatically exhausted by the rank test. All 14,714 strictly surviving zero-tail H=22 seeds of weight 11 have h<=221 by direct evaluation.

A second, independently generated strict H=22 prefix traversal exhausts all possible admissible next lifts for seeds of total weight 11 with d<=5 high one-bits above the low 22 binary positions of n-1. Exact results by d:
```
d  strict roots  final admissible children  max h  unresolved
0       14,714              14,714           221       0
1       11,063             142,854           414       0
2        6,942           1,432,907           438       0
3        3,611          13,954,347           574       0
4        1,521         117,908,269           696       0
5          494         689,651,990           879       0
```
Thus **every n>0 with lambda(n)=11 and wt((n-1) mod 2^22)>=6 has h(n)<=879** (early failures also satisfy the bound). Direct GMP recursion independently agrees with the optimized low-word/GMP method for d<=4. The d=5 result is external arithmetic via the optimized method only. These populations overlap the rank-sieve populations; do not add them as disjoint progress. The remaining d=6,7,8 families requiring further exhaustion have 120,22,2 strict roots respectively at this horizon; positive-weight seeds with fewer than three low bits have no strict H=22 prefix in this exact enumeration.

## 6. Formal verification and limitations

LexRankSplice.lean adds 15 declarations checked on GitHub Actions at commit 6d78d2beff1c20dd9a5eaea3035672bf99d88a11 (run 51739187049): well-founded rank induction, exact binary block concatenation and padding, repeated nonzero block/quotient bounds, leading-block forcing, alternate slack/terminal tests, concrete repeated-third blocks, equal-weight family rank and endpoint algebra. These support but do not formalize the entire cofinal theorem, enumeration or universal rank decrement. The analytic proofs above and external integer computations are distinct from the Lean kernel results.

The unrestricted conjecture S1 remains open. A fixed finite forward horizon cannot be established merely from a cofinal sparse-tail heuristic. A sharper objective S1-A is arithmetic rank coverage along actual admissible lift edges, leveraging the failure of their lower-weight ancestors to bound allowable gaps. S1-B is complete depth-eleven exhaustion of the remaining d=6..8 classes (including any overlaps with the existing certificates). S1-C is an unbounded-horizon or uniformly rank-decreasing splice theorem for hypothetical infinite survivors. FDA-C3 unrestricted cycle exclusion remains open independently.
