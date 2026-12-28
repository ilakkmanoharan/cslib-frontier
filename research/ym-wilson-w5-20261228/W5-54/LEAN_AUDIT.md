# W5-54 — compiler and axiom audit

**PASS** — exact restricted Lean certificates compiled on the pinned Lean 4.33.1 toolchain. Source commit: `8fc95ce70bf1db1094e43e5cf65734e1cae415ef`. [Workflow run](https://github.com/ilakkmanoharan/YangMillsResearch/actions/runs/52269998509); job 161644326487. The workflow also checked every listed SHA-256 and ran the regression suite.

All three named declarations were checked; no sorryAx, admit or unapproved axioms. This does **not** certify the analytic reductions or actual continuum-uniform Wilson hypotheses.

Exact compiler and audit excerpts:

```text
2026-12-28T09:51:49.1941796Z leanprover/lean4:v4.33.1 installed - Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:49.2880877Z CONJECTURES.md: OK
2026-12-28T09:51:49.2881484Z HYPOTHESES.md: OK
2026-12-28T09:51:49.2881895Z LEAN_AUDIT.md: OK
2026-12-28T09:51:49.2882274Z OPEN_PROBLEMS.md: OK
2026-12-28T09:51:49.2882716Z PUBLICATION_RECEIPTS.md: OK
2026-12-28T09:51:49.2883144Z README.md: OK
2026-12-28T09:51:49.2883508Z REDUCTIONS.md: OK
2026-12-28T09:51:49.2883873Z RELEASE.md: OK
2026-12-28T09:51:49.2884266Z Research_Paper.pdf: OK
2026-12-28T09:51:49.2884672Z evidence/local-tests.txt: OK
2026-12-28T09:51:49.2885107Z experiments/README.md: OK
2026-12-28T09:51:49.2885518Z lean/Certificates.lean: OK
2026-12-28T09:51:49.2885929Z lean-toolchain: OK
2026-12-28T09:51:49.2886292Z manuscript.md: OK
2026-12-28T09:51:49.2886674Z tests/test_reductions.py: OK
2026-12-28T09:51:49.3264554Z Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
2026-12-28T09:51:50.0882483Z 'YMW5.S54.scaled_filter_energy' does not depend on any axioms
2026-12-28T09:51:50.0891541Z 'YMW5.S54.band_budget' depends on axioms: [propext, Quot.sound]
2026-12-28T09:51:50.0892357Z 'YMW5.S54.resampling_numerator' does not depend on any axioms
2026-12-28T09:51:50.2884988Z Ran 3 tests in 0.071s
```
