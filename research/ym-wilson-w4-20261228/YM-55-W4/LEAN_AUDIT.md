# YM-55-W4 Lean audit

Exact original module Git blob `3365ef25c6ee9874fedfb7d648cdccc03c181a70`; SHA256 `b570cfb6ace83ac1c30953f2dbe668f9b5a124073ded625617f907b1b7973baf`. Four discrete supporting declarations compiled on Lean 4.33.1 (kernel commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6) in [verified hosted run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52250892916), audited commit `002b4bae5fca2acc193e536edecf6faab27dd462`, completed 2026-12-28 07:48:29 UTC. Axioms only propext, Quot.sound or none; no sorryAx. See [compiler extract](evidence/lean-compiler-extract.txt).

Primary supporting declaration: `YMW4.YM_55_W4.scoreAggregate`. For natural-number diagonal, offdegree and degree, offdegree≤degree*diagonal implies diagonal+offdegree≤(degree+1)*diagonal. It checks the summation budget once the covariance bound is supplied; Haar integration, gauge dynamics, OS axioms and gap transfer are not kernel-formalized.

Three exact finite regressions passed independently during modularization: [local output](evidence/local-tests.txt). Fresh Lean compilation may be run using the pinned toolchain and per-paper CI; original Lean evidence is not a new run. Full analytic proof and open physical hypothesis require separate review.
