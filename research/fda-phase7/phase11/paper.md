# Arithmetic contraction-budget discharge via dominant prefix splices

**Ilakkuvaselvi Manoharan** · ORCID 0009-0008-8073-5416 · 24 December 2026 (Central time)

Phase XI — FDA-C2-R-LP-B. AI-assisted research draft (ChatGPT GPT-6.2). Not peer reviewed. The unrestricted conjecture remains open.

## Abstract

We replace a positive integer's surviving shortcut-Collatz prefix by a more strongly expanding prefix from a smaller positive seed which reaches the same endpoint. A finite coefficient failure of the smaller seed then transfers pointwise, rather than merely with high residue density. We derive an exact CRT sieve of such replacement prefixes and a parametric half-size replacement for an initial odd run followed by two even steps. The latter deletes one binary lift and, combined with Phase X's exact nine-lift exhaustion, gives a uniform bound for a class of ten-lift seeds. Exact finite residue coverage increases from about 46.70% to 64.81% at the registered 12/22 horizons. An audit on realized canonical lift edges confirms 287,384 splice transfers. Neither the coverage nor these restricted theorems exclude every strict surviving positive integer.

## 1. Target and prerequisite

Let T(n)=n/2 for n even and (3n+1)/2 for n odd; G_t(n)=3^{o_t(n)}/2^t, where o_t counts odd steps. Define h(n)=min{t>=1:G_t(n)<1}, infinity if none. For positive t equality is impossible. This is coefficient failure, not necessarily actual descent below n.

A canonical admissible child n=r+2^j has h(n)>j+1 and post-split endpoint z=T^{j+1}(n). Its budget discharge asks for some k with G_{j+1}(n)G_k(z)<=1. Since gains multiply, this is exactly finite h(n). The parent r has a finite h(r) and j lies between its last lift horizon and h(r)-1. Phase X exhausted lift counts through nine (maximum h=818), using two arbitrary-precision enumerations with identical results. Every seed whose n-1 has binary weight at most nine has h<=818: if its parity prefix survives, its nonzero lift digits describe an admissible route until its last lift, after which the representative is fixed. A failure before that horizon already suffices. Do not infer actual descent, much less cycle exclusion, from an individual coefficient failure alone.

## 2. Dominant prefix splice theorem

Suppose positive n,m and nonnegative t,s satisfy

    T^t(n)=T^s(m)=x,
    G_t(n)<=G_s(m),
    G_i(m)>1 for every 1<=i<=s.

If h(m)<infinity, then h(m)>s and

    G_{t+h(m)-s}(n)
      =G_t(n) G_{h(m)-s}(x)
      <=G_s(m) G_{h(m)-s}(x)
      =G_{h(m)}(m)<1.

Thus h(n)<=t+h(m)-s. For an admissible child this discharges the exact required budget, because its first coefficient failure must occur after j+1. If m<n, strong induction suffices PROVIDED the smaller seeds have been established finite. A least positive strict survivor can admit no such certificate. We do not assume that every n has a smaller splice or that the parent r has this endpoint.

A restriction h(m)>s is essential; a smaller seed with an early failure alone does not certify the splice.

## 3. Exact affine/CRT class construction

For a word v of length t with a_v odd symbols, put A_v=3^{a_v}, D_v=2^t, C_empty=0. Each added odd step updates C to 3C+D and doubles D; each even step keeps C and doubles D. Then T^t(n)=(A_v n+C_v)/D_v on its parity cylinder.

For replacement w of length s, solve

    m=(D_w x-C_w)/A_w.

Require D_w x=C_w mod A_w. An integral m realizes w: the affine congruence modulo D_w defines exactly the parity cylinder (A_w odd; induction on prefix length proves the bijection). Also m>0: the shortcut map extends to signed integers, preserving nonpositivity, whereas x>0. If n=r+2^H q with H>=t and r in [1,2^H], write x=x_r+A_v 2^{H-t}q. The congruence is

    D_w A_v 2^{H-t} q = C_w-D_w x_r (mod A_w).

If the gcd divides the right side, this is one class modulo 3^{max(a_w-a_v,0)}. Finally m<n is equivalent to

    L n>R,
    L=D_v A_w-D_w A_v,    R=D_w C_v-D_v C_w.

The implemented conservative uniform sieve accepts L>0 and R<L, or L=0 and R<0, ensuring dominance and strict reduction for every positive representative. Other inequalities may work after a cutoff but are deliberately not counted. Replacement words must strictly survive every prefix. Overlapping 3-power congruence classes are nested or disjoint, so deleting contained classes gives an exact disjoint union on a common modulus 2^H 3^S (S bounds replacement length). This is a certificate for an induction reduction, not a probability assertion.

Inverse-only certificates (t=0) cannot reach an n divisible by three: the last odd step makes the residue nonzero modulo three and even steps preserve that property. Positive t overcomes this obstruction.

## 4. Half-size odd-run compression

Suppose the first ell odd steps of n are followed by two even steps, ell>=3. Write n+1=2^ell q, q positive odd. The two even steps impose 3^ell q=1 mod 4. Put m=(n-1)/2, so m+1=2^{ell-1}q. After ell-1 odd steps of m its value y=3^{ell-1}q-1 has y=2 mod 4, since 3^ell q=1 mod 4. Its next two symbols are even, odd. Both words

    n: 1^ell 00   (length ell+2)
    m: 1^{ell-1}01 (length ell+1)

end at (3^ell q-1)/4. Their odd counts equal ell, so the replacement's gain is twice the original's. Its prefix strictly survives: the initial ell-1>=2 odd steps are expanding; the following even step retains gain at least 9/8, and the final odd step expands. Therefore a finite h(m) implies h(n)<=h(m)+1.

For n surviving through ell+2 we necessarily have ell>=4, since 3^ell<2^{ell+2} for ell<=3. For n=4u+3, n-1=4u+2 and m-1=2u; hence popcount(m-1)=popcount(n-1)-1. This is an actual lift-budget decrement, not just an inequality between seed magnitudes. In particular EVERY qualifying seed with popcount(n-1)<=10 has h(n)<=819 by Phase X's depth-nine certificate. This covers an infinite arithmetic class of seeds across unrestricted magnitudes; the admissible depth-ten lift tree itself is finite because its depth-nine parents have finite horizons. We have not enumerated all depth-ten nodes.

The same splice can be applied to x=T^t(n) when x<=2n and x starts with ell>=3 odds then two evens. Since T^t(n)>=G_t(n)n, the factor of two dominates the gain already accumulated from n. The replacement m=(x-1)/2<n. The transfer bound is h(n)<=t+h(m)+1. Consequently a least strict survivor must avoid all such windows. This condition is not yet proved unavoidable.

A second family uses m=(3n-1)/4 when ell>=4: its word 1^{ell-2}01 has the same endpoint, gain ratio 4/3, and gives h(n)<=h(m)+2. Lean formalizes the exact equal-endpoint arithmetic and conditional gain transfer (17 supporting declarations compiled, Atlas CI run 51731452322). The strict-prefix and lift-count calculations above are analytical.

## 5. Divisible-by-three family and realized edge

For q>=0 take n=273+1458q, m=191+1024q. The word 1 on n and 1111110100 on m join at 410+2187q. The replacement affine coefficients are (2187,2123,1024), with seven odd steps and ten total; it strictly survives and has gain 2187/1024>3/2. Moreover m<n. Hence finite h(m) forces h(n)<=h(m)-9.

For q=7, n=10479, m=7359. This is a realized child n=2287+2^13: h(2287)=50, h(n)=32 and h(m)=43, giving h(n)<=34. The target child endpoint thus discharges its coefficient budget. No universal guarantee for divisible-by-three seeds is asserted.

## 6. Exact residue computations

At H=8, S=20 there are 19 strict forward words and 59,058 candidate strict replacement words; modulus 892,616,806,656. Of the 66,248,903,619 strict-forward-surviving residues, the t=0 baseline covers 30,901,594,851 (46.6447%), and all t<=8 cover 38,286,538,353 (57.7920%), including 4,981,025,907 of 22,082,967,873 divisible-by-three residues. Three forward dyadic classes are entirely covered. The direct enumerator tests 57,890 distinct certificate/sample pairs (two positive quotients per retained certificate); independent indexed enumeration matches all exact row counts. Samples verify parity, joining endpoints, dominance, smaller magnitude, and transfer when replacement failure was computed.

At H=12, S=22 there are 226 strict forward words and 198,891 strict replacements. Modulus 128,536,820,158,464. Of 7,092,119,471,634 strict-forward survivors, 3,311,801,048,214 (46.6969%) have inverse-only certificates and 4,596,510,103,920 (64.8115%) have splices. Among the 2,364,039,823,878 divisible-by-three residues, 842,235,018,876 (35.6269%) obtain splices. In 66 of the 226 forward dyadic classes, an individual replacement covers the full class. The indexed algorithm includes 452 row sample checks. Counts are exact; decimal percentages are explanatory only. Neither finite horizon is exhaustive for the infinite problem.

## 7. Canonical child audit

The separate GMP C++ program constructs actual canonical lift edges up to depth seven. Of 587,340 total children, nine fail by horizon eight; of the remaining 587,331, 287,384 have a registered smaller splice. Each certified transfer inequality was checked on actual orbit arithmetic, with no unresolved transfer. Of those, 698 decrease lift count, and 6,037 replacements lie within the previously exhausted nine-lift budget. Among the 209,578 eligible children divisible by three, 19,115 obtained a certificate. This is evidence about exact finite canonical edges, not a general theorem about subsequent edges. See JSON receipts and replay instructions.

## 8. What is still missing

FDA-C2-R-LP-B remains open. The new sufficient pointwise arithmetic obligation is:

**FDA-C2-R-LP-B-S (dominant splice completeness):** prove that every least hypothetical positive strict coefficient survivor admits a strict surviving dominant replacement prefix from a smaller positive seed (or directly rule out the surviving set of all splice obstructions).

A stronger lift-based form proves every remaining admissible depth-ten child has a finite failure by a certificate whose replacement lies in the exhausted depth-nine budget, or by another exact method; then iterate the construction uniformly at arbitrary depth. The finite denominators, congruence restrictions and smaller-seed inequalities must be controlled in the uncovered classes. Density-one results alone do not select the actual endpoint. Any eventually periodic positive orbit is also a separate cycle-exclusion obligation. No complete Collatz proof, universal budget bound, or claim of original priority is made.
