# GFG-10: exact arithmetic-compatible survivor-density decay and descent audit

Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-24
Private research continuation; AI-assisted. Tracks issue #39. No unrestricted convergence theorem is claimed. The source is the corrected PR #25 catalogue at commit e6a9fe2632a2738672397951694f4f63c15b61c1. All results concern these reconstructed rules.

## 1. The open pointwise question

For T on positive integers with designated cycle C, set
S_L={n>0:n notin C and for each 1<=j<=L, T^j(n)>=n and T^j(n) notin C}.
Let M_L=min S_L, using +infinity if empty. S_L decreases with L, so M_L increases. M_L→infinity iff no positive integer belongs to every S_L: if the minima stay bounded, the nested nonempty sets S_L∩[1,B] have a common element; conversely any common element bounds the minima. This is equivalent to eventual strict descent or target entry for every positive n. Strong induction then proves universal entry. It includes ordinary Collatz and is not proved here.

## 2. Exact conditional residue distributions

For a finite prefix word, the possible initial seeds form one congruence class (or are empty), by GFG-06. The arithmetic progression of resulting endpoints has positive integer increment Q. Conditional frequencies for the next residue mod m are uniform on r ≡ s (mod gcd(Q,m)), since the increment is Q. Restricting endpoints to that residue is an intersection by generalized CRT, whose new increment is lcm(Q,m). Applying the branch gives new endpoint increment a_r*lcm(Q,m)/m.

Only prime powers in Q belonging to primes dividing m matter: write Q=d*c with gcd(c,m)=1 and d m-smooth. Record the endpoint class s mod d. After next residue r, intersect (s,d) and (r,m) at least representative x modulo l=lcm(d,m). Then the new state is
    d' = smooth_m(a_r*l/m)
    s' = T(x) mod d'.
Because Q and d differ by a factor coprime to m, the actual endpoint after imposing r agrees with x modulo l, and the image agrees modulo d'. This is exact: all conditioning uses the full finite prefix via its progression, not an independence assumption. For each fixed length, frequencies are limiting proportions of congruence classes; finitely many classes ensure their natural densities exist.

There are 57 finite reachable state models at a cap of 1500 states. For three maps (IDs 11,15,17), construction exceeded the cap. We did not infer infinitude from exceeding a cap. Instead retain only the odd prime-power part d and allow an adversary to select the residue modulo the omitted 2-part of m. By CRT, conditional on an omitted-part residue and any previous word, the retained-part residue is still uniform over the allowed coset. Each permitted action is thus a valid conditional expectation bound; maximizing over actions is a sound upper bound for any omitted-part distribution. The retained state update uses the same CRT rule with smooth part taken only over retained primes. All three abstractions close on two states. The omitted distributions need not be independent over time.

## 3. GFG-10D — Exact fractional-moment certificate (theorem)

Define alpha_r=a_r/m>0 and B_k=product(alpha_rj, j<k). For fixed k, B_k is a random variable of the finite itinerary distribution (equivalently the density distribution of positive seeds). Fix a rational upper weight w_r >= sqrt(alpha_r). For each state and permitted action, define its weighted transition
    (Qh)(s) = max_actions sum_r [P(r | s, action) w_r h(s'_r)].
For exact states there is only one action. Q is monotone and positively homogeneous. Starting at h_0=1, dynamic programming h_b=Q^b 1 bounds the conditional expected sqrt(B_b) for every prefix with that state; prove by induction on remaining block length and the exact conditional distribution above. If max_s h_b(s) <= rho < 1, then for t complete blocks,
    E[sqrt(B_(tb))] <= rho^t
by conditional expectation and iteration of the uniform block certificate. This proof permits state-dependent omitted-part distributions and requires no independence across time.

Implementation uses scale H=10^7; root weight W_r/H is the least scaled rational upper bound found by exact integer bisection, testing m W_r^2 >= a_r H^2. Each DP step stores an upper bound as a scaled integer, rounds the weighted average upward by integer ceiling, then maximizes across states/actions. Thus the claimed rho is an exact rational upper bound, not a floating-point eigenvalue guess. All 60 certificates use square roots (q=2), with b≤14 and rho≤9986186/10000000. Independent exact-Fraction replay confirms every bound.

## 4. Exponential density shrinkage of S_L (theorem)

For a fixed word of length k, T^k(n)=(A_k*n+B)/m^k. If A_k<m^k, then strict descent holds for every n greater than B/(m^k-A_k). Only finitely many positive seeds on that cylinder can remain at or above their initial seed. Finite many words at fixed k imply that S_k differs from a subset of {A_k/m^k>=1} by only finitely many seeds. Also S_k is a finite union of word cylinders intersected with intervals (and with finitely many target-entry preimages removed), so its natural density exists.

By Markov's inequality, d(S_(tb)) ≤ P(B_(tb)≥1) ≤ E[sqrt(B_(tb))] ≤ rho^t. Nesting S_L gives
    d(S_L) ≤ rho^floor(L/b).
Uniformly across the 60 rules:
    d(S_L) ≤ (9986186/10000000)^floor(L/14).
Thus the set of seeds avoiding both strict descent and target entry forever has natural density zero (its upper density is bounded by every finite L bound). This is a pointwise statement about the measure of a persistent-survivor set, not a proof that the set is empty. It also does not prove that the set of all seeds whose orbits never hit C has zero density: countable unions of preimages require additional estimates.

Examples of exact certificates:
- ordinary Collatz, b=7, rho=9970433/10000000;
- ternary seven-cycle, b=1, rho=9622505/10000000;
- Menger sponge (adversarial 2-part), b=1, rho=8727378/10000000;
- Sierpinski hexagon (adversarial 2-part), b=14, rho=9986186/10000000;
- two-by-five Cantor product (adversarial 2-part), b=2, rho=8249643/10000000.

The proof is ordinary mathematics plus finite exact certificates checked by two implementations; do not describe this density proof as Lean kernel-verified.

## 4B. GFG-10Q — Finite-window survivor count at growing horizons (theorem)

For one map put K=max(m,max_r a_r), U=max_r |m b_r-a_r r|. The affine recurrence implies |B_k|≤U k K^(k-1) for k≥1: each of its k terms is a product of k-1 factors bounded by K, multiplied by an offset bounded by U. For k=b*floor(L/b)≥1, every seed surviving to L survives to k. If A_k<D_k, then (D_k-A_k)n≤B_k≤U k K^(k-1), and the positive integer gap D_k-A_k≥1 forces n≤U k K^(k-1).

The event A_k/D_k≥1 is periodic modulo m^k: seeds differing by m^k have the same k residues, since after each step their difference is divisible by the next lower power of m. In any first N integers, the number of such seeds is at most (N+m^k) times the natural density of that periodic event (partition into full periods and at most one partial period). The block moment certificate bounds that density by rho^floor(L/b). Consequently

    |S_L ∩ [1,N]| ≤ U L K^(L-1) + (N+K^L) rho^floor(L/b)

for L≥1 (if k=0 the right side is already at least N). This is a finite-window inequality, not just a fixed-L density limit. Choosing L=floor((log_K N)/2) gives, as N grows,
    |S_L ∩ [1,N]| = O(sqrt(N) log N + N^(1-delta)),
    delta = -log(rho)/(2 b log K) > 0.
The constants are map dependent, and a single uniform positive exponent works for the finite catalogue by taking the smallest of them. The result does not establish that the count on every fixed interval becomes zero: sublinear counts may retain a fixed exceptional integer. This avoids incorrectly interchanging the limits in N and L.

## 5. GFG-10H — No uniform finite descent horizon (theorem)

For IDs 1–59 our exact rule audit finds a branch r with a_r>m and gcd(a_r,m)=1. Repeating that one branch j times is realizable by a nonempty cylinder modulo m^j: at each step every lift by the previous modulus changes the next residue bijectively because the composed multiplier is a unit mod m. Every prefix has slope (a_r/m)^i>1. On its cylinder all sufficiently large seeds satisfy every prefix endpoint >= seed and exceed every member of C. Hence S_j contains infinitely many seeds for every finite j. For ordinary Collatz use the odd-even block, equivalent to repeated odd branches of the shortcut map (3n+1)/2, whose slope is 3/2 and multiplier 3 is a 2-adic unit; intermediate ordinary odd steps have slope >1 as well. Choosing enough repetitions handles every ordinary horizon. This proves no finite collection of bounded-length descent words covers all positive seeds, even if every individual seed eventually descends. No conflict with exponential density shrinkage: each sufficiently long cylinder can have tiny positive density.

The implementation emits a six-repeat concrete witness for each map. The all-length statement follows from the unit-lift proof, not six-repeat testing.

## 6. Finite direct descent census

Direct independent seed-relative iteration for each starting seed 1..100000, excluding time-zero designated cycle seeds, with a 20000-step limit:
- 60 maps; 6,000,000 seed-map slots including target seeds.
- 0 unresolved.
- maximum first discharge 9842, seed 78733 of deleted cells d=10 (ID 42).
- ordinary Collatz max 220 at 35655; ternary seven-cycle max 202 at 56938.
The script records exact minima M_L where a survivor exists in the tested bound, and records null where M_L>100000 for tested depths. Since target seeds are excluded, discharge means either first strictly smaller value than the original seed or target entry, not first hitting an arbitrary threshold. By the proven finite audit, for every map M_9842>100000. This is a finite lower bound, not a limit proof. No reliance on cached suffix lengths or finite cycle census.

## 7. Why GFG-10 remains open, with a countermodel

The map T(2q)=q, T(2q+1)=3q+4 is shortcut (3n+5)/2. Relative to target cycle (1,4,2), it has competing cycle (5,10). It has unit multipliers, periodic-itinerary rigidity, arithmetic separation, and square-root moment mean (sqrt(1/2)+sqrt(3/2))/2<1. Nevertheless 5 remains in every S_L. Thus even perfect density decay, exact cylinder separation, and periodic-itinerary rigidity do not force the minimum to diverge. The bounded cycle census excludes such low competing cycles in the reconstructed catalogue, but cannot exclude all possible high cycles or aperiodic escape.

## 8. Next decisive obligation

GFG-10P: exclude every fixed positive integer from the nested survivor cylinders, not merely almost every seed. By GFG-07 any persistent survivor has either a competing cycle (whose least element survives) or a non-eventually-periodic itinerary. For the latter, quantitative pointwise control of affine drift / arithmetic lift is required. The finite moment bounds cannot be strengthened to uniform deterministic contraction, by GFG-10H.

## 9. Reproduction and formal scope

From experiments/:
    python3 -m unittest -v test_gfgcf.py test_gfg10.py
    python3 gfg10_density.py > /tmp/density.json
    cmp gfg10_density_evidence.json /tmp/density.json
    python3 gfg10_descent.py > /tmp/descent.json
    cmp gfg10_descent_evidence.json /tmp/descent.json

20 tests passed locally. Tests include direct finite-word distribution enumeration, adversarial upper bound, exact root certificates, independent Fraction replay of every density certificate, negative control with a competing cycle, and independent finite discharge checks.

The isolated Lean 4.19 package formal/gfgcf checks the reduced-denominator affine recurrence rigidity, block deficit floor, divisibility of same-word seed differences, rank-chain obstruction, descent equivalence and strong-induction entry. The companion generated catalogue declarations check the finite graph premises using kernel decide; generated families use the symbolic allowed coefficient set {1,m+1}, as in the catalogue generator. This is not a full machine-checked proof of the CRT transition construction, p-adic valuation derivation, density theorem, or original catalogue reconstruction. CI results must determine the exact declarations actually verified. No sorry, admit, native_decide, or custom open-problem axiom is permitted.

### Initial Lean CI verification

Run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51734098349 on commit 5640291bc6bb2515a142107ffa049ec7cdc847cd passed both jobs. The five printed core theorems and all 60 catalogue premise declarations compiled; printed dependencies are limited to standard propext, Classical.choice, Quot.sound (or none). No sorryAx/custom axiom/native-decide dependency appeared in the printed audit. The extended verification run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51734475782 at commit 76a86ef7aeaa94aca38dff793b3c58cec0fe4bed also passed both jobs. Its logs contain 69 distinct printed axiom reports: 9 generic theorems (including explicit_no_equality_run and modular_edge_sound) and 60 catalogue premise declarations. Only standard Lean axioms propext, Classical.choice, Quot.sound or no axioms are reported. The finite-cutoff equivalence and factored prime-power cancellation now also compile. The exact finite-state probability model, density proof, complete valuation derivation from arbitrary catalogue trajectories and original rule reconstruction remain outside the full kernel proof.
