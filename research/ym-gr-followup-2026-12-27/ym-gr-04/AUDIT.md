# YM-GR-04 exact Lean audit

Checked commit: f9b820bb4f2b968ca6c8da57df3ea6dbde873c83
GitHub Actions run 52180244714, job 161355707537: **success**.
Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6.
SHA-256 of Feedback.lean: a7ce0fabac84c24885e4dd82aa9010d77209a0e53210574f38c114906c45e150

Five supporting theorems passed kernel checking: 1 axiom-free and 4 using only propext, Classical.choice and/or Quot.sound. Four finite test methods passed locally. These assertions concern the explicitly modeled discrete integer statements, not the continuum Einstein–Yang–Mills equations or quantum mass gap.

Exact audit output (runner metadata omitted):
```
'YMGR04.weighted_step' depends on axioms: [propext, Quot.sound]
'YMGR04.dissipative_step' depends on axioms: [propext, Quot.sound]
'YMGR04.telescoping_energy' depends on axioms: [propext, Quot.sound]
'YMGR04.invariant_barrier' does not depend on any axioms
'YMGR04.absorption_bound' depends on axioms: [propext, Quot.sound]
```

Reproduce: lean +leanprover/lean4:v4.33.1 Feedback.lean; python3 test_feedback.py. Compare SHA-256 first.

Earlier audit run 52179912278 failed because prefix was a reserved identifier; run 52180074120 failed on the sharp threshold witness until lambda reductions were exposed to omega. No failed or placeholder-based result is counted.
