# L5E3-W4 Lean audit

Exact original module Git blob `b75229d897a055c0679dd8a4a86a13b2c40cef6d`; SHA256 `01946ad64fd7e3e5f1a86a5e958919f4518bfb3f5400d522c118c641f7357a64`. Four discrete supporting declarations compiled on Lean 4.33.1 (kernel commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6) in [verified hosted run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52250892916), audited commit `002b4bae5fca2acc193e536edecf6faab27dd462`, completed 2026-12-28 07:48:29 UTC. Axioms only propext, Quot.sound or none; no sorryAx. See [compiler extract](evidence/lean-compiler-extract.txt).

Primary supporting declaration: `YMW4.L5E3_W4.twoBlockEnergy`. For natural-number budgets, variance≤blockSum and blockSum≤4*energy imply variance≤4*energy. The verified arithmetic step assumes the coercivity comparisons; it is not the maximal-correlation theorem, the Wilson estimate, or a scale-uniform spectral proof.

Three exact finite regressions passed independently during modularization: [local output](evidence/local-tests.txt). Fresh Lean compilation may be run using the pinned toolchain and per-paper CI; original Lean evidence is not a new run. Full analytic proof and open physical hypothesis require separate review.
