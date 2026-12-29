# Joint-Horizon Collision Roots, Logarithmic Orbit Quotas and Four-Expansion Cycle Exclusion
GFG-10P-R7-S7-L-M-A-H-I | Arithmetic-compatible synchronized image capacity
Ilakkuvaselvi Manoharan (research project owner) • AI-assisted working preprint • 25 December 2026 • Not peer reviewed

## Abstract
We strengthen finite synchronized-capacity certificates by preserving the common integer seed across all observed horizons. Each pairwise affine collision either gives one exact integer root or is impossible, except for identities that are themselves incompatible with the established uniform prime-deficit certificate on realizable periodic words. This gives exact collision-cover tests, with a quadratic upper bound on the number of colliding candidates per compatible prefix. For an injective supercritical orbit we prove pointwise exponential state escape, absolute summability of the logarithmic ratio errors, and a strictly positive normalized height limit. Logarithmic cumulative quotas follow, and uniform block pressure gives scale-independent local band quotas. Finally we derive an arbitrary-period finite exclusion algorithm for any fixed number of strictly expanding steps, and certify competing-cycle exclusion for exactly two, three, and four expanding steps across 60 reconstructed catalogue systems plus the shortcut Collatz clock. The mixed four-expansion Menger sponge case uses a hybrid arithmetic word sieve. Universal forced deficit and arbitrary expansion-count cycle exclusion remain open.

## 1. Setting and source
Use T(mq+r)=a_r q+b_r on positive integers, with m≥2, a_r>0 and a positive output for every positive input. For a realized residue word w of length L, put x_i=(A_i n+B_i)/m^i and P_i=A_i/m^i, where A_0=1, B_0=0. The finite prefix class is n≡r_w mod H_w, obtained by exact joint CRT, not by assuming unit branches. Fix a seed interval [1,U]. Let F_w be the seeds in that interval realizing w; this is exactly its CRT cylinder intersected with [1,U]. E_i denotes the corresponding heterogeneous suffix cell of A-H [1]; x_i belongs to E_i.

The prior certified residue overgraph has a positive block prime deficit: for some prime p|m and integers b,d>0, every admissible b-step word has sum of v_p(m)-v_p(a_r) at least d. The implementation replays this certificate for every map. Neutral branches cannot follow a neutral branch in any catalogue clock; this is tested by a_r=m implying a_(b_r mod m)≠m. The earlier one-sided and one-expansion cycle exclusions are used only for the final corollary.

## 2. H-I1 and H-I3: exact common-seed collision cover
The earlier synchronized images transport each E_i independently. They may retain incompatible points originating from different candidate seeds. A common-seed certificate avoids that relaxation.

**Theorem 1 (joint collision root).** For i<j≤L let D_i=m^i and D_j=m^j. Then x_i=x_j holds exactly when
    (A_i D_j-A_j D_i)n = B_j D_i-B_i D_j.
Intersect this single affine equality with F_w. If the coefficient is nonzero the intersection is empty or one integer, found by exact signed divisibility, positivity, the seed bound and joint CRT. If the coefficient vanishes but the right side is nonzero it is empty. If both vanish all candidates are collisions.

The same calculation handles all pairs of translated times i+k,j+k by using a compatible extended word observed through at least j+k. Multiplication by positive denominators preserves equality. For actual trajectories a collision at distinct times implies eventual periodicity by determinism.

**Theorem 2 (identity exclusion).** Assume the prime-deficit premise and F_w is nonempty. No pair of distinct prefix maps can be identical as real affine functions. Otherwise the segment i to j has total multiplier P=1 and zero offset, and a real positive integer candidate produces the same state at time i and j. Its residue segment repeats forever. Repeating this segment sufficiently many times yields admissible blocks with total positive deficit, whereas P=1 implies zero total p-deficit on each repetition. Contradiction. More generally every admissible periodic word has strictly positive total p-deficit for each certified prime, by repetition and the bounded leftover contribution (or use a number of repetitions making total length divisible by b).

**Corollary (exact cover and quadratic barrier).** For any selected index set I⊆{0,...,L}, collect the distinct admissible integer roots R_I for all pairs i<j in I. A candidate seed has a collision among those indices iff it belongs to R_I. If |R_I|=|F_w|, the prefix admits no injective extension with seed at most U. In the identity-free catalogue setting |R_I|≤|I|(|I|-1)/2. Thus a huge candidate class cannot be universally discharged by collision roots at a fixed observed horizon. This is a finite *common-seed* sieve, not an assertion that every candidate ultimately collides.

For example, ordinary Collatz with U=8 and w=(0,0,0,1) has the sole seed 8; positions 1 and 4 are both 4. The exact root 8 passes every congruence. A finite joint collision does not require repeated symbolic blocks. The exact implementation compares 40,260 pairwise root counts against independent enumeration across 61 clocks, including 2,539 positive collision-pair cases. An extended-word collision can establish a synchronized singleton deficit for the fixed seed once suffix isolation is available. A cover using different roots at different pairs is not automatically a single Hall deficit on the relaxed cells.

## 3. H-I2 and H-I5: pointwise supercritical pressure and logarithmic quotas
Write s_r=a_r/m>0 and c_r=b_r-a_r r/m. For any realized orbit,
    x_(t+1)=s_(r_t)x_t+c_(r_t).
Let C=max_r |c_r|/s_r. An infinite injective positive-integer sequence tends to infinity: every bounded interval contains only finitely many possible, distinct entries. Hence for all sufficiently large t, |c_(r_t)/(s_(r_t)x_t)|≤1/2. With e_t=log(1+c_(r_t)/(s_(r_t)x_t)), the logarithmic error estimate is |e_t|≤2C/x_t (mean-value theorem). It follows that e_t→0 and its Cesaro averages tend to zero.

**Theorem 3 (pressure-height transfer).** For any infinite injective orbit,
    log(x_t)=log(n)+log(P_t)+sum_(j<t)e_j,
    liminf log(x_t)/t = liminf log(P_t)/t.
In particular if the lower pressure γ is strictly positive, for every 0<η<γ, x_t≥exp(ηt) for all sufficiently large t. Thus sum 1/x_t converges, including its finite initial terms. The logarithmic error series converges absolutely. Consequently
    lim_(t→∞) x_t/P_t
       = n exp(sum_(j≥0)e_j) ∈ (0,∞).
This excludes a zero normalized endpoint on any realized injective supercritical orbit, without an assumption that affine offsets have one sign or without a probabilistic entropy argument. It also excludes such trajectories having arbitrarily late subexponential heights. It does not contradict exponential escape.

For any η as above choose an integer t0 beyond which x_t≥exp(ηt). For h≥1,
    |O∩[1,h]| ≤ t0+1+floor(log(h)/η).
The additive constant depends on the orbit and pressure; a liminf assumption alone supplies no effective uniform t0 across seeds or itineraries.

**Theorem 4 (uniform block quota).** Suppose all states in a tail satisfy x_t≥R>C, and every h-step block of its actual residue sequence has product of slopes at least ν, with Λ=ν(1-C/R)^h>1. Multiplying the one-step ratio bounds proves
    x_(t+h)≥Λ x_t.
For any band [l,u] of positive integers, each time phase modulo h visits that band at most 1+floor(log(u/l)/log Λ) times: successive phase states increase geometrically, regardless of intervening visits outside the band. A valid tail quota is the smaller of u-l+1 and h times this number. Add an upper bound on the finite initial occupancy for the full orbit. Using rational R,ν,C, the quota is computed without floating logs by repeatedly comparing l Λ^j≤u. Dyadic band quotas are independent of scale. Uniform block lower pressure is strictly stronger than a positive lower prefix pressure, and must be proved separately; none is assumed for every potential survivor.

## 4. H-I4: bounded expansion count, no imposed period cutoff
A competing cycle must be mixed by A-H [1]. For a cycle with minimum≥N and e strict expanding steps, d strict contracting steps, h neutral steps, we have h≤e+d because neutral-neutral edges are impossible. Let L_a(N), U_a(N) be the lower and upper exact branch-ratio bounds grouped by multiplier a from A-H:
    L_a = (aN + min_(r:a_r=a)(0,mb_r-a r))/(mN),
    U_a = (aN + max_(r:a_r=a)(0,mb_r-a r))/(mN).
Set U_+=max_(a>m)U_a, U_-=max_(a<m)U_a, U_0=max(1,U_m), with U_0=1 if absent. Choose N with all L_a>0 and q=U_-U_0<1. Telescoping ratios around the cycle gives
    1 ≤ (U_+U_0)^e q^d.
This yields a finite computable ceiling d_max(e,N) and therefore a derived period ceiling 2(e+d_max). It is a theorem, not a guessed numerical search limit. For any fixed e the limiting slope-only ceiling is finite, and a sufficiently large N achieves it, because its first excluded exponent has a strict gap.

Enumerate the finitely many unordered multiplier profiles consistent with these counts. If the product of lower bounds exceeds 1 or upper bounds is below 1, reject. During this enumeration monotone product bounds prune impossible completions. Every actual cycle also has strictly positive p-deficit on its entire period for each certified prime (Theorem 2), rejecting profiles violating this condition. In particular slope product cannot equal m^period, even for non-unit clocks. Each remaining nonneutral-product profile is eventually excluded by its ratio interval as N→∞. This proves that for any fixed e there exists an effective finite threshold N_e beyond which no cycle with exactly e expansions exists. This does not prove the absence of cycles below that threshold, nor a uniform bound as e→∞.

**Hybrid certificate.** A near-neutral multiplier profile surviving a moderate N can instead be resolved by exact finite residue-word enumeration. Anchor a rare slope to remove rotations, impose each multiplier multiplicity, and prune transitions using gcd(a_r,m) | (s-b_r). Compose the full affine equation T^k(n)=(A n+B)/D. Since A≠D on any admissible cyclic profile, each word has at most one fixed point n=B/(D-A). Check integrality, positivity, all actual residues and exact return. The procedure overapproximates realizability before the final checks, so an exhaustive empty result is sound. A cap failure is recorded as unresolved, never success.

For e=2 and e=3 all 61 clocks admit exact ratio thresholds with largest N respectively 262,144 and 524,288. For e=4, sixty clocks pass the direct ratio sieve (largest N 524,288). The Menger sponge clock has a near-neutral profile [31,32,32,32,9,7]; its overgraph admits no closed word for that profile. The hybrid sieve at N=32,768 resolves all 74 remaining profiles, visiting 279,989 search nodes and checking 25,532 closed candidate residue words; no fixed-point cycle passes. Finally, every positive seed below each certified threshold is checked to reach its designated cycle. Across the three expansion counts and hybrid case there are 2,380,687 successful seed-threshold checks, counted with multiplicity across cases, not unique seeds. No cap failure is treated as success.

**Corollary.** In all 60 reconstructed maps and shortcut Collatz, any competing positive-integer cycle has at least five strictly expanding steps and at least one strictly contracting step per least period. This excludes every competing cycle with e≤4 (using prior A-H one-sided and single-expansion results). Unrestricted mixed-cycle exclusion remains open.

## 5. H-I6: reproducibility and formal status
Seven local regression groups pass. The program compares joint affine roots with brute-force seeds, and checks the pressure quota and histogram pruning against independent small exact enumerations. It replays the exact catalogue cycle thresholds and hybrid word certificate. The evidence files and source use standard-library Python. A nine-declaration Lean 4.19 supporting file covers collision uniqueness, cross multiplication, shifted collision, finite cover, iterated integer growth, product interval, prime deficit nonidentity, fixed-point root equation and two-phase quotas. Kernel verification is a separate CI task; only the actual successful run can certify these declarations. The infinite analytic argument and catalogue exhaustion are not claimed to be fully Lean-formalized.

## 6. What remains: exact logical barrier and next objective
For a genuinely injective orbit, the distinct actual synchronized states always belong to the indicated image cells, and any independently proved occupancy quotas necessarily bound them. Hence no valid synchronized quota deficit can exist for such an orbit. The proposed universal forced deficit is itself an exclusion conjecture, not a theorem that follows from the necessary conditions. The logarithmic quota is compatible with exponential escape; the quadratic root barrier can leave a stabilized seed with no collision. Neither proves nonexistence of a supercritical injective positive-integer survivor.

GFG-10P-R7-S7-L-M-A-H-I remains open. Next objective H-I-J, Arithmetic Pressure-Height Incompatibility: derive a pointwise arithmetic consequence of the finite CRT constraints that contradicts the now necessary exponential state growth and strictly positive normalized height of a stabilized integer seed. A concrete sufficient target is to show every positive-integer survivor has arbitrarily late t with log(x_t)/t arbitrarily close to zero, or to derive a distinct arithmetic obstruction to its positive normalized limit. Independently extend the hybrid cycle sieve to more expansion counts, then seek an expansion-count-independent proof; no finite sequence of such extensions closes that obligation.

## References
[1] I. Manoharan, Synchronized Image Capacity, Weighted Arithmetic Packing and Single-Expansion Cycle Exclusion (2026), DOI 10.5281/zenodo.25638564. [2] I. Manoharan, Joint Congruence Certificates, Nonmatching Packing and One-Sided Cycle Confinement (2026), DOI 10.5281/zenodo.25637870. Both are AI-assisted working preprints. The present work uses their catalogue and prime-deficit/one-sided results; the new exact finite audit is independently reproducible from the included code.
