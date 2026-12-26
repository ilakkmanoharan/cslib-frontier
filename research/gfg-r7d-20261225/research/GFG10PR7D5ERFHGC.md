# Arithmetic residue-run height bounds and cyclic fixed-point congruences
## GFG-10P-R7-D5E-R-F-H / R-G-C
Ilakkuvaselvi Manoharan · 25 December 2026 · Research preprint; restricted results, no complete Collatz proof

### Abstract
We derive a deterministic upper bound on excursion height and duration as functions of the number of maximal constant-residue runs, using divisibility of a linearized affine coordinate. All 60 reconstructed maps, plus the equivalent shortcut clock for classical Collatz, pass the finite branch-property audit. Combined with the prior pressure separation this forces logarithmically many runs on close positive-pressure bridges at sufficiently large scale. For shortcut Collatz, a separate argument bounds the period of any competing cycle with a prescribed number of maximal odd runs. A rational lattice count with the published computational cutoff 2^71 excludes all periods for cycles with at most 35 odd runs using this particular argument; this is weaker than Hercher's published 91-run exclusion and is not a new best bound. We also give a complete exact decision algorithm for an individual finite cyclic residue word, including nonunit slopes and neutral words. The universal excursion and unrestricted cycle conjectures remain open.

## 1. Definitions and arithmetic run-height theorem (R-F-H1)
Let T(mq+r)=a_r q+b_r with m>=2, a_r>0, 0<=r<m, a positive-integer-preserving map. Put c_r=m b_r-a_r r and L_r(x)=(a_r-m)x+c_r. A step in residue r satisfies m T(x)=a_r x+c_r. Direct algebra yields
$$
m L_r(T(x))=a_r L_r(x).
$$
For k consecutive inputs of the same residue r beginning at x, write the reduced ratio a_r/m=A/d, gcd(A,d)=1. Then
$$
d^k L_r(T^k(x))=A^k L_r(x).
$$
Consequently d^k divides L_r(x). If L_r(x)=0 then T(x)=x, excluded for any injective bridge or primitive cycle of period greater than one. Taking absolute values yields d^k<=|L_r(x)|. When d>=2 we obtain 2^k<=C(x+1) for any integer C>=max(2,|a_r-m|,|c_r|). For d=1, a_r is divisible by m and the output has residue b_r mod m. If b_r mod m differs from r, a run has length at most one, so the same bound holds. The only needed catalogue-specific condition is this last residue-change property for integer slopes.

Choose a single C at least the maximum of those branch constants and 1+ceil((a_r+|c_r|)/m), uniformly over all r. Then T(x)+1<=C(x+1). Choose an integer nu>=2 with C<=2^(nu-1). Let U(x)=C(x+1). Within a run, including its terminal endpoint,
$$
k<=log_2 U(x),\qquad U(T^j(x))<=C^k U(x)<=U(x)^\nu\quad(0<=j<=k).
$$
Induct on the q maximal residue runs of any finite injective bridge of length L starting at x. If M is its maximum state,
$$
C(M+1)<=U(x)^{\nu^q},\qquad L<=\frac{\nu^q-1}{\nu-1}\log_2 U(x).
$$
In particular a bounded number of residue runs controls the entire height polynomially and duration logarithmically in the starting state. Conversely an excursion of height M requires at least log_nu(log(C(M+1))/log(U(x))) runs whenever the ratio exceeds one. The general catalogue has 90,996 branches across 61 rows, of which 18 are integer-slope branches; all 18 change residue. The shortcut row is not an additional distinct conjecture.

## 2. Near-neutral bridge run obstruction (R-F-H2)
Use the good bridges of the preceding R-F/G analysis: successive future minima x<y in [B,2B], maximum bracket gap D, positive log G, absolute endpoint correction <=D/B. Their log G is <=2D/B. The prior Matveev separation is |log G| >= (1/2)e^(-H)(E L)^(-H), with H,E fixed by the rational branch ratios [1,2]. Therefore
$$
L>=E^{-1}(e^{-H}B/(4D))^{1/H}.
$$
Combine with Theorem 1 and x<=2B:
$$
q>=\log_\nu\left(1+\frac{(\nu-1)E^{-1}(e^{-H}B/(4D))^{1/H}}{\log_2(C(2B+1))}\right).
$$
For arbitrarily large B and D=O(B^gamma), gamma<1, this implies q >= (1-gamma)log B/(H log nu)-O(log log B). Thus no sequence of good close bridges of bounded run count can explain the hypothetical divergent survivor. This assertion neither bounds q above nor produces the required small-gap scales. Large excursions containing increasing numbers of runs and large gaps are not excluded. R-F-H remains OPEN without a new arithmetic upper bound on q or a direct relation between disjoint runs and the record-gap bracket.

## 3. Fixed odd-run count implies effective period cap (R-G-C1)
Use the shortcut map S(x)=x/2 for even x, (3x+1)/2 for odd x. A maximal run of r odd inputs begins at odd x; the identity
$$
x+1=2^r u,\qquad S^r(x)+1=3^r u
$$
holds for a positive odd integer u because the endpoint is even. In particular r<=log_2(x+1) and S^r(x)+1<=(x+1)^alpha where alpha=log_2 3. Even steps decrease x+1. In a primitive cycle with R maximal cyclic odd runs, period p, o odd inputs, minimum A, start at the minimum (which is odd, and starts an odd run). Iteration around the cycle bounds the total odd count:
$$
o<=\frac{\alpha^R-1}{\alpha-1}\log_2(A+1).
$$
Every even step multiplies the state by 1/2 and every odd step has ratio at most 2, so 1<=2^(2o-p) and p<=2o. Both parities must occur. Put S_R=sum_{j=0}^{R-1}(317/200)^j, using the exact check 3^200<2^317. The prior pressure strip gives 0<p log 2-o log 3<R/A by summing the logarithmic odd corrections within each run (the terms are bounded by a geometric series): for run started at x>=A the sum of 1/(3 S^j(x)) is <1/x<=1/A. Matveev separation for the two positive rational generators 1/2 and 3 gives
$$
\tfrac12e^{-H}p^{-H}<=p\log2-o\log3<R/A,\qquad H=6220800000.
$$
Hence A<2R e^H p^H, log(A+1)<=log(4R)+H(1+log p), and, using log 2>1/2 and log(4R)<=4R,
$$
p<=4 S_R[4R+H(1+\log p)].
$$
Define t as the first positive integer with
$$
2^t>4 S_R[4R+H(1+t)],\qquad P_R=2^t-1.
$$
It exists because the exponential dominates the linear function; it can be computed by exact rational arithmetic. The function p/[4R+H(1+log p)] is strictly increasing for p>=1 (differentiate), and log(2^t)<t. Thus p<=P_R. The same upper cap applies if the number of runs is at most R. This is an unconditional ordinary mathematical reduction invoking the established linear-forms theorem, not an independently kernel-checked analytic proof.

## 4. Lattice-strip certificate for all periods at bounded run count
For the known computational cutoff of Barina [3], any competing cycle minimum A>=2^71. The exact log brackets l2,u2,l3,u3 (scale S=10^48) give the necessary outward strip
$$
(p l_2-R S/2^{71})/u_3<=o<=p u_2/l_3.
$$
Use the exact Euclidean floor-sum recurrence from R-F/G [1]. For R=35, P_R=2^65-1=36,893,488,147,419,103,231 and the strip contains zero integer pairs with 1<=p<=P_R. Thus this *particular proof route* excludes competing cycles with at most 35 maximal odd runs, without assuming a period cap. At R=36 the exact count is one outward-strip pair (p,o)=(43497921996957973433,27444133206411171953). This is not a realized cyclic word, proof of integrality, or cycle. Hercher already established no cycles with at most 91 local minima [4]; in the shortcut clock these are maximal odd-run starts. Our result is weaker, an alternative arithmetic certificate and not a new world-record exclusion. The external 2^71 computation is cited, not rerun here. The full exact certificate covers R=1..50.

## 5. General cyclic fixed-point congruence algorithm (R-G-C2)
For a feasible finite residue word w, maintain integers (u,M,y,E) with 0<=u<M, M,E>0 such that all realizing integer starts are x=u+M t and their endpoints y+E t, t integer. Initialize (0,1,0,1). At the next residue r, solve E t=r-y (mod m). Let g=gcd(E,m). If g does not divide r-y no extension is possible. Otherwise v=m/g and choose the unique t0 in [0,v) with (E/g)t0=(r-y)/g mod v (t0=0 for v=1). The new cylinder data are
$$
(u',M',y',E')=(u+Mt_0,Mv,T(y+Et_0),a_r E/g).
$$
This follows by substituting t=t0+v j and using the affine step. The canonical representative and its endpoint may be zero or negative; the affine definitions extend to all integers via Euclidean remainder. For a positive starting state, the catalogue positivity property keeps the whole trajectory positive.

The exact fixed-point condition is
$$
(E-M)t=u-y.
$$
For E!=M there is at most one candidate and it exists precisely when E-M divides u-y and x=u+M(u-y)/(E-M)>0. It realizes the word and returns to itself by construction; a trace determines the primitive period. For E=M the entire cylinder is periodic if y=u, otherwise none. This finite-word decision is necessary and sufficient, including nonunit slopes and neutral words. It does not enumerate all words of unbounded length.

## 6. Shortcut integrality and rotated congruences (R-G-C3)
For shortcut bits e_i in {0,1}, P_0=1,C_0=0 and
$$
P_{i+1}=(1+2e_i)P_i,\qquad C_{i+1}=(1+2e_i)C_i+e_i2^i.
$$
Then 2^p T_w(x)=3^o x+C_p on the word. Let D=2^p-3^o; for a positive cycle with odd steps D>0. As D is odd, D is invertible mod 2^p. The parity word determines precisely one residue class mod 2^p (the cylinder algorithm with odd multipliers). Its congruence is D x=C_p mod 2^p. Thus D divides C_p with C_p>0 is already sufficient for the positive exact fixed point: its quotient has the correct parity class. For the one-step cyclic rotation the constants obey
$$
2 C_{\mathrm{rot}}=(1+2e_0)C_p+e_0 D.
$$
This follows by composing the affine word and its rotation, or formally conjugating the affine branch over the rationals. Since gcd(2,D)=1, integrality of one numerator implies integrality for every cyclic rotation; simultaneous rotated integrality is therefore not an independent additional obstruction in shortcut Collatz. This prevents falsely claiming that checking all rotations yields a stronger sieve. For general maps use the full cylinder recurrence.

## 7. Reproducibility and scope
The standard-library Python program gfg10pr7d5erfhgc.py audits 90,996 branches, 39,040 exact translated cylinders and 35,314 nonfixed constant-residue runs. Every declared catalogue cycle passes its own fixed-point test. The exhaustive binary-word census for lengths 1..19 covers 1,048,574 words. Only the two rotations of the known 1,2 cycle, repeated for even word length, have positive integral fixed points; only p=2 is primitive. A separate regression compares the cylinder algorithm to brute-force enumeration for every word through length four on small-modulus catalogue maps and checks the neutral, empty, and nonintegral cases. The Lean file contains discrete linearization, denominator and fixed-point identities submitted for kernel checking; CI verification must be confirmed independently. Matveev, real logs, the unrestricted conjectures and all computational enumeration are not claimed as Lean kernel proofs.

### Next decisive obligations
- R-F-H3: prove a uniform arithmetic relation between number of runs, record gap and excursion height for arbitrary irregular integer trajectories; exclude simultaneous large-gap and large-height configurations.
- R-G-C4: rule out positive fixed points for every remaining unbounded primitive word, not just every word tested. Find a nonredundant obstruction to denominator divisibility for the surviving lattice counts.
- R-G-C5: formalize complete constructive cylinder recursion, floor-sum and analytic inequalities in Lean. Full convergence requires both divergent-orbit exclusion and unrestricted competing-cycle exclusion.

### References
[1] Manoharan, I. Record Excursions and Cycle Lattice Strips (2026), https://doi.org/10.5281/zenodo.25638745.
[2] Matveev, E. M. An explicit lower bound for a homogeneous rational linear form in logarithms of algebraic numbers II. Izv. Math. 64(6), 1217–1269 (2000), https://doi.org/10.1070/IM2000v064n06ABEH000314.
[3] Barina, D. Improved verification limit for the convergence of the Collatz conjecture. J. Supercomput. 81, 810 (2025), https://doi.org/10.1007/s11227-025-07337-0.
[4] Hercher, C. There are no Collatz-m-cycles with m<=91. https://arxiv.org/abs/2201.00406.
