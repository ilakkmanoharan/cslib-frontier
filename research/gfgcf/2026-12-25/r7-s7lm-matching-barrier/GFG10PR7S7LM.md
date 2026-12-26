# Exponential Slope Separation and the Matching-Factor Barrier
**GFG-10P-R7-S7-L-M — A limitation theorem for arithmetic survivor certificates**

Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-25 (CT)
AI-assisted research manuscript (ChatGPT); not peer reviewed. No claim of original-source catalogue equivalence or unrestricted convergence. The infinite analytic proofs below are ordinary mathematical arguments, not Lean-verified.

## Abstract

The proposed unbounded matching-factor seed certificate is not a consequence of arithmetic compatibility, full symbolic complexity, positive limiting pressure and finite-prefix injective survivability. For residue-affine maps with positive limiting pressure gamma, we establish a uniform exponential separation theorem for distinct affine prefix slopes using the integer denominator of every intervening block. We then establish a signed limiting obstruction: if the logarithm of the largest matching cylinder beginning at each second start j is subcritical relative to gamma, every normalized seed score converges uniformly to the negative absolute value of the limiting normalized affine offset. In particular the scores are bounded whenever early repetition lengths are sublinear. The earlier biased full-support unit-map construction satisfies these hypotheses almost surely on a positive-measure set of words admitting cofinal injective survivor witnesses for every finite prefix. This refutes the enlarged symbolic version of the conjecture for 46 reconstructed unit maps and shortcut Collatz, but not the claim about hypothetical actual integer orbits. Exact finite arithmetic checks span all 61 clocks. No competing cycle or divergent positive integer is exhibited.

## 1. Setup and scope

Let T(mq+r)=a_r q+b_r, with m>=2 and all a_r positive integers. Write an exact affine prefix x_k=P_k n+Q_k, P_k=A_k/m^k, where P_0=1 and Q_0=0; the affine constant at a branch is c_r=b_r-a_r*r/m. For each nonempty common factor v=w[i:i+ell]=w[j:j+ell], i<j, let H(v) be its exact compatible cylinder modulus. Then H(v)<=m^ell, by the mixed-radix recurrence from S7-L.

For distinct slopes define the signed certificate

    F(i,j,ell)=(H(v)-|Q_j-Q_i|)/|P_j-P_i|.

This equals the previous cross-multiplied score exactly; no rounding or absolute-value reversal is used. A seed with distinct endpoints obeys n>=F whenever it realizes the prefixes. The integer floor from S7-L is max(1,ceil(F)). Neutral slope pairs are excluded from F; the separate offset test of S7-L applies to them. For a compatible ultimately nonperiodic word the match length at each pair is finite: an infinite common suffix would give an eventual period j-i.

## 2. Exponential slope separation theorem

Assume log(P_k)/k tends to gamma>0. Set E_j=max_{0<=k<=j}|log(P_k)-gamma*k|. Then E_j/j tends to zero: for any epsilon>0 the finitely many small k contribute a fixed constant, and each remaining error is at most epsilon*j. For any i<j with distinct slopes, the intervening block ratio is an integer numerator divided by m^(j-i). Thus

    |P_j-P_i| >= P_i*m^(-(j-i)).

Fix 0<delta<1. For i<=(1-delta)j, P_i/P_j <= exp(-gamma*delta*j+2E_j) tends to zero uniformly. For all large j in this range, |P_j-P_i|>=P_j/2. For the remaining indices i>(1-delta)j, the integer block gap above gives

    |P_j-P_i| >= exp((gamma*(1-delta)-delta*log(m))*j-E_j).

Given any epsilon>0 choose delta sufficiently small and then j large; both ranges have gap at least exp((gamma-epsilon)*j). For every index i<=j, P_i<=exp(gamma*j+E_j); hence the gap of positive quantities is at most that envelope. The set of distinct-slope pairs is nonempty for sufficiently large j (P_j grows and P_0=1). Consequently

    min_{i<j, P_i!=P_j} |P_j-P_i| = exp(gamma*j+o(j)).

The proof allows nonunit branches and excludes only neutral slope pairs. It uses a limiting pressure, not merely a positive liminf. In unit maps every nonempty block is nonneutral, since the numerator is coprime to m while m^(j-i) is not.

## 3. Signed offset limit and the barrier theorem

The affine recurrence gives Q_k=P_k S_k, where

    S_k=sum_{t<k} c_(w_t)/P_(t+1).

The finite alphabet bounds |c_r|. Positive limiting pressure makes S_k converge absolutely to S. For any epsilon in (0,gamma), the tail |S-S_k| is at most C_epsilon exp(-(gamma-epsilon)*k) (increase the constant for finitely many small k). Since P_k<=C'_epsilon exp((gamma+epsilon)*k), the approximation error |Q_k-P_k S| is at most C''_epsilon exp(2 epsilon*k). This bound also holds for all i<=j with right endpoint j in place of k.

Divide the difference of the two offset errors by |P_j-P_i|. The uniform gap theorem makes the quotient tend to zero, choosing epsilon<gamma/4. Hence uniformly over all distinct-slope pairs i<j,

    |Q_j-Q_i|/|P_j-P_i| -> |S|.

For each j define H_max(j) as the maximum of H(v) over nonempty matching factors at i<j with unequal slopes, using 1 when absent. For ultimately nonperiodic words this maximum is finite. If

    limsup_j log(H_max(j))/j < gamma,

then H(v)/|P_j-P_i| tends uniformly to zero over these matching pairs. Therefore

    F(i,j,ell) -> -|S| uniformly as j -> infinity.

This proves the signed barrier. There are only finitely many scores with j bounded, and the scores for large j are uniformly bounded. If S!=0, every sufficiently late matching certificate is strictly negative. In particular if the longest matching length among i<j is o(j), then H_max(j)<=m^o(j) and the theorem applies. For an unbounded matching-floor proof, a necessary condition (assuming limiting positive pressure and finite matches) is limsup log(H_max(j))/j>=gamma, implying limsup ell_max(j)/j>=gamma/log(m). It is not sufficient.

## 4. Enlarged symbolic conjecture is false for the unit-map family

Suppose all a_r are units modulo m and some a_*>m. Every finite symbolic word lifts to a unique residue modulo m^L. Choose iid full-support symbol probabilities with expanding symbol mass 1-epsilon and distribute epsilon over the remaining symbols. Choose epsilon sufficiently small that E log(a_r/m)=gamma>0. The strong law gives the required pressure limit, and testing disjoint blocks shows every finite word occurs infinitely often almost surely; p_w(L)=m^L.

If q=max_r p_r<1, the probability of equality of length ell factors at i<j is at most q^ell, even for overlapping windows: at each of the ell later positions a previously revealed symbol is required. For ell=ceil(C log j) with sufficiently large C, sum_j j*q^ell is finite. Borel-Cantelli shows the maximal matching length at second start j is O(log j) almost surely. All slopes are distinct as noted in Section 2.

With strictly positive probability, all P_k>=1+delta for some delta>0 and k>=1. To see this, the independent positive-drift tail walk has an almost surely finite infimum, so it stays above -B with positive probability for some finite B. Prepend a sufficiently long fixed expanding run, which has positive probability, to supply B and the positive margin; the initial run itself also has a positive margin. Intersect this event with the probability-one properties. Let K=sum |c_(w_t)|/P_(t+1)<infinity. Every n>(1+delta)K/delta satisfies P_k(n+S_k)>n for every k>=1 wherever the prefix is actually realized. Choose n>max C as well, where C is the finite target cycle. Each finite cylinder has arbitrarily large such integers, and since every pair of slopes is distinct, only finitely many additional integer seeds give a collision in that finite prefix. Thus every finite prefix has cofinally many positive injective survivor witnesses. Nevertheless, the signed barrier makes the matching scores bounded.

The probability of any fixed infinite word is zero (each prefix probability <=q^L); the set of positive integer itineraries is countable. Almost surely none of these infinite words is realized by a single positive integer. This is a rigorous counterexample family to the enlarged conjecture over compatible, high-complexity, positive-pressure words with finite-prefix witnesses. It is NOT a counterexample to Collatz, or to exclusion of actual hypothetical positive-integer infinite survivors. The latter already implies all the matching scores are bounded by the seed; proving they are unbounded for actual hypothetical survivors would itself exclude them.

All 46 reconstructed all-unit maps plus shortcut have some expanding branch; the attached audit checks these premises. The 14 nonunit maps satisfy the deterministic theorem when its assumptions apply, but the iid full-shift construction is not claimed for them.

## 5. Consequences and next research obligation

The matching-factor mechanism alone cannot settle positive-integer nonrealizability from positive limiting pressure, full symbolic complexity and finite-prefix injective survivability. The stronger arithmetic premise must distinguish actual canonical lift plateaus from compatible words with least seeds diverging. The signed barrier provides a precise falsifiable test of future claims: any proposed repetition argument that does not reach the exponential modulus threshold cannot force an unbounded seed floor. In particular the next step is to prove that every actual positive canonical plateau with non-descent and injectivity eventually violates a finite arithmetic or orbit condition, or derive another certificate not based on early matching alone. This is still the original pointwise exclusion gap. Unrestricted competing-cycle exclusion is independent and remains open.

## 6. Reproducibility, Lean scope and provenance

Run python3 matching_barrier.py > replay.json and compare with evidence.json; run python3 -m unittest -v test_matching_barrier.py. The deterministic test data cover 61 clocks, 24,716 nonneutral slope pairs and 50 neutral pairs; 3,692 matching pairs and 3,224 realized distinct-state seed-floor checks. Separate 120-symbol synthetic prefixes for shortcut Collatz and ternary seven-cycle each have exact finite injective survivor witnesses. These are finite controls, not iid samples establishing the infinite result. Eight regression tests pass, including exhaustive short binary words and independent cross-multiplication. The source GFG10PR7S7LM.lean specifies six supporting finite lemmas. Its verification status must be obtained from CI, not inferred from the file. No placeholder or custom axiom is written. The infinite analytic theorem and measure construction are not Lean-formalized.

Prior work: S7, Arithmetic Lifting, Symbolic Entropy and the Positive-Seed Obstruction (Dec 25, 2026); S7-L, Mixed-Radix Lifting and Pointwise Obstruction Certificates (FractalDynamicsAtlas PR #42, https://sci-layer.vercel.app/articles/gfgcf-mixed-radix-pointwise-obstructions). Classical background: Bernstein and Lagarias, The 3x+1 Conjugacy Map (1996), DOI 10.4153/CJM-1996-060-x. No novelty claim without independent review. All catalogue claims are about reconstructed rules.
