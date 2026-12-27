# YM-GR-01 exact Lean audit

Checked commit: f9b820bb4f2b968ca6c8da57df3ea6dbde873c83
GitHub Actions run 52180244714, job 161355707537: **success**.
Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6.
SHA-256 of StressEnergy.lean: 3a4636d89362461e1e47ef83a759eb3d7ead8f0b733d19f95c3d7a8741b13eb1

Five supporting theorems passed kernel checking: 0 axiom-free and 5 using only propext, Classical.choice and/or Quot.sound. Four finite test methods passed locally. These assertions concern the explicitly modeled discrete integer statements, not the continuum Einstein–Yang–Mills equations or quantum mass gap.

Exact audit output (runner metadata omitted):
```
'YMGR01.prefix_nonnegative' depends on axioms: [propext, Quot.sound]
'YMGR01.prefix_comparison' depends on axioms: [propext, Quot.sound]
'YMGR01.prefix_add' depends on axioms: [propext, Quot.sound]
'YMGR01.two_sided_stress_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
'YMGR01.integrated_error' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Reproduce: lean +leanprover/lean4:v4.33.1 StressEnergy.lean; python3 test_stress.py. Compare SHA-256 first.

Earlier audit run 52179912278 failed because prefix was a reserved identifier; run 52180074120 failed on the sharp threshold witness until lambda reductions were exposed to omega. No failed or placeholder-based result is counted.
