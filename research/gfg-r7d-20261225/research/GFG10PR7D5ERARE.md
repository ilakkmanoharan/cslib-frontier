# Bidirectional Record Cylinders and the Finite Balanced-Chain Obstruction
## GFG-10P-R7-D5E-R-AR-E — adjacent excursions and the fixed-seed arithmetic bridge
Ilakkuvaselvi Manoharan · 25 December 2026 · AI-assisted research preprint, not peer reviewed

### Abstract
We develop an exact adjoining-excursion compatibility test for positive residue-affine maps. The output cylinder of the left record word and input cylinder of the right word impose simultaneous congruences on their common record state; the central modulus is their least common multiple. All finite height, gap, strict interior-record, and injectivity constraints are then decided by interval clipping and exclusion of finitely many affine collision roots. In shortcut Collatz the central modulus is exactly 3^o 2^q for a left word containing o odd steps and a right word of length q. A separate constructive theorem shows that arbitrarily long finite chains of adjacent record excursions with arbitrarily small positive relative gaps and uniformly bounded relative peak height are arithmetically realizable. This is a genuine obstruction to using local compatible geometry alone to establish divergence exclusion. The necessary fixed-positive-seed bridge remains open.

## 1. Scope
Let T(mq+r)=a_r q+b_r, m>=2, a_r>0, 0<=r<m, preserving positive integers. An injective orbit, if infinite, tends to infinity. Its successive true future minima x<y<z satisfy that all interior states between x and y exceed y, and all interior states between y and z exceed z. We study such finite adjacent bridges. A finite record chain need not consist of true infinite future minima: a later state may descend. The previous AR-A–D bounds are necessary for every realized injective bridge [1].

## 2. Bidirectional arithmetic compatibility (AR-E1)
For a finite residue word w, the exact linear congruence recursion gives either an empty cylinder or
$$
x=u_w+M_w t,\qquad T^p(x)=v_w+E_w t,\quad t\in\mathbb Z,
$$
where M_w,E_w are positive integers and the word selects the affine rule at every input. Positivity and other orbit restrictions can be imposed separately. This is the prior residue-cylinder theorem [1,2]. To see the recursion, at the next residue r require v+Et≡r mod m. It is feasible iff gcd(E,m) divides r-v. On its solution progression t=t0+(m/gcd(E,m))s the next endpoint step becomes a_r E/gcd(E,m). This proves completeness by induction.

For adjoining nonempty words u,v with common state y, compatibility is precisely
$$
y\equiv v_u\pmod {E_u},\qquad y\equiv u_v\pmod {M_v}.
$$
By the generalized Chinese remainder theorem, an intersection exists iff gcd(E_u,M_v) divides u_v-v_u. In that case all possible centers form one arithmetic progression of modulus
$$
K=\operatorname{lcm}(E_u,M_v).
$$
Hence two distinct centers of the same word pair differ by a nonzero multiple of K. The whole concatenation gives exactly this central progression: its starting integer can be reconstructed uniquely from a center using the left cylinder and its future uniquely from the right cylinder. In shortcut Collatz every word of length p has M=2^p and E=3^o (o is its odd-step count), because E remains odd at every extension. Thus for a left word with o odd steps and right word of length q, K=3^o 2^q. The forward-only congruence modulus 2^q is strictly improved whenever o>0. In particular no two such centers separated by less than K can share this pair.

## 3. Exact adjacent-record decision (AR-E2)
Denote the center by y=r+K t. All states in both bridges are integer affine functions of t by the cylinder reconstruction. Prescribe a finite state interval [A,M], central interval [B,C], and both record gaps in [1,D]. Every requirement that a state belongs to [A,M], a gap belongs to [1,D], or an interior state strictly exceeds its bridge endpoint is an integer linear inequality in t. Each imposes a lower or upper integral bound (or makes the feasible set empty). Their intersection is an exact integer interval.

Injectivity is also exactly decidable. For distinct state positions with traces a+bt and c+dt, equality holds identically if a=c and b=d; this rejects the whole context. Otherwise if b=d it never holds, and if b≠d it excludes at most one integer root (c-a)/(b-d). Remove the distinct roots within the feasible interval. Consequently the precise count equals the number of integers in the interval minus the number of distinct excluded roots. This is an exact finite word-pair decision, not a necessary test only. It uses no floating-point comparisons or enumeration of starting integers for the decision itself.

A sharper two-gap capacity follows. For the shortcut with left word length p, odd count o, right word length q, odd count k, increasing the common cylinder parameter by one changes x,y,z by
$$
X=2^{p+q},\quad Y=3^o2^q,\quad Z=3^{o+k}.
$$
The two gaps change by Y-X and Z-Y. Thus in a central interval of width C-B and gap cap D the number of compatible centers for a given pair is at most
$$
1+\min\left\{\left\lfloor\frac{C-B}{Y}\right\rfloor,
\left\lfloor\frac{D-1}{|Y-X|}\right\rfloor,
\left\lfloor\frac{D-1}{|Z-Y|}\right\rfloor\right\}.
$$
Both gap increments are nonzero because p,q are positive and powers of 2 and 3 cannot coincide. The exact clipping test is stronger still. This bounds repetitions of the same adjacent-word context without regularity assumptions, but cannot bound the cardinality of the context alphabet across an unbounded irregular orbit.

## 4. Balanced finite-chain construction (AR-E3)
For shortcut Collatz S, write alpha=log(2)/log(3). For each j>=0 put h_j=ceil(j alpha) and P_j=3^(h_j)/2^j. The increments e_j=h_j-h_(j-1) are 0 or 1. Irrationality of alpha follows from unique prime factorization; density of irrational rotations implies arbitrarily small positive h_j-j alpha, so P_j>1 for j>=1 and there are infinitely many strict record-low P_p converging to 1. For any such p, 
$$
1<P_p<P_j<3\quad(1\le j<p).
$$
The binary word e_1...e_p therefore has a slope product G=P_p>1 and every proper nonempty prefix slope product exceeds G. (For p=1 the interior condition is vacuous.) It has positive affine numerator since it contains odd steps.

Fix any epsilon>0, any desired integer K>=1, and any lower start cutoff A0. Choose a record-low p so that G-1<epsilon/2. The repeated K-copy binary word is realized by a full integer arithmetic progression of starts of modulus 2^(Kp); choose an arbitrarily large positive start x along that progression. Each prefix state is its positive prefix slope times x plus a fixed rational offset. For large x every block endpoint exceeds its block start, every interior state exceeds that block endpoint, and the peak relative to its block start is <4, because its limiting prefix slope product is <3. Each relative gap is less than epsilon because its limit as x tends to infinity is G-1. Finally, different positions have different full prefix slopes: equality of 3^a/2^i and 3^b/2^j implies i=j. Thus at most finitely many x can produce any repeated state among the finitely many positions. Choose x>A0 outside those roots. This proves:

For every epsilon>0, every K>=1, and every A0, there are arbitrarily large positive seeds whose first Kp steps are injective, have K consecutive finite record bridges, all gaps positive and less than epsilon times their starts, and all bridge peaks less than four times their starts.

This exact finite obstruction shows why an argument based solely on the existence of long locally compatible chains, small relative gaps, and bounded relative heights cannot exclude divergence. It does not construct one seed realizing an infinite chain or guarantee a sublinear absolute gap D=O(B^gamma), gamma<1, from the fixed chosen word.

## 5. Fixed-seed obstruction (AR-E4)
The preceding realizations require the seed to vary with the prescribed repetition depth. For a single fixed word with slope A/D>1 in lowest terms and positive numerator C, its recurrence is D x_(k+1)=A x_k+C, with D>=2. Define H_k=(A-D)x_k+C. Direct substitution gives D H_(k+1)=A H_k. Hence D^k divides H_0 for every realized k, by coprimality. If x_0>0 then H_0>0; infinite repetition is impossible. This reproduces the exact repeating-cylinder obstruction in the new setting and locates the gap: arbitrary *changing* word pairs can remain locally compatible while avoiding every prescribed fixed repetition.

## 6. Exact tests and finite census (AR-E5)
The 61-map deterministic sample (60 reconstructed maps plus shortcut) examines 7,808 adjoining-word cases, including realized and reversed-right-word samples. 7,156 compatible, 44 CRT-incompatible, and 608 empty right cylinders are recorded. For shortcut, exhaustive word lengths 1 through 8 give 510 candidate words. With all states in [1,5000] and common centers in that interval, the following census compares exact affine/CRT clipping to an independent direct forward scan of all positive starts and both lengths:

```text
Gap cap D   Individual words   Joined pairs   Realizations   Distinct centers
10          4                  4              6              5
100         4                 10             75             60
1000        4                 14            610            469
5000        4                 14            860            706
```

Realizations are (start,left length,right length), not distinct centers. The small-map independent census uses ternary seven-cycle, Sierpinski triangle, and Terdragon. In Terdragon, among 16 pairs of individually feasible words, 4 are incompatible exactly by the CRT; 9 more fail interval constraints, leaving 3 pairs and 85 realized centers.

Constructive Collatz chains use eight repeated bridges at p=11,84,1054, with o=7,53,665 odd steps respectively. Their exact central cylinder lengths are 88,672,8432 binary bits. The last has 8,433 distinct states and starts at a 2,539-digit positive integer; each relative gap is at most twice the exact slope excess (less than 0.000088), and each peak/start is less than four. These are finite orbit examples, not divergent orbits. All six local regression tests pass, including exact small CRT and signed interval brute checks, independent entire censuses, direct pair tests, balanced chains and catalogue checks. Lean source supplies six discrete helper declarations; consult the actual CI receipt. The code, full census, exact giant seeds and evidence are included.

## 7. Status and next obligation
AR-E1–E5 establish bidirectional congruence packing, a complete finite word-pair decision, constructive finite balanced chains, the fixed-period obstruction, and reproducible finite verification. These do not prove AR-E. The strengthened target AR-E6 is to derive a fixed-seed multiscale exclusion for irregular chains: force either incompatible adjacent words, repeated pair contexts within their modulus or gap capacity, or an absolute-gap / run-height / pressure violation, without assuming bounded context types. Unrestricted competing-cycle exclusion and full analytical/kernel formalization remain open. The publication does not claim Collatz convergence or universal convergence of the reconstructed maps.

References:
[1] Ilakkuvaselvi Manoharan, Arithmetic Run–Excursion Compatibility: Two-Ended Residue Packing and Record-Gap Pressure, https://doi.org/10.5281/zenodo.25642466.
[2] Ilakkuvaselvi Manoharan, Arithmetic Residue-Run Height Bounds and Cyclic Fixed-Point Congruences, https://doi.org/10.5281/zenodo.25641762.
