# GFG-10P-R — Arithmetic-compatible critical pressure exclusion

Ilakkuvaselvi Manoharan · LemmaPilot / FractalDynamicsAtlas · 2026-12-25 (CT) · AI-assisted research.

**Status: new conditional growth and critical-pressure exclusion theorems, exact 60-system certificates; complete aperiodic escape exclusion OPEN.** The 59 fractal-inspired systems and ordinary Collatz are reconstructed catalogue rules. Independent review of reconstruction and novelty is required. This is not a Collatz proof.

## 1. Setting and conditional fractional moment

Let \(T(mq+r)=a_rq+b_r\), all \(a_r>0\), with \(c_r=mb_r-a_rr\), \(\alpha_r=a_r/m\). Write \(x_j=T^j(n)\), \(P_0=1\), \(P_k=\prod_{j<k}\alpha_{r_j}\). A persistent nonrepeating survivor has \(x_j\ge n\) and pairwise distinct states; choose the global least point of any non-eventually-periodic integer orbit as its time zero. The finite GFG-10P audit excludes seeds through one million as persistent survivors; in the theorem it suffices that \(n>1\).

Assume the GFG-10D exact conditional residue distribution (or conservative adversarial abstraction) with an exact fractional moment certificate: some integers \(q,b\ge1\) and rational \(0<\rho<1\) satisfy
\[
\mathbf E[P_{bh}^{1/q}]\le\rho^h
\]
for every positive integer \(h\), expectation over the fixed finite-word natural-density distribution. This follows by iterating the uniform conditional block bound (no independence assumption). The same construction as GFG-10D works for any positive integer root denominator \(q\), using rational upper weights. The new implementation tests q in {2,3,4,6,8}, block lengths 1,2,4,8,16,32,64, and exact outward rounding at scale \(10^{80}\), root weights at scale \(10^{12}\). All comparisons of candidate per-step moment rates use integer powers, not floating-point optimization. Independent replay uses exact fractions without DP rounding.

## 2. GFG-10P-R1 — rare high-pressure windows, finite counting

Fix rational \(\rho<t<1\) and a rational \(0<\delta<1\) satisfying
\[
(\rho/t)^{v}m^{bu}\le1,\qquad \delta=u/v.
\]
These are exact integer-power tests. With \(L=bh\), define a bad (high-pressure) window at state \(y\) by \(P_L(y)\ge t^{qh}\). Markov's inequality gives density at most \((\rho/t)^h\). The weight \(P_L(y)\) is periodic in \(y\) modulo \(m^L\) (same residue itinerary for seeds differing by \(m^L\)). Partition any first \(N\) positive integers into full periods and a possibly incomplete period to obtain
\[
\boxed{|\{1\le y\le N:P_L(y)\ge t^{qh}\}|\le (N+m^L)(\rho/t)^h.}
\]
Choose the greatest integer \(h\ge1\) with \(m^{bh}\le N\). Then \(m^{bh}>N/m^b\), and the right side is at most
\[
C N^{1-\delta},\qquad C=2m^{b\delta}.
\]
The integer \(h\) is available for all large \(N\). This is a finite counting result, not a probability claim on a single orbit.

## 3. GFG-10P-R2 — sliding-window pressure balance

Put \(A=\max(1,\max_r\alpha_r)\), \(f(k)=\log P_k\), and
\[
\eta=\max_r\frac{\max(0,c_r)}{a_r}.
\]
The previous pointwise packing theorem implies, for a persistent distinct-state orbit,
\[
-\eta\log\frac{n+k-1}{n-1}\le f(k)\le k\log A.
\]
For \(K,L\ge1\) the exact telescoping identity is
\[
\sum_{j=0}^{K-1}(f(j+L)-f(j))
=\sum_{i=0}^{L-1}(f(K+i)-f(i)).
\]
It does not require \(K\ge L\), independent windows or disjoint windows. The RHS is bounded below by
\[
-L\eta\log(K+L)-\tfrac12 L(L-1)\log A,
\]
since \(n\ge2\). This boundary estimate is uniform over survivor seeds. For the \(K\) windows beginning at \(x_0,\ldots,x_{K-1}\), write \(B\) for the number satisfying the bad-window test. A good window has log pressure < \(qh\log t\); every window has log pressure \(\le bh\log A\). Thus
\[
\begin{aligned}
-L\eta\log(K+L)-\tfrac12L(L-1)\log A
&\le Kqh\log t+B h(b\log A-q\log t),\\
B&\ge \theta K-
\frac{b\eta\log(K+L)+\tfrac12 b(L-1)\log A}{b\log A-q\log t},
\\
\theta &=\frac{-q\log t}{b\log A-q\log t}>0 .
\end{aligned}
\]
For \(L=O(\log K)\) it follows that \(B\ge\theta K-O(\log K)\), for all sufficiently large \(K\). No statistical independence or probability model of the individual orbit is used.

## 4. GFG-10P-R3 — superlinear escape and quantile theorem

Let \(s=1/(1-\delta)>1\). Set \(N_K=\lfloor(\theta K/(4C))^s\rfloor\) and choose \(h\) from the finite counting bound at \(N_K\). Then \(L=O(\log K)\). For all large \(K\), \(B\ge\theta K/2\). The \(x_j\) are pairwise distinct. At most \(C N_K^{1-\delta}\le\theta K/4\) of these high-pressure starting states can lie at or below \(N_K\), by Section 2. Hence at least \(\theta K/4\) of the states \(x_0,\ldots,x_{K-1}\) exceed \(N_K\). In particular there are map-dependent constants \(c>0,\epsilon>0,K_0<\infty\) such that
\[
\boxed{\#\{j<K:x_j\ge cK^s\}\ge\epsilon K \quad(K\ge K_0).}
\]
This proves \(M(K):=\max_{j<K}x_j=\Omega(K^s)\) and \(\sum_{j<K}x_j=\Omega(K^{1+s})\). It does NOT establish \(x_K=\Omega(K^s)\) at every individual time; returning from an excursion is not excluded. The argument also holds for any sufficiently long distinct prefix staying at or above a seed \(n>1\) through time \(K+L-1\). All cutoff constants can be taken independently of that seed. Finiteness of the catalogue gives uniform positive constants for the weakest common exponent.

The crucial new input is injectivity of the realized trajectory, which converts the finite residue population bound into an actual count of orbit visits. Mere density zero would not suffice.

## 5. GFG-10P-R4 — critical and regularly polynomial pressure exclusion

The exact affine variation-of-constants formula is
\[
x_k=P_k\left(n+\sum_{i=0}^{k-1}\frac{c_{r_i}}{mP_{i+1}}\right).
\]
Let \(C_+=m^{-1}\max_r\max(0,c_r)\). It follows that
\[
x_k\le P_k\left(n+C_+\sum_{j=1}^{k}P_j^{-1}\right).
\]
If \(P_k=k^{\lambda+o(1)}\) for a real finite exponent \(\lambda\), use the elementary power-sum bound to obtain \(x_k=O(k^{\max(1,\lambda)+\varepsilon})\) for every \(\varepsilon>0\). The same asymptotic upper bound holds for the running maximum (finitely many initial points are harmless). Comparing with Section 4 proves:
\[
\boxed{\text{if }\lim_{k\to\infty}\frac{\log P_k}{\log k}=\lambda\in\mathbb R
\text{ for a persistent nonrepeating survivor, then }\lambda\ge s.}
\]
In particular \(P_k=k^{o(1)}\), bounded two-sided pressure, bounded discrepancy, and every finite regular critical/polynomial exponent below \(s\) are impossible.

More generally let \(p=\limsup_{k\to\infty} f(k)/\log k\), \(q_*=\liminf_{k\to\infty} f(k)/\log k\), both finite. (The root denominator q in Section 1 is unrelated to \(q_*\).) For each small \(\varepsilon>0\), \(P_k\le k^{p+\varepsilon}\) and \(P_k\ge k^{q_*-\varepsilon}\) eventually. Summing the reciprocal bound, with an extra arbitrarily small power for the harmonic boundary, gives
\[
\boxed{p+\max(0,1-q_*)\ge s.}
\]
Thus if \(q_*\le1\) and \(p\) is finite, the oscillation \(p-q_*\) must be at least \(s-1\). The theorem does not require this oscillation when \(q_*>1\).

## 6. GFG-10P-R5 — mandatory polynomial pressure draw-up

For \(H_K=\max_{0\le i\le j\le K}P_j/P_i\), the same exact affine formula gives \(x_j\le (n+C_+K)H_K\) for \(j\le K\). The superlinear escape theorem implies
\[
\boxed{H_K=\Omega(K^{s-1}),}
\]
as \(K\to\infty\) for each fixed survivor seed \(n\). Equivalently some subinterval among the first \(K\) steps has log coefficient growth at least \((s-1)\log K-O(1)\). Bounded draw-up is impossible. This is not a bound on \(P_K\) itself.

## 7. Catalogue certifications

All 60 maps have positive grid rational exponents \(\delta\) certified by exact powers, with \(t=(99+\rho)/100\); choose the largest grid numerator \(p\in\{0,\ldots,999\}\) satisfying the powered inequality for denominator 1000. Uniform \(s=1000/997>1\).

Selected bounds (asymptotic, not predictions of actual finite trajectory growth):

    System                          s (exact)       Approximate
    ------------------------------------------------------------
    Ordinary Collatz                1000/973         1.027749
    Ternary seven-cycle             500/483          1.035197
    Sierpinski triangle             250/191          1.308901
    Sierpinski hexagon              1000/997         1.003009
    Deleted cells d=2               1000/601         1.663894
    Deleted cells d=10              1000/991         1.009082
    Thue-Morse d=10                 500/453          1.103753
    Koch turns at two scales        500/383          1.305483

The full JSON records every exact bound, weights scale, moment block length, root denominator, conservative ignored primes, and rational high-pressure threshold. Some constants and validity thresholds are very large; this is not a practical forecast of how large a given trajectory becomes.

### Ordinary Collatz strengthened with the shortcut clock

For \(S(2q)=q,\ S(2q+1)=3q+2\) the algorithm independently verifies \(s=1000/951\approx1.051525\). A shortcut step equals one or two ordinary steps. Any nonrepeating ordinary orbit induces a nonrepeating shortcut orbit, and starting at its least state ensures the same seed-relative hypothesis. Among the first \(K\) ordinary states there are at least \(\lfloor K/2\rfloor\) successive shortcut states (up to harmless endpoint convention). Thus the same **running maximum and positive-fraction quantile exponent** holds for ordinary Collatz. Also \(P_k\) at shortcut times is exactly the ordinary coefficient product at the corresponding ordinary step index, which is between \(k\) and \(2k\); the regular-polynomial pressure exclusion and draw-up exponent therefore transfer to the ordinary clock. For irregular pressure the finite liminf/limsup limits likewise bound those of the shortcut subsequence, so the necessary inequality transfers (or directly use the ordinary-clock certificate).

## 8. GFG-10P-R6 — global orbit sparsity and convergent affine correction

**Prior work:** García and Tal, *A note on the generalized 3n+1 problem*, Acta Arithmetica 90 (1999), 245–250, DOI [10.4064/AA-90-3-245-250](https://doi.org/10.4064/AA-90-3-245-250), establish Banach-density-zero orbits for a Hasse family by a same-time collision argument. Their work is important precedent. The following argument adapts the image-compression strategy at the first-N scale to the finite-state fractional-moment certificates for the reconstructed 60-map catalogue. We do not claim novelty for the classical Collatz special case or a Banach-density result for the general catalogue.

Let \(y\in[1,N]\), \(L=bh\) with \(m^L\le N<m^{L+b}\). For a fixed word write \(P_{i,L}\) for the product of slopes from step \(i\) through step \(L-1\). The nonnegative upper envelope
\[
U_L(y)=NP_L(y)+C_+\sum_{i=1}^L P_{i,L}(y)
\]
is periodic modulo \(m^L\) and satisfies \(T^L(y)\le U_L(y)\) on \(1\le y\le N\). Let \(A=\max(1,\max_r\alpha_r)\) as before. For a suffix with \(j\) steps, the uniform conditional block moment and remaining at most \(b-1\) steps give
\[
\mathbf E[P_{L-j,L}^{1/q}]\le A^{(b-1)/q}\rho^{\lfloor j/b\rfloor}.
\]
Indeed the conditional moment bound applies after any preceding word; then average over words. Subadditivity of the \(1/q\)-power on nonnegative reals gives
\[
\mathbf E[U_L^{1/q}]\le N^{1/q}\rho^h+
C_+^{1/q}A^{(b-1)/q}\frac{b}{1-\rho}.
\]
Choose the exact grid \(\delta\) from Section 2; since \(\rho^h\le(\rho/t)^h\le m^{-b\delta h}\le m^{b\delta}N^{-\delta}\), the expectation is \(O(N^{1/q-\delta}+1)\).

Define \(\kappa=\min(q\delta/(q+1),1/(q+1))>0\). With cutoff \(R=N^{1-\kappa}\), Markov and the periodic count bound show
\[
\#\{y\in[1,N]:T^L(y)>R\}
\le (N+m^L)R^{-1/q}\mathbf E[U_L^{1/q}]
=O(N^{1+\kappa/q-\delta}+N^{1-(1-\kappa)/q})
=O(N^{1-\kappa}).
\]
The final equality in big-O follows from the defining inequalities \(\kappa(1+1/q)\le\delta\), \(\kappa(q+1)\le1\). The remaining y have images among at most \(\lfloor R\rfloor\) positive integers. If an orbit \(\mathcal O\) is injective, \(T^L\) is injective when restricted to \(\mathcal O\): equal same-time endpoints would repeat a state. By counting good and bad starts separately,
\[
\boxed{|\mathcal O\cap[1,N]|=O(N^{1-\kappa}).}
\]
No assumption of independent visits or seed-relative descent is needed. Constants are map-dependent and uniform in the choice of injective orbit. The exponent is rational and verified for all 60 rules, with weakest \(\kappa=3/1250\) (Sierpinski hexagon, q=4). On the Collatz shortcut clock, \(\kappa=49/1500\). The ordinary orbit is contained in the union of shortcut states and single odd-step images \(3x+1\) of odd shortcut states; the same first-N exponent therefore transfers.

Dyadic summation now yields \(\sum_{x\in\mathcal O,\ x>N} x^{-1}=O(N^{-\kappa})\), in particular
\[
\boxed{\sum_{j\ge0}1/x_j<\infty.}
\]
All ratios \(1+c_{r_j}/(a_{r_j}x_j)\) are positive; injectivity implies \(x_j\to\infty\), and eventually the absolute value of the offset ratio is at most 1/2. Since \(|\log(1+u)|\le2|u|\) there, the log correction series converges absolutely. Hence
\[
\boxed{\frac{x_k}{nP_k}\longrightarrow C(n)\in(0,\infty),\qquad P_k\to\infty.}
\]
This recovers the known classical orbit-sparsity mechanism and extends the checked certificate-based implication across the reconstructed catalogue. It strengthens Section 5: any pressure that fails to tend to infinity is impossible, and the superlinear maximum/quantile result in Section 4 transfers to \(P_j\) itself up to a fixed positive multiplier. In particular \(\limsup \log P_k/\log k\ge s\). It does not prove that \(P_k\) cannot diverge.

The exact evidence records each sparsity exponent \(\kappa\) and verifies the two exponent inequalities. This proof remains ordinary analysis, not a Lean verification of Markov or of orbit sparsity.

## 9. Open obligations and scope

The original GFG-10P-R proposed ruling out every realized infinite nonrepeating survivor by a pressure violation. Sections 1–7 prove a restricted but stronger quantitative obstruction: no persistent survivor can have near-critical regular polynomial or bounded draw-up pressure. Exponential/supercritical pressure, and irregular pressure with sufficiently strong draw-ups, remain possible within these necessary inequalities. Neither these bounds nor earlier density/cycle-length results exclude them. Competing cycles are a separate open obligation; the injectivity argument cannot be repeatedly applied to a finite orbit cycle.

Proposed next step GFG-10P-R7 (open): establish an arithmetic obstruction to \(P_k\to\infty\) with \(\limsup\log P_k/\log k\ge s\) for a fixed integer realizing such a nonperiodic itinerary, or show that every such realized itinerary must fail the new sparsity/correction conditions. Neither is a consequence of the finite residue moments alone.

## 10. Reproduction and verification status

From experiments/:

    python3 gfg10pr.py > /tmp/gfg10pr.json
    cmp gfg10pr_evidence.json /tmp/gfg10pr.json
    python3 -m unittest -v test_gfg10pr.py

Six new regression tests include independent exact-Fraction DP replay for all catalogue maps and shortcut, enumeration of finite bad-window populations, exact sliding-window identity, affine suffix upper bounds, clock correspondence, and a no-contraction negative control (n→n+1). The prior 28 tests are retained.

Lean source formal/gfgcf/GFG10PR.lean formalizes abstract integer additive telescoping, two-level window budget and elementary count bridge. These generic lemmas are not a kernel proof of the real logarithmic theorem, the probability model or the catalogue. Seven generic theorems passed the Lean 4.19 proof job in run 51738938590 (commit 6a7077a), each reporting only propext and Quot.sound. Earlier draft run 51738769554 failed at Nat.add normalization; it was corrected, not counted as verified. The later sparsity extension changes the ordinary mathematics and rational certificate evidence, not the verified Lean source. No custom axioms, sorry, admit or native_decide are used.
