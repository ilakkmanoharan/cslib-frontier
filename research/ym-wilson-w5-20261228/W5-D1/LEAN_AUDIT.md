# W5-D1 — compiler and axiom audit

**PASS** — exact restricted Lean certificates compiled on the pinned Lean 4.33.1 toolchain. Source commit: `0c9e864e6614ca381a591a7f4352a3f1314d36e0`. [Workflow run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52269974082); job 161644246047. The workflow also checked every listed SHA-256 and ran the regression suite.

All three named declarations were checked; no sorryAx, admit or unapproved axioms. This does **not** certify the analytic reductions or actual continuum-uniform Wilson hypotheses.

Exact compiler and audit excerpts:

```text
2026-12-28T09:51:40.1779623Z leanprover/lean4:v4.33.1 installed - Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:40.2607252Z CONJECTURES.md: OK
2026-12-28T09:51:40.2607855Z HYPOTHESES.md: OK
2026-12-28T09:51:40.2608351Z LEAN_AUDIT.md: OK
2026-12-28T09:51:40.2608696Z OPEN_PROBLEMS.md: OK
2026-12-28T09:51:40.2609094Z PUBLICATION_RECEIPTS.md: OK
2026-12-28T09:51:40.2609482Z README.md: OK
2026-12-28T09:51:40.2609811Z REDUCTIONS.md: OK
2026-12-28T09:51:40.2610138Z RELEASE.md: OK
2026-12-28T09:51:40.2610518Z Research_Paper.pdf: OK
2026-12-28T09:51:40.2612150Z evidence/local-tests.txt: OK
2026-12-28T09:51:40.2613168Z experiments/README.md: OK
2026-12-28T09:51:40.2613538Z lean/Certificates.lean: OK
2026-12-28T09:51:40.2613975Z lean-toolchain: OK
2026-12-28T09:51:40.2614323Z manuscript.md: OK
2026-12-28T09:51:40.2614750Z tests/test_reductions.py: OK
2026-12-28T09:51:40.3022566Z Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:41.0310691Z 'YMW5.D1.mul_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:41.0311407Z 'YMW5.D1.tail_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:41.0311973Z 'YMW5.D1.loss_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:41.2678457Z Ran 4 tests in 0.002s
```
