# Lean verification report — 2026-12-25

Source commit: `650a51b1df001ddd46b3f4282eb3e96f115ceb71`.
CI: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51831730978 (success).
Job 160241893720. Exact reproduction, checksums and Lean step passed.
Lean toolchain: leanprover/lean4:v4.19.0.

```
2026-12-25T18:49:08.9937443Z 'GFG.S7LMAH.finite_capacity_of_sublist' does not depend on any axioms
2026-12-25T18:49:08.9938570Z 'GFG.S7LMAH.bin_min_capacity' depends on axioms: [propext]
2026-12-25T18:49:08.9939558Z 'GFG.S7LMAH.aggregate_caps' depends on axioms: [propext, Quot.sound]
2026-12-25T18:49:08.9940953Z 'GFG.S7LMAH.weighted_two_levels' depends on axioms: [propext, Quot.sound]
2026-12-25T18:49:08.9941860Z 'GFG.S7LMAH.progression_spacing' depends on axioms: [propext, Quot.sound]
2026-12-25T18:49:08.9942885Z 'GFG.S7LMAH.affine_progression_transport' depends on axioms: [propext, Quot.sound]
2026-12-25T18:49:08.9943850Z 'GFG.S7LMAH.singleton_from_spacing' depends on axioms: [propext, Quot.sound]
2026-12-25T18:49:08.9944595Z 'GFG.S7LMAH.synchronized_collision_exclusion' depends on axioms: [propext, Quot.sound]
2026-12-25T18:49:08.9945637Z 'GFG.S7LMAH.cycle_product_exclusion' depends on axioms: [propext, Quot.sound]
```

Nine finite declarations verified. Full flow theorem, analytic sparsity, infinite isolation, catalogue cycle proof and convergence conjectures are not fully Lean-formalized.
