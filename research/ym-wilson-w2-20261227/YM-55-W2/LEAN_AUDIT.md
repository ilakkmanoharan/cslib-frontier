# Lean verification — Wilson W2

CI on the original W2 code commit succeeded. Compiler version Lean 4.33.1, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. Four declarations per paper, 16 total. All were compiled and #print axioms audited: only propext, Quot.sound, and where applicable Classical.choice; one declaration has no axioms. No sorryAx, admit, or added axioms. The full analytic theorems, Wilson measures, gauge-group topology and reconstruction remain outside the Lean formalization. Nine exact synthetic regression tests passed both locally and in CI. See evidence/lean-compiler-extract.txt for the actual retained output.

Four declarations in YM-55-W2/lean/Certificates.lean.
