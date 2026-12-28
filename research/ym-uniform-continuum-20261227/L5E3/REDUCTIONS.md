# Mathematical reductions

## 1. Research questions

E3.1: Can a local-update comparison avoid a spurious inverse-number-of-blocks loss? E3.2: Can bounded conflict between conditional updates give a stable complete sweep? E3.3: Which uniform estimates are needed on the actual neutral Wilson law?

## 2. Sweep contraction theorem (E3-S)

Let $H=L^2_0(\bar\pi)$ for a finite probability law, and let $R_1,\ldots,R_m$ be self-adjoint orthogonal conditional expectation projections onto complementary block sigma-algebras. Each preserves the mean. Assume approximate tensorization
$$\|f\|^2\le A\sum_{i=1}^m\|(I-R_i)f\|^2\quad(f\in H),$$
with $A>0$. Assume the undirected conflict graph has an edge when two projections may fail to commute, and maximum degree $d$. Let $S=R_m\cdots R_1$.

**Theorem.** For all $f\in H$,
$$\|Sf\|^2\le\frac{Ad^2}{1+Ad^2}\|f\|^2,$$
interpreting the right side as zero for $d=0$.

**Proof.** Set $f_0=f$, $f_i=R_i f_{i-1}$, and $\delta_i=\|f_i-f_{i-1}\|$. Orthogonality yields $\sum_i\delta_i^2=\|f\|^2-\|f_m\|^2$. For each $i$, $(I-R_i)f_i=0$. At any later commuting $j$, $(I-R_i)f_j=R_j(I-R_i)f_{j-1}$, so its norm does not increase. At any later conflicting $j$, the triangle inequality and contraction of $I-R_i$ bound the norm by its previous value plus $\delta_j$. Therefore
$$\|(I-R_i)f_m\|\le\sum_{j>i:j\sim i}\delta_j.$$
Cauchy-Schwarz bounds its square by $d\sum_{j>i:j\sim i}\delta_j^2$. Summing over $i$, each $j$ occurs at most $d$ times, so the total residual is at most $d^2\sum_j\delta_j^2$. Apply approximate tensorization to $f_m$ and rearrange. All constants are independent of $m$ if $A,d$ are uniform. The proof uses only projection identities and the stated assumptions. It is related to projection/detectability and Markov decomposition arguments; no novelty priority over that literature is claimed.

## 3. Physical-time comparison (E3-C)

Let the actual neutral compressed Wilson operator be $Q_{b,0}$. If for every centered $f$,
$$\langle f,(I-Q_{b,0})f\rangle\ge\kappa\langle f,(I-S^*S)f\rangle,$$
where $\kappa>0$ is uniform, then
$$B_0\ge\frac{\kappa}{1+Ad^2}.$$
Indeed $\langle f,(I-S^*S)f\rangle=\|f\|^2-\|Sf\|^2$. This compares an entire physical-time sweep, not a single randomly selected local block. For a product law, conditional expectations for different coordinates commute, and the full sweep sends any centered function to zero. By contrast the random single-coordinate update of the same product law has gap $1/m$, because a function of one coordinate is untouched with probability $1-1/m$.

## 4. Actual physical partition and missing estimates

As a candidate choose a fixed physical block side length $\ell>0$, group lattice links into blocks of diameter at most $\ell+O(a)$, include boundary link and gauge-invariant holonomy data as retained interface variables, and use conditional expectation onto complements in the exact neutral label law. For a finite-range product law this yields commuting separated updates. The ground-state marginal obtained from transfer is not known to have finite-range conditional dependencies, hence the physical construction does not establish a bounded exact conflict degree. If many distant projections fail to commute, a rigorous decaying commutator bound and altered sweep argument are needed. Also approximate tensorization cannot be deduced from geometry alone; the conditional law is interacting. The comparison between a conditional-expectation sweep and $Q_{b,0}$ must be proved, not inferred from identical invariant measures.

E3-W1: establish uniform approximate tensorization (or a replacement direct Poincare estimate). E3-W2: prove uniformly bounded conflict or a summable commutator generalization. E3-W3: establish physical form comparison. The theorem precisely separates these three independent requirements.

