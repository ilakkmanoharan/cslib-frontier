# Hosted Lean audit\n\nLean 4.33.1 (all five files compiled and kernel checked); 20 supporting declarations; 13 passing exact finite local and hosted regression tests. No sorry/admit or custom axioms. Only propext and Quot.sound reported. The full analytical complex-Hilbert-space and continuum arguments are not formalized in Lean; all actual uniform Wilson and continuum estimates remain open. Sanitized exact checker output follows.\n\n```text\nLean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
AUDIT L5C2/lean/L5C2.lean
'YMC2.productNumeratorBound' depends on axioms: [propext, Quot.sound]
'YMC2.strictSingleFactor' does not depend on any axioms
'YMC2.diminishingNumerator' depends on axioms: [propext, Quot.sound]
'YMC2.tailBudget' depends on axioms: [propext, Quot.sound]
AUDIT L5D3/lean/L5D3.lean
'YMD3.signedPath' depends on axioms: [propext, Quot.sound]
'YMD3.threeEdgePhase' depends on axioms: [propext, Quot.sound]
'YMD3.directedCongestion' does not depend on any axioms
'YMD3.sumBudget' depends on axioms: [propext, Quot.sound]
AUDIT L5E3/lean/L5E3.lean
'YME3.sweepRearrange' depends on axioms: [propext, Quot.sound]
'YME3.orthogonalLoss' depends on axioms: [propext, Quot.sound]
'YME3.relativeComparison' depends on axioms: [propext, Quot.sound]
'YME3.zeroConflict' depends on axioms: [propext, Quot.sound]
AUDIT YM-54/lean/YM54.lean
'YM54.positiveLimitInteger' depends on axioms: [propext, Quot.sound]
'YM54.witnessDifference' depends on axioms: [propext, Quot.sound]
'YM54.positiveWitness' depends on axioms: [propext, Quot.sound]
'YM54.minWitness' depends on axioms: [propext, Quot.sound]
AUDIT YM-55/lean/YM55.lean
'YM55.bandContradiction' depends on axioms: [propext, Quot.sound]
'YM55.positiveGapNumerator' does not depend on any axioms
'YM55.timeCalibration' depends on axioms: [propext, Quot.sound]
'YM55.nontrivialFiniteBand' depends on axioms: [propext, Quot.sound]
Ran 13 tests in 0.014s
OK\n```\n