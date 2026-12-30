# Project Instructions

cslib-frontier is a Lean 4 library for upstreaming to `leanprover/cslib` (`CslibFrontier.` →
`Cslib.`, documented Mathlib math, or `-- upstream:` scaffolding). Follow
`.lake/packages/cslib/{AGENTS,CONTRIBUTING,CODESTYLE}.md`; see [CONTRIBUTING.md](CONTRIBUTING.md),
[ROADMAP.md](ROADMAP.md), and `roadmap/`.

## How to read these instructions

Quick summary under the 20 KB client cap; linked `policy/*.md` files are binding. Read from current
`main` on start/resume ([sync rules](policy/workflow.md#staying-current-with-these-instructions)).
Explicit user directions control; surface conflicts.

| Task | Binding policy |
|---|---|
| Statements, definitions, encodings, security | [policy/statements.md](policy/statements.md) |
| Public declarations & API taste | [policy/taste.md](policy/taste.md) |
| Review, verdicts, holds, queueing, restacks | [policy/review.md](policy/review.md) |
| Roles, backpressure, ownership, long proofs | [policy/workflow.md](policy/workflow.md) |
| Builds, CI, tests, file rules, upstream pins | [policy/build-and-files.md](policy/build-and-files.md) |

## What matters most

1. [State what you prove](#faithful-headlines): never assume the hard part or overclaim.
2. [Reuse existing results](#placement-and-reuse): reject restatements, parallel APIs, unused surface.
3. [Review](#review-cycle) checks fidelity, design, and removals; Lean checks proofs.
4. [Finish cleanup and migrations](#completion-and-scope) even when CI passes.
5. [Use the merge queue](#approve-and-queue) for every merge into `main`.
6. [Protect shared machines and checkouts](#repository-isolation).
7. State what was proved, assumed, or unchecked. Never call agent review human.

## New statements and definitions

Verify source versions, locators, and exact quotes; label original math; search
[canonical spines](manual/canonical-spines.md); add non-vacuity and boundary witnesses
([policy/statements.md](policy/statements.md#new-statements-and-definitions)).

### Faithful headlines

Match cited source model, quantifiers, hypotheses, resources, and conclusion; land weaker stand-ins
only as rule-2 named steps (`…_of_…`, opening with the gap, objective open; #5293); block vacuity;
delete/demote superseded stand-ins across code, docs, ROADMAP, and [results](results/README.md)
([rules 1–4](policy/statements.md#faithful-headlines)).

### Structures for domain objects and records

Use documented `structure`s with named fields—never tuple synonyms, bare products in problem sets,
or `.1.2` chains (#1764, #4385; `frontier_lint.py projections`); keep `×` for combinators, math
products, and uncurried pairs ([details](policy/statements.md#structures-for-domain-objects-and-records)).

### Encodings in statements

Follow [rules 1–8](policy/statements.md#encodings-in-statements) (`check_encoding_readability.py`):
documented reducible `abbrev` for ≥3× compound encodings (never `def`/`local notation`), named
domain encodings, `enc_structure` + `"encoded words unchanged"` witness, visible representation
choices, no `enc%` (#1830), general encoding for restricted classes.

### Security theorems

Assume only named hardness assumptions ([assumptions.md](manual/programs-crypto-and-probability/assumptions.md)),
admitted adversary class, and source-given component properties—never constructed-object properties,
idealized own algorithms, or post-adversary `∃`. Provide explicit reductions with efficiency
witnesses; lead with asymptotics (`check_hardness_assumptions.py`, `check_reduction_witnesses.py`,
`check_security_premises.py`; [details](policy/statements.md#security-theorems)).

## Review cycle

Follow [reviewer conduct](review/rubrics/_conduct.md) on every head.
Every PR requires [independent non-author agent review](policy/review.md#review-cycle) (same
account in separate context allowed; never wait for human review): check headlines & hypotheses
(i)–(iv) first; run separate [6-point source checks](policy/statements.md#the-cited-result-is-the-unit-of-quality)
(parallel fresh context encouraged, same-fleet/account allowed); use the `SigSnapshot` (#17900,
`check_sig_unchanged.py` strict mode from trusted `main`) fast-lane on unchanged-signature
refactors while still inspecting unchecked surfaces, long-proof/ROI rules, and the 5-field
[review record](policy/review.md#review-record); block only on
[hard blockers](policy/review.md#severity-tiers-hard-blockers-vs-non-blocking-notes) (do not
bounce `SigSnapshot`-clean net-negative refactors over non-blocking polish); require
[removals](policy/taste.md) and the
[first real property](policy/taste.md#prove-the-first-real-property-with-the-definition); fresh
whole reviewer after [substantial changes](policy/review.md#fresh-review-after-substantial-change).

### Approve and queue

Write-access non-authors queue via `scripts/queue_pr.py` from trusted `main`; authors never queue;
**all merges to `main` use the merge queue** ([details](policy/review.md#approve-and-queue)).
Follow the [narrowed `#13224` maintainer sign-off scope](policy/workflow.md#closing-the-loop-post-mortems-and-front-door-hardening)
(required for CI gate weakening, baseline/allowlist additions, workflow/permission changes,
`policy/`/`AGENTS.md` relaxations, and non-exempt net-positive meta-directory changes; purely
additive `tools/viz/`, `scripts/test_*.py`, strictly stricter `scripts/` checks, non-weakening
broken-CI/tool bug fixes, and non-weakening net-zero/net-negative cleanups are exempt).

### Verdicts, claims and holds

Write-access accounts only ([exact formats](policy/review.md#verdicts-claims-and-holds)): `CLAIM`
first (≤45m, 1 renewal); non-maintainer `HOLD` capped at **one non-renewable ≤2h window**
(`owner=ci-wait:<id>` ≤25m, tool-capped) and **must not impose stricter-than-policy gates** (e.g.,
outside-fleet source checks); expiry never waives required reviews, maintainer sign-off, or
dependencies; `Supersedes:` for overrides; sweep expired holds and 12h unreviewed heads.

### Restacks

Merge `main` only for conflicts, CI fixes, or landed lower layers; dequeue before pushing; use
`scripts/restack_mechanical.py`, verify via `scripts/check_restack.py` from `origin/main`
([details](policy/review.md#restacks)), never `merge=union`.

## Proof hygiene

Deviate only when a rule worsens the case (explain in PR and propose amending it):

- No `sorry`, custom `axiom`, `native_decide`, or library `opaque` (`check_hygiene.py`).
- New `.lean` files ≤2000L; no new `Foundations/` → downstream imports (`check_foundations_layering.py`).
- `maxHeartbeats` / `maxRecDepth` need a comment; >200000 / 512 or 0 need allowlist entries (`scripts/{heartbeat,rec_depth}_allowlist.txt`).
- No `@[simp]` on machine step functions/transition tables; non-terminal `simp` → `simp only` (terminal with `omega`/`linarith`/`nlinarith`/`norm_num`/`ring`/`grind`/`tauto`/`lrat_tauto`; `linter.flexible`, `check_hygiene.py`).
- Prefer term-mode `def`s and `do` for sequential monads (keep explicit `bind` in bind laws, `PMF.bind`, point-free).
- Before first release, migrate clients and delete old APIs in the same PR (upstream shims excepted).
- `lake exe check_axioms` audits all library axioms; never add standard-3 (`{propext, Classical.choice, Quot.sound}`) `#print axioms` guards, and put strict-subset guards in the epic's own test module.
- Supply at least one satisfying instance for bound-bundling structures.

## Agent roles and task ownership

State your role ([worker](policy/workflow.md#workers) default or
[coordinator](policy/workflow.md#coordinators)); never self-approve. Follow
[global backpressure](policy/workflow.md#global-backpressure) and
[improvement share](policy/workflow.md#improvement-share) (≥1/5 for ≥10 PRs/wk).

### Completion and scope

Finish cleanup/migrations before approval; keep [original objectives visible](policy/workflow.md#completion-and-scope)
(*completed* / *milestone completed* / *not planned*).

### Durable records

One issue per substantial scope with closure criteria; small fixes go straight to a PR. Record
validation/review once in the PR; close completed issues at landing.
Before closing for inactivity, [check in and allow a full week](policy/workflow.md#checking-interest-before-closing-issues).
Anyone’s reply resets the clock. This applies to bulk cleanup too.

### Workers

Claim ownership; post `RELEASED` before stopping; respect [takeover](policy/workflow.md#workers)
waits (24h, 6h same-account); validate and update manuals; fix `REQUEST_CHANGES` first (48h → draft;
7d/14d stale-draft close); never self-approve.

### Coordinators

Review first; resolve ownership/conflicts; queue validated heads and monitor MQ batches; follow
[landmark priorities](policy/workflow.md#landmark-first-work-selection) and
[refactor ROI bar](policy/workflow.md#refactor-roi-bar).

## Working on changes

Use branches/isolated worktrees, preserve credit, cap [stacked chains](policy/review.md#stacked-chains) at 3 layers.

### Repository isolation

Never import reconstructed objects, add shallow boundaries, repair shared history, touch others'
refs/worktrees, run `git stash` in a shared checkout, or run `pkill -f`. Isolate build outputs and
cap concurrent Lean builds ([troubleshooting](manual/workflows/troubleshooting.md#diagnose-too-many-open-files-in-system)).

### Placement and reuse

Search library/CSLib/Mathlib/core first (`parallel_defs.py --theorems`). Never re-prove lemmas
privately; put shared APIs in the [lowest suitable topic module](policy/workflow.md#placement-and-reuse),
never hubs (#569); minimize `@[expose]`; never fork APIs to avoid imports (`assert_not_exists`).

### Improving library ergonomics

Fix friction in the original PR ([deferral](policy/workflow.md#improving-library-ergonomics) needs
technical dependency, coordinator approval, linked issue). Triage long proofs read-only first
([details](policy/workflow.md#targeting-long-proofs)).

### Check the API through its callers

Inspect and name a representative caller and nearby siblings before handoff
([details](policy/workflow.md#check-the-api-through-its-callers)).

## Writing in issues and PRs

Lead with problem, idea, and benefit for a newcomer, then validation and AI disclosure
([details](policy/workflow.md#writing-in-issues-and-prs)). No CI polling or agent chatter in PRs.

## Lean development: use the Lean MCP server first

Bootstrap with `scripts/cache/ensure.sh`; use Lean MCP, `scripts/build.sh <targets> --wfail
--iofail`, and `scripts/worktree.sh` ([details](policy/build-and-files.md)).

## Validation sequence

Docs-only: check consistency, links (`check_operator_manual.py`), and changed Lean examples. Fast local check: `python3 -B scripts/cslib_check.py` or
`scripts/check.sh --focused` / `--quick --no-full-fallback` (exit 3 → focused + CI). Lean/build
PRs require [full validation](policy/build-and-files.md#validation-sequence) at final head (hosted
CI counts):

```bash
lake build --wfail --iofail @cslib-frontier CslibFrontierResults
lake test --wfail --iofail
python3 -B scripts/run_linter.py
python3 -B scripts/lint_style.py
lake exe checkInitImports
lake exe check_axioms
```

Lake discovers `CslibFrontier/`, `CslibFrontierResults/`, and `CslibFrontierTests/` via
`.submodules` globs (no checked-in root barrels); follow
[test placement rules](policy/build-and-files.md#what-belongs-in-cslibfrontiertests).

## File rules

Mirror cslib paths/namespaces (`Turing`, `Cslib.*`, `Cslib.ForMathlib.*`; `check_root_namespaces.py`);
use [file template](policy/build-and-files.md#file-rules) (`module`, `-- upstream:`, Apache header);
publicly import `CslibFrontier.Init`; search upstream first; bit strings in `Cslib.BitString`
(`+`, `^^`); `references.bib` key order (`check_hygiene.py`); subtree `AGENTS.md` ≤4 KB (author
aid only, never review criteria).

## Staying current with upstream

Pin upstream `main` SHA (`check_pin.py`, `bump_next.py`); replace adopted files with deprecated
shims in the same commit and account for all
[`cslib-frontier-adaptation`](policy/build-and-files.md#upstream-changes-labelled-for-adaptation)
PRs ([details](policy/build-and-files.md#staying-current-with-upstream)).

## Design commitments (do not re-litigate casually)

- Pin upstream cslib `main` SHA; never a fork.
- Parametric `Turing.Cfg`/`Turing.Action` (`Id` → `MultiTapeTM`, `Set` → `MultiTapeNTM`).
- `@[fun_prop]`, `iterate_spec`, Aesop `polytime`; plain computability (`ComputableInPolyTime`)
  with independent bounds (tidy calculus being deleted #862 except Machines kernel).
- Programs are `PFunctor.FreeM` values; clocked runs are programs; universal machine is a certified interpreter.
- Runtimes are Word-RAM or multi-tape TM theorems; `TimeM` is permanently forbidden (#7636, #6301; `check_timem.py`).
- Never cite unpublished "A Small Calculus of Finite Computation".

## PR titles (for upstream PRs and here)

`type(scope): description`, `type` ∈ `feat|fix|doc|style|refactor|test|chore|perf|ci`, no trailing
period. Disclose AI assistance per cslib policy.

## Mandatory paper-first research lifecycle — owner directive, 2026-12-27

**Owner-fork scope:** The following owner research workflow applies only to the user's research archival branches and eligible owner contributions. It is not an upstream contribution policy. Preserve the original upstream guidelines, required proofs/statements, exact submission protocol, review queues and scope. Do not include this policy or archival packets in an upstream contribution unless its maintainers explicitly request them.

Apply to every substantive owner research task, conjecture, reduction, lemma, counterexample, proof, formalization, experiment and milestone, including historical research PRs. This supplements existing topic routing, verification, privacy and contribution rules; where earlier text places paper writing after acceptance, prepare the draft before a research PR and revise it after review/acceptance. It does not require a paper for routine software maintenance, policy-only changes, third-party submissions, or upstream platform workflow steps that prohibit extra files.

1. **Paper first.** Assign a stable research ID, author, date/version, topic and provenance. Prepare a self-contained editable manuscript and PDF with abstract, background/citations, numbered objectives/questions, precise definitions and assumptions, conjectures, reductions, proofs, counterexamples, experiments, limitations, open obligations, next steps, AI-assistance disclosure and reproducibility instructions. State the exact scope of each mathematical result; distinguish known results from proposed conjectures, novel claimed results and restricted examples.
2. **Formal verification.** Formalize eligible results in Lean using pinned definitions and toolchain; run actual compiler/kernel, axiom audit and relevant tests on the exact source. Archive logs (including failures), CI links, commit IDs and checksums. No sorry/admit or unauthorized axioms in verified results; never label unchecked candidates, numerical evidence, imported assumptions or synthetic tests as proof. Open conjectures may remain explicit open statements (including venue-required placeholders); never invent a proof or fake an audit. Independently review mathematical fidelity.
3. **Primary repositories first.** Maintain private LemmaPilot as source of record, exact LemmaPilot-backup and LemmaLib/lemmalib-backup mirrors using existing workflow and verified refs; update authorized public-safe LemmaLib, ilak-conjectures, LemmaPilot-evidence and book_writing; route only relevant spacetime/gravity work to SpacetimeGeometryLab and only Collatz/fractal dynamics to FractalDynamicsAtlas. Keep topic-specific source, manuscripts, Lean code, tests, provenance, and exact evidence. Preserve earlier versions, privacy, attribution and access restrictions.
4. **PR management.** Link each research PR to its matching manuscript/PDF, exact statement, source, dependencies, verification scope and publication register. Reuse matching research PRs; separate genuinely independent results. Preserve prior revisions before updating external PRs; correct inaccurate claims, track CI and reviewer feedback. Never rewrite history, reopen/modify closed or third-party work without authorization, bypass leases, or claim an owner-fork draft is upstream accepted. Do not make duplicate PRs just to increase counts.
5. **Eligible distribution.** Consider owner research forks Open Math Agents/LeftToSolve, Mathlib, CSLib Frontier, Formal Conjectures, Formal Papers 2026, TauCeti and other eligible venues. Prioritize SciLayer direct GitHub-to-production workflow and Zenodo (CC BY 4.0 where permitted); consider alphaXiv, ORCID, Google Scholar, arXiv, Figshare, Palomar and CCChallenge (Collatz only). Follow venue scope, license, moderation, authorship, review, AI-use and DOI policies. Do not overwrite pending drafts, make personal attestations, publish private-only material, duplicate deposits or send indiscriminate submissions. Check existing title/DOI and verify observed receipts. Manual profile entries are not search indexing; preprints are not peer-reviewed.
6. **Research folder and receipts.** Use a topical research or theory folder with README, manuscript source and PDF, numbered conjectures/reductions/open problems, Lean sources, experiments/tests, audit, publication receipts, release notes and SHA256SUMS. Record canonical research ID, pinned commits, PR URLs/status, exact paper links, DOI/version/license, CI/kernel/axiom/test status, each eligible or blocked venue, prerequisites and next objective. Verify canonical public links and matching backup state; never expose credentials, restricted evaluations, private logs, leases or confidential data.
7. **Retrospective reconciliation.** Inventory all existing owner-authored research PRs across open/closed/merged states and map each to a canonical research ID, existing artifacts and verified links. Deduplicate mirrored and overlapping milestones, preserve historical commits/attribution, and distinguish original evidence from new work. Restore missing existing paper/source/evidence references first; for genuinely missing papers prepare a faithful paper using exact primary sources, and formalize/prove only mathematically justified statements. Record open proof obligations and unavailable evidence explicitly. For closed/merged PRs, add a non-destructive archive reconciliation entry and linked follow-up only when appropriate, rather than rewriting history. Maintain a per-PR coverage and gap register; prioritize missing papers, valid Lean candidates and missing verified publication links, then review remaining unresolved items. A filename, draft, candidate or historical claim is not proof, publication or full reconciliation.
8. **Definition of done.** A milestone is complete only when its mathematical investigation and sources are documented, eligible proofs actually verified, relevant primary archives and backups checked, PRs and suitable venues processed, receipts verified and outstanding blockers/next steps stated. Track unfinished retrospective obligations explicitly; do not report full completion if any remain.

Canonical publication identity: Ilakkuvaselvi Manoharan, ORCID https://orcid.org/0009-0008-8073-5416. Scholar https://scholar.google.com/citations?user=15tm5G8AAAAJ. Respect collaborative bylines and confidential authoring. Follow repository-specific and upstream rules; this is an owner-research workflow, not a reason to transfer unrelated content or change upstream policy.

## Decomposition-first formalization and publication automation (2026-12-27)

For every research objective, first construct a dependency DAG of the smallest meaningful mathematical statements: definitions, exact hypotheses, invariants, elementary lemmas, analytic estimates, existence/uniqueness, limits/regularity, counterexamples, then the precise target theorem. Assign stable IDs, paper/PR links, proof-status tags, and a next decisive obligation. Formalize **in increasing dependency order**; keep reducing hard goals into smaller provable pieces and continue toward the full continuum theorem. Use actual domain structures (real/complex functions, norms, measures, derivatives, integrals, PDE/geometry, as appropriate), not integer proxies as replacements. A finite abstraction may be valuable only with an explicit abstraction map and scope. Never strengthen proof claims, weaken the original target, add an axiom or disguise an unproved hypothesis to pass the checker.

For Formal Conjectures, write the complete faithful Lean statement, with imports, definitions, source, category, exact hypotheses, and mathematical equivalence/faithfulness check. An explicitly open statement is not a proof and must stay marked open; no sorry/admit in a result designated verified. If libraries are missing, formalize the smallest genuine dependencies and retain the exact unresolved statement and blockers; do not submit arbitrary or already-solved arithmetic. For Formal Papers, pursue an end-to-end formalization of the actual manuscript, including analysis/continuum steps; track theorem-by-theorem what has and has not been compiled, with toolchain, axiom audit, regression and CI receipts. Keep modular independent PRs, do not claim whole-paper formalization until all required results are verified. Check upstream scope, contribution/AI policies, licenses, existing declarations and duplicate PRs before any submission. Distinguish personal fork draft PRs from upstream submissions and merge status.

For LeftToSolve, search both mathematics and physics catalogs for exact open targets and their accepted-proposal/checker rules. Map each tiny lemma to an existing target only if faithful; attempt tractable reductions and record failed attempts. Propose genuinely new research-level open statements using the required format, never present an unrelated lemma or a partial inequality as a solution to a stronger target. For Mathlib and CSLib/CSLib Frontier, check the actual current API, mathematical usefulness, relevance and duplication; stage reusable in-scope lemmas with tests, rather than forcing a submission. For TauCeti, match an existing human-approved roadmap and its precise signature, or prepare a scoped proposal for human review.

Automate manuscript checks, reference verification, proof audit, metadata/AI disclosure, duplicate search, file upload, receipt capture and DOI/ORCID/Scholar reconciliation where supported. Use appropriate alphaXiv AI Track for substantially AI-authored work and record author-authorized representative submission. Never assert that the author personally reviewed material or grant publication rights without truthful confirmation; where venue policies require author accountability, rights or consent, obtain/record explicit authorization applicable to the particular manuscripts and ensure eligibility. Do not reuse a manuscript-specific attestation indiscriminately. Complete authorized eligible submissions rather than stopping at a prepared draft without explaining the concrete blocker. Prefer one canonical DOI per intellectual output, link related records and versions, distinguish manual profile entries from search indexing, and verify remote publication and checksums when possible. Do not duplicate, overwrite pending drafts, cross private/public boundaries, or fabricate achievements or author attestations.

## Owner authorization — Zenodo CC BY 4.0 (2026-12-27)

The owner expressly approved applying **Creative Commons Attribution 4.0 International (CC BY 4.0)** to eligible Zenodo drafts explicitly awaiting the author's license confirmation, and publishing them once the files and metadata have been checked. Record this as the default manuscript-license choice for eligible author-owned research; do not request the same license confirmation again for the approved pending drafts. This does not relicense other people's work, third-party software, existing published records, or restricted/private-only material; it does not waive any separate authorship, originality, AI disclosure, author-review, consent, independent-review or venue requirements.

Before publishing: confirm the draft identity, complete manuscript and associated files, author/ORCID and metadata, appropriate license and rights, AI disclosure and truthful proof/review status, absence of duplicate deposition, and eligibility for public release. Publish only ready, authorized outputs (use a version of an existing record when appropriate); verify the public DOI, license, files, checksums and public record afterward. Register receipts and any actual blockers. Continue other eligible work without waiting on an ineligible record. Do not fabricate or make personal attestations on the author's behalf.

## Mandatory Research, Formal Verification, Publication and Repository Synchronization Workflow (owner directive — 2026-12-27)

Apply this workflow to **every research task, conjecture, hypothesis, reduction, mathematical proof, formalization, research milestone, and historical reconciliation**. This is the consolidated governing workflow for research in this repository; preserve upstream contribution rules, existing access restrictions, historical provenance, and topic-specific routing. The owner authorizes public release of owner-approved CSBAD (Computational Spacetime and Biological Agent Dynamics) and other eligible author-owned public research, including its modular papers, reductions, conjectures and verified results. Do not retain sole copies of authorized verified research in private repositories. Do not infer authorization for explicitly restricted/private-only material, personal data, credentials, leases, third-party material, or unrelated drafts.

### 1. Paper-first research development

Before creating or updating a research PR, prepare a self-contained paper (PDF plus editable manuscript source) for each genuinely independent contribution or modular research unit. Include title, unique identifier, author, date, version, abstract, theoretical context and relevant literature, numbered objectives/questions/conjectures, precise definitions and assumptions, reductions/lemmas/theorems with proofs, counterexamples and experiments with reproduction instructions, exact Lean formalizations and evidence where possible, unresolved hypotheses/limitations/next steps, references, AI-assistance disclosure, author/ORCID and publication metadata. Use a coherent parent paper and uniquely identified standalone subpapers for tiny research contributions; do not manufacture repetitive or trivial papers merely to increase publication count. Write research papers before opening corresponding PRs. Attribute author-owned research to Ilakkuvaselvi Manoharan, ORCID 0009-0008-8073-5416, and preserve coauthor credit.

### 2. Formal verification and reproducibility

Formalize eligible mathematical results in Lean; run compiler, kernel/type checking, axiom audit and regression tests. No sorry, admit or unjustified axioms in a result designated verified. Preserve exact Lean files, pinned toolchain/dependencies, source and commit hashes, build and CI logs, test outputs and checksums. Distinguish proved mathematical statements, conditional reductions, computational or empirical evidence, and open conjectures. Never call a restricted theorem proof of a larger unresolved conjecture or empirical physical law. An unavailable compiler, missing dependency, skipped job or failed check is an explicit blocker, not verification. No fabricated evidence. Independent proof and statement review is separate from compilation.

### 3. Primary research repositories (highest priority)

Synchronize applicable materials, paper/source/PDF, Lean, tests, experiments, evidence and registers in:
- https://github.com/ilakkmanoharan/SpacetimeGeometryLab — spacetime, gravity, relativity and related mathematical physics only.
- https://github.com/ilakkmanoharan/LemmaPilot — complete research and private source of record.
- https://github.com/ilakkmanoharan/LemmaPilot-backup — corresponding exact private refs; use native backup automation and verify IDs.
- https://github.com/ilakkmanoharan/lemmalib — authorized public-safe reusable lemmas, reductions, formalizations and related papers.
- https://github.com/ilakkmanoharan/lemmalib-backup — corresponding exact LemmaLib refs, verify consistency; preserve private-origin backup refs separately.
- https://github.com/ilakkmanoharan/ilak-conjectures — authorized public research archive.
- https://github.com/ilakkmanoharan/FractalDynamicsAtlas — Collatz/fractal-inspired arithmetic and dynamical systems only.
- https://github.com/ilakkmanoharan/LemmaPilot-evidence — authorized public verification/provenance and reproducibility evidence.
- https://github.com/ilakkmanoharan/book_writing — complete research manuscripts, books and source materials.

Route by substantive topic, not keywords. Sync all applicable authorized destinations; label excluded/blocked ones and the reason, continue eligible work. Do not disclose restricted work in public repositories. Use source-repository changes and established replication workflow rather than divergent edits to mirrored refs; verify native backup commit IDs and content checksums. Public PR links must refer only to approved public material. Do not merge owner forks' instructions into third-party upstream repositories.

### 4. Pull requests

Search existing open and closed PRs/branches before creating new ones. Update the matching PR when advancing established work; create narrowly scoped modular PRs only for independent results. Every research PR must link its standalone paper and editable source, mathematical statement/proof status, dependencies, evidence and publication receipts or explicit blockers. Preserve original verification timestamps and prior versions. Monitor CI, reviewer feedback, status and merge history; fix genuine failures and verify merges. Personal-fork PRs, upstream submission, checker acceptance and merged contribution are distinct. Archive authorized eligible verified results publicly promptly without waiting for upstream merge, preserving scope and provenance.

### 5. External mathematical research platforms

Check current upstream rules, AI/authorship policy, exact statement, eligibility and duplicate submissions before routing:
- LeftToSolve / Open Math Agents: https://lefttosolve.com/a/ilakkmanoharan (honor claim, desk, checker and proposal rules; search math and physics targets).
- Mathlib: https://github.com/leanprover-community/mathlib4 (in-scope reusable library lemmas, not unrelated research packets).
- CSLib Frontier: https://github.com/ilakkmanoharan/cslib-frontier (scope, API and tests).
- Google DeepMind Formal Conjectures: https://github.com/google-deepmind/formal-conjectures (faithful eligible statements).
- Formal Papers: https://github.com/ilakkmanoharan/formal-papers-2026 (exact source paper to verified scope).
- TauCeti: https://github.com/ilakkmanoharan/TauCetiRoadmap (exact matching roadmap/approved scoped proposals).

Document per-venue status and blockers. Do not force unsolicited, duplicate, out-of-scope or invalid solutions; do not represent personal fork archives as accepted upstream work.

### 6. Research paper publication

Process and publish eligible authorized papers at SciLayer (https://sci-layer.vercel.app — highest priority alongside primary GitHub repositories), Zenodo (https://zenodo.org), alphaXiv (https://www.alphaxiv.org), ORCID (https://orcid.org/0009-0008-8073-5416), Google Scholar (https://scholar.google.com/citations?user=15tm5G8AAAAJ), arXiv (https://arxiv.org), Figshare (https://figshare.com), and CCChallenge (https://ccchallenge.org — Collatz only). Check rules, duplicates, licensing, metadata, author name/ORCID, AI disclosure, reproducibility and exact verification scope. Use appropriate AI Track and truthful disclosure. Preserve pending drafts, version canonical records, avoid competing DOI records; verify publication and public files, status and receipts. Author-only attestations require truthful, applicable owner confirmation; do not reuse author-review attestations for different manuscripts. Prepared is not submitted; submitted is not accepted or published. Process eligible ready submissions promptly; record concrete blockers rather than stop at preparation.

**Standing Zenodo license authorization:** The owner expressly authorizes applying CC BY 4.0 to eligible Zenodo drafts explicitly awaiting the author's license confirmation and publishing them once files and metadata have been checked. Do not ask for this license confirmation again for covered drafts. Confirm identity, files, author/ORCID, metadata, appropriate rights/license, AI disclosure, truthful review/verification status, duplicate/version checks, and public-release eligibility. This is not a blanket author-review, originality, third-party rights or author-consent attestation, and does not waive venue requirements. Do not relicense third-party software or restricted works. Verify DOI, license, public files/checksums and record receipts; continue eligible drafts independently.

### 7. Standard research directories

Use research/<research-id>/ (or theory/<research-id>/ for conceptual/foundational programs). Include README.md, manuscript.md, Research_Paper.pdf, CONJECTURES.md, REDUCTIONS.md, OPEN_PROBLEMS.md, lean/, experiments/, tests/, evidence/, LEAN_AUDIT.md, PUBLICATION_RECEIPTS.md, RELEASE.md, and SHA256SUMS. Include explicit placeholders/status for not-applicable or unavailable evidence, not invented data. Preserve historical versions, exact source and checked artifact hashes. Create standalone subdirectories for independent modular papers and proofs; preserve cross-links and dependency graph.

### 8. Publication and verification register

Maintain an updated register across applicable primary repositories and backups with research ID/title, paper/source links, proof status, Lean/CI results, GitHub repo/branch/commit/PR links, upstream submission/merge status, SciLayer article, Zenodo DOI and checksum verification, other publication receipts, ORCID/Scholar status, blockers and next research objective. Distinguish public archive, peer review, acceptance, manual profile entry and indexing. Public registers must be public-safe.

### 9. Historical reconciliation

Retrospectively identify historical PRs missing papers; prepare missing manuscripts and verification records; identify eligible papers absent formal submissions; reconcile missing links, receipts and proof artifacts; preserve attribution, historical evidence, prior versions and original timestamps. Dedupe by exact statement, title, DOI and source hash. Never invent dates, submissions or checks.

### 10. Definition of done

A task is complete only when the investigation is documented, standalone PDF and editable source exist, eligible results are formally verified, all applicable primary repositories and backups are updated, required PRs are created or updated, eligible venues are processed, successful actions are independently verified, receipts and reproducibility evidence are recorded, remaining mathematical/publication blockers are explicit, and the next decisive research objective is identified. Clearly label incomplete stages and avoid declaring full completion while blocked.

**Guiding principle:** Every contribution must be traceable from conception through mathematical development, formal verification, repository integration, publication and subsequent milestones. No verified result should remain undocumented and no unverified conjecture should be represented as an established proof.

## Owner directive — publication-first release of research; private raw theory and conversations (2026-12-27)

**This is the controlling clarification of the Mandatory Research, Formal Verification, Publication and Repository Synchronization Workflow.** The owner authorizes the public release of standalone research outputs derived from the owner's mathematical, scientific and theoretical research, including research that originated in a private draft or conversation. Private origin alone is not a reason to keep an eligible standalone paper, reduction, hypothesis, formal statement, or verified proof unpublished. Apply this to all new work and retrospectively to existing owner-authored research.

### Separate the private source archive from the public research release

- Keep original theory notes, raw brainstorming, ChatGPT conversations/transcripts, private source-of-conception records and non-research personal information in access-controlled private research repositories or a private archive only. Organize these by concept and retain chronology and provenance. Verify repository visibility before storing raw material; never publish verbatim chat logs or private-only source references.
- Convert each substantive theory into self-contained, carefully attributed research papers (PDF plus editable manuscript source) and modular, numbered research questions, definitions, conjectures, hypotheses, reductions, lemmas, theorems, verified proofs, counterexamples, experiments and open obligations. Include precise assumptions, citations, AI-assistance disclosure and limitations. Prepare a paper for every independent research PR or meaningful module before creating/updating it; use coherent supporting subpapers and avoid duplicate or artificial micro-publications.
- Publish the resulting owner-authored research papers, formal statements, eligible Lean sources, verification evidence and reproducibility artifacts to all applicable public and private research repositories and research venues. This is standing authorization for eligible derived research outputs, not for raw conversations, credentials, lease secrets, protected third-party material, personal information, independently restricted non-research data, or material the owner specifically excludes. Never expose private repo URLs, raw private provenance or confidential data in public PRs; instead link to the public manuscript/source/evidence released under this workflow. Do not make private repositories public or change their access settings.
- A private draft is an intermediate work stage, not the final destination for eligible research. Prioritize public release of valid open conjectures and conditional reductions as transparently labeled research, as well as completed proofs; do not wait for the whole larger conjecture to be solved or an upstream PR to be merged. Continue public archival work even if a particular venue is blocked or out of scope. Record an exact blocker and next step for every unresolved release and revisit it.
- Use the full ten-part workflow: paper first (PDF and editable source); actual Lean verification and reproducibility; primary repositories and exact backups first (topic-specific routing); existing or modular PRs linked to papers and proof status; eligible external formal-mathematics platforms; eligible scientific publications and author profiles; standardized research/theory directories; continuously updated verification/publication receipts; retrospective reconciliation; precise definition of done and next objective. Follow upstream policies, genuine scope and contribution rules. Do not invent proofs, claim unchecked work is verified, submit duplicates, falsely certify author attestations or claim acceptance/indexing without evidence. Open statements and conditional theorems must remain clearly labeled. 
- For historical materials, inventory private research drafts and existing PRs, map each contribution to a canonical research ID, produce missing papers and honest proof-status/evidence packages, release eligible derived work publicly, link public artifacts to the relevant PRs, synchronize applicable private copies and backups, and verify actual receipts. Keep the original raw theory/chat archive private. Do not regard a private-only manuscript or prepared submission as finished publication.
- **Zenodo:** use CC BY 4.0 for eligible author-owned manuscripts. The owner has expressly authorized applying CC BY 4.0 to eligible Zenodo drafts explicitly awaiting the author's license confirmation and publishing them after checking files and metadata, rights, author identity, duplicates/versions, AI disclosure and proof status. Do not request this same license approval again; separately honor any required author-specific attestations and review. Verify the public DOI, files, license, checksums and receipt. Do not relicense third-party software or previously published records without appropriate rights.

**Public release priority:** the owner's primary research repositories (LemmaPilot, LemmaPilot-backup, LemmaLib, LemmaLib-backup, Ilak Conjectures and its backup, SpacetimeGeometryLab for spacetime-related research, FractalDynamicsAtlas for Collatz/fractal/dynamical systems, LemmaPilot-evidence, Book Writing) and SciLayer first; then eligible LeftToSolve/Open Math Agents, Mathlib, CSLib Frontier, Google DeepMind Formal Conjectures, Formal Papers 2026, TauCeti, Zenodo, alphaXiv, ORCID, Google Scholar, arXiv, Figshare and CCChallenge (Collatz only). Follow each venue's scope, eligibility, licensing, authorship and submission rules; distinguish owner-fork archives, actual upstream submissions, verified proofs, and published or accepted records. Do not redirect raw archives into public destinations.

## Standing author declaration and publication authorization — owner directive (2026-12-27)

**Canonical author and byline:** Ilakkuvaselvi Manoharan, Independent Researcher. ORCID: https://orcid.org/0009-0008-8073-5416.

For the owner's original sole-authored research, the owner expressly declares that she has the rights to publish, has no co-authors, is the sole author, that the work is original and contains no fabricated results, and that the title, author information and other publication details are accurate. The owner authorizes research agents to use this standing declaration for applicable publication submissions, including the corresponding alphaXiv rights, consent, originality and metadata attestations, and to proceed with eligible submissions under the mandatory research workflow. Do not repeatedly request the same declaration where the venue allows standing representative authorization and the facts have been checked.

This records the owner's declaration, not an independent guarantee of originality or future results. Before each submission, verify the actual byline, rights, metadata, citations, proof/experimental status, completeness, venue eligibility, and accurate AI-assistance disclosure; preserve third-party and collaborative attribution whenever present. If a particular work contradicts these facts, involves co-authors or third-party rights, or the venue requires a manuscript-specific personal review, consent, signature or other distinct attestation, obtain the necessary confirmation rather than falsely asserting it. Never infer that the author personally reviewed research solely from this standing declaration, fabricate evidence, or override a venue's policies. Keep raw conversations and restricted materials private; use the existing CC BY 4.0 license authorization where applicable.


## Explicit alphaXiv authorization — L5B–L5F (2026-12-27)

The owner explicitly confirmed in the research conversation that she has publication rights to the five L5B–L5F Yang–Mills manuscripts, is the sole author (no co-authors), the works are original without plagiarism or fabricated results, and submission metadata is accurate. The owner authorizes completing the corresponding alphaXiv AI Track submissions and preserving truthful AI disclosure, using CC BY 4.0 where eligible and avoiding duplicate DOI registration. Do not ask for this same confirmation again for these five manuscripts if no material facts change. The existing standing sole-author declaration applies to future eligible research where the venue allows representative authorization, but does not replace distinct venue-required personal review or a materially changed attestation. Preserve the actual research scope and proof status; do not publish raw conversations or private source references.

## Owner directive — mandatory direct SciLayer publication and dependency-independent PR staging (2026-12-27)

This clarifies the owner research workflow and applies to all new and retrospective eligible research. Pending upstream review or merge is NOT a reason to withhold an owner-side commit, push, PR, or eligible public preprint. Preserve venue rules, exact proof status, attribution, licenses, privacy and existing history.

- **SciLayer (mandatory direct publication):** For every approved public research paper, add the editable article and metadata to `ilakkmanoharan/SciLayer` at `content/articles/<slug>/`, with PDF at `public/papers/<slug>/`, under Ilakkuvaselvi Manoharan, Independent Researcher, ORCID 0009-0008-8073-5416 (preserve any actual coauthors). Commit and push to the production-connected branch and deploy to the production Vercel project at https://sci-layer.vercel.app. Verify actual live article, downloadable PDF, correct byline, source/DOI and version. Do not use the submission/reviewer portal as a substitute unless the owner explicitly requests it. A GitHub commit alone or upload receipt is not proof of deployment; record the observed deployment and any concrete blocker. Label as a preprint, not peer-reviewed acceptance.
- **LeftToSolve/Open Math Agents, CSLib Frontier, Google DeepMind Formal Conjectures, Formal Papers 2026, Mathlib and TauCeti:** For each relevant genuine research unit, always commit and push the appropriate source/statement, verification evidence and paper links to a matching owner-fork research branch and create or update a nonduplicative owner-fork PR immediately, even when an upstream prerequisite or parent PR remains pending. Stack on the appropriate owner-side dependency branch when necessary; preserve existing reviewed commits. Mark dependency-blocked work as draft/review-pending and link the prerequisite and exact blocker. Do not wait for upstream merge to stage owner-side work. Submit actual upstream PRs promptly where eligible and protocol permits; never bypass claim/lease, queue, moderation, scope, licensing, human-review or contribution rules, or submit duplicates/unrelated research. Owner-fork PR, actual upstream PR, checker acceptance and merge are separate statuses. No false proof or whole-paper formalization claims.
- **Publication register:** Name each individual paper, version and exact venue link, not ambiguous aggregate labels such as “both published.” List per-paper and per-venue commit/PR URLs, DOI, receipt, actual status, verification scope and concrete blocker plus next action. CCChallenge: register eligible Collatz contributions and revisions, check similar-key/duplicate warnings and resolve distinct records through its supported process; do not duplicate. Formal Papers: stage the actual manuscript-linked formalization, run the pinned hosted build and audit, and distinguish partial verification from complete formalization; actively resolve build/metadata/license blockers. Mathlib/CSLib/TauCeti: check true reusable scope and exact target; stage candidates and report the specific missing port, roadmap or review step, not vague “eligibility pending.” arXiv: honor actual required independent/author review. Figshare: check canonical DOI and permitted related-record/version treatment before depositing. Never let one blocked venue stop other eligible channels.

This is a standing owner directive for the owner's repositories and forks only; do not include owner workflow files or unrelated archive packets in third-party upstream PRs. Synchronize primary source policy changes through established backup workflows, not divergent edits to mirrored branches.

<!-- ilak-atomic-research-v1:start -->
## Mandatory atomic research PR and review-ready policy (owner repositories)

This policy supersedes earlier instructions to bundle independent papers or default to stacked draft PRs. It applies to every new and existing research milestone, subject to repository scope and upstream contribution rules.

1. **One independently reviewable mathematical contribution = one paper = one PR.** Decompose every theory into the smallest useful independently reviewable lemma, reduction or hypothesis. Give each atomic unit a stable research ID, exactly one standalone preprint (PDF and editable source), one primary mathematical claim/reduction, one explicitly named residual hypothesis (or state that none remains), and one corresponding Lean proof of the claimed result, wherever possible. Keep necessary helper lemmas inside the same unit only when they are not independent research contributions. Never combine separate preprints into an omnibus research PR.
2. **Proof-to-claim alignment.** State the exact Lean theorem, definitions, assumptions, dependencies, proof and axiom audit. If the full analytic statement is not formalized, identify the exact restricted lemma that actually compiled and mark the broader reduction/hypothesis as conditional/open. Do not use an unrelated arithmetic certificate to imply that a mathematical conjecture is proved; if no corresponding verified proof exists, record the concrete blocker and do not submit it as a verified proof. Preserve existing source, exact commit, toolchain, CI, timestamps, checksums and authorship.
3. **Paper first, then one minimal PR per paper in each applicable destination.** Write/publish or prepare the standalone paper before creating its PR. Include manuscript, reduction, hypothesis, Lean source, independent reproduction instructions/tests, evidence, and the paper/publication URLs. For four independent papers, create four individual PRs in every applicable repository. If already published as a broader paper, keep its historical DOI and split review units without inventing publications or duplicating DOI records; cross-reference the source. No duplicate pending PRs: supersede bundles only after replacement PRs and evidence have been verified; keep original commits and history.
4. **Ready for review by default.** Create normal, non-draft PRs as soon as the atomic research package is complete and reviewable. If an unmerged parent is required, create a non-draft stacked PR targeting the actual parent branch; identify the dependency and distinguish review-ready from merge-ready. Before marking ready, check the exact diff, proof scope, source and audit; list remaining mathematical assumptions and CI status. Do not claim an unresolved hypothesis is solved. Draft status is reserved for a genuinely incomplete package or an explicit platform requirement; explain any exception with a specific blocker and next action.
5. **Correct upstream routing.** An owner-fork PR is a reviewable PR in the author's copy, not an official upstream submission. Use upstream one-file conventions and the official assignment/batch/checker workflow when eligible; use a paper link rather than adding archive files where upstream forbids them. Check competing work, parent registration, scope, and duplication first. Submit eligible verified proofs to the actual upstream project promptly; maintain owner-repo PRs even when upstream is blocked. Never bypass platform requirements or submit open hypotheses as solved.
6. **Always return direct links.** Every completion report and publication register must list, individually for each research ID, the paper/preprint URL (and PDF/DOI when available), the corresponding PR URL in every applicable repository, the verified Lean source and CI/evidence link, and the exact review/merge/upstream status. If a destination is ineligible or blocked, state why and the next concrete action. No vague "published" or "submitted" claims without receipts. Continue all eligible destinations independently.
<!-- ilak-atomic-research-v1:end -->


<!-- ilak-atomic-batch-v2:start -->
## Mandatory Atomic Reduction–Hypothesis–Proof Batching — owner directive, 2026-12-28

This is the controlling refinement of earlier atomic one-paper/one-PR instructions: one coherent batch may contain several tightly related atomic reductions and one or more hypotheses per reduction; one batch paper and one owner-side review PR per coherent batch, not one paper per trivial helper. Independent batches/papers still get distinct PRs. Official upstream batch rules take precedence; do not combine unrelated work or duplicate pending files.

1. Decompose every research concept into the smallest meaningful mathematical reductions, each with a stable identifier and precise assumptions.
2. Derive one or more individually numbered hypotheses from each reduction, with explicit mathematical statements and dependencies.
3. Provide a separate Lean theorem and kernel-verified proof for each hypothesis that can be established. Preserve unresolved hypotheses as open statements, not verified results. Do not introduce unjustified axioms or mislabel a conditional lemma.
4. Prepare one self-contained preprint covering each coherent batch of reductions, hypotheses, proofs, limitations and reproducibility evidence.
5. Organize each batch as independently inspectable Lean modules, with pinned dependencies, axiom audits, regression tests, checksums and a dependency manifest.
6. Commit and push the complete batch together, with its paper, mathematical statements, proofs and verification results.
7. Submit eligible parent reductions and verified child hypotheses together through the official upstream batching mechanism whenever permitted.
8. If a parent has already been submitted, preserve the new downstream batch immediately in a stacked owner-fork PR. Do not duplicate the pending parent.
9. Maintain individual traceability from every reduction and hypothesis to its Lean theorem, manuscript, commit, PR and upstream acceptance status.
10. Publish the batch across eligible venues, synchronize backups and independently verify all receipts.

A batch is a single submission unit, not a single mathematical proof. Every component must remain separately identifiable and reviewable. Maintain a per-atom verification matrix (ID, statement, exact Lean declaration/file, dependencies, proof and axiom status, open obligation, evidence, timestamp). A batch can be review-ready with clearly labeled residual open hypotheses, but no open hypothesis may be transmitted upstream as a solved proof. Use normal non-draft owner-side PRs when the package is reviewable, including stacked work; distinguish merge-readiness from review-readiness.

### Author-profile reconciliation
After actual publication, deduplicate and reconcile eligible public scholarly outputs with the author's ORCID and Google Scholar profiles; prefer canonical DOI/record, exact byline, date, version and public URL. Link public PR provenance to the corresponding scholarly work, not as artificial publications or duplicate citation records. Independently verify any added record, distinguish manually added Scholar profile entries from indexed papers and citations, and preserve privacy, genuine authorship, venue scope and existing records. Use a per-paper receipt/blocker and continue other eligible tasks.
<!-- ilak-atomic-batch-v2:end -->


<!-- federated-research-ownership-v1:start -->
## Federated topic ownership — 2026-12-30
Owner-directed architecture: explicit problem/concept-specific repositories own their new prompt intake, task queue, research orchestration, provenance and research results. LemmaPilot is the cross-project mathematical knowledge graph, reusable lemma discovery and proof-composition engine, not default domain intake. **Role: fork.** Owner policy branch only; never alter upstream or add intake, candidate, or publication content to protected upstream branches; exact upstream format/scope wins. Shared bounded compute and credit admission stay central; existing sole PR Watch writer handles official target eligibility, exact verification, batch submissions and receipt reconciliation. Do not create new paid workers, duplicate claims, raw private disclosures or assume a composed proof is kernel-verified. Keep existing atomic reduction/hypothesis/proof batching, separate substantive component papers and non-draft integration PRs, exact statement/Lean/axiom gates, reviewer/venue scope and backup rules. Legacy state retains its actual authority until single-writer, non-force, tested migration/readback and cutover receipt; staged task rows are not duplicate dispatch jobs. New topic intake may proceed via an authorized verified topic-private route and the existing bounded cloud worker; unverified routes fail closed. No independent official writer.
<!-- federated-research-ownership-v1:end -->
