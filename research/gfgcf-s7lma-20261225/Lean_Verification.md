# Lean verification report — 2026-12-25

Source commit: `e9f6992052fc3cefb5f1babf14bf15f33940805d`.
CI: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51827148746 (success).
Job 160227290161. Exact reproduction, checksum and Lean kernel step passed.
Lean toolchain: leanprover/lean4:v4.19.0.

```
2026-12-25T18:11:38.8702646Z 'GFG.S7LMA.shared_divisor_difference' depends on axioms: [propext, Quot.sound]
2026-12-25T18:11:38.8710764Z 'GFG.S7LMA.unit_cancel' depends on axioms: [propext, Quot.sound]
2026-12-25T18:11:38.8730891Z 'GFG.S7LMA.contracting_cycle_max' depends on axioms: [propext, Quot.sound]
2026-12-25T18:11:38.8754930Z 'GFG.S7LMA.expanding_cycle_max' depends on axioms: [propext, Quot.sound]
2026-12-25T18:11:38.8770860Z 'GFG.S7LMA.capacity_contradiction' depends on axioms: [propext, Quot.sound]
2026-12-25T18:11:38.8801498Z 'GFG.S7LMA.positive_digit_discharge' depends on axioms: [propext, Quot.sound]
```

These six finite declarations are verified; full analytic infinite pressure argument, complete CRT theorem, catalogue enumeration, universal plateau exclusion and mixed-cycle exclusion are not Lean-formalized.
