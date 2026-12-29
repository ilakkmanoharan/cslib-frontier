# Mixed-Radix Lifting and Pointwise Obstruction Certificates for Collatz-Type Dynamics
**GFG-10P-R7-S7-L — Pointwise Positive-Seed Lift Digit Obstruction**

Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-25 (CT)  
AI-assisted research manuscript (ChatGPT); not peer reviewed. Unrestricted convergence and competing-cycle exclusion remain open. No claim of novelty without independent review. All numerical catalogue claims refer to the reconstructed rules, not independently revalidated original source definitions.

## Abstract

The canonical lift-digit conjecture asks whether every hypothetical high-complexity, injective supercritical survivor is incompatible with a fixed positive seed. We derive a mixed-radix recurrence valid for nonunit as well as unit branches, compute its exact modulus by a running prime-deficit maximum, and establish a finite two-step growth certificate for all 60 reconstructed maps plus the shortcut clock. At least one of any two consecutive radices is nontrivial, so forced zero digits do not occur consecutively. Freely chosen zeros are different: under full-support biased independent symbols, arbitrarily long zero-digit runs coexist almost surely with high pressure, full complexity and short early repetitions; their maximum length grows logarithmically. We derive exact deterministic seed floors from matching factors and an exact finite-prefix injective survivor minimum via interval constraints and finitely many excluded roots. A positive plateau representative that fails any finite survivor condition is permanently excluded, forcing every later surviving representative above the increasing modulus. Finally, a periodic template admits at most one integer fixed seed for the catalogue; the unrestricted enumeration and exclusion of competing templates is still open. Eleven supporting finite arithmetic and order reductions and 61 generated catalogue premise declarations have passed Lean 4.19 kernel verification (72 total). Infinite analytic and symbolic results are not kernel formalized.

## 1. Notation and the logical boundary

Let T(mq+r)=a_r q+b_r, where a_r>0, 0<=r<m and T maps positive integers to positive integers; the reconstructed maps also extend to nonnegative integers. For a compatible word w of length L let its full cylinder consist of the seeds r_L+H_L t, t an integer, 0<=r_L<H_L, H_L>0. On nonnegative seeds use t>=0. The canonical least positive seed is u_L=r_L if r_L>0 and H_L otherwise. Integers following a fixed word have exact affine composition

    x_j = (A_j n+B_j)/D_j,  D_j=m^j,  A_0=D_0=1, B_0=0.

A positive seed n that realizes the entire word necessarily satisfies r_L=n and d_L=0 eventually when H_L tends to infinity. Thus the requested infinitely-many-nonzero-digits conclusion for a hypothetical realized injective survivor is equivalent to excluding such a survivor, not a new easy substitute. The converse holds for compatible positive plateaus: if d_L=0 after L0 and r_L=r>0 thereafter, r realizes every finite prefix. The all-zero canonical plateau represents seed zero, not a positive seed; in the reconstructed catalogue T(0)=0, so that itinerary is constant and cannot be high complexity. This zero case must not be omitted. Periodic orbits, including competing cycles, are outside the injective obligation.

## 2. Exact general mixed-radix recurrence (S7-L4)

Maintain (r,H,y,delta), initially (0,1,0,1), with all nonnegative seeds n=r+Ht following the current word and endpoint y+delta*t. Let s be the next symbol. Put

    g=gcd(delta,m), q=m/g.

The word can extend by s if and only if g divides s-y. If so there is a unique d in [0,q) with

    d=((s-y)/g)*(delta/g)^(-1) mod q

(with d=0 when q=1). The compatible parameters are t=d+q*k, and the new state is

    r'=r+H*d, H'=H*q,
    y'=T(y+delta*d), delta'=a_s*delta/g.

Proof: the linear congruence delta*t=s-y modulo m has exactly the stated solution class; at these inputs, the endpoint changes by delta*q*k=m*(delta/g)*k, so the quotient branch multiplies it by a_s. The residue stays canonical because r<H and d<q; positivity of a_s and m ensures delta'>0. This proves the recurrence inductively, including nonunit and incompatible cases. In particular q may equal one, and such forced zero digits must be distinguished from genuine choices with q>1.

An independent modulus formula is

    H_L=lcm_{0<=j<L} (m^(j+1)/gcd(A_j,m^(j+1))).

Indeed the jth residue requirement is A_j n=D_j w_j-B_j modulo m D_j. If soluble, it is a single residue class of that modulus. A nonempty intersection of finitely many residue classes has modulus the lcm. For each prime p dividing m, e=v_p(m), we obtain the exact running maximum

    v_p(H_L)=max({0} union {(j+1)e-v_p(A_j):0<=j<L}).

This is an exact record of denominator-deficit peaks, not an estimate. The recurrence and lcm formula independently reproduce the prior CRT engine.

## 3. Deterministic two-step nontrivial radix certificate (S7-L1)

For any prime p dividing m with v_p(a_r)<=e for every r, let h_r=e-v_p(a_r)>=0. The step recurrence gives

    v_p(delta')=v_p(a_s)+max(0,v_p(delta)-e).
    v_p(q)=max(0,e-v_p(delta)).

Initially v_p(delta)=0, so induction gives v_p(delta)<=e and, after the first step, v_p(delta_L)=v_p(a_(w_(L-1))). Thus v_p(q_0)=e and for j>=1, v_p(q_j)=h_(w_(j-1)).

For any catalogue prime with a certified one- or two-symbol positive deficit, every realized residue transition r->s satisfies s=b_r modulo gcd(a_r,m). If every vertex has h_r>=1, every q is divisible by p. If every edge has h_r+h_s>=1, every pair q_j,q_(j+1) contains a p-factor. The initial q_0=m itself has a p-factor. The attached exact independent verifier enumerates each permitted edge for the latter case (constant-deficit cases need only inspect the vertex weights). All 60 reconstructed maps plus the shortcut admit one of these certificates, including all 14 nonunit maps. This uses a shortest positive block, not the rate-maximizing block from R7-S.

Consequently for all compatible words, at every starting position s and every k>=0,

    H_(s+k)/H_s >= 2^floor(k/2).

In particular q_j*q_(j+1)>=2; two forced-zero radices cannot be consecutive. This proves an unbounded supply of *opportunities* to lift, not that any actual d_j is nonzero. A fixed seed eventually chooses zero at every opportunity.

## 4. Why a uniform bound on freely chosen zero digits fails

For all-unit maps, q=m, and at each prefix the next symbol giving digit zero is unique (the current canonical endpoint modulo m). Under an iid full-support symbol measure with p_min=min p_r>0 and p_max=max p_r<1, the probability of a run of exactly k prescribed zero choices, conditional on the prior prefix, lies between p_min^k and p_max^k. The correct next symbol is determined by the earlier letters, so the conditional product bound does not assume independence of digits.

Let R(N) be the longest all-zero digit interval contained in the first N choices. For any c<1/(-log p_min), place disjoint blocks of length k=floor(c log N) within the first N. Conditioning sequentially, the probability that none is all zero is bounded by (1-p_min^k)^floor(N/k). Along dyadic N this is summable, since N p_min^k/k grows as a positive power of N divided by log N. The first Borel-Cantelli lemma proves eventually R(N)>=floor(c log N) on dyadic N. Monotonicity extends the limiting bound to all N. For any C>1/(-log p_max), a union bound at dyadic N gives Pr(R(N)>=ceil(C log N))<=N p_max^ceil(C log N), also summable. Thus almost surely

    1/(-log p_min) <= liminf R(N)/log N
      <= limsup R(N)/log N <= 1/(-log p_max).

The full-support positive-pressure biased family in S7 has full factor complexity, logarithmic early matching lengths, cofinal positive prefix survivor witnesses on a positive-measure subfamily, and exponentially growing least seed almost surely. Its intersection with the above probability-one event therefore supplies compatible candidate words having arbitrary zero-run lengths, even though they do not come from a fixed positive seed. A constant maximum zero-run proof cannot follow from these symbolic properties alone. This is not an actual injective survivor or a counterexample to S7-L itself.

The recurrence also allows a uniform conditional experiment for all 60 maps: choose uniformly among the q admissible next digits. Given a prefix, the zero continuation of length k is unique, with conditional probability equal to H_s/H_(s+k), since each choice has probability 1/q_j. The growth estimate gives

    m^(-k) <= Pr(k consecutive zeros | prefix) <= 2^(-floor(k/2)).

The same dyadic argument yields logarithmic longest-zero-run bounds (constants 1/log m and 2/log 2). This uniform mixed-radix measure is not asserted to have positive pressure on the 14 nonunit maps. These measure results cannot exclude a specified integer, whose itinerary is an exceptional point.

## 5. Pointwise matching-factor seed floor (S7-L2)

Suppose the length-ell words at positions i<j agree and a positive seed has distinct states x_i and x_j. Let H(w) be the exact common cylinder modulus of that repeated word; therefore H(w) divides x_j-x_i. Write

    a=A_j D_i-A_i D_j,
    b=B_j D_i-B_i D_j, G=H(w)*D_i*D_j.

Subtracting the exact affine endpoint expressions gives

    D_i D_j (x_j-x_i)=a*n+b.

Since the gap is a nonzero multiple of H(w),

    G <= |a*n+b| <= |a| n+|b|.

When a!=0, this implies the explicit integer seed floor

    n >= max(1,ceil((G-|b|)/|a|)).

This depends on the actual two affine prefixes, not a worst-case global growth exponent. If a=0 and |b|<G, no injective realization exists for this prefix. If a=0 and |b|>=G, the bound is vacuous (compatibility can still be checked separately). For a fixed candidate word, if the seed floors over all matching factors are unbounded then no positive injective seed can realize the word. Given a positive canonical representative r at a prefix, any matching-floor certificate strictly greater than r rules out r as an injective seed; every later compatible injective seed in its cylinder must be at least r+H. This is an exact arithmetic implication, even with cancelling slopes and signed offsets. It does not establish the unboundedness of these floors for arbitrary high-complexity itineraries.

## 6. Exact pointwise finite-prefix survivor minimum (S7-L3)

For a compatible length-L word, define V_L as the least positive n in its cylinder with x_j>=n, x_j not in C, and all x_0,...,x_L distinct. Use infinity for an empty set. This joint condition includes time zero for C avoidance, and excludes all finite collisions. It is stronger than the unconstrained canonical u_L; it is not the global M_L which minimizes over all words.

For each prefix affine triple (A_j,B_j,D_j), non-descent is precisely (A_j-D_j)n+B_j>=0. If A_j-D_j>0 this gives a lower integer endpoint ceil(-B_j/(A_j-D_j)); if negative it gives an upper endpoint floor(B_j/(D_j-A_j)); if zero it either imposes nothing or makes the set empty. Intersect these half-lines with n>=1 to get a single integer interval. Target avoidance excludes, for each j and cycle point c, at most one seed (D_j c-B_j)/A_j, if a positive integer. For each pair i<j, collision equality a*n+b=0 has at most one root if a!=0, none if a=0 and b!=0, and excludes the whole cylinder if a=b=0. Therefore the remaining seeds are exactly one arithmetic progression restricted to an interval and with a finite list of forbidden roots removed.

The minimum can be found without scanning up to a seed bound: take the first cylinder member at or above the interval's lower end, skip the finite forbidden roots in modulus increments, and check the upper end. A failed finite condition persists for every longer prefix. In particular if a positive canonical r has failed, and later digits are all zero, every longer-prefix survivor must be at least r+H_L (or none exists). Since H_L grows, V_L diverges in that case. The sequence V_L is nondecreasing by nesting. If V_L stays bounded, it eventually stabilizes at a positive seed realizing the entire word, never descending, avoiding C, and injective. Conversely such a seed bounds every V_L. This theorem eliminates stable but inadmissible plateaus pointwise, with no measure argument. The difficult obligation is still to exclude a stable representative whose actual orbit satisfies every one of the finite conditions. No global bound on V_L is inferred.

## 7. Unrestricted periodic-template screening (S7-L5)

For a nonempty finite word w with composed coefficients A,B,D, every periodic seed for that word satisfies (D-A)n=B. If A!=D, at most one rational candidate n=B/(D-A) exists, and exact divisibility, positivity and cylinder membership determine whether it is an integer cycle; replay confirms it. If A=D and B!=0 there is no candidate. If A=D and B=0 and the word has a nonempty cylinder, every member repeats the word indefinitely. This is impossible for the catalogue: two distinct positive members would share arbitrarily long prefixes whose exact cylinder moduli grow without bound, dividing their fixed positive gap. Therefore a compatible neutral identity word is impossible in these maps, and every periodic template has at most one positive integer seed. All target templates are verified with no seed limit. The rule classifies each individual periodic word without a bounded seed search. It does not eliminate the infinitely many possible competing words. In particular no assertion of cycle uniqueness is made.

## 8. Reproducibility and scope

Files: gfg10pr7s7l.py, test_gfg10pr7s7l.py, gfg10pr7s7l_evidence.json, gfg10pr7s7l_tests.txt, GFG10PR7S7L.lean, GFG10PR7S7LCatalogue.lean and generate_gfg10pr7s7l_lean.py. Dependencies are the prior audit.py, gfgcf.py and gfg10pr7s.py from FractalDynamicsAtlas (S7 source commit 578af2824d101c72e81b12e4571b45d9290a25bc). Run:

    python3 gfg10pr7s7l.py > /tmp/s7l.json
    cmp gfg10pr7s7l_evidence.json /tmp/s7l.json
    python3 -m unittest -v test_gfg10pr7s7l.py

The report replays 8,113 exact prefix checks over 61 clocks, including the 14 nonunit maps; 233 observed forced-one-radix steps, 61 exact complete target-cycle templates, and a one- or two-step positive prime-deficit certificate for every clock. The nine regression tests include exhaustive short-word compatibility for six catalogue maps and the shortcut, independent edge certificates, finite bounded brute-force oracle for exact survivor minima, matching-floor inequalities, cycle checks and zero-plateau controls. These are finite verification and are not evidence of unrestricted proof. The Lean file contains eleven supporting finite declarations (canonical range, nested parameter, endpoint refinement, positive digit, blocked seed gap, plateau intermediate, two-step modulus growth, fixed seed zero tail, nonneutral cycle uniqueness, neutral cycle offset and matching seed budget). The generated companion GFG10PR7S7LCatalogue.lean verifies 61 finite Boolean arithmetic premises by kernel decide: modulus primes, unit numerator lists, and explicit nonunit residue edges. The source-to-list reconstruction and mathematical connection of these Boolean premises to the valuation recurrence remain ordinary reasoning. Lean does not yet verify mixed-radix gcd solving in full, probability arguments, finite survivor minimizer algorithm, or universal exclusion. No custom axiom or placeholder is used. Both jobs in source CI run 51794339131 passed (75 regression tests, exact evidence replay). The subsequent proof job in run 51794738815 passed all 72 declarations; only standard propext and Quot.sound appear, or no axioms. See the verification receipt for exact scope.

## 9. Remaining decisive conjectures

**S7-L-P (Positive plateau discharge).** Every positive canonical plateau with injective non-descent and target avoidance must eventually violate one of these constraints. This is equivalent to pointwise survivor exclusion for the aperiodic class, so does not by itself simplify the analytic gap. A useful sufficient condition is that one of the explicit matching-factor seed floors exceeds the plateau representative, or a finite affine survivor interval becomes empty or excludes it. The symbolic properties known so far do not imply that condition universally.

**S7-L-C (Competing templates).** Show that no compatible nonneutral periodic word has a positive integer fixed point outside the designated target cycle, unrestricted in length. The finite template test is exact but is not a bound on the required word lengths.

The project must keep these independent, along with formalization of the remaining ordinary proof arguments.

## References and provenance

- Prior GFG-10P-R7-S arithmetic separation and symbolic complexity, FractalDynamicsAtlas research PR #40.
- Prior GFG-10P-R7-S7 arithmetic lifting, symbolic entropy and the positive-seed obstruction, FractalDynamicsAtlas research PR #40; SciLayer preprint, 2026-12-25.
- Bernstein and Lagarias, The 3x+1 Conjugacy Map (1996), DOI: 10.4153/CJM-1996-060-x (classical shortcut parity cylinders). No novelty is claimed for classical congruence or affine composition identities.
