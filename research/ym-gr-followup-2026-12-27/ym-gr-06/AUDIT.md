# YM-GR-06 exact Lean audit

Checked commit: f9b820bb4f2b968ca6c8da57df3ea6dbde873c83
GitHub Actions run 52180244714, job 161355707537: **success**.
Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6.
SHA-256 of Collapse.lean: 1bed1c8c2de92ef0caff19907715560a2985e4466e43f2a53302fe733108a252

Five supporting theorems passed kernel checking: 0 axiom-free and 5 using only propext, Classical.choice and/or Quot.sound. Four finite test methods passed locally. These assertions concern the explicitly modeled discrete integer statements, not the continuum Einstein–Yang–Mills equations or quantum mass gap.

Exact audit output (runner metadata omitted):
```
'YMGR06.integrated_focusing' depends on axioms: [propext, Quot.sound]
'YMGR06.flux_threshold' depends on axioms: [propext, Quot.sound]
'YMGR06.trapped_proxy' depends on axioms: [propext, Quot.sound]
'YMGR06.compactness_error_margin' depends on axioms: [propext, Quot.sound]
'YMGR06.threshold_sharp_example' depends on axioms: [propext, Quot.sound]
```

Reproduce: lean +leanprover/lean4:v4.33.1 Collapse.lean; python3 test_collapse.py. Compare SHA-256 first.

Earlier audit run 52179912278 failed because prefix was a reserved identifier; run 52180074120 failed on the sharp threshold witness until lambda reductions were exposed to omega. No failed or placeholder-based result is counted.
