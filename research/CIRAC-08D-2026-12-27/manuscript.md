---
title: "Canonical Lift Digits, Finite Injectivity Barriers and Record-Drift Bounds for Collatz"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "27 December 2026 | CIRAC-08D v0.3"
---

**AI-assisted research preprint; not peer reviewed.** Mathematical research direction and archive attribution: Ilakkuvaselvi Manoharan. AI assisted derivations, implementation, formalization, tests and drafting. The manuscript is released under CC BY 4.0. Classical ingredients are acknowledged; no priority or unrestricted Collatz claim is made.

# Abstract

We strengthen the finite-window obstruction and fixed-seed characterization developed in CIRAC-F04. The nested canonical residue has an exact binary lift digit, and a recursion for its transformed endpoint. Unbounded canonical representatives are equivalent to arbitrarily late nonzero lift digits. Every actual integer itinerary has only finitely many such digits. Crucially, even requiring all finite trajectory states to be distinct cannot exclude a finite parity cylinder: each pair of states collides at most once along the cylinder parameter, leaving infinitely many arbitrarily large injective finite realizations in any prescribed initial logarithmic phase arc. A separate global packing argument using the harmonic budget over distinct odd states yields a necessary logarithmic record-drift bound for hypothetical infinite injective trajectories. Any trajectory whose prefix odd-count excess grows uniformly below the threshold $5/(6\ln3)$ times $\ln(j+1)$ must repeat. In the cycle direction, the affine numerator and adjacent-swap closure are kernel checked, forcing period two for two realized adjacent-swap period words. The full balanced-word-to-swap construction and real asymptotic estimates remain analytic. The universal lift-escape theorem, arbitrary unbalanced cycle exclusion and full Collatz convergence remain open.

# 1. Definitions and research questions

Use the shortcut Collatz map $S(n)=n/2$ for even $n$, and $S(n)=(3n+1)/2$ for odd $n$. For $n>0$, write $x_j=S^j(n)$, $e_j=x_j\bmod2$, $o_j=\sum_{i<j}e_i$ and $\beta=\ln2/\ln3$. Set $D_j=o_j-\beta j$ (signed excess, not the cycle denominator). For a binary itinerary $b=(b_0,b_1,\ldots)$, $r_k$ denotes its unique prefix representative in $[0,2^k)$. The goals are:

1. CIRAC-08D.1: compute and certify the canonical lift recursion.
2. CIRAC-08D.2: determine whether finite injectivity adds a residue obstruction.
3. CIRAC-08D.3/CIRAC-09: derive a global necessary record-drift bound.
4. F04.04/CIRAC-07B: certify adjacent-swap arithmetic and identify what remains before a complete cyclic proof.
5. F04.03/CIRAC-10: connect arithmetic bounds to complexity and the final convergence reduction.

The previous paper [4] establishes shift-prefix translation, prefix realization, bounded fixed-seed equivalence, and an analytical balanced-cycle reduction. This continuation uses its checked Lean files unchanged. The 2-adic conjugacy [1] explains the parity-cylinder structure; logarithmic rotation estimates [2] motivate the phase study. Real and 2-adic compactness are not interchangeable.

# 2. CIRAC-08D.1: binary lift and endpoint recursion

**Theorem 2.1.** Let $r_0=0$, $y_k=S^k(r_k)$, and $q_k$ count the first $k$ ones of $b$. Define
$$
\ell_k=\begin{cases}0&y_k\bmod2=b_k,\\1&y_k\bmod2\ne b_k.\end{cases}
$$
Then
$$
r_{k+1}=r_k+2^k\ell_k,\quad
y_{k+1}=S(y_k+3^{q_k}\ell_k).
$$
These equations check the actual prefix and the next endpoint without any independent choice of seed. Indeed, translating by $2^k$ preserves the first $k$ bits and adds the odd number $3^{q_k}$ to the endpoint. Exactly the required next bit is selected. Induction gives $r_k<2^k$, the desired prefix, and uniqueness. Conversely, for an actual seed $n$, the same shift identity yields $r_k=n\bmod 2^k$; whenever $2^k>n$, $r_k=n$ and $\ell_k=0$.

**Theorem 2.2 (exact escape criterion).** The representatives are unbounded if and only if
$$
\forall K\ \exists k\ge K:\ \ell_k=1.
$$
A one-lift at index $k$ yields $r_{k+1}\ge2^k$. If there are no one-lifts beyond some $K$, the recursion stabilizes. Together with Theorem 2.1 this is an exact digit-level reduction of positive integer realizability. The characterization, recursion, endpoint update, representative correctness, and actual-integer stabilization are Lean verified. The assertion that every abstract candidate satisfying all infinite injectivity and arithmetic constraints has arbitrarily late one-lifts is **not** proved. The all-ones itinerary has $r_k=2^k-1$ and endpoint $3^k-1$; this symbolic countermodel is not a positive-integer divergent orbit.

# 3. CIRAC-08D.2: finite injectivity cannot force escape

**Theorem 3.1.** For a finite word of length $k$, canonical representative $r$, and starts $r+2^k t$, $t\ge0$, the states at indices $i\le k$ obey
$$
S^i(r+2^kt)=S^i(r)+A_it,\qquad A_i=3^{o_i(r)}2^{k-i}.
$$
For $i<j$ the coefficients are distinct: equality would imply
$3^{o_i(r)}2^{j-i}=3^{o_j(r)}$, impossible by parity. Two different values of $t$ solving the same state collision would force equal slopes by subtraction and cancellation. Thus at most $\binom{k+1}{2}$ nonnegative integer parameters can give any repeated state among the first $k+1$ states. All other parameters yield mutually distinct states (and every sufficiently large parameter gives a positive start). Lean checks the shift at every index, slope inequality, and pair-collision uniqueness; the finite union bound is elementary.

**Corollary 3.2.** Every finite binary itinerary occurs at arbitrarily large positive starts with all states through its endpoint distinct, and with initial logarithmic phase in any designated nonempty open arc. By F04, each sufficiently large dyadic interval inside the phase arc meets the modulus class in a number of representatives growing without bound. Excluding the finite collision parameters preserves infinitely many realizations. For finite accelerated valuation words use the associated shortcut word with its endpoint odd bit; the finite rotation-shadow error still tends to zero. This rules out finite-window exclusion even if injectivity, exact parity, and arbitrarily accurate finite rotation shadowing are required together. It does not assert infinite injectivity for a single positive seed.

# 4. CIRAC-08D.3 and CIRAC-09: record-drift obstruction

For $n>0$, the exact telescoping logarithmic identity is
$$
\ln x_j=\ln n+D_j\ln3+\sum_{i<j:e_i=1}\ln(1+1/(3x_i)).
$$
Suppose $x_0,\ldots,x_N$ are pairwise distinct. The $m=o_j$ odd states in the sum for $j\le N$ are distinct positive odd integers. Sort them as $a_1<\cdots<a_m$, so $a_i\ge2i-1$. The elementary bound $\ln(1+u)\le u$ and the decreasing-function integral estimate give, for $m\ge1$,
$$
\sum_{i=1}^m \ln(1+1/(3a_i))
\le \tfrac13\left(1+\tfrac12\ln(2m-1)\right)
\le\tfrac13+\tfrac16\ln(2j+1).
$$
For $m=0$ the sum is zero and the final bound holds. In an infinite injective orbit none of the odd states can be 1, hence $a_i\ge2i+1$, and the integral from 0 to $m$ yields the sharper bound $\frac16\ln(2m+1)$ without the constant $1/3$.

**Theorem 4.1 (finite record-drift inequality).** For pairwise distinct positive states through index $N$, at least one record $x_j\ge N+1$ exists, since $N+1$ positive integers cannot all lie below $N+1$. Thus
$$
\max_{0\le j\le N}D_j\ \ge\
\frac{\ln(N+1)-\ln n-1/3-\tfrac16\ln(2N+1)}{\ln3}.
$$
In particular every infinite injective orbit must satisfy
$$
\limsup_{j\to\infty}\frac{D_j}{\ln(j+1)}
\ge\frac{5}{6\ln3}.
$$
Indeed the maximizing $j$ in the finite inequality must tend to infinity along a subsequence because its $D_j$ grows without bound; $j\le N$ bounds the denominator. This is a necessary condition, not a universal upper bound. For every $K<5/(6\ln3)$, an upper bound $D_j\le K\ln(j+1)+C$ for all $j$ excludes infinite injectivity; bounded critical drift is a special case. Equivalently, a sufficient obstruction for universal lift escape would be to establish such a subcritical logarithmic upper envelope for all eventually zero-lift, hypothetically injective itineraries. No such universal bound is currently proved. Distinct odd states are indispensable; a repeating orbit need not satisfy the harmonic bound.

**Conditional integer certificate.** Lean verifies positivity, the record lower bound, and that $x_j^2\le C(j+1)$ for $0\le j\le C$ forces a repeat by index $C$. For the latter, a repeat-free prefix gives $x_j\ge C+1$ at some $j$, contradicting $(C+1)^2\le x_j^2\le C(C+1)$. The logarithmic estimate and its exact exponent remain analytic, not a kernel theorem.

# 5. F04.03: asymptotic complexity consequences

If an injective positive orbit satisfies $D_j\le K\ln(j+1)+C$ for $K\ge0$, the preceding correction estimate gives $x_j\le A(j+1)^\nu$, where $\nu=K\ln3+1/6$ and $A=ne^{1/3+C\ln3}2^{1/6}$. In particular $\nu<1$ is impossible by the record argument. For $\nu>0$ and $L$ large, take $J+1=\lfloor(2^{L-1}/A)^{1/\nu}\rfloor$. All the first $J+1$ states are below $2^L$, and prefix uniqueness forces their length-$L$ parity factors to differ. Hence
$$
p(L)\ge\left\lfloor(2^{L-1}/A)^{1/\nu}\right\rfloor.
$$
This refines the earlier analytic complexity lower bound under a logarithmic drift envelope. The exact cylinder uniqueness and finite injection/collision modules are checked; real asymptotics remain outside Lean. Without a universal drift upper envelope neither this bound nor irrational mechanical word exclusion yields unrestricted convergence.

# 6. F04.04 and CIRAC-07B: verified adjacent-cycle closure

For the parity list $w$ of length $p$ with $o$ ones, define its numerator by
$C([])=0$ and $C(e::v)=3^{\sum v}e+2C(v)$. Repeated substitution proves
$$
2^p S^p(x)=3^o x+C(w).
$$
This equality and the word length and odd-count identities are kernel checked. If $o>0$, the numerator is positive; a realized period therefore has positive denominator $d=2^p-3^o$. For common prefix $u$ and suffix $v$,
$$
C(u01v)=C(u10v)+2^{|u|}3^{\sum v}.
$$
The base case is direct computation; prepending a common symbol doubles the difference because the suffix sums agree. Kernel verification proves this identity for arbitrary natural lists, hence in particular binary parity words. If both $u01v$ and $u10v$ are realized period words of equal period $p$ and count $0<o<p$, the equations $dx=C(u01v)$ and $dy=C(u10v)$ force $d\mid2^{|u|}3^{\sum v}$. Since $d$ is odd and nonzero modulo 3, cancellation forces $d=1$. Reduction modulo 8 gives $p=2,o=1$; all of this chain is now a single checked Lean theorem, including positivity of the denominator. The associated states are $1,2$ by direct substitution.

F04.04's earlier **analytical** balanced-word lemma says a primitive cyclic balanced word has rational mechanical prefix counts with coprime numerator and denominator, and two rotations with phase 0 and 1 differ by exactly the internal adjacent swap. This proof is supplied in [4]. The previous checked floor/phase-jump declarations plus the new realized-swap closure reduce the remaining formalization to the balance-to-discrepancy argument, gcd/phase coverage, and proof that the two mechanical rotations correspond to actual cycle states. Arbitrary unbalanced cycles need not have such a swap and remain open. No complete F04.04 kernel proof is claimed.

# 7. Remaining global problem and reproduction

A nonrepeating positive orbit tends to infinity (finite pigeonhole), has eventually zero lift digits and satisfies the necessary record-drift bound above. To prove CIRAC-08D universally, rule out *every* eventually zero-lift injective itinerary, including critical and supercritical records. Finite injective realizability rules out any proof based solely on a fixed horizon and initial phase arc. The exact global bridge remains unsolved. Excluding arbitrary nontrivial cycles independently is necessary for CIRAC-10: deterministic repetition only implies eventual periodicity, not entry into the known cycle.

Reproduce using Lean 4.19.0:
```bash
./tests/replay.sh
python3 tests/regression.py
sha256sum -c SHA256SUMS
```
The new Lean file prints each theorem's axioms; it uses only propext, Quot.sound and Classical.choice. The previous ARE6 and F04 dependencies are replayed unchanged. Exact integer tests cover canonical lifts, affine translations and pair collisions, numerator swaps and positive cyclic closures, record and harmonic-budget checks. Tests are finite evidence, not the unrestricted conjecture. See logs, checksums, regression JSON, and LEAN_AUDIT.md.

# References

1. D. J. Bernstein and J. C. Lagarias, The 3x+1 Conjugacy Map, Can. J. Math. 48 (1996), 1154--1169. https://doi.org/10.4153/CJM-1996-060-x
2. J. C. Lagarias and K. Soundararajan, Benford's Law for the 3x+1 Function, J. Lond. Math. Soc. 74 (2006), 289--303. https://arxiv.org/abs/math/0509175
3. I. Manoharan, Irrational Rotations, Arithmetic Closure and Conditional Divergence Obstructions for Collatz, CIRAC v0.1. https://doi.org/10.5281/zenodo.25703590
4. I. Manoharan, Exact Finite-Window Realization, Rotation-Residue Barriers and Cyclic Balance in Collatz Dynamics, CIRAC-F04 v0.2. https://sci-layer.vercel.app/articles/collatz-finite-window-realization-rotation-residue-barrier ; CCChallenge entry https://ccchallenge.org/#Manoharan2026-12-27 .
