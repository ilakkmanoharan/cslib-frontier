# Hosted Lean and regression audit — 2026-12-27

**Status:** Success. Lean 4.33.1, all four companion files compiled and 20 declarations kernel-checked. 15 exact regression tests passed locally and on the successful hosted run. No sorry/admit or custom axioms in these declarations; only standard propext, Classical.choice and Quot.sound reported, or no axioms. The first CI attempt failed on an unavailable tactic in a neutral-sector arithmetic declaration; it was corrected before this successful audit. Full analytical Wilson, measure-theoretic and continuum theorems are NOT formalized in Lean. Source SHA256SUMS pins the companion files and manuscripts. Sanitized exact checker output:

```text
Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
AUDIT L5D3-W/lean/ChargedCut.lean
'YMActual.Charged.floorResidual' depends on axioms: [propext, Quot.sound]
'YMActual.Charged.floorSum' depends on axioms: [propext, Quot.sound]
'YMActual.Charged.exponentBudget' depends on axioms: [propext, Classical.choice, Quot.sound]
'YMActual.Charged.twoEdgePhase' depends on axioms: [propext, Quot.sound]
'YMActual.Charged.physicalCertificate' depends on axioms: [propext, Quot.sound]
AUDIT L5E3-W/lean/WilsonInfluence.lean
'YMActual.Influence.fourDimensionalIncidence' does not depend on any axioms
'YMActual.Influence.incidenceSum' does not depend on any axioms
'YMActual.Influence.scaledDobrushin' depends on axioms: [propext, Quot.sound]
'YMActual.Influence.randomScanStep' depends on axioms: [propext, Quot.sound]
'YMActual.Influence.tensorizationRearrange' depends on axioms: [propext, Quot.sound]
AUDIT YM-54-W/lean/ActionEntropy.lean
'YMActual.Entropy.plaquetteCount' depends on axioms: [propext, Quot.sound]
'YMActual.Entropy.orientationBudget' depends on axioms: [propext, Quot.sound]
'YMActual.Entropy.firstMomentBudget' does not depend on any axioms
'YMActual.Entropy.momentDomination' does not depend on any axioms
'YMActual.Entropy.centeredBudget' depends on axioms: [propext, Classical.choice, Quot.sound]
AUDIT YM-55-W/lean/TimeSemigroup.lean
'YMActual.Reconstruction.nullPreserved' depends on axioms: [propext, Quot.sound]
'YMActual.Reconstruction.continuityResidual' depends on axioms: [propext, Quot.sound]
'YMActual.Reconstruction.bandContradiction' depends on axioms: [propext, Quot.sound]
'YMActual.Reconstruction.zeroContraction' depends on axioms: [propext, Quot.sound]
'YMActual.Reconstruction.rotationObstruction' does not depend on any axioms
Ran 15 tests in 0.023s
OK
```
