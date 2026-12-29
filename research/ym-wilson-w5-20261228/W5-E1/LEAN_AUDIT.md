# W5-E1 — compiler and axiom audit

**PASS** — exact restricted Lean certificates compiled on the pinned Lean 4.33.1 toolchain. Source commit: `83a4d87f81ee7f382b86d33ec367ba4f73cd3395`. [Workflow run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52270003772); job 161644345635. The workflow also checked every listed SHA-256 and ran the regression suite.

All three named declarations were checked; no sorryAx, admit or unapproved axioms. This does **not** certify the analytic reductions or actual continuum-uniform Wilson hypotheses.

Exact compiler and audit excerpts:

```text
2026-12-28T09:51:53.8768340Z leanprover/lean4:v4.33.1 installed - Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:53.9041619Z CONJECTURES.md: OK
2026-12-28T09:51:53.9042076Z HYPOTHESES.md: OK
2026-12-28T09:51:53.9042605Z LEAN_AUDIT.md: OK
2026-12-28T09:51:53.9042975Z OPEN_PROBLEMS.md: OK
2026-12-28T09:51:53.9043380Z PUBLICATION_RECEIPTS.md: OK
2026-12-28T09:51:53.9043824Z README.md: OK
2026-12-28T09:51:53.9044147Z REDUCTIONS.md: OK
2026-12-28T09:51:53.9044543Z RELEASE.md: OK
2026-12-28T09:51:53.9044907Z Research_Paper.pdf: OK
2026-12-28T09:51:53.9045301Z evidence/local-tests.txt: OK
2026-12-28T09:51:53.9045727Z experiments/README.md: OK
2026-12-28T09:51:53.9046149Z lean/Certificates.lean: OK
2026-12-28T09:51:53.9046630Z lean-toolchain: OK
2026-12-28T09:51:53.9047017Z manuscript.md: OK
2026-12-28T09:51:53.9047409Z tests/test_reductions.py: OK
2026-12-28T09:51:53.9369434Z Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:54.6105303Z 'YMW5.E1.weighted_rows' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:54.6105842Z 'YMW5.E1.energy_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:54.6106445Z 'YMW5.E1.diagonal_obstruction' does not depend on any axioms
2026-12-28T09:51:54.7079409Z Ran 4 tests in 0.004s
```
