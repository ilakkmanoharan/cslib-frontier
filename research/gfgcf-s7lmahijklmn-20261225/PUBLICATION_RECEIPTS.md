# M-N research and publication receipts — 2026-12-25
Author: Ilakkuvaselvi Manoharan. ORCID https://orcid.org/0009-0008-8073-5416. AI-assisted preprint, independent review pending.

## Public research record
- **Zenodo published:** https://doi.org/10.5281/zenodo.25645028 (https://zenodo.org/records/25645028), Version 1.0, CC BY 4.0. Both public file MD5 values checked against the uploaded bytes.
- PDF MD5 f64408ab8443391091902986f4c3faff; SHA256 890e6ac7a9f62d9c8da57c39a14232746692b5efaae84d856eb642e51928c882.
- ZIP MD5 67fb2999780d5744164632c4f0d35f1b; SHA256 9900c7a0f30fd1cbbc17dfb654fe9273262782f39e4e403c0344d91d351b1921.
- **SciLayer submitted:** https://sci-layer.vercel.app/submissions?submitted=arithmetic-last-exit-barriers-and-multiscale-strict-survivor-packing-my3ruiml . UI confirmed manuscript upload; public indexing and review not confirmed.
- **CCChallenge:** Collatz-specific bibliography record filled; title search found no exact duplicate, but automatic citation-key conflict with existing Manoharan2026 entries rejected registration twice. Draft retained; no new published citation key claimed.
- ORCID linked to the Zenodo author metadata. Separate ORCID Works entry and Google Scholar indexing not verified.
- alphaXiv: no new publication; preserve existing draft and do not make personal authorship/originality attestations or overwrite it.
- arXiv, Figshare: not submitted; venue compliance, independent author review, and avoidance of duplicate DOI publications. No peer review or upstream acceptance claimed.

## Arithmetic verification
- 237/237 last-exit barriers; 61 clocks (60 reconstructed maps plus shortcut Collatz); 1,015,845 finite seed obligations; zero genuine strict survivors in classified finite intervals.
- 122/122 exact e=13,14 cycle cases, no total-period cap; 2,557,128,270 obligations with multiplicity. Independent replay verified all 122 thresholds and 93 distinct covers.
- 13,851 cell pairs and 68,319 exact membership comparisons.
- Actual cofinal barriers, unrestricted strict-survivor sparsity and competing-cycle exclusion remain open.

## Lean (live status; immutable deposit retains packaging snapshot)
- First run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51879268090 failed.
- Revised run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51880670431 failed at orbit_add, one unsolved goal. Kernel axiom output for record_count_bound, logarithmic_count_bound, not_logSparse, last_exit was [propext, Classical.choice, Quot.sound]; downstream orbit-dependent theorems reported sorryAx because orbit_add was not closed. Do not claim complete verification.
- Second repair c8b93dc0ea72f955246e68b455f2fcf53b22ce03 replaces the tactic with definitional reduction and congrArg. Fresh run https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51881293739 started; completion not yet confirmed. Published v1.0 bytes not altered. The live source and checker receipt are independent of immutable v1.0.

## Research routing
The following existing owner-side PRs receive the M-N material or appropriate roadmap:
- https://github.com/ilakkmanoharan/FractalDynamicsAtlas/pull/48
- https://github.com/ilakkmanoharan/LemmaPilot/pull/89
- https://github.com/ilakkmanoharan/LemmaPilot-backup/pull/7
- https://github.com/ilakkmanoharan/lemmalib/pull/29
- https://github.com/ilakkmanoharan/lemmalib-backup/pull/7
- https://github.com/ilakkmanoharan/ilak-conjectures/pull/11
- https://github.com/ilakkmanoharan/LemmaPilot-evidence/pull/4
- https://github.com/ilakkmanoharan/book_writing/pull/3
- https://github.com/ilakkmanoharan/open-math-agents/pull/30
- https://github.com/ilakkmanoharan/mathlib4/pull/15
- https://github.com/ilakkmanoharan/cslib-frontier/pull/9
- https://github.com/ilakkmanoharan/formal-conjectures/pull/4
- https://github.com/ilakkmanoharan/formal-papers-2026/pull/4
- https://github.com/ilakkmanoharan/TauCetiRoadmap/pull/1
- https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/19 — routing rules only; no GFG manuscript or source.

These are owner-side research PRs, not claims of upstream acceptance or merge. Existing branches are reused to avoid duplicate PRs.

## FINAL supervening Lean verification — PASS
The corrected run at commit c8b93dc0ea72f955246e68b455f2fcf53b22ce03 completed successfully, including Kernel and axiom audit. Job: https://github.com/ilakkmanoharan/FractalDynamicsAtlas/actions/runs/51881293739/job/160400991601.
All eight audited new declarations depend only on propext, Classical.choice, Quot.sound (record_actual_survivor uses only propext and Quot.sound). No sorryAx or nonstandard axioms in the checked declarations; the workflow's forbidden-axiom gate passed. This supersedes the pending verification entries above without changing the immutable v1.0 deposit. The result is a verified **conditional reduction**, not a proof of strict-survivor sparsity, unrestricted cycle exclusion, or full convergence. Exact arithmetic enumerator remains computationally verified, not fully formalized in Lean.
