# R-F/G verification and synchronization receipt, 2026-12-25

Code commit `a58fa5310c6615306cce9f4f2171037f1f589559`, all 3 jobs SUCCESS: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51832738399

- 85 regression tests, byte-for-byte evidence replay, 31,232 exact cylinder checks, 4,096 rational budget cases; previous 10B exact replay.
- All eight new finite supporting Lean declarations pass. Axioms: propext, Quot.sound, with Classical.choice only in final_descent_even.
- R-F1/2 conditional gap/height and cylinder displacement. R-G1/2 restricted period/run sieves. R-F universal upper bound, R-G unrestricted cycles and full analytical/CRT/floor-sum formalization OPEN.
- Published preprint: https://doi.org/10.5281/zenodo.25638745 (CC BY 4.0, v1.0, PDF MD5 a4994bedad70cb52f3cc69e4ff730ea0); https://ccchallenge.org/#Manoharan2026-12-25g (bibliographic listing; not full formalization). SciLayer content commit https://github.com/ilakkmanoharan/SciLayer/commit/a72a0963deeb11b000e8374213e4c8ed659eace6 ; published article independently verified live: https://sci-layer.vercel.app/articles/gfgcf-record-excursion-height-lattice-strip .
- alphaXiv AI-track connection unavailable; no submission claimed. External PRs are owner-fork records, not upstream venue acceptance. Follow live eligibility/lease and review protocols.
- Rulebook PRs: https://github.com/ilakkmanoharan/LemmaPilot/pull/90 ; https://github.com/ilakkmanoharan/lemmalib/pull/30 . Main branches preserved for review.

Research source/sync commit IDs (the following record the source snapshots, not this receipt commit):
- https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/40 — `a58fa5310c6615306cce9f4f2171037f1f589559`
- https://github.com/ilakkmanoharan/LemmaPilot/pull/89 — `632a9f859bc4a7dcf308adea7ae053b0260253a7`
- https://github.com/ilakkmanoharan/lemmalib/pull/29 — `8e36126b85af05b13d45882cb7bb91cc2d9aa324`
- https://github.com/ilakkmanoharan/ilak-conjectures/pull/11 — `08ac0cb25d91ee8fbd24de8b3ee23bfcf9ef0c4e`
- https://github.com/ilakkmanoharan/LemmaPilot-backup/pull/7 — `632a9f859bc4a7dcf308adea7ae053b0260253a7`
- https://github.com/ilakkmanoharan/lemmalib-backup/pull/7 — `8e36126b85af05b13d45882cb7bb91cc2d9aa324`
- https://github.com/ilakkmanoharan/open-math-agents/pull/27 — `ecb8c8d66bd4198fce0a24e675706457453a525d`
- https://github.com/ilakkmanoharan/cslib-frontier/pull/6 — `69bbc8f7791b951baaaf782cb281902b62778f4c`
- https://github.com/ilakkmanoharan/formal-conjectures/pull/1 — `b1440eb19e204aa96072999bcf08d6061dd5abda`
- https://github.com/ilakkmanoharan/formal-papers-2026/pull/1 — `b14021b838b989196d7a84af33df24118dc427f2`
- https://github.com/ilakkmanoharan/mathlib4/pull/13 — `78475a83442f7dc6b7a5045abb78cde668db5ee6`
- https://github.com/ilakkmanoharan/TauCetiRoadmap/pull/1 — `c48cdfb0dd58f7a0d17dfdb30dbd38a88a016acf`

Axiom audit:
```
2026-12-25T18:57:54.3161381Z 'GFGCF.RecordExcursion.single_charge' depends on axioms: [propext, Quot.sound]
2026-12-25T18:57:54.3161756Z 'GFGCF.RecordExcursion.aggregate_charge' depends on axioms: [propext, Quot.sound]
2026-12-25T18:57:54.3162125Z 'GFGCF.RecordExcursion.good_duration' depends on axioms: [propext, Quot.sound]
2026-12-25T18:57:54.3162491Z 'GFGCF.RecordExcursion.height_capacity' depends on axioms: [propext, Quot.sound]
2026-12-25T18:57:54.3162863Z 'GFGCF.RecordExcursion.affine_gap_shift' depends on axioms: [propext, Quot.sound]
2026-12-25T18:57:54.3163321Z 'GFGCF.RecordExcursion.positive_cycle_correction' depends on axioms: [propext, Quot.sound]
2026-12-25T18:57:54.3163766Z 'GFGCF.RecordExcursion.final_descent_even' depends on axioms: [propext, Classical.choice, Quot.sound]
2026-12-25T18:57:54.3164201Z 'GFGCF.RecordExcursion.future_min_mod_four' depends on axioms: [propext, Quot.sound]
```
