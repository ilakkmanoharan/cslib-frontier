---
title: "Exact Finite-Window Realization, Rotation-Residue Barriers and Cyclic Balance in Collatz Dynamics"
author: "Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416)"
date: "27 December 2026 | CIRAC-F04 v0.2"
geometry: margin=0.85in
fontsize: 10pt
---

**AI-assisted research preprint; not peer reviewed.** This is a continuation of AR-E6-FORMAL and CIRAC. The author's research direction is to connect arithmetic parity-cylinder constraints, logarithmic rotation, and symbolic complexity. AI assisted in mathematical investigation, drafting, Lean formalization and computational tests. Classical parity-vector and Sturmian results are rederived for clarity; no novelty or priority claim is made without independent literature review. License for manuscript: CC BY 4.0.

# Abstract

We establish an exact finite-window realization barrier to a proposed rotation-residue exclusion of Collatz divergence. Every binary shortcut parity word of length $L$ occurs at an integer in every interval of $2^L$ consecutive integers; in fact the starts form a single residue class and the endpoint translation is exact. Every finite accelerated valuation word can occur at arbitrarily large starts in any prescribed open logarithmic phase arc, while its odd-step phase path approaches the corresponding irrational rotation as the start increases. Consequently no fixed-horizon exclusion based only on such a word and initial phase arc can rule out all candidate finite itineraries. We reformulate positive-integer realizability of an infinite itinerary as boundedness of nested canonical residue representatives. We give complete analytical proofs of real mechanical phase representation, irrational-frequency obstruction, asymptotic complexity lower bounds and cyclic balanced-word exclusion; the latter excludes all primitive balanced cycles other than the known two-state shortcut cycle. Thirteen new discrete Lean declarations and thirty replayed earlier declarations pass Lean 4.19.0. Real analysis and the full cyclic balance construction remain partly outside the kernel. Universal competing-cycle and divergent-orbit exclusion remain open.

# 1. Definitions and objectives

Let $S(n)=n/2$ for even $n$ and $S(n)=(3n+1)/2$ for odd $n$. Write $x_j=S^j(n)$, $e_j=x_j\bmod 2$, $E_L(n)=(e_0,\ldots,e_{L-1})$, and $o_L=\sum_{j<L}e_j$. A positive-period cycle is primitive if its state period is minimal; a binary cyclic word is balanced if any two circular factors of the same length have one-counts differing by at most one. The odd acceleration is $n_{j+1}=(3n_j+1)/2^{a_j}$ where $a_j=v_2(3n_j+1)\ge1$ and $n_j$ is positive odd. Define $\alpha=\log_2 3$ and $\theta_j=\{\log_2 n_j\}$. The goals are F04.01 general real phase representation; F04.02 irrational obstruction; F04.03 complexity; F04.04 balanced cyclic closure; CIRAC-07 arbitrary cycles; CIRAC-08 exact phase/residue compatibility; CIRAC-09 divergence; CIRAC-10 convergence.

# 2. F04.01--02: real mechanical words

For $0\le\beta\le1$ and $\rho\in\mathbb R$, define a lower mechanical sequence $b_j=\lfloor(j+1)\beta+\rho\rfloor-\lfloor j\beta+\rho\rfloor$. Each bit is 0 or 1. For a factor starting at $i$, put $t=\{i\beta+\rho\}$; for $1\le j\le L$ the cumulative count is exactly

$$
B_t(j)=\lfloor j\beta\rfloor+\mathbf 1_{t+\{j\beta\}\ge1}.
$$

Successive differences reconstruct the factor (take $B_t(0)=0$). The indicator vectors are nested as $t$ increases; at most $L+1$ distinct vectors occur because each strict inclusion increases the count, an integer from 0 to $L$. For the upper mechanical convention use $u=\lceil i\beta+\rho\rceil-(i\beta+\rho)\in[0,1)$; the cumulative count equals $\lceil j\beta-u\rceil=\lfloor j\beta\rfloor+\mathbf 1_{\{j\beta\}>u}$. These vectors are nested in the opposite order, so the same bound holds. This gives the complete arbitrary-real factor representation, including boundary phases; Lean checks the prior finite nesting and decoding implication, plus the new rational floor sandwich, not the full real-floor theory.

For irrational $\beta$, the rotation is dense: for any $\eta>0$, the pigeonhole principle applied to sufficiently many fractional parts gives a positive integer $q$ whose circular increment $q\beta$ lies within $\eta$ of an integer and is nonzero. The multiples of this small signed increment up to one full turn form an $\eta$-net, and the nonnegative multiples of $q$ are a subsequence of the forward orbit. Translating gives density from every phase. An irrational lower or upper mechanical sequence is not eventually periodic because the count of ones over $N$ bits is $N\beta+O(1)$, so the limiting frequency is irrational, whereas any eventually periodic binary sequence has rational limiting frequency. The exact finite complexity-repeat result below forces a repeated integer state, hence an eventually periodic parity sequence. Thus no positive Collatz orbit has a tail given by an irrational mechanical word. A rational mechanical tail is periodic by the floor-shift identity; equal infinite parity prefixes imply equal integer starts. It is not valid to assume an arbitrary Collatz tail has mechanical form. In particular the actual odd-step phase rotation with correction is not the prescribed shortcut parity symbol sequence.

# 3. F04.03: asymptotic complexity

For all $j\ge0$ the elementary growth inequality gives $2^j(x_j+1)\le3^j(n+1)$ by induction. If two starts have the same length-$L$ parity, then

$$
2^L(S^L(y)-S^L(x))=3^{o_L}(y-x),
$$

so $2^L\mid y-x$ by coprimality. If both starts are below $2^L$ they are equal. Thus for injective trajectories, whenever $x_0,\ldots,x_J<2^L$, their parity factors are distinct and $p(L)\ge J+1$. Choose any $c<\ln2/\ln(3/2)$ and $J=\lfloor cL\rfloor$; the stated exponential growth bound gives $x_j<2^L$ for all $j\le J$ once $L$ is sufficiently large. Hence

$$
\liminf_{L\to\infty}\frac{p(L)}L\ge\frac{\ln2}{\ln(3/2)}=1.709511\ldots .
$$

The finite cutoff of AR-E6-FORMAL makes $p(L)\le L+1$ sufficient for a repeat at $L=6(n+1)$. Hence the mechanical obstruction in Section 2 follows. Conditional refinements: if $\limsup_j j^{-1}\ln(x_j+1)=0$, every finite $c$ works, so $p(L)/L\to\infty$. If $x_j+1\le C(j+1)^d$ for all $j$ with $C,d>0$, choosing $J+1\le(2^{L-1}/C)^{1/d}$ yields

$$
p(L)\ge\left\lfloor (2^{L-1}/C)^{1/d}\right\rfloor
$$

for sufficiently large $L$. The exact finite threshold is kernel-checked in ARE6Formal; these real asymptotics are analytic. No universal upper bound on actual parity complexity is known here.

# 4. F04.04 and CIRAC-07A: complete analytical cyclic-balance proof

Let a primitive positive shortcut cycle have length $P$ and parity word $w$ with $o$ ones. Periodicity of the word with a smaller period would imply equality of states at that smaller shift by infinite-prefix uniqueness. Thus its parity word is primitive. All-zero words cannot give a positive cycle by repeated halving; all-one words cannot cycle because $(3n+1)/2>n$ for $n>0$. Hence $0<o<P$.

Assume cyclic balance. Set $A_j=\sum_{0\le i<j}w_i$, $0\le j\le P$. For each factor length $l$, the mean count across the $P$ rotations is $lo/P$, because each bit is counted $l$ times. Integer balance forces every count to be either floor or ceiling of this mean. Therefore for $i<j$ the discrepancies $d_j=PA_j-oj$ satisfy $|d_j-d_i|<P$, including the case where the mean is integral. Choose $r=\max_{0\le j\le P}d_j$. Since $d_0=d_P=0$, $0\le r<P$, and for every $j$, $0\le r-d_j<P$. Consequently

$$
A_j=\left\lfloor\frac{oj+r}{P}\right\rfloor.
$$

This is a rational mechanical representation of the cyclic word. If $g=\gcd(o,P)>1$, adding $P/g$ to $j$ adds the integer $o/g$ to the quotient before flooring, so the parity word has a smaller period, contradiction. Thus $g=1$. The phases of its rotations are $(r+io)\bmod P$, all residues. In particular rotations with phase numerator 0 and 1 exist. For $0\le j\le P$, the floors with these phases differ by one exactly when $oj\bmod P=P-1$. There is one such index $j_*$, strictly internal ($1\le j_*<P$), by coprimality. Therefore only the two adjacent bits at positions $j_*-1$ and $j_*$ differ: their pair is 01 versus 10. This is an actual pair of rotations of the cycle, not a freely assumed swap.

For a parity word $v$ of length $P$, repeated substitution of $2x_{j+1}=3^{v_j}x_j+v_j$ gives

$$
2^Px_P=3^o x_0+C(v),\qquad C(v)=\sum_{j=0}^{P-1}v_j2^j3^{\sum_{i=j+1}^{P-1}v_i}.
$$

For each cycle rotation, $D=2^P-3^o>0$ since $C(v)>0$ and $Dx_0=C(v)$. If the two word rotations differ by swapping 01 to 10 at positions $a,a+1$, terms outside the swap agree and $|C(v)-C(v')|=2^a3^b$, where $b$ counts ones after the pair. Hence $D\mid2^a3^b$. But $D$ is odd and nonzero modulo 3, so $D=1$. If $P\ge3$, $2^P\equiv0\pmod8$, whereas $3^o+1\equiv2$ or $4\pmod8$, contradiction. Thus $P=2$, $o=1$, and evaluating $C(10)=1$, $C(01)=2$ gives the cycle $1\leftrightarrow2$. This completes the **analytical** exclusion of all primitive cyclically balanced competing cycles. The rational floor sandwich and phase jump are kernel-checked; the balance-to-discrepancy derivation, existence of coprime phases, and entire realized-cycle chain are not yet one end-to-end Lean theorem. Unbalanced cycles are not excluded.

# 5. CIRAC-08A: exact finite-window realization theorem

**Theorem 5.1.** Every length-$L$ binary word $v$ occurs as $E_L(n)$ in exactly one residue class modulo $M=2^L$. Every interval of $M$ consecutive nonnegative integers contains exactly one representative. If $r$ is its least nonnegative representative and $y=S^L(r)$, then for every integer $t\ge0$,

$$
E_L(r+Mt)=v,\qquad S^L(r+Mt)=y+3^{o_L(r)}t.
$$

*Proof.* Induct on $L$ for the shift identity. For $L=0$ it is trivial. Adding $2^{L+1}t$ preserves the initial parity, changes the first step by $2^L3^{e_0}t$, and the tail induction proves both claims. Uniqueness below $M$ follows from the divisibility in Section 3. For existence, extend the length-$L$ representative $r$ by comparing $r$ and $r+2^L$. Their first $L$ bits agree and their endpoints differ by $3^{o_L(r)}$, an odd number, so exactly one has the required next bit. This proves existence constructively. Let $\ell$ be an interval start; taking $\ell+(r-\ell)\bmod M$ gives the unique start in $[\ell,\ell+M)$. All assertions except the stated uniqueness repetition (already checked in ARE6Formal) are covered by new Lean declarations. QED.

**Theorem 5.2 (accelerated realization).** Every finite prescribed positive valuation word $a_0,\ldots,a_{k-1}$ occurs at positive odd starts in exactly one class modulo $2^{A+1}$, $A=\sum a_j$. The shortcut word is $1 0^{a_0-1}1 0^{a_1-1}\cdots 1 0^{a_{k-1}-1}1$, of length $A+1$. Its final 1 guarantees the exact final odd endpoint, and every block matches one accelerated step. Theorem 5.1 proves the claim. Alternatively the exact class is

$$
r\equiv (2^A-C)3^{-k}\pmod{2^{A+1}},\qquad C=\sum_{j<k}3^{k-1-j}2^{\sum_{i<j}a_i}.
$$

Indeed the affine closure expression requires $3^k n+C\equiv2^A\pmod{2^{A+1}}$; $3^k$ is invertible modulo this power of 2 and existence gives the equivalence. This accelerated conversion and the displayed inverse are analytic, tested exactly.

# 6. CIRAC-08B: phase/residue compatibility and a quantitative barrier

**Theorem 6.1.** Fix any finite binary or accelerated word and any nonempty open logarithmic phase arc $I$. Infinitely many arbitrarily large positive integers realize the word and have $\{\log_2 n\}\in I$. For accelerated words the starts can be taken odd.

*Proof.* Take $1\le u<v\le2$ so $\log_2([u,v])$ lies inside the arc (choose a smaller arc if it wraps). At dyadic scale $m$ the integer interval $[\lceil 2^m u\rceil,\lfloor2^m v\rfloor]$ eventually contains at least $M$ consecutive integers, since its width grows as $2^m(v-u)$. Theorem 5.1 or 5.2 puts a representative there. Quantitatively, $2^m(v-u)>M+2$ is sufficient. Thus a fixed modulus or any modulus smaller than the available interval width cannot cause phase exclusion by interval congruence alone. QED.

**Corollary 6.2 (finite rotation shadow).** For an accelerated word of total valuation $A$, each $n_j\ge n_0/2^A$ in its finite run. Writing the exact log increment

$$
\log_2 n_{j+1}=\log_2 n_j+\alpha-a_j+\epsilon_j,\qquad
\epsilon_j=\log_2(1+1/(3n_j)),
$$

yields a circular distance between $\theta_j$ and $\theta_0+j\alpha$ at most $k2^A/(3n_0\ln2)$ for $j\le k$. Hence the shadow error tends to zero along the arbitrarily large starts from Theorem 6.1. Every prescribed finite valuation word is compatible with an arbitrarily accurate finite shadow of the irrational rotation. This is a rigorous **negative result** for a fixed-window proof strategy, not a construction of an infinite divergent orbit. It is consistent with the classical 2-adic parity-vector conjugacy.

# 7. CIRAC-08C,09,10: the fixed-seed bridge and remaining target

Given an infinite binary itinerary, let $r_L$ be the least nonnegative integer realizing its first $L$ bits. Theorem 5.1 shows $r_{L+1}\equiv r_L\pmod{2^L}$, so $r_{L+1}$ is either $r_L$ or $r_L+2^L$. In particular the representatives are nondecreasing. They come from a **single** nonnegative integer seed iff the $r_L$ are bounded: if an actual seed $n$ exists, $r_L=n\bmod2^L$ and eventually equals $n$; if bounded, the sequence stabilizes, and its eventual constant realizes every prefix. For binary words other than all zeros the fixed seed is positive. The new Lean theorem fixed_seed_iff_bounded proves an equivalent stronger formulation using arbitrary bounded representatives, not only least representatives. This classical-in-substance 2-adic distinction prevents replacing a fixed integer with changing witnesses.

The word of all ones illustrates the failure of naive compactness: its representatives are $2^L-1$, by induction or the shift identity; they tend to infinity despite every finite word being realized. No positive integer has this entire parity trajectory; its 2-adic limit is $-1$, outside the positive integers.

For arbitrary positive integer iterates, determinism gives eventual periodicity upon repetition. If no value repeats, each finite set is visited only finitely often, so the sequence tends to infinity; the finite pigeonhole proof of this is kernel-checked. In that branch, the preceding CIRAC paper establishes Fourier equidistribution and bounded late return gaps to every fixed open phase arc in odd-step time. Theorem 6.1 explains why no fixed-window contradiction follows from that property. The exact new target CIRAC-08D is a growing-window **fixed-seed exclusion**: show for every infinite itinerary satisfying no-repeat, the phase recurrence, exact arithmetic and positive-exponent conditions, that its canonical representatives are unbounded. This is not established; the conditions include infinitely many arithmetic constraints. A proof would exclude positive-integer divergence, but the independent arbitrary-unbalanced-cycle problem CIRAC-07B must also be solved. The two exclusions together imply CIRAC-10. Neither is claimed here.

# 8. Reproduction and scope

Replay from this directory:

```bash
cd lean
LEAN_PATH=. lean -o ARE6Formal.olean ARE6Formal.lean
LEAN_PATH=. lean CIRACF04.lean
cd ..
python3 tests/regression.py
sha256sum -c SHA256SUMS
```

The checks use Lean 4.19.0, kernel build 6caaee842e94. Thirteen new printed declarations and thirty replayed earlier declarations report only standard foundational axioms: propext, Quot.sound and Classical.choice; no sorryAx or custom axioms. Exact regression: 8190 distinct binary patterns through length 12; 24570 translation and 24570 interval tests; 8190 cyclic words through length 12 (376 primitive balanced words, two rotations of the known positive cycle); 340 accelerated words with length and entries at most four; 60 seed-residue stability checks; and 24 all-one prefixes. Finite tests are not proof of general cycle or divergence exclusion. Source, original proof log, tests, results and checksums accompany this manuscript. Full real-analysis and end-to-end cyclic Lean formalization, independent expert review and the global Collatz conjecture remain open.

# References

1. D. J. Bernstein and J. C. Lagarias, *The 3x+1 Conjugacy Map*, Canadian Journal of Mathematics 48 (1996), 1154--1169. https://doi.org/10.4153/CJM-1996-060-x
2. J. C. Lagarias and K. Soundararajan, *Benford's Law for the 3x+1 Function*, JLMS 74 (2006), 289--303. https://arxiv.org/abs/math/0509175
3. J. Lopez and P. Stoll, *The 3x+1 Conjugacy Map over a Sturmian Word*, Integers 9 (2009), 141--162. https://doi.org/10.1515/INTEG.2009.014
4. I. Manoharan, *Exact Parity Cylinders and Mechanical-Word Complexity*, AR-E6-FORMAL v0.2 (2026). https://doi.org/10.5281/zenodo.25703567
5. I. Manoharan, *Irrational Rotations, Arithmetic Closure and Conditional Divergence Obstructions for Collatz*, CIRAC v0.1 (2026). https://doi.org/10.5281/zenodo.25703590
