# Local kernel audit
Lean 4.19.0 (core Std; no Mathlib), 30 explicitly printed axiom reports, compiler exit 0. Only propext, Quot.sound, Classical.choice appear. No sorryAx, no custom axioms, no sorry/admit. Log: evidence/Lean.log.
Exact finite tests: 96,085 cases (2,044 prefix/affine, 101 cutoff seeds, 93,940 rational phase factor cases); evidence/regression.json. These are regression tests rather than global verification.
Historical AR-E6 14 declarations and CIRAC v0.1 10 declarations checked separately; do not conflate with the 30 supplement declarations.
