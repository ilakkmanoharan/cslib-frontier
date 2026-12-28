---
title: "Arithmetic Lane Projection and Record-Drift Obstructions for Collatz"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "28 December 2026 | CIRAC-08E v0.4"
---

**AI-assisted research manuscript; not peer reviewed.** Human-directed research program attributed to Ilakkuvaselvi Manoharan; AI assisted mathematical derivation, Lean coding, tests and drafting. Author review, responsibility, rights, metadata and CC BY 4.0 authorization confirmed on 28 December 2026. License: CC BY 4.0 where authorized. No priority claim for classical results and no claim to solve Collatz.

# Abstract

We introduce a finite residue-lane certificate for the shortcut Collatz map. Every positive odd state not divisible by three projects to a smaller or equal state in a union of 27 residue classes modulo 96, with a common endpoint reached through even intermediate steps. Distinct odd visits of an injective orbit project to distinct representatives. Consequently its additive logarithmic correction has an explicit harmonic upper bound with coefficient 3/32, improving the elementary 1/6 and 1/9 coefficients from unrestricted odd-state and mod-six packing respectively. The resulting necessary record-drift lower bound is 29/(32 ln 3). The lane and separation lemmas are checked by Lean 4.19.0. A stronger asymptotic obstruction already follows from the classical Garcia--Tal orbit-sparsity theorem: the total correction is bounded and the necessary record drift is at least 1/(rho ln 3) for some rho below one. Neither obstruction gives a universal upper bound. We refine the conditional complexity and fixed-seed escape reductions and identify the remaining cycle and divergence barriers.

# 1. Definitions and objectives

For positive integers let $S(n)=n/2$ when $n$ is even and $S(n)=(3n+1)/2$ when $n$ is odd. Write $x_j=S^j(n)$, $e_j=x_j\bmod 2$, $o_j=\sum_{i<j}e_i$, $\alpha=\ln2/\ln3$, and $D_j=o_j-\alpha j$. The exact identity is
$$\ln x_j=\ln n+D_j\ln3+E_j,\qquad
E_j=\sum_{i<j:e_i=1}\ln(1+1/(3x_i)).$$
An injective orbit has no repeated shortcut states. Its states tend to infinity by finite pigeonhole. The objectives are CIRAC-08E (uniform arithmetic record obstruction), CIRAC-08D (global parity-cylinder escape), F04.03 (asymptotic complexity), F04.04 (cyclic balance), CIRAC-07B (cycle exclusion), CIRAC-09 (divergence exclusion), and CIRAC-10 (full convergence). The target $\limsup D_j/\ln(j+1)<5/(6\ln3)$ on every hypothetical injective integer orbit is still a conjecture: it is sufficient for divergence exclusion but not presently established. We address necessary bounds and identify their exact scope.

# 2. Arithmetic lane projection

**Lemma 2.1.** After one odd shortcut step, no subsequent state is divisible by three. For odd $x$, $2S(x)=3x+1$, so $S(x)$ is nonzero modulo three. If $x$ is even and nonzero modulo three, so is $x/2$; any odd step also has the property. Induction completes the claim.

**Lemma 2.2.** For odd $z>0$, the odd state $4z+1$ has three successive shortcut images $4S(z),2S(z),S(z)$. The first two are even. Thus a positive-length path from $z$ to an endpoint with all strictly intermediate states even extends to such a path from $4z+1$ by inserting two even steps. This identity is exact and kernel checked.

Define the set of positive allowed representatives
$$ A=\{x:x\equiv1\pmod2,\ 3\nmid x,\ x\not\equiv5\pmod8\}
\cup\{x:x\bmod96\in\{13,37,61\}\}.$$
It consists of the residue classes
```
1, 7, 11, 13, 17, 19, 23, 25, 31,
35, 37, 41, 43, 47, 49, 55, 59, 61,
65, 67, 71, 73, 79, 83, 89, 91, 95
```
modulo 96. The equivalence and count 27 are kernel checked.

**Theorem 2.3 (lane projection).** For every odd $x>0$ with $3\nmid x$ there exists $0<u\le x$, $u\in A$, such that $x$ reaches $S(u)$ by a positive-length shortcut path whose strictly intermediate states are even.

*Proof.* Strong induction on $x$. If $x$ is not 5 modulo 8 choose $u=x$. Otherwise $x=4z+1$ with $z$ positive odd and smaller. If $3\nmid z$, apply induction at $z$ and Lemma 2.2. If $3\mid z$ and $z$ is not 5 modulo 8, the odd multiples of three satisfying this condition are 3, 9, 15 modulo 24, so $x$ is 13, 37, 61 modulo 96; choose $u=x$. Otherwise $z=4y+1$ with $y$ positive odd. As $3\mid z$, $y\equiv2\pmod3$. Apply induction to $y$ and extend twice. This proves existence and the specified path property. The full proof, including residue arithmetic, is checked in Lean.

**Lemma 2.4 (separation).** Let an orbit be injective, with odd visits at indices $i<j$. Suppose each visit has a positive-length path with every strictly intermediate state even to a common endpoint. If their lengths are $r+1,s+1$, injectivity forces $i+r+1=j+s+1$. Hence $i<j<i+r+1$, which contradicts oddness at $j$. In particular arbitrary chosen representatives from Theorem 2.3 for distinct allowed odd visits are distinct: the common representative would give common endpoint $S(u)$. The statement is checked in Lean, together with a sequence-level reusable marker-free-tail lemma in MarkerTail.lean.

# 3. Arithmetic harmonic budget and record inequality

At most one odd visit can be divisible by three (Lemma 2.1); its contribution is at most $1/3$. Choose representatives for the other $m$ odd visits before time $j$ (infinite injective orbit). Since $u\le x$, $\ln(1+1/(3x))\le1/(3u)$. Their distinct representatives sorted increasingly are at least the first $m$ members of $A$. The initial block contributes at most $B=\sum_{a\in A\cap[1,95]}1/(3a)$; block $t\ge1$ contributes at most $27/(3\cdot96t)=3/(32t)$. The first $m$ representatives occupy blocks 0 through $q=\lfloor(m-1)/27\rfloor$ for $m\ge1$. Thus with $H_0=0$,
$$ E_j\le1/3+B+(3/32)H_q
\le C+(3/32)\ln(j+1),$$
where $C=1/3+B+3/32$. For a finite repeat-free prefix through $N$, discard additionally its last odd visit, whose projected endpoint might be beyond the prefix. Every other odd visit reaches its projected endpoint no later than the next odd visit. The same separation argument applies to these completed tails; the bound holds for every $j\le N$ with $C'=C+1/3$.

**Theorem 3.1 (finite record obstruction).** In any repeat-free positive prefix through $N$, some $x_j\ge N+1$; consequently
$$\max_{0\le j\le N}D_j\ge\frac{(29/32)\ln(N+1)-\ln n-C'}{\ln3}.$$
For an infinite injective orbit, the maximizing indices tend to infinity along a subsequence and their denominators are at most $\ln(N+1)$. Therefore
$$\limsup_{j\to\infty}\frac{D_j}{\ln(j+1)}
\ge\frac{29}{32\ln3}.$$
This is a necessary lower bound, not the conjectured upper bound. The discrete projection, separation and residue count are formally verified; the sorting, harmonic inequality, record limit and logarithmic identity are analytic in this revision.

# 4. Literature reconciliation: stronger known asymptotic consequence

Garcia and Tal [1], Theorem 1 proof, equation (6), bound the count in any finite interval of a set of representatives of the simultaneous-iterate equivalence relation by $O(X^\beta\log(eX))$ for some $0<\beta<1$ in the shortcut Collatz case. All states of an injective orbit have distinct simultaneous-iterate equivalence classes: equality after the same additional number of steps would contradict injectivity. The orbit itself therefore satisfies the bound (or can be extended to a representative set). This is a stronger known input than density zero alone. It is also cited in the author's existing upstream research note [4].

**Corollary 4.1 (literature-based analytic reduction).** Split the distinct orbit states into dyadic shells $[2^k,2^{k+1})$. The reciprocal sum is bounded by a constant times $\sum_{k\ge0}(k+1)2^{-(1-\beta)k}<\infty$. Hence $E_j$ is bounded uniformly along any infinite injective orbit. For any $\rho\in(\beta,1)$ the count is $O(X^\rho)$. As the first $N+1$ states are distinct, their maximum is at least $c(N+1)^{1/\rho}$ for some $c>0$. Substitution into the exact logarithmic identity yields
$$\limsup_{j\to\infty}D_j/\ln(j+1)\ge1/(\rho\ln3).$$
Taking $\rho$ down to $\beta$ yields the lower bound $1/(\beta\ln3)>1/\ln3$. Neither Garcia--Tal nor our elementary lane certificate supplies an upper drift bound. This corollary is an analytic deduction from published literature, not a new kernel-checked sparsity theorem. The elementary 27-class result contributes explicit local structure and a finite bound independent of the unspecified asymptotic constants.

# 5. Related objectives, countermodels, and limitations

**CIRAC-08D/09.** For an actual positive seed, canonical parity representatives eventually stabilize and lift digits are eventually zero [2]. The required universal implication is: an injective symbolic itinerary cannot have eventually zero lifts. If an arithmetic upper envelope strictly below the original threshold holds on all such positive integer orbits, Theorem 3.1 contradicts it. Even the weaker sufficient target $\limsup D_j/\ln(j+1)\le1/\ln3$ suffices by Corollary 4.1. Finite prefix constraints cannot establish this on their own: every fixed parity cylinder contains arbitrarily large positive starts with mutually distinct finite states [2]. The all-ones symbolic itinerary has canonical representatives $2^k-1$ and linear excess; it is not a positive-integer counterexample.

**F04.03.** Conditional on $D_j\le K\ln(j+1)+C_1$, with $K\ge0$, the lane estimate gives $x_j\le A_1(j+1)^\nu$, $\nu=K\ln3+3/32$ and $A_1=n\exp(C+C_1\ln3)$. For large $L$, at least $\lfloor(2^{L-1}/A_1)^{1/\nu}\rfloor$ distinct initial states lie below $2^L$, so uniqueness of the length-$L$ parity residue implies that many distinct length-$L$ factors. The literature-based bounded correction improves the conditional exponent to $K\ln3$ for $K>0$; $K=0$ gives bounded states, impossible for an injective orbit. This is a conditional complexity lower bound, not an unrestricted asymptotic theorem.

**F04.04/07B.** The checked predecessor cycle-swap theorem excludes nontrivial realized periods with an adjacent-swap pair of period words of equal length and odd count. It does not cover arbitrary unbalanced cycles. The primitive cyclic balanced-word-to-swap argument still needs complete kernel verification. The positive-cycle denominator $2^p-3^o$ forces positive correction and negative net $D_p$; record lower bounds rely on injectivity and do not exclude periodic orbits. Exact cyclic proofs and divergence evidence must not be conflated.

**CIRAC-10.** A deterministic positive orbit either is injective or eventually periodic; proving the divergence exclusion and excluding every nontrivial cycle together would prove Collatz. Both universal exclusions remain open. No computational test, phase argument, or finite residue certificate is a substitute.

# 6. Reproduction and verification

Lean 4.19.0. Run:
```bash
bash tests/replay.sh
python3 tests/regression.py
sha256sum -c SHA256SUMS
```
The predecessor sources are unchanged and replayed; CIRAC08E and MarkerTail print axiom audits. The exact integer regression checks projection, minimal allowed representatives for finite odd states, finite completed-tail separation, residue membership, and rational packing. The tests do not certify any infinite trajectory. See LEAN_AUDIT.md and evidence/ for precise kernel and test scope. Source and manuscript are supplied for reproducibility.

# References

1. M. V. P. Garcia and F. A. Tal, A note on the generalized 3n+1 problem, Acta Arithmetica 90 (1999), 245--250. <https://matwbn.icm.edu.pl/ksiazki/aa/aa90/aa9033.pdf> ; Theorem 1, equation (6), Corollary 1.
2. I. Manoharan, Canonical Lift Digits, Finite Injectivity Barriers and Record-Drift Bounds for Collatz, CIRAC-08D v0.3, 27 Dec 2026. <https://github.com/ilakkmanoharan/ilak-conjectures/pull/11>
3. D. J. Bernstein and J. C. Lagarias, The 3x+1 conjugacy map, Canadian Journal of Mathematics 48 (1996), 1154--1169. <https://doi.org/10.4153/CJM-1996-060-x>
4. I. Manoharan, LeftToSolve research note, finite correction bound for distinct odd states. <https://github.com/lefttosolve2/open-math-agents/pull/277414>
5. T. Tao, Almost all orbits of the Collatz map attain almost bounded values, Forum of Mathematics, Pi 10 (2022), e12. <https://arxiv.org/abs/1909.03562>
