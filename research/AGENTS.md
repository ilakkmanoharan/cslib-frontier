# Research instructions: lemma-centered atomic batching

For owner-authored research under this directory, this rule replaces earlier one-reduction/one-hypothesis-per-paper limits. It does not amend official upstream contribution rules.

```text
One mathematical lemma
    ├── One standalone research paper (editable source and PDF)
    ├── One or many atomic mathematical reductions
    │   ├── Reduction R1
    │   │   ├── Hypothesis R1.H1 → individual Lean proof
    │   │   └── Hypothesis R1.H2 → individual Lean proof
    │   └── Reduction R2, ...
    │       └── Hypothesis R2.H1 → individual Lean proof
    ├── One batch PR containing the paper, reductions, hypotheses,
    │   corresponding Lean proofs and verification evidence
    └── Individual publication and verification receipts
```

- Each reduction has a stable ID and one or more explicitly numbered hypotheses. Each hypothesis has a corresponding named Lean declaration, proof, exact dependencies, and individual verification record. Run the pinned Lean compiler/kernel, axiom audit and tests. No unproved hypothesis is represented as proved; label unresolved or conditional results and concrete blockers accurately.
- Prepare one coherent paper covering the focal lemma and all supporting reductions, hypotheses, proofs, limitations and reproducibility. Do not split a coherent set of helpers into separate papers or combine unrelated papers into one batch.
- Commit and push the complete reviewable batch together. Create one non-draft, review-ready owner-repository PR per paper per applicable destination. If dependent on an unmerged parent, use a stacked PR and record the dependency. Never duplicate existing work.
- Submit eligible reductions and verified child hypotheses together using official upstream batching when permitted; follow upstream scope, registration, assignment, file and review rules. Owner-repository review is not upstream acceptance. Unproved hypotheses cannot be submitted as solved proofs.
- Maintain a per-hypothesis verification matrix: ID, statement, Lean source/declaration, exact assumptions, dependencies, proof/axiom status, logs/CI, commit, checksums, timestamp, open obligations and next steps. Preserve existing evidence and attribution.
- Independently verify individual publication and repository receipts, synchronize applicable backups, and return direct paper, PDF/DOI where available, PR, Lean source and CI links. Distinguish verified proofs, open hypotheses, review readiness, merge and upstream status. Keep private material private.

This folder-specific policy applies to research work only. An independent paper remains a separate PR; a batch can contain many reductions and hypotheses.


<!-- lemmapilot-workflow-v1:start -->
## Unified research operating workflow v1.0 (2026-12-29)
Follow [workflow/AGENTS.md](workflow/AGENTS.md), [rulebook](workflow/RULEBOOK.md), [specification](workflow/SPECIFICATION.md) and [flowchart](workflow/FLOWCHART.md). Parent lemma paper plus meaningful atomic companion papers, stacked component PRs and one non-draft integration batch; exact proof, paper, official submission and verification receipts. Follow current topic/upstream/author policies; preserve privacy and do not commit credentials. Sole official delivery worker is LemmaPilot hourly PR Watch; independent tasks must not duplicate submissions. No paid API unless privately configured within explicit budgets.
<!-- lemmapilot-workflow-v1:end -->
