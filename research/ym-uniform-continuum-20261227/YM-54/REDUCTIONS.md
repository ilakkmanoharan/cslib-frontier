# Mathematical reductions

## 1. Continuum objective and countable core

Choose a countable rational complex linear test core $\mathcal D$ dense in Schwartz space on $\mathbb R^4$, closed under the specified reflection and a countable dense translation/rotation subgroup (one can take the rational linear span of the countable orbit of a countable dense set). For each field type $\alpha$ in a countable family of gauge-invariant local curvature polynomials, let $O_{a,V}^\alpha(f)$ be a proposed renormalized lattice observable for $f\in\mathcal D$; assume consistent linearity. For all ordered field words and test tuples define the Euclidean correlations $S_{a,V}^{(k)}$. The scaling and subtraction factors are part of the missing construction; arbitrary observables do not identify Yang-Mills.

## 2. Conditional diagonal compactness (54-C)

Take an admissible ordered-limit sequence $(a_n,V_n)$, or perform the following extraction at fixed physical volume followed by a second compatible increasing-volume extraction. Assume for every $k$ and field tuple there are constants $C_k,N_k$, uniform along the sequence, with
$$|S_n^{(k)}(f_1,\ldots,f_k)|\le C_k\prod_{j=1}^k p_{N_k}(f_j),$$
where $p_N(f)=\max_{|\alpha|,|\beta|\le N}\sup_x|x^\alpha\partial^\beta f(x)|$ is an increasing Schwartz seminorm (one may include the sup norm). A uniform polynomial seminorm bound on the full Schwartz test space of $k$ variables is an alternative.

**Theorem.** A subsequence converges on every field word and test tuple in the countable core. The limits extend uniquely as continuous multilinear functionals, with the same bound, to all Schwartz tests; under the usual Schwartz kernel theorem they define tempered distributions on product space.

**Proof.** Enumerate all finitely many test arguments and field types per word as a single countable list of scalar sequences. Each is bounded, so repeated subsequence extraction gives convergence for each entry; select the diagonal subsequence. Linearity relations hold along the sequence and hence in the limit. Extend the rational complex linear maps by continuity to complex multilinear functionals: differences of tuples telescope into at most $k$ terms each involving one small seminorm difference and bounded other factors. This proves Cauchy convergence, independence of approximants, and the same bound. A continuous multilinear functional on Schwartz factors has a distributional kernel by the Schwartz kernel theorem. This is a subsequence existence statement, not uniqueness or full scaling convergence.

## 3. Reflection positivity and symmetry (54-R)

For finite combinations of positive-time words $F_i$ whose lattice approximants obey reflection positivity, suppose each entry $M_{n,ij}=\langle\Theta F_{n,i} F_{n,j}\rangle_n$ is among the convergent correlation functionals. For any fixed finite complex vector $c$,
$$\sum_{ij}\bar c_i M_{ij}c_j=\lim_n\sum_{ij}\bar c_i M_{n,ij}c_j\ge0.$$
Thus the limiting forms are positive on the tested algebra. Reflection of supported test functions, lattice interpolation and positive-time support must actually be compatible; the limit identity does not grant these conditions automatically. If translated/rotated and permuted words have discrepancies tending to zero for a dense subgroup and the limiting distributions are continuous under the actions, invariance and permutation symmetry extend to the full group. Exact hypercubic symmetry alone is not enough for full Euclidean covariance. A genuine ordered infinite-volume limit further requires compatibility and bounds independent of volume.

## 4. Nontriviality and finite-energy witness (54-N)

For centered finite-cutoff unit-normalized or uniformly bounded vectors $v_n$ in the physical Hilbert spaces, let $H_n\ge0$ be their positive transfer Hamiltonians. Assume $\|v_n\|^2\to q>0$ and normalized or unnormalized quadratic forms converge at some $t>0$, with
$$\liminf_n\langle v_n,e^{-tH_n}v_n\rangle\ge r>0.$$
If a compatible strongly continuous continuum semigroup already exists on a reconstructed limit vector, the limiting vector has norm squared $q$ and autocorrelation at least $r$, hence is nonzero and has nonzero finite-energy spectral mass. Indeed, with spectral measure $\mu$ of total $q$, for any $R$ with $q e^{-tR}<r$, $\mu([0,R])\ge r-q e^{-tR}>0$. A sufficient uniform finite-energy bound $\langle v_n,H_n v_n\rangle\le M$ with norms squared bounded below by $q_0>0$ gives autocorrelation at least $q_0 e^{-t M/q_0}$ by Jensen. The finite-cutoff vectors must be nonvacuum and must arise from actual gauge-invariant local fields. A centered variance that collapses to zero yields a trivial limit; a sequence with all excited energy escaping to infinity can have positive norms but vanishing positive-time correlation.

## 5. Open existence gates

Prove the uniform distributional bounds on the actual renormalized observables, compatible selection of the ordered limits and local field identities, strict nontriviality witness, Euclidean covariance including rotations beyond the lattice group, locality/symmetry, clustering and sufficient regularity/growth for the chosen reconstruction theorem. Compactness of individual link variables or bounded bare Wilson loops does not control renormalized local curvature distributions. No construction of four-dimensional continuum Yang-Mills is claimed.

