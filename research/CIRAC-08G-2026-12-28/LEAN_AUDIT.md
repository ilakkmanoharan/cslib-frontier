# Lean verification audit
Lean 4.19.0 (commit 6caaee842e94); all six predecessor modules and CIRAC08G replayed in a fresh temporary build.
18 new theorem audit reports in evidence/CIRAC08G.log; no sorryAx, sorry, admit or custom axiom in new module. Standard logical axioms reported: propext, Quot.sound, Classical.choice. The whole shell census uses analytic classical residue transfer; Lean proves the scaled bound conditional on its counting premise. The infinite-orbit last-exit reduction is analytic; its one-step arithmetic is verified.
Regression: 262112 seed/horizon checks in 13 dyadic shells (m=5..17); reproducible exact integer checks, not proof for arbitrary seeds.
