# W4-54-R1 — Primary reduction

For G_a=a(aI+I−P_a)^{-1}F_a, the spectral inequality x a²/(a+x)²≤a/4 yields energy(G_a)≤a||F_a||²/4. Under uniform input norm and a positive filtered norm, Jensen yields positive physical-time correlation.

See [original manuscript](manuscript.md) for the full argument and assumptions.

Primary open hypothesis: [W4-54-H1](HYPOTHESIS.md).

Lean companion: `YMW4.YM_54_W4.squareBudget`. For natural numbers a, x, square, the identity (a+x)*(a+x)=4*a*x+square implies 4*a*x≤(a+x)*(a+x). It verifies the nonnegative budget inequality conditional on the identity; real spectral calculus, locality and nonvanishing are not kernel-formalized.
