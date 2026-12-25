# Joint Congruence Certificates, Nonmatching Packing and One-Sided Cycle Confinement
**GFG-10P-R7-S7-L-M-A | Pointwise arithmetic plateau exclusion beyond matching factors**

Ilakkuvaselvi Manoharan (research project owner) • AI-assisted working preprint • 25 December 2026 • Not peer reviewed

## Abstract
We develop exact simultaneous congruence certificates for positive-integer residue-affine maps, incorporating the branch constraints that are essential for non-unit multipliers. We prove that these rows describe precisely one nested cylinder or the empty set, and therefore cannot alone supply an independent contradiction to a stabilized representative. A nonmatching finite-state packing certificate uses distinct suffix cylinders and affine intervals instead of repeated blocks. An independent pressure-tail argument excludes complete affine-offset cancellation on positive injective supercritical orbits. Finally, we prove an all-period confinement theorem for cycles whose slopes lie entirely on one side of unity. Exact enumeration of the certified intervals for 60 reconstructed maps and the additional Collatz shortcut clock finds eight designated cycles in the nonexpanding family and no competing cycles in either family. The universal plateau exclusion and mixed-slope cycle exclusion remain open.

## 1. Arithmetic setup and scope
Let m ≥ 2, integer a_r > 0, and integer b_r. On positive integers suppose T(mq+r)=a_r q+b_r maps positive integers to positive integers, with 0 ≤ r < m. We take a designated positive cycle C as given. For a word w=(r_0,…,r_(L−1)), set A_0=D_0=1, B_0=0, and:
    D_j=m^j; F_j(n)=A_j n+B_j.
    A_(j+1)=a_(r_j) A_j;
    B_(j+1)=a_(r_j) B_j+(m b_(r_j)−a_(r_j) r_j)D_j.
    x_j=F_j(n)/D_j on a realized itinerary.

A fixed positive seed surviving outside C without descent is precisely the obstruction of interest. A divergent injective survivor is a special case. Earlier GFG-10P-R6 derives positive asymptotic affine correction from orbit sparsity; S7-L established exact mixed-radix cylinders; S7-L-M assessed their matching-factor slope barrier. This note is an extension and reformulation, not a proof of the entire conjecture.

## 2. M-A1 and M-A4: simultaneous arithmetic rows
**Theorem 1 (exact joint certificate).** A seed realizes w if and only if the following branch rows all hold:
    A_j n ≡ D_j r_j−B_j (mod mD_j),  0 ≤ j<L.

Proof. At j=0 the row identifies the correct residue. Inductively it gives F_j(n)/D_j an integer of residue r_j, permitting the affine recurrence for the next true iterate. Necessity follows from actual branch selection. This works for non-unit multipliers.

For a row A n ≡ E (mod Q), g=gcd(A,Q) must divide E. Otherwise the row is impossible. If it divides E, invert A/g modulo Q/g to obtain a single reduced class r modulo H=Q/g (with the unique class modulo 1 interpreted as zero). Two classes (r,H),(s,K) intersect exactly when gcd(H,K) divides s−r. In that case the generalized CRT yields one class modulo lcm(H,K). Repeated merging creates a complete, checkable finite certificate. If compatible, the joint class is exactly the mixed-radix cylinder, and its modulus is
    H_L=lcm_(0≤j<L) [m^(j+1)/gcd(A_j,m^(j+1))].
The smallest positive representative is r_L if r_L>0 and H_L otherwise. Thus a proposed seed bound U is excluded if this representative exceeds U or a row is incompatible. Pairwise divisibility, the generalized CRT and the displayed modulus prove that merely adding all rows introduces no independent freedom beyond the nested class.

**Theorem 2 (unit vs non-unit).** If gcd(a_r,m)=1 for every branch used in w, the condition F_L(n) ≡ 0 (mod D_L) alone implies all branch rows. Indeed F_(j+1)=a_(r_j)(F_j−r_j D_j)+b_(r_j)D_(j+1). Divisibility by D_(j+1) lets us cancel the unit a_(r_j), giving the branch row and divisibility by D_j; descend inductively. Conversely branch rows imply every endpoint is integral. In non-unit cases even all endpoint-integrality rows can be insufficient. For ordinary Collatz, the odd branch a_1=6,b_1=4,m=2 has F_1(n)=6n+2, divisible by 2 for every integer, but realization requires n odd.

**Audit.** Independent generalized CRT and mixed-radix implementations agree on 4,880 generated words (80 per clock). The test deliberately mutates half the words. There are 47 unit and 14 non-unit clocks; 595 tested cases have endpoint-integrality classes strictly different from branch classes; 235 words are incompatible. These are regression counts, not statistical convergence estimates.

## 3. M-A2: complete offset cancellation cannot occur
Write P_j=A_j/D_j, c_r=b_r−a_r r/m, and let C_0=max |c_r|. Then
    x_j=P_j(n+S_j),  S_j=Σ_(0≤t<j) c_(r_t)/P_(t+1).
Assume liminf_(j→∞) log(P_j)/j>0 and a realized positive injective infinite orbit. Absolute convergence yields S_inf. If n+S_inf<0 then eventually x_j<0, impossible. We now give a direct proof excluding equality, without long matching factors, orbit sparsity or probability.

Choose ρ>1 with log ρ below the positive lower pressure. The sequence P_j/ρ^j tends to infinity. For every index N, there exists an index k≥N at which this sequence attains its minimum on the tail from N. For all t≥0, P_(k+t)≥P_k ρ^t. If n+S_inf=0, then
    x_k=−P_k Σ_(t≥0) c_(r_(k+t))/P_(k+t+1),
    |x_k| ≤ C_0 Σ_(t≥0) ρ^(−t−1)=C_0/(ρ−1).
Since the tail-minimizing indices are unbounded, a positive integer orbit must revisit a finite set infinitely often. This contradicts injectivity. Consequently n+S_inf>0, and x_j/P_j tends to this positive limit. This gives an independent supercritical proof of a conclusion already obtained more generally in GFG-10P-R6 using orbit sparsity. It does not rule out the positive-correction case.

At any certified tail minimum the remaining offset correction lies in the explicit interval of radius C_0/((ρ−1)P_k) about S_k. A finite horizon with the same relative product lower bounds gives the analogous geometric partial-sum envelope, but cannot alone establish a future infinite tail minimum. We distinguish the analytic infinite hypothesis from computable prefix checks.

## 4. M-A3: a nonmatching packing certificate
**Theorem 3 (heterogeneous suffix-cell packing).** Fix a candidate word of length L and a positive seed bound U. Select distinct time indices I⊆{0,…,L}. For i∈I compute from the suffix w[i:L] its exact residue class (r_i,H_i), and let
    l_i=max(1,ceil((A_i+B_i)/D_i)),
    h_i=floor((A_i U+B_i)/D_i),
    E_i=[l_i,h_i] ∩ (r_i+H_i Z).
If the suffix has no compatible class then E_i is empty. For a positive seed n≤U realizing w, x_i∈E_i, since A_i>0 and the remaining word is realized. An injective orbit requires distinct representatives in these cells. In particular, for any subset J of selected indices, if
    | ∪_(i∈J) E_i | < |J|,
no such positive injective trajectory exists. This is the necessary Hall capacity inequality. The proof only needs injectivity, not any repeated word or density assumption.

Each intersection of cells is a single class (or empty) in the intersection interval; generalized CRT gives its class, then
    count([l,h]∩(r+H Z))=floor((h−r)/H)−floor((l−1−r)/H)
for l≤h. Inclusion-exclusion computes exact union capacity for any finite J. Its exponential cost in |J| is explicit; small witness sets are intended. A certificate can be checked with integer arithmetic alone. It excludes an entire seed interval, not just a selected simulation, and can incorporate tighter affine envelopes from earlier prefixes.

Example (not an aperiodic witness): in the ternary seven-cycle take U=4, w=(1,2,2,0,2,1,0,1), and I=(0,1,7). The full prefix class permits seed 4. The corresponding unequal suffix classes and cells are:
    i=0: [1,4] ∩ (4+6561 Z) = {4}
    i=1: [4,8] ∩ (8+2187 Z) = {8}
    i=7: [3,4] ∩ (1+3 Z) = {4}
There are three indices but only two integers in the union. Thus this word is incompatible with injectivity for any seed ≤4, even though CRT alone admits 4. The word comes from the designated finite cycle, and demonstrates only the finite packing mechanism.

**Missing universal step.** We cannot prove that every hypothetical positive stabilized canonical representative with supercritical injective itinerary has a violating finite suffix-cell collection, a failing CRT row, or a pressure-tail obstruction. Indeed all CRT rows are satisfiable by the hypothetical seed by definition. A violation needs independent global structure. The new certificate is sufficient, not established to be complete for detecting the infinite obstruction.

## 5. M-A5: a complete exclusion for one-sided competing cycles
**Theorem 4 (all-period maximum confinement).** Suppose a finite set of allowed b-step words along one slope side has affine maps x↦(A x+B)/D. For the nonexpanding side suppose each such block has A<D. Every cycle using only slopes a_r/m≤1 has maximum M with
    M ≤ max(0,max_blocks B/(D−A)).
Choose a predecessor b steps before a maximum on the cycle. It is ≤M, so DM=A y+B≤AM+B. Rearrange. This remains valid if b exceeds the cycle period.

For the noncontracting side suppose all allowed blocks have A>D. Starting at a maximum and taking b steps gives Dy=AM+B≤DM. Thus
    M ≤ max(0,max_blocks (−B)/(A−D)).
Again the period is irrelevant. Empty block sets prohibit such cycles. If neutral branches cannot occur consecutively, take b=2 when any neutral branch exists, otherwise b=1. For a neutral branch a_r=m the successor residue is b_r mod m, so this condition can be verified directly. The finite residue overgraph allows r→s exactly when gcd(a_r,m) divides s−b_r. Using an overgraph only makes the bounds conservative.

For all 61 clocks the neutral condition holds. Exact rational block maxima and floor bounds yield total finite search intervals of 45,576 states on the nonexpanding side (largest bound 29,524) and 81 states on the noncontracting side (largest bound 32). The enumeration checks the restricted functional graph in each proved interval. Eight target cycles occur on the nonexpanding side, none on the noncontracting side. No competing cycles occur on either side. Since the bounds follow from the maximum argument, this is an arbitrary-period conclusion for these families, not a search over a guessed seed or period cutoff.

**Corollary, for these reconstructed definitions.** Every competing positive cycle must include at least one strictly expanding and one strictly contracting branch. This does not exclude mixed-slope cycles, and neither the unrestricted cycle problem nor the original convergence conjectures are solved.

## 6. Reproducibility, formalization, and research status
The accompanying packet contains the reconstructed catalogue (59 additional maps plus ordinary Collatz, and the shortcut clock), independent CRT and packing implementation, exact rational cycle bounds and witnesses, six Python regression tests, Lean source for finite algebraic kernels and a checksum manifest. Python tests pass. Lean source is provided for checking; no Lean compilation claim is made until CI succeeds. The infinite pressure-tail proof, generalized CRT and full catalogue enumeration are ordinary mathematical proofs and executable evidence, not wholly Lean-formalized. The finite capacity contradiction lemma checks the concluding inequality, not Hall's theorem itself.

M-A1 exact joint-prefix CRT certificates: established. M-A2 complete offset cancellation exclusion under strict positive lower pressure: established (alternate argument to R6). M-A3 heterogeneous suffix-cell certificate: established as a sufficient finite obstruction; universal discharge remains open. M-A4 non-unit branch constraints: established with catalogue checks. M-A5 arbitrary-period one-sided competing cycles excluded; mixed-slope cycles open. M-A6 finite Lean kernel drafted; full analytical formalization open.

## 7. Next decisive conjecture — GFG-10P-R7-S7-L-M-A-H
**Universal Heterogeneous Suffix-Cell Capacity Violation Conjecture (candidate sufficient criterion).** For every hypothetical supercritical injective survivor word whose positive canonical representative stabilizes at n, show there exists a finite L and distinct indices J such that the union capacity of exact suffix cells, at U=n, is strictly smaller than |J| (or derive another independent contradiction). This sufficient conjecture demands a new structural theorem: by construction an actual positive injective realization automatically satisfies every Hall capacity inequality. It is a proposed obstruction, not a proved claim or independent resolution. The logically separate mixed-slope competing-cycle exclusion also remains open.

## References
[1] Manoharan, I., LemmaPilot/FractalDynamicsAtlas, Generalized Functional Graph Convergence Framework; GFG-10P-R6, global orbit sparsity and convergent affine correction; GFG-10P-R7-S7-L, exact lift cylinders; GFG-10P-R7-S7-L-M, exponential slope and matching-factor barrier (working research notes, 25 December 2026).
[2] Hall, P., On Representatives of Subsets, Journal of the London Mathematical Society 10 (1935), 26–30. The argument here uses only the elementary necessary cardinality condition.
