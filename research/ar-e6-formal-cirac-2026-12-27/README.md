# AR-E6-FORMAL v0.2 and CIRAC v0.1 — owner-side review

Ilakkuvaselvi Manoharan, Independent Researcher, ORCID 0009-0008-8073-5416. AI-assisted research preprints (CC BY 4.0); not peer reviewed. This PR is stacked on existing owner-fork PR #6 without waiting for it to merge. It is **not** an upstream submission or acceptance.

- AR-E6-FORMAL: [exact published paper](https://doi.org/10.5281/zenodo.25703567), [source and verification](https://github.com/ilakkmanoharan/ilak-conjectures/tree/2cc236504018348fdbc3aacfd5851ea3f28182e4/research/AR-E6-FORMAL-2026-12-27), 30 standalone Lean declarations, 96,085 finite regression cases.
- CIRAC: [exact published paper](https://doi.org/10.5281/zenodo.25703590), [source and verification](https://github.com/ilakkmanoharan/ilak-conjectures/tree/c2de1773a75b18cf5ca53a97a624d57937f2141c/research/CIRAC-2026-12-27), 10 standalone Lean declarations, 244,994 bounded census cases.
- [Prior canonical hosted kernel replay passed](https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/52213553931) on exact source; re-verification in this fork is a separate status. Lean 4.19.0 core Std only; full arbitrary-real phase, asymptotic, Fourier, mechanical-word and unrestricted cycle/divergence proofs remain open.

## Venue-specific next step
CSLib Frontier: assess finite symbolic-word/affine iteration helpers for reusable API, duplicates and integration; standalone source is not a Cslib library port.

Exact modules and audit details are committed in `research/ar-e6-formal-cirac-2026-12-27/`. Preserve upstream requirements and original attribution. No claim of Collatz convergence or full formalization.
