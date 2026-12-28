# YM-54-W4 Lean audit

Exact original module Git blob `7321cd853c40456835002399a47868a643f45aef`; SHA256 `d9a2d7d5a74a82a7958dbfc1d51ed2b92ac73737d123c6e8c3d32fcbdaa0d8c7`. Four discrete supporting declarations compiled on Lean 4.33.1 (kernel commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6) in [verified hosted run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52250892916), audited commit `002b4bae5fca2acc193e536edecf6faab27dd462`, completed 2026-12-28 07:48:29 UTC. Axioms only propext, Quot.sound or none; no sorryAx. See [compiler extract](evidence/lean-compiler-extract.txt).

Primary supporting declaration: `YMW4.YM_54_W4.squareBudget`. For natural numbers a, x, square, the identity (a+x)*(a+x)=4*a*x+square implies 4*a*x≤(a+x)*(a+x). It verifies the nonnegative budget inequality conditional on the identity; real spectral calculus, locality and nonvanishing are not kernel-formalized.

Three exact finite regressions passed independently during modularization: [local output](evidence/local-tests.txt). Fresh Lean compilation may be run using the pinned toolchain and per-paper CI; original Lean evidence is not a new run. Full analytic proof and open physical hypothesis require separate review.
