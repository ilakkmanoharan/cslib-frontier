# GFG-10P-R7-D5E: Uniform orbit compression and near-neutral cycle pressure

Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416), LemmaPilot / FractalDynamicsAtlas, 25 December 2026 CT. AI-assisted research, not peer reviewed. **D5E universal packing violation and unrestricted competing-cycle exclusion remain open.** This note supplies two partial results: a uniform compression theorem for orbit tails and cycles, and an enlarged exact finite competing-cycle exclusion certificate.

## 1. Hypotheses and notation

Use a positive-preserving residue-affine map T(mq+r)=a_r q+b_r, a_r>0, m>=2. Write lambda_r=a_r/m and d_r=(m b_r-a_r r)/a_r. For state x in residue r, T(x)=lambda_r x(1+d_r/x). Let C=max_r |d_r|. Let G_w be the product of lambda_r over a realized residue word w. The previous R7-D and D5B statements supply a certified normalized adaptive packing bound for a block length b, moment q>=1, and rational exponents 0<sigma<s<1:
$$
\#\{x\in I:G_{w_x}\ge g\}\le K_0N^{1-s} g^{-1/q},
\qquad K_0=m^b.
$$
Here I is any interval of N>=2 consecutive positive integers, w_x is the first block-boundary prefix whose exact cylinder modulus is at least N, and starts are distinct. We use the conservative enlargement m^b of the previous constant. Its stop length t_x satisfies 1<=t_x<=H_N<=D log N. Set k=ceil(1/(1-rho)) for the R7-D contraction constant rho; the D5A horizon 2bk ceil(log_2 N) gives D=8bk. For unit coefficients, gcd(a_r,m)=1 for every r, the modulus is exactly m^t, so t_x<=log_m N+b and D=2(b+1) suffices. All analytical claims using this premise are conditional on the R7-D certificate, which was computed for the reconstructed catalogue and shortcut Collatz; no independent proof of the complete operator is asserted here.

## 2. Uniform tail and cycle compression theorem (D5E-U)

Choose 0<eta<1 with eta<qs and beta=1-s+eta/q, so 0<beta<1. Set A0=max(1,ceil(2C),ceil(2CD/eta)). Consider either the set S of states of an entire primitive positive cycle, or the states of a forward injective tail, all at least A>=A0. Define V(N)=|S intersect [1,N]|. We prove bounds with constants depending only on the map and chosen parameters, not the seed, period, or tail.

Split starts x<=N by adaptive gain. At most K0 N^beta starts have G_w>=N^(-eta), by Section 1. For each remaining start, the endpoint y belongs to S. Because all intermediate states are at least A,
$$
y\le x G_w(1+C/A)^{H_N}<N^{1-\eta/2}.
$$
Indeed (1+C/A)^H_N<=exp(C D log N/A)<=N^(eta/2). At any fixed stopping length t, the map x -> T^t(x) is injective on S: on the cycle it is a cyclic permutation; on an injective forward trajectory it shifts distinct time indices. There are at most H_N lengths. Thus
$$
V(N)\le K_0 N^\beta+H_N V(\lfloor N^{1-\eta/2}\rfloor).
$$
This includes cycles, even when a stopping window wraps around the cycle. It uses only the finite local correction estimate, not the previous seed-dependent global correction assumption.

For an explicit constant, put u=beta eta/2>0, N0=max(2,ceil((4D/u)^(2/u))) and K=max(2K0,N0^(1-beta)). For N>=N0, log N <= (2/u) N^(u/2), hence H_N N^(-u)<=1/2. For N<=N0, V(N)<=N<=K N^beta. For N>N0, the recurrence endpoint is strictly smaller than N, and strong induction gives V(N)<=K0 N^beta+(K/2)N^beta<=K N^beta. Therefore
$$
\boxed{V(N)\le K N^\beta.}
$$
These constants are deliberately conservative and may be too large for useful numerical cycle testing. For the exact parameter audit choose eta=min(1/2,qs/2). The 60 reconstructed systems have minimum decay exponent delta=1-beta about 0.00215864456; shortcut Collatz has delta about 0.02500543650 and A0=54. Arbitrarily smaller eta makes beta approach 1-s, at the cost of larger uniform constants.

## 3. Uniform reciprocal budget and cycle-pressure theorem (D5E-C)

Divide S into disjoint dyadic intervals [2^j A,2^(j+1) A). The number in each is at most K(2^(j+1)A)^beta and each reciprocal is at most 1/(2^j A). Summing the geometric series gives
$$
\sum_{x\in S}\frac1x\le K_1 A^{-\delta},
\qquad K_1=\frac{K2^\beta}{1-2^{-\delta}},\quad \delta=1-\beta>0.
$$
The sum includes one copy of each distinct cycle state. For a forward tail (any length), or a cycle segment of length at most its primitive period, the input states are distinct. Since |d_r|/x<=1/2, the elementary bound |log(1+v)|<=2|v| for |v|<=1/2 applies. Telescoping the exact equation for T yields
$$
\left|\log\frac{x_t}{x_0}-\log G_w\right|\le 2C K_1 A^{-\delta}.
$$
This is uniform over all starting phases and lengths within a primitive cycle, and over all finite windows in an injective tail constrained above A. In particular, for a primitive cycle of length p and minimum A>=A0, x_p=x_0 and
$$
\boxed{\left|\log\frac{\prod_{i=0}^{p-1}a_{r_i}}{m^p}\right|\le 2C K_1 A^{-\delta}.}
$$
Any hypothetical sequence of competing cycles with minima tending to infinity must have total log-pressure tending to zero, not merely average pressure tending to zero. If a cycle family has total absolute pressure at least a fixed epsilon>0, its minima are bounded by max(A0,(2C K1/epsilon)^(1/delta)). An exhaustive finite descent scan through that bound would exclude that family. For the 39 certified catalogue maps with unit coefficients and nonnegative d_r, G_w cannot equal 1 (the numerator is coprime to m), and the corrections are at least 1; hence G_w<1. For shortcut Collatz the sharper one-sided identity gives 0<p log 2-o log 3<=K1 A^(-delta)/3, where o is its odd count. The constant is independent of p. These restrictions still permit multiplicative products approaching neutrality, as 3^o/2^p can do.

## 4. Exact competing-cycle cutoff and finite Collatz period exclusion

A C++ rank-exit audit scans all positive seeds through 10,000,000 for each of the 60 reconstructed maps. At every seed n it checks, with overflow-guarded unsigned 128-bit exact arithmetic, that a finite orbit reaches a positive state smaller than n or the declared cycle. The declared cycle is separately checked for distinctness and closure. Strong induction on n establishes eventual target entry for the entire verified interval. The first failure would truncate the prefix. Results: 600,000,000 certified seed-map pairs, 2,244,677,342 actual update steps, zero failures; maximum discharge length 9,842. Consequently any competing cycle in those maps has minimum greater than 10,000,000.

A separate overflow-guarded shortcut Collatz scan covers 300,000,000 positive starts, 1,047,787,477 updates, maximum discharge length 395 and maximum visited state 3,202,398,580,560,632. It verifies descent to a smaller positive integer for every n>1 in that range, with seed 1 as the target base. Transfer to the usual clock is by deleting the intermediate even state immediately after an odd ordinary step.

For a competing primitive shortcut cycle of period p with o odd inputs and minimum A, no input is divisible by 3 after the first odd update. All odd inputs are distinct, coprime to six, and can be sorted into pairs with the j-th pair at least A+6j. The previous CM9 proof (Phase III) compares each pair of factors 1+1/(3x) using 9 log product <=6/(A+6j)<=log((A+6j+3)/(A+6j-3)). By telescoping, using x_p=A and q0=ceil(o/2),
$$
A\le 3+\left\lfloor\frac{6q_0\,3^{9o}}{2^{9p}-3^{9o}}\right\rfloor,\qquad 3^o<2^p.
$$
For fixed p the RHS increases with o; the maximum admissible o is found by exact integer powers. The replay for every p<=30,000 has maximum RHS 285,812,507 (p=24,727, o=15,601); the verified 300M seed bound exceeds it. Thus every competing primitive shortcut cycle of period at most 30,000 is excluded. This is an internal self-contained finite certificate, not a claim of improvement on the best published Collatz cycle bounds. Cycle periods here are shortcut steps; the 60-map result uses each declared clock.

## 5. What remains unproved and next tests

D5E requires a pointwise, arithmetic lower bound on the number of distinct realized starts having compatible scale, depth and pressure, large enough to contradict the adaptive packing upper bound. Uniform compression is still an upper bound. A very sparse integer trajectory could obey it; no such hypothetical trajectory is established, and no proof of its nonexistence follows. The cycle theorem controls total pressure but a sequence of near-neutral multiplicative products can have arbitrarily small nonzero pressure; it is not a universal cycle exclusion. D5E, unrestricted cycle exclusion, and the full analytical Lean formalization remain OPEN.

Next: (1) find an arithmetic lower packing bound for an individual escaping trajectory with large tail minimum; (2) strengthen cycle constraints with joint residue and pressure restrictions that exclude near-neutral products or force smaller states; (3) optimize constants and formalize the adaptive frontier, strong-induction recurrence and real-analysis reciprocal estimates. No assertion about a universal geometric shape follows.

## 6. Reproduction and proof status

From experiments, run python3 gfg10pr7d5e.py and compare gfg10pr7d5e_evidence.json; python3 -m unittest -v test_gfg10pr7d5e.py. Export the catalogue with python3 gfg10pr7d5e.py --rules, compile gfg10pr7d5e_cutoff.cpp and gfg10pr7d5e_shortcut.cpp with C++17 and -O3, and replay each executable at its stated bound. Run python3 gfg10pr7d5e_cycle_bounds.py --period-cap 30000 --verified-bound 300000000 and compare the JSON. The C++ audit and CM9 are externally verifiable arithmetic, not Lean kernel certificates. GFG10PR7D5E.lean provides discrete induction, periodic shift injectivity and cycle-minimum exclusion interfaces; their kernel status is determined by CI, not inferred from the source. The analytical theorem is an ordinary mathematical argument conditional on R7-D's premise.

References: GFG10PR7D.md, GFG10PR7D5.md, Phase III CM9, and the research PR https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40. Prior preprint DOI: https://doi.org/10.5281/zenodo.25631400.
