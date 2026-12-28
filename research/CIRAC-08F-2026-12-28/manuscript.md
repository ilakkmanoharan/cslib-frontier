---
title: "Dyadic First Crossings and Finite Excursion Cylinders for Collatz"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "28 December 2026 | CIRAC-08F v0.1"
---

**AI-assisted research preprint; not peer reviewed.** Human-directed CIRAC research program; AI assisted derivations, Lean code, experiments and manuscript preparation. Venue-specific author review and attestations for this revision are not yet recorded. No claim of solving Collatz or priority for classical facts.

# Abstract

We investigate the uniform arithmetic drift ceiling for injective shortcut Collatz orbits. The proposed ceiling is equivalent, using the Garcia--Tal orbit-sparsity theorem, to excluding all infinite injective positive-integer trajectories. We reformulate it as a lower bound on dyadic first-crossing times, and prove an exact finite maximal inequality for parity words supporting multiplicative upward excursions above a prescribed positive floor. A consequence is that every hypothetical infinite injective orbit has arbitrarily large suffix minima in increasingly sparse fast-excursion residue cylinders. The finite counting inequality, orbit envelope and crossing overshoot are kernel verified in Lean 4.19.0. Neither the sparse-cylinder conclusion nor the crossing reformulation rules out an individual integer orbit. The universal ceiling remains open.

# 1. Definitions and research objectives

Let $S(x)=x/2$ for even $x$ and $S(x)=(3x+1)/2$ for odd $x$. For a positive integer seed $n$, put $x_j=S^j(n)$, $e_j=x_j\bmod2$, $o_j=\sum_{i<j}e_i$, $\alpha=\ln2/\ln3$, and $D_j=o_j-\alpha j$. Call an orbit injective if all its states are distinct. For $j\ge1$ we have the exact identity
$$\ln x_j=\ln n +D_j\ln3 + E_j,\qquad
E_j=\sum_{i<j:e_i=1}\ln(1+1/(3x_i)).$$

**Objective 1 (CIRAC-08F).** Establish, for every infinite injective positive orbit,
$$\limsup_{j\to\infty}\frac{D_j}{\ln(j+1)}\le \frac1{\ln3}.$$
This is the open target, not a theorem of this paper.

**Objective 2.** Replace the drift target with an exact crossing-time equivalent.

**Objective 3.** Establish a finite arithmetic obstruction for rapid upward excursions and determine its limitations.

**Objective 4 (CIRAC-08G).** Identify the additional fixed-orbit arithmetic constraint needed to turn finite obstructions into global escape.

# 2. Literature input and equivalence

An injective orbit tends to infinity, since each bounded positive interval contains only finitely many integers. Garcia and Tal [1], Theorem 1 proof, equation (6), give a bound $O(X^\beta\ln(eX))$ for some $\beta<1$ on representatives of simultaneous-iterate equivalence classes in the Collatz case. Two distinct states of an injective orbit cannot have coincident simultaneous iterates. Consequently its count $A(X)=\#\{i:x_i\le X\}$ satisfies $A(X)\le C_\rho X^\rho$ for all $X\ge1$ and each fixed $\beta<\rho<1$, with $C_\rho$ enlarged to cover small values. Summing reciprocals in dyadic shells bounds the correction:
$$\sum_{i\ge0}1/x_i\le \sum_{k\ge0}2^{-k} A(2^{k+1}) < \infty.$$
The inequality $\ln(1+t)\le t$ implies $E_j$ bounded on the orbit. By distinctness the maximum of $x_0,\ldots,x_N$ is at least $((N+1)/C_\rho)^{1/\rho}$. The records have unbounded indices. Therefore
$$\limsup_{j\to\infty}\frac{D_j}{\ln(j+1)}
\ge \frac1{\rho\ln3}>\frac1{\ln3}.$$

**Proposition 2.1 (analytic, conditional on the published sparsity theorem).** CIRAC-08F is equivalent to the nonexistence of an infinite injective positive orbit. The forward implication is the displayed contradiction and the converse is vacuous. In particular the apparent relaxation from CIRAC-08E is not an independently easier solved statement. A separate exclusion of every nontrivial cycle would still be required to prove Collatz.

# 3. Dyadic first crossings

Let $\tau_k=\min\{j:x_j\ge 2^k\}$. For sufficiently large $k$ the crossing exists and its predecessor is below $B=2^k$. Directly from the two branches of $S$, $2S(x)+2\le 3B$ for integer $0\le x<B$. Thus
$$2^k\le x_{\tau_k}<2^{k+1},\qquad \tau_k<\tau_{k+1}.$$
The one-step result is kernel checked.

**Proposition 3.1 (analytic).** On an infinite injective orbit,
$$\limsup_j\frac{\ln x_j}{\ln(j+1)}
=\limsup_k\frac{k\ln2}{\ln(\tau_k+1)}.$$
Indeed, at the first crossings the left sequence is at least the right sequence. Conversely, if $2^k\le x_j<2^{k+1}$ then $\tau_k\le j$; hence its ratio is at most $(k+1)\ln2/\ln(\tau_k+1)$. Here $k\to\infty$ as $j\to\infty$. This factor differs from the proposed comparison by multiplication by $1+1/k$, preserving the extended nonnegative limsup. The logarithmic identity and bounded correction now make CIRAC-08F equivalent to
$$\liminf_k\frac{\ln(\tau_k+1)}{k\ln2}\ge1.$$
But every preceding distinct state is below $2^k$, so the literature input yields $\tau_k\le C_\rho 2^{\rho k}$. Proving the crossing-time lower bound on all hypothetical orbits would contradict this bound; it does not follow from the overshoot estimate.

# 4. Exact finite excursion obstruction

Fix integer floor $M\ge1$, gain $h\ge1$, horizon $L\ge0$. Set $a=M$, $b=3M+1$, $q=2M$. For any state $x\ge M$, $qS(x)\le x a$ for an even state and $qS(x)\le xb$ for an odd state. For a binary word of length $L$, define products $P_0=1$, $P_k=\prod_{i<k} f(e_i)$, with $f(0)=a$ and $f(1)=b$. A word hits when $P_k\ge h q^k$ for some $k\le L$.

**Theorem 4.1 (Lean verified finite maximal inequality).** Let $H_L(p,d)$ count length-$L$ words that hit the threshold $h$ with initial numerator $p$ and denominator $d$. Define
$$H_0(p,d)=\begin{cases}1&hd\le p,\\0&\text{otherwise},\end{cases}$$
and for $L\ge0$,
$$H_{L+1}(p,d)=\begin{cases}
2^{L+1}&hd\le p,\\
H_L(pa,dq)+H_L(pb,dq)&hd>p.
\end{cases}$$
For nonnegative integral parameters with $2q\le a+b$,
$$hdq^L H_L(p,d)\le p(a+b)^L.$$

*Proof.* Induct on $L$, universally in $p,d$. At zero the claim is immediate. If already hit, $hd\le p$ and $(2q)^{L+1}\le(a+b)^{L+1}$. Otherwise apply the induction hypotheses at $(pa,dq)$ and $(pb,dq)$ and sum them, giving the claim by distributivity. The recursive enumeration agrees with the actual list of all binary words; both agreement and the bound have Lean proofs. This is a deterministic counting argument, not a stochastic assumption.

**Theorem 4.2 (Lean verified envelope).** If $x_i\ge M$ for each $i<k$, then
$$q^k x_k\le n P_k.$$
Consequently, if $x_k\ge hn$ and $n>0$, the word hits. The proof is multiplication of the one-step bounds and induction; positive $n$ cancels. Lean also verifies cancellation and the specialized count inequality
$$h(2M)^L H_L(1,1)\le (4M+1)^L.$$

**Corollary 4.3 (analytic cylinder interpretation).** Length-$L$ shortcut parity words bijectively correspond to residue classes modulo $2^L$ [2,3]; the predecessor formalization verifies canonical representatives and uniqueness. Thus any positive seed that reaches $hn$ by time $L$ with all prior states above $M$ belongs to one of $N=H_L(1,1)$ possible residue classes modulo $2^L$. Their fraction is at most
$$\min\left(1,\frac1h\left(1+\frac1{4M}\right)^L\right).$$
The class count is a necessary-condition upper bound, not a claim that every integer in a hitting class actually achieves the excursion. No independence of successive times or residues along a fixed orbit is assumed.

# 5. Sparse fast-escape minima

**Theorem 5.1 (analytic reduction using [1] and Section 4).** Fix $\beta<\rho<1$ and $0<\delta<1/\rho-1$. For an injective orbit the sequence of minima of successive suffixes is unbounded. Choose any suffix-minimum state $n'$ with $M\le n'<2M$ for dyadic $M$; all its future states are at least $n'$. Set $h_M=\lceil M^\delta\rceil$, and $L_M=\lceil C_\rho(2Mh_M)^\rho\rceil$. The first time the suffix reaches $h_M n'$ exists and is at most $L_M$, since the earlier states are distinct and below $h_M n'<2Mh_M$. By Corollary 4.3 its length-$L_M$ residue cylinder must be in the hitting set. As $L_M=O(M^{\rho(1+\delta)})=o(M)$, the proportion of allowed cylinders is at most
$$\frac1{h_M}\exp(L_M/(4M)) = O(M^{-\delta}).$$
Therefore every hypothetical injective orbit must have arbitrarily large tail minima in explicit sparse fast-excursion classes.

*Limitation.* Sparsity modulo $2^{L_M}$ is not a bound on the number of those classes meeting the interval $[M,2M)$: the modulus can greatly exceed that interval. Furthermore the successive tail minima are selected by the orbit, not by sampling independent residues. Even summable densities over dyadic scales do not imply that a particular trajectory avoids the selected classes. No uniform exclusion follows. The global fixed-seed bridge is the open objective CIRAC-08G.

# 6. Countermodels, reproducibility, and remaining objectives

For each $L\ge1$, all integers $n=2^L-1+2^L t$, $t\ge0$, satisfy
$$S^k(n)=3^k(n+1)/2^k-1\quad(0\le k\le L).$$
They are strictly increasing through $L$ odd steps. Thus arbitrarily long finite positive-integer prefixes have linear drift and large relative excursions. These are not infinite injective counterexamples. The all-odd infinite symbolic itinerary corresponds to the nonpositive 2-adic seed $-1$.

Run the exact integer tests and the independent core Lean replay:
```bash
bash tests/replay.sh
python3 tests/regression.py
sha256sum -c SHA256SUMS
```
See LEAN_AUDIT.md and evidence/ for results and dependency boundaries. The tests compare enumeration and recursion, check finite parity bijections, actual orbit envelopes and threshold crossings. The analytic literature-based steps, limiting equivalence, and cross-scale suffix argument are not kernel formalized in this revision.

CIRAC-08D (global parity-cylinder escape), CIRAC-07B (arbitrary nontrivial cycle exclusion), F04.04 (complete cyclic balance), F04.03 (unrestricted complexity), CIRAC-09 (universal divergence exclusion), and CIRAC-10 (full convergence) remain open. The immediate target CIRAC-08G is an orbit-conditioned, cross-scale arithmetic obstruction to all suffix minima lying in the fast-excursion sets of Section 5. Any proof must use fixed-integer compatibility, not just parity-word frequencies. The results here are finite theorems and analytic reductions, not a proof of the conjecture.

# References

1. M. V. P. Garcia and F. A. Tal, A note on the generalized 3n+1 problem, Acta Arithmetica 90 (1999), 245--250. Theorem 1 proof, equation (6). <https://doi.org/10.4064/aa-90-3-245-250>.
2. D. J. Bernstein and J. C. Lagarias, The 3x+1 conjugacy map, Canadian Journal of Mathematics 48 (1996), 1154--1169. <https://doi.org/10.4153/CJM-1996-060-x>.
3. I. Manoharan, Arithmetic Lane Projection and Record-Drift Obstructions for Collatz, CIRAC-08E v0.4, 28 December 2026, <https://doi.org/10.5281/zenodo.25708151>. Predecessor manuscript and Lean proofs: <https://github.com/ilakkmanoharan/ilak-conjectures/pull/11>.
4. T. Tao, Almost all orbits of the Collatz map attain almost bounded values, Forum of Mathematics, Pi 10 (2022), e12. <https://arxiv.org/abs/1909.03562>.
