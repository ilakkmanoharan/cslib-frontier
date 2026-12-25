# Arithmetic-compatible multiscale overlap: centered cylinders and adaptive pressure–modulus stopping

**GFG-10P-R7-D** — Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), LemmaPilot / FractalDynamicsAtlas, 2026-12-25 CT. AI-assisted research preprint, not peer reviewed.

**Status:** Exact arithmetic theorems, conditional analytical theorems and finite certificate evidence. Universal R7-D, R7-E and competing-cycle exclusion remain unproved.

## Abstract

We derive the exact arithmetic spacing for nonadjacent matching residue blocks, including past and future constraints. A new tilted fractional-moment operator simultaneously tracks multiplicative pressure and the exact growth of cylinder moduli. Its certified contraction gives a finite adaptive partition at the first modulus exceeding a prescribed spatial scale, and a new overlap-counting inequality. Combined with the prior R6 reciprocal-summability and affine-correction theorem, this implies a recurrence that improves thirteen direct catalogue sparsity certificate exponents. It does not imply the existence of a forbidden overlap along every hypothetical divergent orbit.

## 1. Definitions and premise

For a positive-preserving residue-affine map $T(mq+r)=a_rq+b_r$, $a_r>0$, $m>=2$, let $x_i=T^i(n)$ and $G_w=A_w/D_w$ be the positive rational affine slope of word $w$, where $D_w=m^{|w|}$. A realized word has an exact cylinder $x≡r_w$ modulo $M_w$ and affine endpoint $F_w(x)=(A_wx+B_w)/D_w$. Its endpoint spacing is $E_w=G_wM_w$, a positive integer. The empty word has $M=E=G=1$. Use the earlier R6 premise/conclusion for injective positive integer orbits: $P_i=G_{w[0:i]}$, $0<\inf_i x_i/P_i≤\sup_i x_i/P_i<∞$, obtained from summable reciprocals and absolute convergence of the logarithmic affine corrections. Consequently there is an orbit-dependent $K≥1$ such that $x_{i+L}/x_i≤K G_{w[i:i+L]}$ for all $i,L$.

## 2. Exact centered cylinder theorem (R7-D1)

Let $u$ be a past word and $v$ a future word, both realizable. On the first cylinder the endpoints are $y_0+E_u t$, with integer lift $t$ subject to positivity of the seed. The second word asks for $y_0+E_u t≡r_v$ modulo $M_v$. The joint word is realizable iff $\gcd(E_u,M_v)$ divides $r_v-y_0$. When solvable, the lifts comprise one congruence class modulo $M_v/\gcd(E_u,M_v)$. Shifting sufficiently far in this class gives a positive seed.

Thus the exact combined start modulus and center spacing are

$$
M_{uv}=M_u\frac{M_v}{\gcd(E_u,M_v)},\qquad
C_{u,v}=\operatorname{lcm}(E_u,M_v).
$$

In particular two distinct center states at arbitrary positions (even nonadjacent or overlapping blocks) with this same centered word satisfy $C_{u,v}\mid |x_i-x_j|$. For maps with all $a_r$ coprime to $m$, $M_u=m^{|u|}$ and $E_u=\prod_{r\in u}a_r$, so $C_{u,v}=m^{|v|}\prod_{r\in u}a_r$. The two-sided bound can be much stronger than the future-word modulus alone.

**Packing corollary.** Distinct centers in an interval of integer span $S$ realizing a fixed centered type number at most $1+\lfloor S/C_{u,v}\rfloor$. Sum this bound over the realized types. If the number of centers exceeds the sum, the proposed itinerary cannot be realized by distinct integers. In particular when every realized type has spacing exceeding $S$, the types must all be distinct. This is a necessary condition, not a theorem that every divergent orbit violates it.

The single-letter recurrence follows by taking $v=(r)$, whose modulus is $m$:

$$
c=\frac{m}{\gcd(m,E)},\quad M'=Mc,\quad E'=a_r\frac{E}{\gcd(m,E)}.
$$

For every finite word $G_wM_w=E_w≥1$.

## 3. Tilted pressure–modulus certificate (R7-D2)

Finite-word natural-density averages assign mass $1/M_w$ to each realized word. Within a cylinder the possible next branches are equally distributed over the $c$ compatible residues. In the exact finite-state quotient, keep the part $d$ of endpoint spacing $E$ supported on primes of $m$ (and its residue). For ignored primes keep only the retained prime factors. Then $c≤m/\gcd(d,m)$. The retained endpoints have conditional uniform residue choices after conditioning on the ignored residue, by CRT; allowing a maximum over ignored choices is a conservative upper bound, not independence of orbit locations.

For rational $0<\sigma<1$, and the existing q and block size b, compute a uniform conditional upper bound on

$$
\mathbb E[ G_{\rm block}^{1/q}(M'/M)^\sigma\mid\text{prefix}]\le\rho_\sigma<1.
$$

The implemented operator multiplies the previous transfer weight by the new modulus weight $(m/\gcd(d,m))^\sigma$. Each fractional root is rounded *upward* using exact integer power comparisons (a floating proposal is checked and corrected); each DP step is rounded upward at scale $10^{80}$. In the three ignored-prime cases the adversarial maximum handles omitted branches. The grid search uses denominator 1000 and the previous q,b; no claim of global operator optimization is made. For every realized word of hb steps,

$$
\frac{G_w^{1/q}M_w^\sigma}{M_w}\le\rho_\sigma^h.
$$

Because $G_w M_w≥1$, this implies $M_w^{1+1/q-\sigma}≥\rho_\sigma^{-h}$. In particular all realized rays grow their exact modulus at a uniformly exponential rate in block time, without using periodicity. This alone does not preclude the fixed integer from lying in all these congruences.

## 4. Adaptive stopping and forbidden-overlap count (R7-D3)

For a spatial threshold integer $N≥2$, stop at the first positive block horizon with $M_w≥N$. The preceding bound makes the stop uniformly finite, with horizon $O(\log N)$ (constant depending on the certificate). Since each step has $c≤m$, terminal words have $N≤M_w<m^bN$. Their cylinders are disjoint, cover all positive integers, and form a finite prefix antichain. Multiplying the one-block conditional moment bound down the finite tree shows that the terminal weighted sum is at most its root value:

$$
\sum_{w\in\mathcal T_N}G_w^{1/q}M_w^{\sigma-1}≤1.
$$

Proof: each nonterminal node's total conditional weighted child mass is at most its own, and terminal nodes can be held fixed until the common finite depth bound. This is a finite induction, not an optional stopping assumption.

A terminal cylinder contains at most one seed in $[1,N]$. If $G_w≥g>0$, its weighted mass is at least $g^{1/q}(m^bN)^{\sigma-1}$. The number of distinct starts in this interval whose adaptive word has gain at least g is therefore at most

$$
\boxed{(m^bN)^{1-\sigma}g^{-1/q}.}
$$

Consequently a proposed list of more distinct centers having such pressure and satisfying the interval bound cannot realize distinct terminal words: the pigeonhole overlap has modulus at least N and gap strictly smaller than N. The implication uses both the pressure lower bound and the count hypothesis. It does not assert these hypotheses occur on every hypothetical orbit.

## 5. Adaptive orbit compression (R7-D4)

Let $V(N)$ count the distinct states of one injective positive-integer orbit at most N. Using the R6 correction K above, choose $0<\eta<\min(1,q\sigma)$. For each selected start, either its adaptive gain is at least $N^{-\eta}$, or the endpoint is at most $KN^{1-\eta}$. The first class is bounded by section 4 with $g=N^{-\eta}$. For the second class the map from starting states to endpoints is injective at each fixed time horizon; variable stopping times give at most $O(\log N)$ possible horizons, not a single injective map. Thus

$$
V(N)≤C N^{1-\sigma+\eta/q}+C'\log N\,V(\lfloor K N^{1-\eta}\rfloor).
$$

Let $\beta=1-\sigma+\eta/q$ in (0,1). For sufficiently large N the smaller argument is strictly less than N and $C'K^\beta\log N\,N^{-\eta\beta}≤1/2$. Strong induction, enlarging a constant for the finite initial range and choosing it at least 2C, gives $V(N)=O_{n,\eta}(N^\beta)$. In particular for each $\epsilon>0$,

$$
\boxed{V(N)=O_{n,\epsilon}(N^{1-\sigma+\epsilon}).}
$$

Choose eta small enough that eta/q≤epsilon. Constants may depend on the orbit's correction bound. This improves the exponent of R7-C wherever sigma exceeds its previous kappa; R7-C retains its uniform-in-orbit constants and is not superseded uniformly. As a corollary the number of starts ≤N whose entire future remains ≥$x_i/D$ (D≥1 fixed) is $O_{n}(D^{1/q}N^{1-\sigma})$, since their adaptive gain is at least $1/(KD)$. This includes all future minima. For a sequence of K distinct orbit states the maximum must grow at least as a positive constant times $K^{1/(1-\sigma+\epsilon)}$ for $0<\epsilon<\sigma$.

## 6. Exact computational evidence

- All 60 reconstructed maps have a strictly contracting tilted certificate; smallest certified sigma = 1/250 (0.004), compared to prior uniform kappa 0.003.
- 13 of 60 have sigma strictly exceeding their previous **direct catalogue** sparsity exponent; ordinary Collatz direct sigma = 0.044 vs 0.027. Shortcut Collatz sigma = 0.050 (equal to prior 0.050; different clock), and the prior shortcut-to-ordinary transfer already yields the stronger 0.050 exponent for ordinary Collatz. Thus the direct improvement is not a new best bound for classical Collatz.
- 159,367 sampled split checks; 138,887 matched-center checks, 5,640 with distinct center states; 3,887 sampled adaptive stops across the 60 maps. Zero violations of the exact identities. Comparisons include repeated states, which are excluded from positive-gap claims.
- Shortcut separately: 2,624 split, 2,412 center checks (968 distinct), 64 adaptive stops.
- Six independent regression tests include brute-force grouping, impossible splices, coprime formulas, exact root brackets, independent Fraction-valued DP for four cases, and complete small-scale shortcut prefix partitions.
- Reproduction: from experiments directory, run python3 gfg10pr7d.py and compare output to gfg10pr7d_evidence.json; run python3 -m unittest -v test_gfg10pr7d.py. Exact finite results are Python-certified, not Lean kernel proofs.

## 7. Formalization and remaining conjecture

GFG10PR7D.lean contains five generic natural-number lemmas for centered spacing, positive-gap lower bounds, coprime pullback, multiplied spacing and finite frontier budget. All five kernel-checked at source commit c4f2f91220507c10e825c6a469ed7020cc965bb0 (CI run 51788543812): only propext reported; both CI jobs succeeded, with 54 total regression tests and exact evidence replay. Full CRT cylinder completeness, conditional distributions, real-valued tilted moments, R6 analytical correction and strong-induction asymptotics are not yet kernel-formalized.

**GFG-10P-R7-D5 (open):** Force the adaptive packing bound to be exceeded at some scale along every hypothetical supercritical injective positive-integer orbit, or force a two-sided centered packing violation. The above estimates restrict orbit visitation and pressure distribution but supply no universal lower bound on the number of high-pressure starts in a finite range. A sufficiently sparse orbit may remain compatible with all derived inequalities. This is the unresolved arithmetic bridge, not a proved general exclusion.

GFG-10P-R7-E unrestricted irregular supercritical pressure exclusion and GFG-10P unrestricted competing-cycle exclusion remain separate open objectives. No universal Collatz proof and no physical geometry claim follow.

## References and reproducibility

Prior R6: GFG10PR.md; R7-A–C: GFG10PR7.md; code: gfg10pr7d.py, exact evidence: gfg10pr7d_evidence.json, tests: test_gfg10pr7d.py. Canonical review: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40 . Earlier results and reconstruction are subject to independent review. No novelty claim relative to all published Collatz literature.
