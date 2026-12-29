---
title: "Prime-Adic Height Separation, Tilted Future Records, and Six-Expansion Cycle Exclusion"
subtitle: "GFG-10P-R7-S7-L-M-A-H-I-J"
author: "Ilakkuvaselvi Manoharan (research project owner)"
date: "25 December 2026"
geometry: margin=1in
fontsize: 11pt
documentclass: article
---

**AI-assisted working preprint; not peer reviewed.** The universal conjecture is open. This paper proves supporting ordinary mathematical theorems, records exact finite catalogue evidence, and provides separately auditable Lean supporting source.

## Abstract

We study the proposed pointwise exclusion of positive lower logarithmic pressure for injective positive-integer orbits of the generalized functional graph catalogue. First, exact prime deficits force the normalized rational height to converge to zero at certified prime-adic places while supercritical injective escape forces its real limit to be strictly positive. This yields a simultaneous arithmetic offset identity and a reduced-numerator divisibility certificate for unit and non-unit branches. Second, bounded rational residue potentials produce homogeneous-block obstruction certificates without any repetition hypothesis: nonzero corrected offsets must recur and homogeneous block lengths obey explicit divisibility bounds. Third, positive lower prefix pressure already forces a positive lower density of tilted future records, at which uniform forward expansion and bounded normalized tail corrections follow without uniform block pressure. In particular, an arithmetic proof that strict future-minimum times have zero lower density would exclude supercritical escape. Finally, an exact finite audit derives period-independent minimum thresholds and certifies the absence of competing cycles with five or six strictly expanding branches in all 60 reconstructed catalogue systems and shortcut Collatz. All 42,864,986 seed-threshold checks (with multiplicity) succeed using exact strong induction. The universal pressure-height incompatibility and unrestricted cycle conjectures remain open.

## 1. Framework and assumptions

Let a positive-integer map be defined by $T(mq+r)=a_rq+b_r$ for $0\le r<m$, with positive integer multipliers. For an actual orbit $x_t=T^t(n)$ and residues $r_t=x_t\bmod m$ write

$$s_r=a_r/m,\qquad c_r=b_r-a_rr/m,\qquad
P_t=\prod_{j<t}s_{r_j},\quad P_0=1.$$

Then $x_{t+1}=s_{r_t}x_t+c_{r_t}$. Write $A_t=\prod_{j<t}a_{r_j}$ and $D_t=m^t$, so $P_t=A_t/D_t$. Prefix affine composition gives $D_tx_t=A_t n+B_t$. The residue overgraph has an edge $r\to u$ when $\gcd(a_r,m)$ divides $u-b_r$; every actual transition is an edge.

The previous H-I paper proves that for an infinite injective positive-integer orbit, $\liminf_t \log x_t/t=\gamma=\liminf_t\log P_t/t$. If $\gamma>0$, then $x_t/P_t\to H>0$ in the reals. We use that theorem and the independently replayed uniform prime-deficit certificate: for each certified prime $p\mid m$, every admissible block of a fixed length $b_p$ has deficit $\sum(v_p(m)-v_p(a_r))\ge d_p>0$, with nonnegative one-step deficits. Define

$$Q_k=\prod_{p\ \mathrm{certified}}p^{d_p\lfloor k/b_p\rfloor}.$$

The reduced denominator of every realized $k$-step slope product is divisible by $Q_k$, including non-unit maps. No probabilistic independence or symbolic-factor repetition is assumed.

## 2. I-J1 and I-J2: simultaneous real and prime-adic heights

**Theorem 1 (prime-adic vanishing and offset identity).** For $h_t=x_t/P_t=D_tx_t/A_t$, the reduced numerator is divisible by $Q_t$. In particular, $h_t\to0$ in every certified $\mathbb Q_p$. In contrast, for an injective supercritical orbit, $h_t\to H>0$ in $\mathbb R$. The same rational offset series therefore satisfies

$$\sum_{j\ge0}c_{r_j}/P_{j+1}=-n\quad\text{in each certified }\mathbb Q_p,$$
$$\sum_{j\ge0}c_{r_j}/P_{j+1}=H-n\quad\text{in }\mathbb R.$$

*Proof.* $v_p(h_t)=v_p(x_t)+v_p(D_t)-v_p(A_t)\ge d_p\lfloor t/b_p\rfloor$, and $x_t$ is integral. Reduced numerator divisibility follows prime by prime. The finite identity $h_t=n+\sum_{j<t}c_{r_j}/P_{j+1}$ telescopes exactly. Under positive lower pressure, $P_t$ grows at least exponentially eventually and the real series converges absolutely because the offsets are bounded. The prime-adic limits follow from the valuation inequality and the same finite identity. The real normalized limit is strictly positive by H-I. This does not require the one-step coefficients to be units.

**A local-global barrier.** Different completions of the rationals do not preserve the same limit. For example, set $y_t=\lceil(3/2)^t\rceil$ and $z_t=2^ty_t/3^t$. Then $1\le z_t<1+(2/3)^t$ and $v_2(z_t)\ge t$. Thus $z_t\to1$ in $\mathbb R$ and $z_t\to0$ in $\mathbb Q_2$, despite a separation exponent exceeding the real growth exponent. This sequence is not a Collatz trajectory (already $T(2)\ne3$). The example precisely shows why valuation separation and positive real height by themselves cannot provide a contradiction. The fixed integer-lifting itinerary remains essential. For the shortcut Collatz map the two-adic offset representation is closely related to the familiar parity conjugacy of Bernstein and Lagarias [2]; no novelty claim is made for that classical representation.

## 3. I-J2 and I-J4: residue-potential corrected offsets

Let $\phi(r)$ be an arbitrary finite rational potential on the residues, and let $q>0$ be a common integer denominator. Define

$$Y_t=q(x_t+\phi(r_t)),\qquad
\delta_{r,u}=c_r+\phi(u)-s_r\phi(r).$$

The $Y_t$ are integers and satisfy $Y_{t+1}=s_{r_t}Y_t+q\delta_{r_t,r_{t+1}}$. The centered normalized height $(x_t+\phi(r_t))/P_t$ obeys the same telescoping relation with corrected offsets $\delta$. Its real limit equals $H$ in the supercritical case. Its scaled version $Y_t/P_t$ vanishes in all certified prime-adic places, since $v_p(Y_t)\ge0$ (or $Y_t=0$).

**Theorem 2 (homogeneous-block obstruction).** If $\delta_{r_j,r_{j+1}}=0$ for every $t\le j<t+k$ and $Y_t\ne0$, then

$$Q_k\mid Y_t,\qquad Q_k\le |Y_t|.$$

*Proof.* The block is exactly multiplicative, so $D Y_{t+k}=A Y_t$, where $D=m^k$ and $A$ is the product of its multipliers. The reduced denominator $D/\gcd(A,D)$ divides $Y_t$, because the other reduced factor is coprime to it. This denominator is divisible by $Q_k$. Nonzero integers have absolute value at least every positive divisor.

Consequently an infinite injective orbit cannot be eventually homogeneous for any such potential: $x_t\to\infty$ (only finitely many positive integers lie below a given bound), so eventually $Y_t>0$. An indefinitely homogeneous tail would require $Q_k\le Y_t$ for arbitrarily large $k$ at one fixed $t$, contradicting $Q_k\to\infty$. Equivalently, every finite rational potential has nonzero corrected offsets arbitrarily late. More quantitatively, a homogeneous block started at a nonzero centered state satisfies for each certified prime
$$d_p\lfloor k/b_p\rfloor\log p\le\log|Y_t|.$$
The result applies to varying residue labels and does not require unusually long repeated factors or a constant branch symbol.

**Constructive potentials.** Choose any one permitted successor $f(r)$ of each residue. On its finite functional subgraph solve $\phi(f(r))=s_r\phi(r)-c_r$. On every directed cycle the total slope is not one, since repetition in the overgraph gives positive prime deficit. The cycle's rational solution is unique; back-substitution along the reverse trees gives rational values on every vertex. The exact solver chooses the least allowed successor $b_r\bmod\gcd(a_r,m)$. It constructs 90,996 zero-residual edges across the 61 clocks. In this particular choice each vertex has exactly one zero-residual successor; richer branching choices are not claimed. Arbitrary potentials remain valid in Theorem 2.

Seven test seeds and 72-step prefixes per clock supply 31,171 exact height checks for constant potentials and another 31,171 for graph potentials, including respectively 3,828 and 4,276 homogeneous-prefix divisibility checks. Constant-potential optimization found a best single centered branch per clock in this catalogue. The checks are regression evidence, not a claim that all orbits eventually leave any particular subgraph at a uniform time.

## 4. I-J3 and I-J4: tilted suffix-minimum density theorem

The previous H-I local quota required uniformly expanding blocks at every tail position. Here a global positive lower prefix pressure alone yields many anchor times that enjoy uniform one-sided future expansion.

**Theorem 3 (positive-density tilted future records).** Suppose $\gamma=\liminf_t\log P_t/t>0$. Fix $0<\eta<\gamma$, let $\rho=e^\eta$, and set $g=\max_r\log s_r$. There is a set $R_\eta$ of times satisfying

$$t\in R_\eta\quad\Longrightarrow\quad
P_{t+k}/P_t\ge\rho^k\quad\forall k\ge0,$$

with lower asymptotic density at least $(\gamma-\eta)/(g-\eta)>0$.

*Proof.* Put $u_t=\log P_t-\eta t$. Then $u_t\to+\infty$, so $v_t=\min_{j\ge t}u_j$ exists and is nondecreasing. Choose $R_\eta=\{t:u_t=v_t\}$; these are future minima of the tilted log product. If $v_{t+1}>v_t$, then $u_t=v_t$ and $v_{t+1}\le u_{t+1}$, hence the increment is at most $g-\eta$. All other increments vanish. Therefore
$$v_N-v_0\le (g-\eta)|R_\eta\cap[0,N)|.$$
For any $0<\epsilon<\gamma-\eta$, eventually $u_j\ge(\gamma-\eta-\epsilon)j$, so $v_N\ge(\gamma-\eta-\epsilon)N$ for large $N$. Divide the count inequality by $N$ and send $\epsilon$ to zero. The uniform forward bound follows directly from $u_{t+k}\ge u_t$ at record times. This is a deterministic lower-density theorem, not an inference from finite empirical records.

**Theorem 4 (additive-tail bound and strict orbit records).** Let $C=\max_r|c_r|$ and $K=C/(\rho-1)$. At every $t\in R_\eta$,

$$|HP_t-x_t|\le K,\qquad
x_{t+k}\ge\rho^k(x_t-K)\quad(k\ge0\text{ if }x_t\ge K).$$

*Proof.* Expand the affine recursion from $t$ onward and divide by $P_{t+k}/P_t$. Each offset term has absolute value bounded by $C\rho^{-j}$ at the $j$-th step after $t$. The geometric sum is at most $K$. Taking the infinite normalized series gives the first inequality, and using the finite partial sum gives the second. If $x_t>\rho K/(\rho-1)$, every $k\ge1$ has $x_{t+k}>x_t$. For an injective orbit $x_t\to\infty$; thus all sufficiently late tilted records are also strict future-minimum times of the actual integer orbit.

For $x_t\ge2K$ and $R>1$, any subsequent visit to $[1,Rx_t]$ has $\rho^k\le2R$. Its lag is at most $\lfloor\log(2R)/\log\rho\rfloor$. This is a scale-independent anchored occupancy quota, now available on a positive-density set without a uniform block-pressure hypothesis.

**Pointwise reduction.** Define $F(n)=\{t: x_{t+k}>x_t\ \forall k\ge1\}$. A sufficient new arithmetic obligation for every infinite injective survivor is

$$\liminf_{N\to\infty}\frac{|F(n)\cap[0,N)|}{N}=0.$$

Indeed Theorem 3 and Theorem 4 give a strictly positive lower density under positive lower pressure. Since $\log x_t/t\ge0$ and H-I identifies its liminf with $\gamma$, excluding positive $\gamma$ establishes the requested subexponential subsequence. This new reduction is unproved for every realized integer orbit: finite CRT certificates do not currently force zero lower density. A related sufficient condition would impose arithmetic incompatibility of the bounded tail correction $HP_t-x_t$ at a positive-density family of anchors. Neither condition is automatically implied by the dual-limit theorem.

## 5. I-J5: arbitrary-period five- and six-expansion exclusion

We extend the H-I cycle proof without imposing a period cap. A competing cycle must be mixed, by the earlier one-sided cycle exclusion. For minimum at least $N$, group slopes and their exact rational ratio interval $[L_a(N),U_a(N)]$. If $e$ strict expansions, $d$ strict contractions and $h$ neutral slopes occur, then $h\le e+d$ because neutral-neutral transitions are absent for the reconstructed rules. For $U_+=\max_{a>m}U_a$, $U_-=\max_{a<m}U_a$ and $U_0=\max(1,U_m)$, the cyclic product satisfies
$$1\le(U_+U_0)^e(U_-U_0)^d.$$
At sufficiently large $N$, $U_-U_0<1$, so a finite contraction and hence period bound follows *from* the fixed expansion count $e$. Enumerate all permitted slope histograms under that ceiling. Reject a profile if its interval product excludes one or its certified periodic prime deficit is nonpositive. Monotone rational product pruning is exact. The code finds a finite $N$ with no surviving profile for every clock for $e=5,6$.

The remaining finite range below each threshold is checked independently by strong induction. For each $1\le n<N$, exact iteration finds a designated-cycle state or a smaller positive integer. A verified designated cycle supplies the base; if a smaller integer is reached, the induction hypothesis gives entry. The checker uses unsigned 128-bit multiplication and tests for overflow before narrowing to 64 bits; step cap exhaustion is an error, not success. Python arbitrary-precision exact fractions derive the thresholds. C checks the designated cycle itself as well as every seed. No cap failure was counted as evidence.

For five expansions the largest threshold is 33,554,432 (Three-by-five Cantor product, id 22); all 35,049,431 seed-threshold checks across clocks succeed. For six expansions the largest threshold is 4,194,304 (Menger sponge, id 11); all 7,815,555 succeed. These counts include multiplicities, not unique seeds; the total is 42,864,986. All 122 derived-threshold cases pass. The maximum observed finite-check state is 3,815,197,509 and the maximum descent-or-target latency is 3,280 steps. These values are finite observations, not unrestricted bounds. Combined with the previously certified exclusion of one-sided cycles and cycles with one to four expansions, any competing cycle must contain at least seven strict expansions and at least one strict contraction per least period. No uniform bound on expansions has been proved.

## 6. Lean and verification scope

The packet supplies Lean 4.19 supporting declarations for constant and graph-centered affine steps, reduced-block divisibility using Bezout data, a positive divisor bound, exclusion by unbounded divisibility, an infinite recurring-defect reduction, finite rise counting, a linear lower-rise count implication, and a finite Cesaro-budget estimate. A dedicated CI kernel job and axiom report are separate from ordinary mathematical proofs. Source availability is not a verification claim; consult the actual CI verification record. The real and prime-adic analytical limits, real tilted-record density argument, profile enumeration and universal conjectures are not fully kernel-formalized.

The exact Python and C software, evidence JSON, tests, toolchain and reproducibility instructions are included. The seven regression tests and exact local audit passed. Evidence for finite thresholds and supporting mathematics is distinguished from unresolved unrestricted assertions throughout.

## 7. Conclusion and next objective

The proposed pressure-height incompatibility remains open. Real/prime-adic height separation gives compatible necessary constraints rather than a contradiction: the arithmetic content still needed concerns fixed-seed realization of positive-density tilted records. The centered block obstruction eliminates eventually homogeneous tails without repeated symbolic factors, and positive-density tilted future records give uniform forward quotas at many positions, not just under a uniform block hypothesis.

A sharpened next objective, I-J-K (Arithmetic-Compatible Strict Future-Minimum Density Exclusion), is to derive an independent pointwise bound forcing zero lower density of strict future-minimum times, or to exclude simultaneous real and prime-adic realization at the record anchors. Separate unrestricted mixed-slope cycle exclusion and complete analytical Lean formalization remain required.

## References

1. I. Manoharan, *Joint-Horizon Collision Roots, Logarithmic Orbit Quotas and Four-Expansion Cycle Exclusion* (2026), AI-assisted working preprint. https://sci-layer.vercel.app/articles/gfgcf-joint-horizon-pressure-height — previous H-I framework.
2. D. J. Bernstein and J. C. Lagarias, *The 3x+1 Conjugacy Map*, Canadian Journal of Mathematics 48 (1996), 1154–1169, DOI: 10.4153/CJM-1996-060-x. Classical two-adic conjugacy context.
