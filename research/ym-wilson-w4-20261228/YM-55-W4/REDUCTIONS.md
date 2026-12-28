# W4-55-R1 — Primary reduction

Conditional centering and local dependency degree d_* yield ||sum_e c_e B_e||²≤(d_*+1) sum_e c_e²||B_e||². Under the stated matching and moment hypotheses this bounds the rotation defect; OS reconstruction and spectral transfer are conditional.

See [original manuscript](manuscript.md) for the full argument and assumptions.

Primary open hypothesis: [W4-55-H1](HYPOTHESIS.md).

Lean companion: `YMW4.YM_55_W4.scoreAggregate`. For natural-number diagonal, offdegree and degree, offdegree≤degree*diagonal implies diagonal+offdegree≤(degree+1)*diagonal. It checks the summation budget once the covariance bound is supplied; Haar integration, gauge dynamics, OS axioms and gap transfer are not kernel-formalized.
