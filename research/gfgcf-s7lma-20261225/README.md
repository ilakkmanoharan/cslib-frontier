# GFG-10P-R7-S7-L-M-A research packet
Read GFG10PR7S7LMA.md. All catalogue results apply to the reconstructed rule definitions included in audit.py.
Run:
    python plateau.py > reproduced.json
    cmp evidence.json reproduced.json
    python -m unittest -v test_plateau
    lean GFG10PR7S7LMA.lean
The Lean file is limited to finite algebraic kernels; the analytic and catalogue-wide arguments are not fully formalized.
Universal plateau discharge and mixed-slope competing-cycle exclusion remain open. No bounded evidence is claimed as an unrestricted proof outside the proved one-sided cycle confinement theorem.
