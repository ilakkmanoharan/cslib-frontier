# YM-GR paper-first release receipts — 2026-12-27

Four independent manuscripts and PDF files, separate formal sources, audit logs and numerical regression tests. Canonical public delivery via SciLayer. These are research preprints, not independently peer-reviewed findings or a solution to the Clay Yang–Mills problem.

## Published preprints
- YM-GR-01: https://sci-layer.vercel.app/articles/ym-gr-01-stress-energy-curvature | PDF: https://sci-layer.vercel.app/papers/ym-gr-01-stress-energy-curvature/YM_GR_01_Research.pdf
- YM-GR-04: https://sci-layer.vercel.app/articles/ym-gr-04-weighted-energy-feedback | PDF: https://sci-layer.vercel.app/papers/ym-gr-04-weighted-energy-feedback/YM_GR_04_Research.pdf
- YM-GR-06: https://sci-layer.vercel.app/articles/ym-gr-06-gauge-flux-trapped-sphere | PDF: https://sci-layer.vercel.app/papers/ym-gr-06-gauge-flux-trapped-sphere/YM_GR_06_Research.pdf
- YM-GR-05: https://sci-layer.vercel.app/articles/ym-gr-05-curved-spacetime-spectral-gap | PDF: https://sci-layer.vercel.app/papers/ym-gr-05-curved-spacetime-spectral-gap/YM_GR_05_Research.pdf
SciLayer production commit: d6f4f9c2449669459853032f5282779f2e74a93f. All four live article pages observed. PDF Git blob hashes matched the owner repositories.

## Reproducibility
Lean CI: https://github.com/ilakkmanoharan/LemmaPilot/actions/runs/52180244714 (source f9b820bb4f2b968ca6c8da57df3ea6dbde873c83, job 161355707537). Twenty named supporting declarations checked; 2 axiom-free and 18 using only standard permitted axioms; sixteen Python regression tests passed. Each paper distinguishes mathematical derivations from Lean-checked elementary/discrete support and open continuum/PDE/QFT claims.

## Primary owner repositories: content commits
- LemmaPilot — https://github.com/ilakkmanoharan/LemmaPilot/pull/92 | `4fb6ac0ad35316113a4a9adfb8c020b9a5413de2`
- lemmalib — https://github.com/ilakkmanoharan/lemmalib/pull/31 | `b34fe118ef8789a7eb38040f13f5188e50974c81`
- ilak-conjectures — https://github.com/ilakkmanoharan/ilak-conjectures/pull/15 | `b7463085476373e9af1f679d50ef698147c71a36`
- SpacetimeGeometryLab — https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/27 | `4238359aaf2f9b65f0360129f06a2cee95adc739`
- LemmaPilot-evidence — https://github.com/ilakkmanoharan/LemmaPilot-evidence/pull/6 | `a04cbf26f05355bdd5b192c886b9d48013695e78`
- book_writing — https://github.com/ilakkmanoharan/book_writing/pull/5 | `a48ac157fa236cd5e780bb83f7cb9085de444686`
- LemmaPilot-backup — https://github.com/ilakkmanoharan/LemmaPilot-backup/tree/research/irc-2026-12-27/theory | `4fb6ac0ad35316113a4a9adfb8c020b9a5413de2` | exact content snapshot matched
- lemmalib-backup — https://github.com/ilakkmanoharan/lemmalib-backup/tree/research/irc-2026-12-27/theory | `b34fe118ef8789a7eb38040f13f5188e50974c81` | exact content snapshot matched
These are existing matching research PRs; no default branch merge is implied. Four paper PDFs and verification source/audits were compared across the primary destinations.

## External owner-fork archival PRs
- open-math-agents — https://github.com/ilakkmanoharan/open-math-agents/pull/32 | `e41e6dd97f46047922d0cc638b25e2f4ff5a8a8c`
- mathlib4 — https://github.com/ilakkmanoharan/mathlib4/pull/16 | `3446360ac88a99c32a5d649c800a1e55168111f0`
- cslib-frontier — https://github.com/ilakkmanoharan/cslib-frontier/pull/11 | `110d735cb45cf2c1d43c6d48588628d0d2dafedf`
- formal-conjectures — https://github.com/ilakkmanoharan/formal-conjectures/pull/6 | `0fa0754e302fc948872b6b2a197f7d49d11d920a`
- formal-papers-2026 — https://github.com/ilakkmanoharan/formal-papers-2026/pull/6 | `c946184e686da0801337b8aecb3121bb096cc247`
- TauCetiRoadmap — https://github.com/ilakkmanoharan/TauCetiRoadmap/pull/3 | `8ec407da8d73a202822bd1929ae3566024b5e1ed`
These are draft archive/review packages in the owner's forks, not submissions or merges in upstream LeftToSolve, Mathlib, CSLib, DeepMind Formal Conjectures/Formal Papers or TauCeti. Formal integration/venue eligibility requires separate review; do not relabel these as upstream accepted results.

## Paper-first routing rule
1. Assign a distinct research ID and proof status before making a research PR.
2. Prepare a self-contained paper, PDF and source, conjectures/reductions, limitations, citations and reproducible audit first.
3. Update matching primary research PRs first; mirror backups, retain exact proof evidence, and avoid duplicate PRs.
4. Publish public-safe preprints to SciLayer and verify live links. Route only eligible results to appropriate external venues and link receipts, not just intent.
5. Keep research-specific repositories on-topic. FractalDynamicsAtlas and CCChallenge are excluded for this EYM program. Respect private-only theory and author attestations.
6. Maintain one canonical ID and cross-reference the paper, proof, PR, CI, DOI and venue statuses; update receipts only after verification.
7. Historical PR reconciliation is a separate audit: this release does not certify that every earlier PR has a paper or all appropriate publication entries.

## Pending venues
## Zenodo — published
- Record: https://zenodo.org/records/25699713
- DOI: https://doi.org/10.5281/zenodo.25699713
- Report with all four independent preprint PDFs plus the reproducibility ZIP, CC BY 4.0, publication date 2026-12-27, author Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416. AI assistance disclosed. The ZIP contains the initial, pre-publication receipt snapshot; the repository receipt is updated after publication to avoid a circular checksum dependency.
- All five published Zenodo MD5 values matched the local files:
  - YM_GR_01_Research.pdf: 7e03cd5b69750b8c5d78828f5c55bda5
  - YM_GR_04_Research.pdf: f73569ff8a2f20a959257df3b02ec0ad
  - YM_GR_05_Research.pdf: f415cadfd0ae2a3edffc84b6677c521c
  - YM_GR_06_Research.pdf: bbaeaea8334845247905d8b6cabd958c
  - YM_GR_Four_Papers_Research_Packet.zip: a5c6c273d24dd30c2a54fe0eb321c5ea

## Google Scholar
- Manually added and verified the grouped Zenodo research report citation on https://scholar.google.com/citations?user=15tm5G8AAAAJ
- Citation: https://scholar.google.com/citations?view_op=view_citation&hl=en&user=15tm5G8AAAAJ&citation_for_view=15tm5G8AAAAJ:9yKSN-GCB0IC
- Manual profile entry is not proof of search indexing; profile is flagged as email-unverified.

## Pending venues
- ORCID identity linked on published Zenodo record, but ORCID work list update not confirmed; direct ORCID sign-in required.
- alphaXiv Publish reopens the existing RS-35 draft. Left untouched; new papers not published there. Existing author/originality review remains unresolved.
- arXiv: independent author/mathematical review and submission required; not submitted.
- Figshare: no duplicate deposit.
- No duplicate DOI or unverified indexing claim.
