# Arithmetic Run–Excursion Compatibility
## GFG-10P-R7-D5E-R-AR: two-ended residue packing and record-gap pressure
Ilakkuvaselvi Manoharan · 25 December 2026 · Research preprint

### Abstract
We establish a deterministic arithmetic relation between run counts, excursion height, duration, and successive future-record gaps for arbitrary injective positive-integer trajectories of residue-affine maps with a checked integer-slope residue-change property. Both endpoints of each constant-residue run carry coprime-power divisibility, giving a layer-by-layer duration bound. The exact per-run correction to logarithmic pressure then yields a gap–height–run inequality using Matveev separation. For shortcut Collatz, sharper positive endpoint corrections and rational lattice counting give exact restricted exclusion frontiers up to scale 10^30+1. No stochastic itinerary, periodic template, or adaptive packing hypothesis is required for these results. Universal divergence and competing-cycle exclusion remain open.

## 1. Setup and scope
Let T(mq+r)=a_r q+b_r, m>=2, a_r>0, 0<=r<m, with T preserving positive integers. Define c_r=m b_r-a_r r and L_r(x)=(a_r-m)x+c_r. A run of length k consists of k consecutive inputs of one residue r and its terminal endpoint. Consider a finite injective trajectory of L steps with every state in [B,M], B>=1. Write q_r for its number of maximal runs of residue r and q=sum q_r. Assume that whenever m divides a_r the output residue b_r mod m differs from r. The prior catalogue audit checked this condition on all 90,996 branches of the 60 reconstructed maps plus shortcut; no claim about arbitrary maps violating it is made.

## 2. Two-ended divisibility and exact layer packing (AR-A)
Write a_r/m=A/d in lowest terms. For a run from x to y of length k, affine linearization gives
$$
d^k L_r(y)=A^k L_r(x),\qquad d^k\mid L_r(x),\quad A^k\mid L_r(y).
$$
Proof: m L_r(T(x))=a_r L_r(x), by expansion, so iteration and cancellation prove the first identity. Coprimality proves the divisibilities. If either linearized coordinate vanishes, the input is a fixed point, contradicting injectivity. For d>=2 we have a_r≠m, so L_r is injective.

Let I_r=[l_r,h_r] be the ordered interval with endpoints L_r(B),L_r(M). For positive integer v the number of nonzero multiples of v in I_r is
$$
J(I_r,v)=\lfloor h_r/v\rfloor-\lceil l_r/v\rceil+1-\mathbf1_{l_r\le0\le h_r}.
$$
Let N_(r,k) count residue-r runs of length at least k. Their starting states are distinct, and their kth endpoints are distinct, because the entire trajectory is injective. Apply the preceding divisibilities to their length-k prefixes. Therefore
$$
N_{r,k}\le \min\{q_r,J(I_r,d^k),J(I_r,A^k)\}.
$$
Once max(A,d)^k exceeds max(|l_r|,|h_r|), the cap is zero. Integer-slope branches have length at most one by the stated residue-change property. The layer-cake identity counts every input exactly once per its run length:
$$
L=\sum_r\sum_{k\ge1}N_{r,k}\le U(B,M,\mathbf q).
$$
Here U is the sum of the displayed finite caps, with q_r for each integer-slope branch. This is a pointwise deterministic bound, not a mean-density bound. For C>=max_r(2,|a_r-m|,|c_r|), it also implies L<=q log_2(C(M+1)). Indeed d>=2 implies 2^k<=|L_r(x)|<=C(M+1). A useful alternative for d>=2, b=max(A,d), and any nonnegative integer h is sum_k N_(r,k)<=q_r h+floor(2 C(M+1)/(b^h(b-1))), by summing the geometric bound on nonzero multiples for k>h.

## 3. Exact pressure correction and gap compatibility (AR-B)
Consider a bridge whose start B is its least state and whose endpoint y=B+D exceeds it. For a nonneutral branch λ=a_r/m≠1 let s=c_r/(a_r-m). If B>=max(1,2|s|), the identity
$$
y_r+s=\lambda^k(x_r+s)
$$
holds within each run, from x_r to y_r. Consequently its log endpoint correction equals
$$
\epsilon_r=\log(y_r/x_r)-k\log\lambda=\log(1+s/x_r)-\log(1+s/y_r).
$$
The derivative of log(1+s t) has magnitude at most 2|s| for t between 1/M and 1/B, so |epsilon_r|<=2|s|(1/B-1/M). For a neutral branch, which has length one, the mean-value theorem gives |log(y_r/x_r)|<=|c_r|/(mB). Choose J0>=max(1, max_non-neutral 2|s|, max_neutral |c_r|/m) and B above all the required shift thresholds. If G is the product of the L branch slopes, telescoping now gives |log(y/B)-log G|<=J0 q/B. Since log(1+D/B)<=D/B,
$$
|\log G|\le (D+J_0q)/B.
$$
For G≠1, represent the slopes by fixed positive rational generators, with integer exponents bounded by E L. The explicit real-logarithm separation from [1,2] gives |log G|>= (1/2)e^(-H)(EL)^(-H), where H is a conservative positive integer depending only on the generators. Combining the two inequalities and the exact layer cap proves the claimed compatibility:
$$
\boxed{(D+J_0q)[E U(B,M,\mathbf q)]^H\ge \tfrac12e^{-H}B.}
$$
All successive true future minima of a hypothetical injective positive-integer orbit are covered: such an orbit tends to infinity, every tail has a unique least state, and a bridge between successive future minima has interior states above its endpoint. The same result holds for any finite injective bridge with the stated endpoints, whether or not it comes from infinite future minima. In the neutral case G=1 the separate inequality is D/(B+D)<=J0 q/B, since log(1+D/B)>=D/(B+D).

Corollary. On any sequence of nonneutral bridges with B tending to infinity, M=O(B^κ), q=O(B^ρ), D=O(B^γ), with κ finite and ρ,γ>=0, necessarily max(ρ,γ)+Hρ>=1. Otherwise the upper bound on the left is O(B^(max(ρ,γ)+Hρ)(log B)^H)=o(B), contradicting AR-B. This excludes a joint small-run, small-gap, polynomial-height regime. H is enormous (6,220,800,000 for shortcut), so this asymptotic restriction is not a practical global divergence theorem. It improves the earlier qualitative logarithmic run requirement in that regime.

## 4. Shortcut Collatz: sharply bounded odd and even layers (AR-C)
Use S(x)=x/2 for even x and (3x+1)/2 for odd x. At a true future minimum x, x must be odd, since the next state cannot be smaller; the same is true of the next record y. Consider a multi-step bridge with odd endpoints x=B and y=B+D and all interior states greater than y. Its first input is odd, its last even, and there are R odd and R even runs. In a length-k odd prefix starting at z and ending at h,
$$
z+1=2^k u,\qquad h+1=3^k u,
$$
where u is a positive integer. Distinct run starts force distinct u. Thus its kth layer count is at most
$$
\min\{R,[\lfloor(M+1)/3^k\rfloor-\lceil(B+1)/2^k\rceil+1]_+\}.
$$
An even run of length at least k terminates at a distinct odd v>=B with 2^k v<=M. Its kth layer count is at most
$$
\min\{R,[\lfloor(\lfloor M/2^k\rfloor+1)/2\rfloor-\lfloor B/2\rfloor]_+\}.
$$
Sum these caps over k>=1 to obtain O,V, respectively; o<=O, p-o<=V and p<=P=O+V, where o is odd-step count and p total steps. For odd runs, the exact shift s=1 yields a strictly positive correction less than 1/z, while even runs have correction zero. Therefore with Delta=p log 2-o log 3,
$$
-D/B\le\Delta=\epsilon-\log(y/B)\le R/B.
$$
This uses every run, without alignment or periodicity assumptions.

## 5. Certified finite exclusion (AR-D)
For an imposed gap upper bound D, use rigorous scaled rational brackets l_j/S<=log j<=u_j/S (S=10^48; series and rational tail bounds in the prior code). Each possible lattice pair (p,o) then satisfies
$$
(p l_2-RS/B)/u_3\le o\le(p u_2+DS/B)/l_3,\qquad 1\le p\le P.
$$
The implementation counts all integer pairs in this outward interval using exact rational Euclidean floor sums, deliberately overcounting by not requiring all parity or residue conditions. A count of zero is an exclusion certificate. Since P and the strip width are nondecreasing in R, binary search finds the largest excluded R for any fixed B,D,M. For D=floor(sqrt B), M=B^2, the following independently reproducible zero-count certificates result:

```text
B                        Max excluded R       Period cap P
1,000,001                25                   1,039
1,000,000,000,001        64,507               5,137,174
10^18+1                  40,112,082           4,768,610,404
2^71+1                   659,272,311          93,328,606,383
10^30+1                  3,856,574,071,052    766,512,153,894,504
```

Each row concerns bridges starting at exactly the given B, with height bounded by M and gap bounded by D; it is not an exclusion of all B in an interval. The first unexcluded R has at least one lattice pair but is not a realized trajectory. A one-step bridge at these scales has gap (B+1)/2>D and is excluded directly. All displayed B are odd, as required for true shortcut future minima. The evidence also records matching even-scale parameter benchmarks; no true future minimum can be even. The same algorithm applies to arbitrary odd B.

## 6. Reproducibility and formalization
The Python standard-library audit checks 3,904 injective prefixes, 27,826 finite suffix-minimum bridges, 120,222 total counted runs and 30 qualifying shortcut bridges. Finite suffix minima are not asserted to be true infinite future minima. Five regression tests pass, including direct brute counts of interval multiples, odd/even layers, rational strips, frontier monotonic boundary checks and all catalogue rows. Run from experiments: python -m unittest test_gfg10pr7d5erar -v; python gfg10pr7d5erar.py. The attached evidence JSON gives exact integer outputs. Lean source GFG10PR7D5ERAR.lean contains the discrete two-ended divisibility, height, odd-run divisibility, layer-sum monotonicity and signed strip transfer lemmas. The real logarithms, counting audit, catalogue condition and Matveev separation are not claimed as Lean-verified; check the separate kernel receipt for CI status.

## 7. Remaining obligations
AR-A through AR-D are proved arithmetic reductions or finite checked exclusions, with explicitly stated domains. AR-E remains open: force every hypothetical divergent orbit to have arbitrarily large actual consecutive future-record bridges whose gap, height and run count jointly violate the compatibility inequality or the exact strip. The inequality permits large-gap, large-height, high-run excursions; exclusion of these possibilities is not established. The neutral-slope branch case has its own inequality but is not globally eliminated. Unrestricted competing-cycle exclusion and full analytical Lean formalization remain open. Nothing here proves Collatz or universal convergence of the 60 maps.

References:
[1] E. M. Matveev, An explicit lower bound for a homogeneous rational linear form in the logarithms of algebraic numbers II, Izv. Math. 64 (2000), 1217–1269, https://doi.org/10.1070/IM2000v064n06ABEH000314.
[2] Ilakkuvaselvi Manoharan, Arithmetic near-neutrality, record excursions and prior pressure bounds, https://doi.org/10.5281/zenodo.25638745.
[3] Ilakkuvaselvi Manoharan, Arithmetic residue-run height bounds and cyclic fixed-point congruences, https://doi.org/10.5281/zenodo.25641762.
