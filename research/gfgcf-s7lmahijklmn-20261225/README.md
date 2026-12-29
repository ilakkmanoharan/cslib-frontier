# GFG M-N: Arithmetic Last-Exit Barriers and Multiscale Strict-Survivor Packing

AI-assisted research by the LemmaPilot project. Independent human review pending.
61 clocks = 60 reconstructed maps plus shortcut Collatz. General convergence,
cofinal last-exit barriers and unrestricted competing-cycle exclusion remain open.

## Reproduce
Python 3.12, standard library, GCC/G++ supporting unsigned 128-bit integers.
- `python multiscale.py > multiscale.json` (exact reverse composition and last-exit cells)
- `python return_graph.py > return_graph.json` (complete finite first-return graph classification)
- `gcc -O3 cylinder_descent.c -o /tmp/gfgmn-cover`
- `python cycles_13_14.py threshold 6 > thresholds.jsonl` (rational threshold sieve; Menger can be slow)
- `g++ -O3 menger_profiles.cpp -o /tmp/gfgmn-menger`
- `python menger_threshold.py /tmp/gfgmn-menger 13 14 > menger_thresholds.jsonl` (exact outward-rounded fixed point)
- `python cycles_13_14.py cover 5 /tmp/gfgmn-cover > covers.jsonl` (each distinct threshold; include Menger thresholds in combined input or run separately).
- `python verify_release.py` verifies complete case coverage, counts, independent finite comparisons and final receipts.
- `python replay_cycle_certificates.py /tmp/gfgmn-cover /tmp/gfgmn-menger` recomputes every threshold and distinct exact cover from the release ledger.
- Lean 4.19.0 / Mathlib v4.19.0: `lake update && lake exe cache get && lake build GFG10PR7S7LMAHIJKLM && lake env lean GFG10PR7S7LMAHIJKLMN.lean`.
- `python render_paper.py` (requires matplotlib, ReportLab, Pillow and DejaVu fonts).

The two earlier rounds and newly reported run results are described in Lean_Verification.md.
The merged cycle_audit.json contains all 122 cases and relevant cover results. Covers
count seed obligations with multiplicity where thresholds coincide. Exact arithmetic
certificates have ordinary proof explanations; the full C enumerator is not Lean-verified.
