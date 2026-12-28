---
title: "Dyadic Suffix-Minimum Census and Last-Exit Compatibility for Collatz"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "28 December 2026 | CIRAC-08G v0.1"
---

**AI-assisted research preprint; not peer reviewed.** Human-directed CIRAC research program; GPT-6.2 assisted the derivations, Lean implementation, experiments, literature verification and writing. The author retains responsibility for review. No claim of an unrestricted Collatz proof or priority over classical stopping-time estimates.

# Abstract

We develop a finite, deterministic obstruction for suffix minima of hypothetical injective shortcut Collatz trajectories. For a dyadic interval $[2^m,2^{m+1})$, choose a parity horizon $L=8\lfloor m/8\rfloor$, so its modulus divides the interval length exactly. Any seed at least 32 whose first $L$ iterates never descend below the seed must have at least $5L/8$ odd steps. A weighted binary-word census gives an exact integer upper bound on the number of candidates. Every hypothetical injective orbit must nevertheless contain a last-exit predecessor in the upper part of every sufficiently large dyadic shell. Eighteen supporting Lean theorems verify the finite arithmetic, counting, trace linkage and last-exit geometry; the interval residue bijection and infinite-orbit reduction are given analytically. The missing ingredient is fixed-orbit compatibility of the sparse candidate sets across all scales.

# 1. Definitions and research questions

Write $S(x)=x/2$ when $x$ is even and $S(x)=(3x+1)/2$ otherwise. Let $x_j=S^j(n)$ for positive integer $n$, and let $o_j$ count odd states among $x_0,\dots,x_{j-1}$. The drift is $D_j=o_j-j\ln2/\ln3$. The exact logarithmic relation is $\ln x_j=\ln n+D_j\ln3+\sum_{i<j,\ x_i\text{ odd}}\ln(1+1/(3x_i))$. CIRAC-08F formulated the uniform drift ceiling and finite excursion estimates. Here the goal is a different, short-horizon uniform census.

1. Can finite parity constraints be counted in an actual dyadic shell, without an uncontrolled modulus-versus-window discrepancy?
2. Can a hypothetical injective orbit evade the resulting small candidate sets at infinitely many levels?
3. Can a sharp enough cross-shell compatibility obstruction exclude all infinite injective integer trajectories?

A *strict suffix minimum* is a state $x_j$ satisfying $x_j<x_{j+s}$ for every $s\ge1$. Define $C_m$ to be the number of integers $n\in[2^m,2^{m+1})$ satisfying $S^i(n)\ge n$ for every $0\le i\le8\lfloor m/8\rfloor$. This finite set contains every strict suffix minimum in the shell, but may contain many integers which subsequently descend.

# 2. The finite odd-frequency barrier

**Theorem 2.1 (kernel verified).** Suppose $n\ge32$, $k\ge0$, $S^i(n)\ge32$ for $0\le i<8k$, and $S^{8k}(n)\ge n$. Then $o_{8k}\ge5k$.

For even $x$ one has $64S(x)=32x$. For odd $x\ge32$, $64S(x)=96x+32\le97x$. Multiplying the successive inequalities gives
$$64^{8k}S^{8k}(n)\le n\,32^{8k-o}97^o,$$
where $o=o_{8k}$. The endpoint inequality and positivity imply $64^{8k}\le32^{8k-o}97^o$. If $o<5k$, set $d=5k-o>0$. Then
$$32^{8k-o}97^o=32^{3k}97^o32^d
<32^{3k}97^{5k}\le64^{8k},$$
because $32^3 97^5\le64^8$ (equivalently $97^5\le256\,32^5$), verified by exact integer evaluation. This is a contradiction. This deliberately rational threshold needs neither real logarithms nor numerical approximations.

# 3. Weighted finite census

For a binary word $w$ of length $8k$ with $o$ ones, assign weight $W(w)=3^{8k-o}5^o$. The total weight over all length-$8k$ words is $(3+5)^{8k}=8^{8k}$ by two-branch recursion. Let $A_k$ count words with at least $5k$ ones. Their weights are at least $3^{3k}5^{5k}=84375^k$, since replacing a zero by a one increases the weight. Thus:

**Theorem 3.1 (kernel verified).**
$$84375^k A_k\le8^{8k}.$$
The exact count is $A_k=\sum_{i=5k}^{8k}\binom{8k}{i}$. Lean defines the enumerator, proves the weight sum, counts membership, and links the actual reverse parity trace to the admitted word set. The binomial expression is also checked in the experiment. No independence assumption on a single trajectory is needed.

# 4. Exact shell-local transfer

**Lemma 4.1 (classical parity bijection; analytic proof).** For a fixed $L$, each binary parity vector of length $L$ corresponds to precisely one residue modulo $2^L$ [1,2].

For inputs differing by a multiple of $2^L$, induction shows that the first $L$ parities agree, because each step multiplies their difference by 1 or 3 and divides by 2. Conversely, equality of the first $L$ parities implies $2^L(S^L(a)-S^L(b))=3^o(a-b)$, where $o$ is their shared odd count. Coprimality gives $2^L\mid a-b$. Thus the map on the $2^L$ residues into the equally sized set of binary words is bijective. Reversing the trace does not change this conclusion.

**Theorem 4.2 (shell census; analytic residue transfer, kernel-verified arithmetic).** For $m\ge5$, put $k=\lfloor m/8\rfloor$. Then
$$C_m\le 2^{m-8k}A_k,$$
$$84375^k C_m\le 2^m 65536^k.$$
Indeed, each length-$8k$ residue occurs exactly $2^{m-8k}$ times in the shell and Theorem 2.1 is necessary for the finite nondecrease condition. Multiply the first bound by $84375^k$, apply Theorem 3.1, and use $8^{8k}=2^{8k}65536^k$. In particular $C_m/2^m\le(65536/84375)^k\to0$. This is a finite census in an aligned shell, not an asymptotic equidistribution assertion for iterates of one seed. The shell arithmetic is checked in Lean conditional on the residue-counting premise.

# 5. Deterministic last-exit geometry

**Theorem 5.1 (analytic, one-step geometry kernel verified).** An infinite injective positive orbit tends to infinity. For every dyadic threshold $B=2^{m+1}$ larger than its starting value, let $j$ be the last time with $x_j<B$. Such a time exists by injectivity and finiteness of the positive integers below $B$. All later states are at least $B$, so $x_j$ is a strict suffix minimum. The crossing $S(x_j)\ge B$ forces $x_j$ odd and $2B\le3x_j+1$. For $B\ge2$ it follows that $B/2\le x_j<B$, i.e. every sufficiently large shell contains at least one strict suffix minimum in its upper subset $x_j\ge\lceil(2B-1)/3\rceil$.

If successive strict suffix minima are $y_r,y_{r+1}$ (listed in increasing time), the latter is the minimum of the tail after the former. Therefore $y_r<y_{r+1}\le S(y_r)\le(3y_r+1)/2$. All such minima, once at least 32, meet the preceding necessary finite parity constraints.

**Limitations and countermodel.** Density tending to zero does not imply eventual emptiness: a set consisting of one odd integer near the upper edge of each dyadic shell has zero relative shell density and intersects every large shell. This is a countermodel to the density-only implication, not a Collatz trajectory. Likewise each finite all-odd parity word has a residue representative, even though these representatives need not define a fixed positive integer for all horizons. Neither the finite census nor the last-exit theorem proves divergence exclusion. Connecting path-dependent congruences across infinitely many shells remains essential.

# 6. Reproducibility and formal scope

Lean 4.19.0 replay: run `bash tests/replay.sh` from the packet root. The imported prior modules are replayed and `lean/CIRAC08G.lean` is compiled with 18 axiom reports. No sorry, admit, or custom axioms are used by the new declarations. Standard Lean logical axioms appearing in the reports are propext, Quot.sound, and Classical.choice. The infinite-orbit and residue-transfer arguments are analytic; their full formalization remains outstanding.

Run `python3 experiments/shell_census.py` for exact integer checks over shells $m=5,\ldots,17$. The script checks parity-residue multiplicities, the exact binomial count, the weighted certificate, and necessary conditions on the finite nondecrease set and one-step exits. The experiment does not assert universal convergence. See `evidence/regression.json`, `LEAN_AUDIT.md` and `SHA256SUMS`.

# 7. Open research objectives

CIRAC-08G establishes finite arithmetic and an analytic last-exit necessity. The universal drift ceiling (CIRAC-08F), universal parity-cylinder escape (CIRAC-08D), cyclic balance, arbitrary nontrivial cycle exclusion, and full Collatz convergence are unresolved. The next objective, **CIRAC-08H (Last-Exit Chain Compatibility)**, is to prove that no unbounded increasing suffix-minimum chain can satisfy all exact intervening Collatz transitions and residue constraints. Such a proof must use fixed-seed compatibility, not only sparse sets. Nontrivial cycles would still need separate exclusion.

# References

[1] R. Terras, "A stopping time problem on the positive integers," *Acta Arithmetica* 30 (1976), 241--252.

[2] J. C. Lagarias, "The 3x+1 problem and its generalizations," *American Mathematical Monthly* 92 (1985), 3--23. Theorems B and C discuss parity vectors and stopping times.

[3] I. Manoharan, "Dyadic First Crossings and Finite Excursion Cylinders for Collatz," CIRAC-08F (2026), AI-assisted preprint, <https://www.alphaxiv.org/abs/2612.dyadic-crossings-collatz-excursions>.

**Publication metadata:** CIRAC-08G v0.1, 2026-12-28; author ORCID 0009-0008-8073-5416; intended preprint license CC BY 4.0. Keywords: Collatz, suffix minima, last exit, parity words, residue cylinders, Lean, finite census. Independent mathematical review not completed.
