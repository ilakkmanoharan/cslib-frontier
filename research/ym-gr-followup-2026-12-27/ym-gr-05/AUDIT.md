# YM-GR-05 exact Lean audit

Checked commit: f9b820bb4f2b968ca6c8da57df3ea6dbde873c83
GitHub Actions run 52180244714, job 161355707537: **success**.
Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6.
SHA-256 of Spectral.lean: 11346e31fd51bcbcc230e6aba38c712076a043b9d306cff951dc16102729e993

Five supporting theorems passed kernel checking: 1 axiom-free and 4 using only propext, Classical.choice and/or Quot.sound. Four finite test methods passed locally. These assertions concern the explicitly modeled discrete integer statements, not the continuum Einstein–Yang–Mills equations or quantum mass gap.

Exact audit output (runner metadata omitted):
```
'YMGR05.scaled_gap' depends on axioms: [propext, Quot.sound]
'YMGR05.lower_gap_obstruction' depends on axioms: [propext, Quot.sound]
'YMGR05.positive_gap_from_coercivity' depends on axioms: [propext, Quot.sound]
'YMGR05.trial_budget' depends on axioms: [propext, Quot.sound]
'YMGR05.nonzero_trial_denominator' does not depend on any axioms
```

Reproduce: lean +leanprover/lean4:v4.33.1 Spectral.lean; python3 test_spectral.py. Compare SHA-256 first.

Earlier audit run 52179912278 failed because prefix was a reserved identifier; run 52180074120 failed on the sharp threshold witness until lambda reductions were exposed to omega. No failed or placeholder-based result is counted.
