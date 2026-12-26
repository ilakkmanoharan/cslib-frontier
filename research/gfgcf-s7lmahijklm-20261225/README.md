# GFG L-M research packet
61 clocks: 60 reconstructed catalogue systems and shortcut Collatz. AI-assisted working research, not peer reviewed. L-M4 and unrestricted convergence are open.

Reproduce: python3 reverse_cells.py > rebuilt_reverse.json; cmp reverse_cells.json rebuilt_reverse.json
Compile: cc -O3 -Wall -Wextra -std=c11 cylinder_descent.c -o /tmp/gfglm-cylinder
Repeat completed covers: python3 run_partial_cover.py /tmp/gfglm-cylinder > rebuilt_cover.json; cmp cycle_cover_partial.json rebuilt_cover.json
Full threshold run (can be expensive): python3 cycles_11_12.py > thresholds.json
Full cover (only after full thresholds): python3 run_cycle_cover.py /tmp/gfglm-cylinder > cycle_cover.json
Lean: lake update; lake exe cache get; lake build GFG10PR7S7LMAHIJK; lake env lean GFG10PR7S7LMAHIJKLM.lean
See Lean_Verification.md for actual verification status, CYCLE_AUDIT.md for partial cases, MILESTONES.md, and the paper. SHA256SUMS records exact files.
