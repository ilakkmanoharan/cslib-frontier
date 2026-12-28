# W5-55 — compiler and axiom audit

**PASS** — exact restricted Lean certificates compiled on the pinned Lean 4.33.1 toolchain. Source commit: `d2e1c3f50d6de359c1e098d9c80d56638e33f3c5`. [Workflow run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52270011388); job 161644371319. The workflow also checked every listed SHA-256 and ran the regression suite.

All three named declarations were checked; no sorryAx, admit or unapproved axioms. This does **not** certify the analytic reductions or actual continuum-uniform Wilson hypotheses.

Exact compiler and audit excerpts:

```text
2026-12-28T09:51:54.0457344Z leanprover/lean4:v4.33.1 installed - Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:54.1194600Z CONJECTURES.md: OK
2026-12-28T09:51:54.1195282Z HYPOTHESES.md: OK
2026-12-28T09:51:54.1195773Z LEAN_AUDIT.md: OK
2026-12-28T09:51:54.1196226Z OPEN_PROBLEMS.md: OK
2026-12-28T09:51:54.1196731Z PUBLICATION_RECEIPTS.md: OK
2026-12-28T09:51:54.1197229Z README.md: OK
2026-12-28T09:51:54.1197720Z REDUCTIONS.md: OK
2026-12-28T09:51:54.1198183Z RELEASE.md: OK
2026-12-28T09:51:54.1198981Z Research_Paper.pdf: OK
2026-12-28T09:51:54.1201927Z evidence/local-tests.txt: OK
2026-12-28T09:51:54.1203144Z experiments/README.md: OK
2026-12-28T09:51:54.1203711Z lean/Certificates.lean: OK
2026-12-28T09:51:54.1204207Z lean-toolchain: OK
2026-12-28T09:51:54.1204684Z manuscript.md: OK
2026-12-28T09:51:54.1205150Z tests/test_reductions.py: OK
2026-12-28T09:51:54.1623280Z Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:54.9973530Z 'YMW5.S55.degree_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:54.9974518Z 'YMW5.S55.equal_radius_anisotropy' does not depend on any axioms
2026-12-28T09:51:54.9975290Z 'YMW5.S55.error_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:55.1460197Z Ran 3 tests in 0.000s
```
