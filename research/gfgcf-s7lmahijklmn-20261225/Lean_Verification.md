# Lean verification (status at packaging)
Pinned Lean 4.19.0 / Mathlib v4.19.0. First run 51879268090, job 160394559016 at commit 8f14658109ae5090e21b2cff273f54de2afd10ef failed: extra tactic after solved goal, field-simp commutativity, and linarith normalization. It reported foundational axioms for record_count_bound, logarithmic_count_bound and last_exit; not_logSparse reported sorryAx caused by unsolved proof. Do not treat failed run as complete verification.
Repair commit 60283088cffaba2f082067a4e33a36355f77bfbb at run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51879671841/job/160395851103: revised checker is still in setup at packaging. Actual orbit membership, conditional convergence, finite barrier and epsilon/subsequence theorems added. Final pass/failure must be checked independently; see canonical PR 48. No claim of fully checked new Lean proof at packaging time. Ordinary mathematical proofs in the paper and exact computational certificates are separate evidence.

## Live update after deposit
Revised run 51880670431 failed solely at orbit_add. Four core lemmas (record_count_bound, logarithmic_count_bound, not_logSparse, last_exit) printed only foundational axioms; downstream orbit-dependent results reported sorryAx. Second repair commit c8b93dc0ea72f955246e68b455f2fcf53b22ce03 uses definitional reduction and congrArg, with fresh run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51881293739 pending. The original DOI release is immutable, and its earlier packaging-status receipt remains accurate.

## FINAL PASS (supersedes earlier statuses)
https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51881293739/job/160400991601
Checked commit c8b93dc0ea72f955246e68b455f2fcf53b22ce03, Lean 4.19.0 / Mathlib v4.19.0. Job SUCCESS; all steps SUCCESS. Output:
- record_count_bound: [propext, Classical.choice, Quot.sound]
- logarithmic_count_bound: [propext, Classical.choice, Quot.sound]
- not_logSparse: [propext, Classical.choice, Quot.sound]
- last_exit: [propext, Classical.choice, Quot.sound]
- record_actual_survivor: [propext, Quot.sound]
- not_logSparse_actual: [propext, Classical.choice, Quot.sound]
- no_injective_of_barrier: [propext, Classical.choice, Quot.sound]
- convergence_of_logSparse_and_cycle_exclusion: [propext, Classical.choice, Quot.sound]
No sorryAx or forbidden axioms in audited theorems; the workflow gate succeeded. This is a conditional convergence reduction; arithmetic sparsity and unrestricted cycle hypotheses remain open.
