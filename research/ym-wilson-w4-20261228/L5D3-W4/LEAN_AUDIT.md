# L5D3-W4 Lean audit

Exact original module Git blob `71dece8642bde0756a85bff77c23756db8808eae`; SHA256 `1d25de5874e91e5b1dcbd562cded57f80f429b40296c9e2fe9f76bbbc0091c96`. Four discrete supporting declarations compiled on Lean 4.33.1 (kernel commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6) in [verified hosted run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52250892916), audited commit `002b4bae5fca2acc193e536edecf6faab27dd462`, completed 2026-12-28 07:48:29 UTC. Axioms only propext, Quot.sound or none; no sorryAx. See [compiler extract](evidence/lean-compiler-extract.txt).

Primary supporting declaration: `YMW4.L5D3_W4.bridgeBudget`. For natural-number budgets, path = bridge + endpoint and path ≤ bridge + cap imply endpoint ≤ cap. It formalizes only the final cancellation algebra, taking the decomposition as an assumption; it does not formalize the KL chain rule, real-valued entropy or a Wilson uniform bound.

Three exact finite regressions passed independently during modularization: [local output](evidence/local-tests.txt). Fresh Lean compilation may be run using the pinned toolchain and per-paper CI; original Lean evidence is not a new run. Full analytic proof and open physical hypothesis require separate review.
