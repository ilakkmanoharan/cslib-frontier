# W4-D-R1 — Primary reduction

For finite path and bridge entropies, the KL chain rule gives D_path − D_bridge = D(Q || Q_z). Theorem 1 identifies the endpoint divergence as the mean posterior permutation KL; Theorem 2 reduces boundedness to a uniform integrable small-posterior tail.

See [original manuscript](manuscript.md) for the full argument and assumptions.

Primary open hypothesis: [W4-D-H1](HYPOTHESIS.md).

Lean companion: `YMW4.L5D3_W4.bridgeBudget`. For natural-number budgets, path = bridge + endpoint and path ≤ bridge + cap imply endpoint ≤ cap. It formalizes only the final cancellation algebra, taking the decomposition as an assumption; it does not formalize the KL chain rule, real-valued entropy or a Wilson uniform bound.
