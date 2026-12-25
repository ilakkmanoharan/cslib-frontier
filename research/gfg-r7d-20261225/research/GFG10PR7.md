# Arithmetic-compatible supercritical pressure: repeating cylinders, template defects, and recurrent orbit compression

GFG-10P-R7 — Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-25 CT · AI-assisted working research note, not peer reviewed.

**Status: partial arithmetic exclusions and stronger conditional bounds, not a proof of unrestricted convergence.** Applies to the 60 reconstructed residue-affine maps with the GFG-10P-R fractional-moment premise. The reconstruction and research novelty require independent review. The universal R7 conjecture and unrestricted competing cycles remain open.

## Abstract

We derive an exact square-admissibility dichotomy for finite residue words: a realizable word that can occur twice consecutively has realizable repetitions of every finite length, with congruence modulus growing by its reduced slope denominator per copy. This converts the previous fractional-moment bound into an exact arithmetic inequality relating pressure, word length and denominator for every square-admissible word. We further obtain quantitative lower bounds on aligned deviations from any fixed periodic template: linear for a contracting template (and any square-forbidden template), square-root for a neutral template, and logarithmic for an expanding template. Finally, recursively compressing the same injective orbit improves the previous sparsity exponent for every catalogue map, without an assumption of independent visits. These results exclude specific supercritical itineraries but not arbitrary irregular ones.

## 1. Setting and prior results

Use the definitions of GFG10PR.md: positive-preserving map T(mq+r)=a_r q+b_r, a_r>0, m>=2, slope a_r/m, integer c_r=mb_r-a_rr, orbit x_j=T^j(n), P_j=product of its first j slopes. Let A=max(1,max_r a_r/m). A nonperiodic integer orbit is injective (any repeated state implies eventual periodicity). Assume the earlier exact uniform conditional moment certificate, with q>=2, b>=1, 0<rho<1:
\[
E[P_{bh}^{1/q}]\le\rho^h.
\]
The conditional version applies after every prefix and handles the three conservative adversarial abstractions as upper bounds. For arbitrary L, E[P_L^{1/q}] <= A^{(b-1)/q} rho^{floor(L/b)}, by applying the same bound for complete blocks and bounding the final at most b-1 steps. Expectations are natural-density averages of finite words, not probability assertions for a fixed integer.

Under R6, any injective orbit has summable reciprocal magnitudes, and x_j/P_j converges to a positive finite constant. In particular P_j tends to infinity. We use this result without assuming convergence to the designated cycle.

## 2. R7-A: exact square-admissibility and denominator/pressure inequality

Let w be a nonempty realizable residue word of length l. Its affine block is F(x)=(A_w x+B_w)/m^l with slope G=u/d in lowest terms (u,d positive coprime). The exact set of positive seeds realizing w is a congruence cylinder x congruent r modulo M. Indeed at each position j its residue condition is the single linear congruence
\[
 A_j x+B_j\equiv m^j r_j\pmod{m^{j+1}},
\]
where A_j is the product of the first j numerators and B_j the affine intercept numerator. Intersecting these congruences either yields the empty set or a unique class. Its modulus, if nonempty, is
\[
 M=\operatorname{lcm}_{0\le j<l}\frac{m^{j+1}}{\gcd(A_j,m^{j+1})}.
\]
These are least moduli for the individual congruences; the intersection has the lcm modulus. Since F takes integer values on that cylinder, F(x+M)-F(x)=uM/d is integral and coprimality gives d|M.

Choose a positive canonical representative x0 of r. For any h>=1 write C_h for the seed cylinder realizing w^h. Then:

**Square dichotomy.** If C_2 is empty, no repetition with h>=2 is possible. Otherwise every C_h is nonempty, with modulus M d^{h-1}. More precisely C_2 is nonempty if and only if
\[
 F(x_0)\equiv r\pmod{M/d}.
\]
Proof: F(x0+M z)=F(x0)+u(M/d)z. Solving congruence to r mod M is possible iff M/d divides the difference since gcd(u,d)=1, and solutions have z in one residue class modulo d. This proves the square test and modulus Md. Suppose inductively C_h has representative x_h and modulus M d^{h-1}. On this class F^h has endpoint spacing (u/d)^h M d^{h-1}=u^h M/d. Moreover the last block starts in C_1, so its endpoint is congruent to F(x0) modulo M/d, which is r modulo M/d by the square test. Since gcd(u^h,d)=1, imposing the next block selects exactly one residue of the lift variable modulo d. Thus C_{h+1} is nonempty with modulus Md^h. Representatives may always be shifted to positive seeds: positivity of T then ensures all steps are valid. This proves the dichotomy. Existence for all finite lengths does not establish existence of an infinite positive-integer trajectory with that word.

For a square-admissible word the density of C_h is exactly 1/(M d^{h-1}) and pressure on that cylinder is G^h. The moment bound gives
\[
 \frac{G^{h/q}}{M d^{h-1}}\le A^{(b-1)/q}\rho^{\lfloor lh/b\rfloor}.
\]
Taking h-th roots and the limit:
\[
\boxed{\frac{G^{1/q}}d\le\rho^{l/b}}
\quad\Longleftrightarrow\quad
\boxed{G^b\le d^{qb}\rho^{ql}}.
\]
This is an exact rational-power test for candidate motifs of ANY length. In particular d>1 for every square-admissible motif: if d=1 then G is a positive integer, contradicting rho<1. For G>=1 the denominator must satisfy log d >= (log G)/q + (l/b)log(1/rho). Thus arbitrarily long repeatable expanding words cannot have a subexponential reduced denominator. All integral-slope words are square-forbidden, independently of seed size. These statements use the moment premise and exact arithmetic compatibility, not an independence or typical-seed argument.

For any realizable word (whether square-admissible or not), its cylinder density gives the additional finite constraint
\[
 \log P_l\le q\log M+q\lfloor l/b\rfloor\log\rho+(b-1)\log A.
\]
Therefore a supercritical itinerary must realize linearly growing log cylinder moduli; convergence of normalized real corrections does not force its congruence representatives to diverge.

## 3. R7-B: finite repetition displacement and template-deviation obstruction

If an injective orbit realizes h consecutive copies of w at time j, let X_i=x_{j+il}, 0<=i<=h. The consecutive differences satisfy d(X_{i+2}-X_{i+1})=u(X_{i+1}-X_i). Iterating and cancelling coprime powers shows
\[
 \boxed{d^{h-1}\mid |X_1-X_0|,\qquad d^{h-1}\le |X_1-X_0|.}
\]
The difference is nonzero by injectivity. This is the finite quantitative refinement of the earlier infinite affine-block rigidity lemma. For each fixed w, the affine formula bounds |X_1-X_0| <= c_w (x_j+1), and R6 gives x_j/P_j bounded above and below by positive constants on the orbit. Therefore if d>1, at the start of any such run,
\[
 h\le C_w+\frac{\log P_j}{\log d}.
\]
C_w may also depend on the fixed seed. No assertion is made for arbitrary changing motifs w with unbounded l.

Partition a hypothetical injective orbit into aligned blocks of l steps starting at time zero. Let D(K) count the mismatched blocks among the first K relative to a fixed realizable template w. Write M_j=D(j) and gamma=log G, H=max(0,l log A-gamma). The product of the first j block slopes is at most G^j exp(H M_j), hence log P_{jl}<=gamma j+H M_j. The following necessary bounds result.

- If w is square-forbidden, no consecutive matched blocks exist, so D(K)>=floor(K/2). In particular every integral-slope template has this restriction.
- If gamma<0, P_{Kl}->infinity implies 0<=gamma K+H D(K) for all sufficiently large K. Thus H>0 and D(K)>=(-gamma/H)K. This excludes all asymptotically periodic contracting templates.
- If gamma=0 and d>1, each maximal run of matching blocks starts when at most i mismatches have occurred, with length <= C_w+(H/log d)i. The same bound applies to the truncated final run. There are at most D(K)+1 such runs. Summing yields K <= D(K)+C_w(D(K)+1)+(H/log d) D(K)(D(K)+1)/2. Hence D(K)=Omega(sqrt K); if H=0 this strengthens to a linear bound.
- If gamma>0 and d>1, use log P_{jl}<=lj log A to obtain matching run length <= C_w+c j with c=l log A/log d. Each run plus a following mismatch advances the block index j to at most (1+c)j+C_w+1. Iterating from 0, including a possibly truncated final run, gives K<=C'(1+c)^{D(K)+1}. Thus
\[
 D(K)\ge \frac{\log K}{\log(1+l\log A/\log d)}-O(1).
\]
For a zero-density mismatch itinerary D(j)=o(j), one can instead use log P_{jl}<= (gamma+epsilon)j for all sufficiently large j; enlarge C_w for the finitely many early starts and repeat the same argument. Sending epsilon down to zero,
\[
\boxed{\liminf_{K\to\infty}\frac{D(K)}{\log K}\ge
\frac1{\log(1+\log G/\log d)}.}
\]
The log bound excludes expanding periodic templates with sublogarithmically many deviations, including arbitrary finite-prefix offsets (restart the orbit). It does not exclude positive defect density or even all logarithmic-defect itineraries. For ordinary or shortcut Collatz all our claims are for the stated clock and template; for the shortcut all-odd motif G=3/2,d=2 gives coefficient 1/log(log_2 3), approximately 2.17. For a neutral denominator-bearing template the square-root bound uses absolute convergence of the affine corrections; merely P_k tending to infinity is not assumed to control x_k/P_k without R6.

## 4. R7-C: recurrent orbit compression improves R6

Take the same moment certificate and any rational 0<delta<1 with rho^v m^(bu)<=1 for delta=u/v. We may use rho itself rather than the earlier high-pressure threshold rho/t. Put kappa=min(delta,1/q), so 0<kappa<=1/2. For an injective orbit O let V(N)=|O intersect [1,N]|. Choose L=bh, m^L<=N<m^{L+b}, h>=0. Use the R6 periodic affine upper envelope
\[
 U_L=NP_L+C_+\sum_{i=1}^L P_{i,L},\qquad C_+=m^{-1}\max_r\max(0,c_r).
\]
Subadditivity and the conditional suffix moment give E[U_L^{1/q}] <= N^{1/q}rho^h+C_0, C_0=C_+^{1/q}A^{(b-1)/q}b/(1-rho). The h=0 case follows directly. The upper envelope is periodic modulo m^L. Since rho^h<= m^{b delta}N^{-delta}, the finite count of y<=N with T^L(y)>N/2 is at most
\[
 B_N\le 2^{1+1/q}\left(m^{b\delta}N^{1-\delta}+C_0N^{1-1/q}\right)
 \le C N^{1-\kappa}.
\]
Here the count uses a complete period plus remainder and Markov; C is map-dependent. Since T^L is injective on O and maps O into itself, the remaining states have DISTINCT images in O intersect [1,floor(N/2)]. This is stronger than counting all positive integers in that range. Hence
\[
 V(N)\le V(\lfloor N/2\rfloor)+B_N.
\]
Iterating yields the improved exponent
\[
 \boxed{V(N)=O(N^{1-\kappa}),\qquad \kappa=\min(\delta,1/q).}
\]
Constants are map-dependent but uniform over injective orbits. The geometric sum is bounded because 1-kappa>=1/2, and V(1)<=1. This improves R6's min(q delta/(q+1),1/(q+1)), even without improving delta. It also applies to the ordinary Collatz orbit by transferring the shortcut orbit and its odd-step images, as in R6.

Dyadic summation gives sum_{x in O,x>N} 1/x = O(N^{-kappa}). Write Z_j=min_{i>=j} x_i (which tends to infinity for an injective positive integer orbit), and let C(n)=lim x_j/P_j >0. The log correction tail is O(Z_j^{-kappa}), by |log(1+u)|<=2|u| eventually, with u=c_r/(a_r x). Thus
\[
 \boxed{x_j/P_j=C(n)(1+O(Z_j^{-\kappa})).}
\]
At future-minimum times j (x_j=Z_j), the normalized correction converges with relative error O(x_j^{-kappa}). This refines the rate but does not establish an integer contradiction. Also the ordered orbit magnitudes y_1<y_2<... satisfy y_k=Omega(k^{1/(1-kappa)}), so the running maximum has at least this growth. This sorted-state bound is not a lower bound at every orbit time.

## 5. Exact catalogue audit and examples

Using the previous exact moment certificates, choose the largest denominator-1000 grid delta<1 with rho^v m^(bu)<=1. All 60 catalogue exponents improve strictly:
- Uniform weakest kappa: 3/1250 to 3/1000.
- Collatz ordinary direct: 9/500 to 27/1000; shortcut: 49/1500 to 1/20 (also transfers to ordinary orbit sparsity).
- Ternary seven-cycle: 17/750 to 7/200.
- Sierpinski triangle: 59/375 to 119/500.
- Deleted cells d=2: 133/500 to 201/500.

Audit all 90,994 singleton motifs across the 60 maps and 63,025 distinct realized longer motifs (lengths 2..6 sampled from positive seeds 1..256 and four modulus-boundary seeds). Exact CRT compared with the square formula in all 154,019 cases. 149,987 are square-admissible; 4,032 square-forbidden. There are 18 integral slopes (all square-forbidden) and 83,364 square-admissible expanding or neutral motifs. All 149,987 exact rational moment inequalities pass. 120,484 additional h=3 or h=5 modulus checks pass. These are finite motif audits, not enumeration of all infinite words. A separate shortcut clock is recorded but not counted as a 61st catalogue map. The 60 rules retain the earlier reconstruction/provenance caveat.

## 6. Reproduction, formal scope, and remaining objectives

From experiments/ (Python standard library):
```
python3 gfg10pr7.py > /tmp/gfg10pr7.json
cmp gfg10pr7_evidence.json /tmp/gfg10pr7.json
python3 -m unittest -v test_gfg10pr7.py
```
Independent tests include finite direct residue scans, arbitrary small affine rules with cancellation and signed offsets, repeated endpoint differences, a no-moment expanding negative control, exact exponents, and a finite injective count-bridge check.

Formal file GFG10PR7.lean contains supporting finite-power/divisibility, truncated block displacement, affine alignment, halving count and run-budget lemmas. See CI receipts for actual verification status; full CRT, moment, analytic and catalogue arguments are not asserted as kernel proofs.

**R7 remains open**: general irregular supercritical paths need not be near a fixed periodic template. The square theorem concerns realizability of finite repetitions, not realization by one positive integer; moment bounds and orbit sparsity remain necessary conditions. Further targets:
- R7-D: prove an arithmetic restriction on nonperiodic, high-defect realized itineraries (e.g. adapt exact square-denominator constraints to nonadjacent block overlaps or a hierarchy of changing motifs).
- R7-E: use convergent affine corrections plus congruence-cylinder arithmetic to exclude every fixed positive integer along a coefficient-growing ray.
- R7-F: formalize the full CRT repetition theorem, conditional moment and count recursion in Lean, with independent catalogue provenance audit.
- FDA-C3 / GFG-10P cycle obligation: unrestricted competing cycles remain separate.

Prior references and provenance: GFG10PR.md and GFG10P.md. This work builds on the exact CRT/separation framework in GFGCF and the prior orbit-sparsity argument (including the Garcia–Tal precedent); no novelty priority or full Collatz proof claimed. AI-assisted exploration and drafting under user direction; independent mathematical and publication review required.
