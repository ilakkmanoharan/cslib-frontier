# L5 Lean audit — verified on 2026-12-27 (America/Chicago)

Pinned Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Hosted compiler and axiom audit passed on all six companion files; 24 declarations (including the reused L5C scaled two-level certificate) and 16 exact finite regression tests passed. Allowed axioms only propext, Classical.choice, Quot.sound. No sorry/admit/custom axioms. Local compiler unavailable; hosted CI actually ran. First attempt failed on reserved identifier prefix; renamed pref and reran successfully. The checked source contents are archived in the canonical public branch, with SHA256SUMS. No Wilson integration, Hilbert-space analysis, physical uniform estimate or continuum proof is kernel-formalized. Public log below includes only mathematical audit output; full receipt retained in authorized private source archive.

```text
leanprover/lean4:v4.33.1 installed - Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
Lean (version 4.33.1, x86_64-unknown-linux-gnu, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6, Release)
'YML5A.twist_involutive' does not depend on any axioms
'YML5A.twist_free' depends on axioms: [propext]
'YML5A.orbit_invariant' does not depend on any axioms
'YML5A.terminal_increment' does not depend on any axioms
'YML5B.seed_invariant' depends on axioms: [propext]
'YML5B.binary_overlap' depends on axioms: [propext, Quot.sound]
'YML5B.binary_marginal' depends on axioms: [propext]
'YML5B.bounded_mass_split' depends on axioms: [propext, Quot.sound]
'YML5C.good_bad_budget' depends on axioms: [propext, Quot.sound]
'YML5C.three_level_budget' depends on axioms: [propext, Quot.sound]
'YML5C.prefix_tail_slack' depends on axioms: [propext, Quot.sound]
'YML5C.scaled_two_level_loss' depends on axioms: [propext, Quot.sound]
'YML5D.min_weight_left' depends on axioms: [propext]
'YML5D.min_weight_right' depends on axioms: [propext]
'YML5D.weighted_pair_bound' depends on axioms: [propext, Quot.sound]
'YML5D.two_pass_domination' depends on axioms: [propext, Quot.sound]
'YML5E.two_component_energy' depends on axioms: [propext, Classical.choice, Quot.sound]
'YML5E.component_comparison' depends on axioms: [propext, Quot.sound]
'YML5E.exit_weight_bound' does not depend on any axioms
'YML5E.scale_preserving_sum' does not depend on any axioms
'YML5F.ceiling_bound' depends on axioms: [propext, Quot.sound]
'YML5F.comparison_chain' does not depend on any axioms
'YML5F.scaled_transfer' does not depend on any axioms
'YML5F.microscopic_rounding' depends on axioms: [propext, Quot.sound]
Ran 16 tests in 0.092s
OK
```
