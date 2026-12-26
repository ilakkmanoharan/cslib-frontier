# Verification status — 25 December 2026

**PASS, GitHub Actions run 51857443661**, source commit bf3a7e427c0ae426888f6e35e17800e9f8c52e03:
- Lean and Mathlib kernel + axiom audit: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51857443661/job/160324339772
- Independent exact arithmetic replay: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51857443661/job/160324340043

Five new core declarations and five new real-analysis declarations have explicit printed axiom reports. The core prints only propext and Quot.sound; the real analysis prints propext, Classical.choice and Quot.sound. Seven prior imported declarations were also audited. No sorryAx or Lean.ofReduceBool appeared in the declaration output. See lean_ci_excerpt.txt.

The real-log theorem `density_height_equiv` is conditional: the forward direction is derived from infinite suffix minimum, log monotonicity and bounded one-step log gain. The converse assumes the quantitative bounded-gap tradeoff in the statement. The catalogue-specific arithmetic derivation of that tradeoff is ordinary mathematical reasoning, not Lean-verified here. K-L4 is not proven. No new axiom or admitted proof was introduced.

All six regression tests passed locally and in CI. Independent CI replay recomputed and byte-compared the entire graph, all 122 cycle thresholds and all 122 compressed cover records. The earlier density certificate independently replayed locally byte-for-byte; see included evidence. The paper describes the verification in this separate record; the checked Lean sources were not changed by this documentation update.
