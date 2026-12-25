# Arithmetic lift propagation: suffix synchronization, contraction-budget residue covers, and exact depth-nine exhaustion

**Ilakkuvaselvi Manoharan** · ORCID 0009-0008-8073-5416 · 24 December 2026 (Central time)

Phase X, FDA-C2-R-LP · AI-assisted research draft (ChatGPT GPT-6.2). Not peer reviewed. Universal arithmetic lift propagation and unrestricted nontrivial cycle exclusion remain open.

## Abstract

We derive two arithmetic propagation criteria using the parent orbit's endpoint, its odd count, and its first coefficient failure. A downward parity flip transfers the parent failure when the post-split endpoints agree modulo a sufficient power of two; the congruence is an explicit arithmetic test, not a probabilistic assumption. Every parent-child edge also has a strict uniform coefficient budget depending only on the distance from its split to the parent failure and the direction of the flip. A suffix that contracts below the inverse budget forces child failure. Exact parity counting yields exponentially vanishing uncertified residue proportions, including density-one propagation along each full parent-failure residue cylinder of companion integers. For terminal lifts, the uniform budget is three; two even steps suffice, and 99.963720... percent of arbitrary endpoint residues are certified by 128 suffix steps. The density theorem does not select the unique canonical endpoint. An audit of 587,340 actual admissible edges through depth seven tests these criteria. Independently, two exact arbitrary-precision algorithms exhaust all lift budgets through depth nine, including 235,435,908 admissible depth-nine nodes, with maximum first failure 818. Every strict coefficient-surviving prefix through 818 therefore has at least ten lifts. The universal arithmetic bridge is still unresolved.

## 1. Definitions and induction target

Let T(x)=x/2 for even positive integers and T(x)=(3x+1)/2 for odd positive integers. Write o_i(x) for the odd count along the first i steps, G_i(x)=3^o_i(x)/2^i, and

    h(x)=min {i>=1: G_i(x)<1},

with infinity if this set is empty. For positive i equality G_i=1 is impossible. Here h is the coefficient first failure, not necessarily the first actual integer descent.

Every length-L parity word has one least positive representative r_L in [1,2^L]. The two possible next representatives are r_L and r_L+2^L. This is classical finite parity coding: representatives separated by 2^L have L-step endpoints separated by the odd integer 3^o_L, so their next parities differ. The lift digits satisfy r_L=1+sum_(j<L)2^j b_j. A ray has a fixed positive integer realization exactly when it has finitely many nonzero lift digits (the binary digits of n-1).

Phase IX gave the finite lift-depth exhaustion rule. An admissible node (r,L) has h(r)>L. If h(r) is finite, its surviving extensions must place the next lift at j in [L,h(r)-1]. Retain n=r+2^j only when h(n)>j+1 (the child's prefix is admissible). FDA-C2-R-LP asks to show that every such admissible child has finite h(n). Starting at (1,0), h(1)=2, iteration would exhaust all finite lift budgets. By Phase VIII, exclusion of all infinitely surviving fixed positive integers is equivalent to exclusion of divergent positive orbits (an assumed divergent orbit has arbitrarily late coefficient-minimum tails). The separate nontrivial cycle problem is not solved by this implication.

## 2. Exact parent/child endpoint arithmetic

Fix a finite-failure parent r, h=h(r), and an admissible child n=r+2^j with L<=j<h. Denote x=T^j(r), o=o_j(r), A=3^o, and w=x mod 2. Up to j they share the parity prefix. The shifted endpoint is T^j(n)=x+A, so its parity is 1-w.

Let p=T(x), z=T(x+A). Direct substitution gives:

    w=1 (downward coefficient flip):
        p=(3x+1)/2,   z=(x+A)/2,
        z-p=(A-2x-1)/2.

    w=0 (upward coefficient flip):
        p=x/2,        z=(3x+3A+1)/2,
        z-p=(2x+3A+1)/2.

The denominator two is exact in both formulas. Since the common j-prefix cancels, the ratio of child and parent coefficients at j+1 is 3^(1-2w).

### Theorem 1. Suffix synchronization transfer

Put ell=h-j-1. Suppose the downward flip w=1 occurs and

    z-p ≡ 0 (mod 2^ell).

Then h(n)<=h(r).

Proof: Congruent endpoints modulo 2^ell have identical ell-step parity vectors by the finite parity theorem, including the case ell=0. Thus at horizon h the child coefficient is exactly G_h(r)/3<1. Earlier child failure is permitted. The test can be evaluated using only x, A, j, h from the parent and its explicit endpoint difference. QED.

For the upward flip w=0 under the same synchronization, the child survives through h. Indeed G_i(n)=G_i(r) for i<=j, and equals 3G_i(r) for j<i<=h. All parent coefficients before h exceed one. At its first failure the last branch must be even and G_h(r)=G_(h-1)(r)/2; G_h(r)>1/2 for h>1. (At h=1, it equals 1/2.) Thus G_h(n)>=3/2>1. Therefore no proof can simply transfer the parent failure horizon across every lift. If the parent later reaches a deeper coefficient G_H(r)<1/3, and the same endpoints are congruent modulo 2^(H-j-1), then h(n)<=H in the upward case. Finite first failure alone does not assert such a deeper failure.

Example: r=31, h(r)=56, j=6, n=95; both post-split states equal 182 and the flip is downward. The theorem certifies failure by 56; the actual first child failure is 8. In contrast r=11 has h=5 and the terminal child 27 has h=59. This disproves a proposed same-horizon propagation inequality, not the finite-failure conjecture.

## 3. Uniform contraction budget

Let d=h-j>=1 and define B=3^(1-w)*2^(d-1). Continuation from j to h consists of d factors each at least 1/2, so

    1 > G_h(r) >= 2^(-d) G_j(r),
    G_j(r) < 2^d.

It follows that the child's prefix coefficient after its alternate branch is strictly bounded:

    G_(j+1)(n) = (3^(1-w)/2) G_j(r) < B.        (BUD)

If z=T^(j+1)(n), denote its k-step suffix coefficient by g_k(z)=3^o_k(z)/2^k.

### Theorem 2. Budget discharge

If for any k>=0, B*g_k(z)<=1, then h(n)<=j+1+k.

Proof: The child's coefficient there is G_(j+1)(n)g_k(z)<B*g_k(z)<=1. QED. This is an arithmetic sufficient condition, not a converse: the uniform B overestimates the true prefix coefficient. Exact discharge with the actual positive rational prefix coefficient in place of B is equivalent to finite child failure for an admissible edge.

### Corollary 2A. Terminal lifts

For j=h-1 the parent's final failure step is even (w=0), and B=3. Its child automatically survives through h with coefficient 3G_h(r) in [3/2,3). If its h-step endpoint z is divisible by four, two even steps yield a tail coefficient of 1/4, so h(n)<=h+2. In parent coordinates this condition is precisely

    x+A ≡ 5 (mod 8),

since z=(3(x+A)+1)/2. The result is independent of r and h except for the requirement that the lift is terminal. It is a genuine sufficient residue-class propagation theorem determined without simulating the child's tail. The parent h-step failure does not force z to have this residue.

## 4. Exact residue cover, exponential complement, and conditional density one

For fixed B>=1 and K>=1 let U_B(K) count length-K binary words whose every prefix k=0..K satisfies B*3^a_k>2^k, where a_k is cumulative odd count. These are the words not certified by Theorem 2 within K. Because the length-K parity map is a bijection on residue classes modulo 2^K, this is exactly the number of uncertified z residues, not an empirical estimate.

Let V_k(a) count such prefixes with a ones. Initialize V_0(0)=1 when B>1 and zero otherwise. All out-of-range entries vanish. The exact recurrence is

    V_(k+1)(a) = 1[B*3^a > 2^(k+1)] * (V_k(a)+V_k(a-1)),
    U_B(K)=sum_a V_K(a).

The final-prefix test alone gives U_B(K)<=sum_{a: B*3^a>2^K} binom(K,a). A convenient non-asymptotic exponential bound follows from the positive half-power moment:

    U_B(K)/2^K <= sqrt(B) * rho^K,
    rho=(1+sqrt(3))/(2*sqrt(2)) < 31/32 < 1.

Indeed on an uncertified word sqrt(B*3^a/2^K)>1, and the average over all 2^K words of this weight is exactly sqrt(B)*rho^K by the binomial theorem. The bound may be truncated at one. This proves decay uniformly in A and x for any fixed d,w. It also proves exponential decay when d grows slowly enough relative to K (e.g. via the sharper binomial entropy threshold: if limsup d/K < 1-log(3)/(2 log(2)), the lower odd-fraction cutoff is bounded strictly above 1/2). These are combinatorial estimates; no random model of actual positive integer orbits is assumed.

### Theorem 3. Arithmetic endpoint residue cover

For given odd A and w, write x=2u+w. The child's new endpoint is

    z = 3u+(3A+1)/2,  w=0;
    z = u+(A+1)/2,    w=1.

Both are affine bijections modulo every 2^K as functions of u because the slope is one or three. Consequently exactly 2^K-U_B(K) residue classes of u modulo 2^K satisfy the uniform budget certificate, irrespective of A. This does not prove anything about the distribution of the specific realized endpoints x/2 along admissible canonical parents.

### Theorem 4. Density-one propagation conditional on the full parent failure prefix

Fix one admissible edge (r,j) with h=h(r)<infinity, and form the integer families R_q=r+q*2^h and N_q=R_q+2^j, q>=0. This is a companion-family statement, not an assertion that all R_q are canonical representatives. The parent-failure prefix through h is identical for all R_q, so h(R_q)=h. The child prefix through j+1 is identical for all N_q because h>=j+1, and hence all have the same admissibility and prefix coefficient.

Their parent endpoint before split is x_q=x+q*2^(h-j)*A, by the exact affine recurrence along the common j-bit word. Thus u_q=u+q*2^(d-1)*A. The child new endpoint z_q=z+q*2^(d-1)*A*m, where m=3 for w=0, m=1 for w=1. Since A*m is odd, for K>=d-1 the residues of z_q over one period 2^(K-d+1) of q are all and only the endpoint residues with the fixed low d-1 bits, each once.

The fraction of these q classes not certified by horizon j+1+K is at most

    min(1, 2^(d-1)*U_B(K)/2^K)
    <= min(1, 2^(d-1)*sqrt(B)*rho^K).

Every certified q class consists exclusively of finite-failure children. Since d,w are fixed, taking K to infinity gives natural density one for finite coefficient failure among the companion integers N_q (equivalently among nonnegative q). In the terminal case d=1 the full endpoint residue set is enumerated and the exact certified fraction is 1-U_3(K)/2^K. QED.

This density-one lifting result is strictly weaker than universal arithmetic lift propagation. The canonical representative selects one endpoint, not a typical member or a varying quotient. An exponentially small residue complement can still contain that endpoint at every K. Proving the contrary for all canonical edges would require the missing arithmetic bridge.

## 5. Exact computational evidence

The residue DP is implemented using arbitrary-size Python integers in residue_budget.py. Each budget/direction combination at horizons 2,8,12 was cross-checked by direct parity iteration over every residue (33 independent exhaustive checks). Counts in residue-budget.json are stored as exact decimal integers; displayed fractions are approximate.

For terminal budget B=3, the certified fraction at suffix horizon K=8 is 177/256; at K=32 it is approximately 95.312543%, K=64 approximately 99.242542%, K=128 approximately 99.963721%, K=256 approximately 99.999827%. These rates concern all residue classes; they are not inferred probabilities for actual parents.

The independent edge audit (edge_audit.cpp) traverses reachable admissible edges through lift depth seven, explicitly checks the parent failure h, simulates each child to its actual first failure, and validates every triggered theorem against that exact failure. Results:

- 587,340 admissible edges; 31,358 terminal edges; 187,147 with d<=8.
- 5,672 downward synchronized transfers; 49,200 upward synchronized cases survive the parent failure horizon as predicted.
- 7,738 terminal edges satisfy the two-even residue criterion.
- At lookahead 128, budget certificates cover 418,552 of all edges, 31,347 of 31,358 terminal edges, and 186,588 of 187,147 near-terminal edges. The remaining edges are not counterexamples: their actual failures are directly verified, but not by this particular uniform budget at this horizon.
- Maximum observed child-parent failure delay is 321: parent 1819 fails at 61, child 34359740187=1819+2^35 at 382. Finite evidence only; no global delay bound is inferred.

### Exact depth-nine computational theorem

Two independently implemented arbitrary-precision searches (lift_depth_parallel.cpp and lift_depth_block_direct.cpp) give byte-identical full JSON through depth nine. The endpoint DFS partitions disjoint depth-four prefix subtrees across workers. The separate direct verifier recomputes the actual representative's orbit from its seed, using 12-bit affine block jumps only when every one of the 12 interior parity thresholds passes. Both use exact powers of two and three, no floating-point parity thresholds, and a finite guard cap 4096 that reports unresolved nodes rather than assuming success. Both reproduce the depth-eight counts from Phase IX.

At depth nine 235,435,908 admissible nodes were examined and all have finite failure, with maximum first failure 818. Across depths 0 through 9 there are 247,178,954 admissible nodes, zero unresolved. By the Phase IX finite certificate theorem,

    sum_(L=0)^817 b_L >= 10

for every strict coefficient-surviving word through horizon 818. No upper bound on seed magnitude is imposed. This excludes all fixed integer strict survivors having popcount(n-1)<=9. It does not show that those seeds necessarily reach 1, nor that arbitrary lift budgets can be exhausted. The larger enumeration is not Lean-formalized.

## 6. Lean scope and next decisive obligation

LiftPropagation.lean formalizes the strict rational prefix budget, the alternate branch budget, budget discharge, matched-downward numerator inequality, terminal survival and two-even failure, parity flip and terminal residue test, an exact 256-residue terminal eight-bit count, and the 11-to-27 delayed failure example. See Atlas PR CI for actual verification status. The full orbit-to-gain identities, general residue density proof, and depth-nine computation are not claimed as kernel formalizations.

The decisive missing step remains the universal LP implication. One sufficient route is to prove that every realized admissible child endpoint z either has a downward synchronization certificate or discharges the uniform budget B at some finite suffix horizon. This is stronger than the bare finite-failure implication; the uniform budget is only a sufficient test. Alternatively establish discharge of the exact child prefix coefficient for every such endpoint. A proof cannot replace this pointwise arithmetic requirement with the density-one result. The data do not establish an inductive bound for all lift depths.

FDA-C2-R and FDA-C3 remain OPEN. No full proof of Collatz is claimed.

## References and provenance

- Phase IX [finite lift-budget exclusion and occupation bounds](https://github.com/ilakkmanoharan/ilak-conjectures/blob/research/fda-sliding-strip-entropy/research/record-growth-sliding/phase9/paper.md); Phase VIII coefficient-survivor equivalence [Atlas PR #38](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/38).
- J. C. Lagarias, *The 3x+1 Problem and Its Generalizations*, 1985, [paper](https://web.williams.edu/Mathematics/sjmiller/public_html/372Fa15/addcomments/Lagarias_3x%2B1AndItsGeneralizations.pdf). Classical finite parity vectors and coefficient stopping time.
- [Collatz notes, parity-vector and coefficient stopping-time sections](https://w3.impa.br/~goncalves/collatznotesv7.pdf). No priority claim for the classical parity correspondence or standard binomial moment estimate.
- AI assistance: ChatGPT GPT-6.2; independent source-level computational replay, not a peer review or external acceptance.
