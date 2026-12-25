# GFG-10P-R7-S7 — draft contribution staging

Candidate reusable termination/canonical digit staircase lemmas, independent of Collatz. The standalone Lean source is not wired into the CSLib namespace/build and should be integrated only after maintainer review.

Open statement (not proved): every realized positive-integer itinerary of each reconstructed catalogue map satisfies liminf p_w(L)/L <= 6/5. Conditional on prior R7-S separation this is equivalent to eventual orbit periodicity. Competing cycles remain open.

Proved supporting results: nested CRT cylinders, monotone least-positive representatives, exact unit-map lift digit recurrence, information-to-least-seed lower bound almost surely, full-complexity finite-prefix survivor controls. Only five finite/arithmetic supporting Lean declarations are formalized. Kernel job 160109345958 passed for source commit e193fa5b5b43d9c6d3ff34b1ae968b2d2fdc76a5; only Lean standard axioms. The probabilistic/infinite arguments are ordinary mathematics; 46/60 unit maps plus shortcut, no general convergence claim.

AI-assisted research, Ilakkuvaselvi Manoharan (ORCID 0009-0008-8073-5416). Review originality, catalogue provenance, licensing and compatibility before upstream submission.

Source CI: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51790134459
Public research archive branch: https://github.com/ilakkmanoharan/ilak-conjectures/tree/research/gfgcf-2026-12-25
Expected paper: https://sci-layer.vercel.app/articles/gfgcf-lift-staircase-symbolic-entropy
