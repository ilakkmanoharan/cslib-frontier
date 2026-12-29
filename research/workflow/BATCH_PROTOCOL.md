# Two-level mathematical publication and stacked PR protocol v2 — 2026-12-29

Owner: Ilakkuvaselvi Manoharan. This is the current extension of the unified research rulebook; preserve historical records and upstream rules. One focal mathematical lemma is the **parent integration and publication unit**, and each substantial reduction, numbered hypothesis and separately reviewable proof is a **component publication/review unit**. Never manufacture a standalone result merely to increase paper/PR counts.

## Required research graph and deliverables

```text
Theory / conjecture (one or many)
  Research area (one or many per theory)
    Research question (one or many per area)
      Focal lemma (one or many per question/area)
        Parent paper + non-draft integration PR
        R01 reduction — reduction paper + component PR
          H01 hypothesis — hypothesis paper + component PR
            P01 proof — proof paper + named Lean declaration + component PR
          H02 hypothesis — hypothesis paper + component PR
            P01 proof — proof paper + named Lean declaration + component PR
        R02 ... (repeat)
        Exact verification, publication, official PR and backup receipts
```

Assign stable hierarchical IDs T/A/Q/L/R/H/P, precise propositions, assumptions, quantified dependencies, evidence, source/statement hashes and versions. Each component PR has its own substantive, self-contained manuscript and editable source/PDF; a hypothesis paper states open/conditional status until the exact statement is established. A proof component paper contains the same statement, actual check or analytic proof, assumptions, scope/limits and citation. Reduction papers explain the implication and remaining obligations. The parent paper synthesizes all components, theorem scope, dependency graph and individual paper/PR links. Reuse canonical records for equivalent content; never duplicate existing papers, PRs or DOI registrations. When a hypothesis/proof is already covered by the same atomic publication and cannot reasonably be separated, record the relationship and reuse rather than create a duplicate.

## Stacked review and batch integration

GitHub does not support nested PR objects. Create owner-controlled topic branches from an actual pinned base, then a dependency-ordered linear stack: R01 branch -> H01 branch -> P01 branch -> H02 -> P01 ... . Each component PR targets its immediate predecessor (first targets the appropriate base), not unrelated upstream main. Create unique non-draft PRs only for review-ready material; clearly mark open/conditional proof obligations and do not invent proof PRs for absent proofs. Parent integration branch contains the exact reconciled component commits in dependency order and the parent manuscript/manifest; one non-draft batch PR targets the selected owner base. List stable IDs, component PR links, paper links, base and exact heads. Independently verify commit ancestry, current-head CI, statement match, checker scope, axiom audit and open obligations. If components are reviewed separately, integrate each once; never merge the same changes twice. Preserve review/merge/closure history and use actual GitHub status (included in batch is not necessarily individually merged). No forced push, deletion or duplicate PRs. Independent or conflicting claims remain separate batches. Review-ready partial batch expressly says partial, not fully verified.

For ten reductions with thirty hypotheses, produce one parent paper and parent PR plus substantive reduction and hypothesis papers/PRs and proof papers/PRs where distinct verified results exist. This can be up to 70 components and one parent batch, not 70 competing submissions on the same target. Every component is independently traceable. If the proof is unfinished, keep its obligation open and continue independent work.

## Continuous execution and delivery

The existing central cloud PR Watch hourly worker is the single official submission writer; each cycle read current private intake/queue, topic catalogs, actual PR/CI/venue receipts and exact source revisions. P0: verified public-safe exact proof missing an official eligible receipt; then actionable reviewer/CI, then fair next ready mathematical atom. Prepare/verify matching manuscripts, maintain component stack and batch, synchronize applicable authorized repositories and passive backups, generate individual proof and publication receipts. If a registered child is eligible now, submit it through official protocol immediately, never delay it pending unrelated components or parent archive. When an official platform supports parent + children batch delivery, use its actual mechanism; if not, submit exact eligible targets separately per its rules, preserve blocked children and never duplicate competing pending targets. External GitHub forks are staging only; obey upstream scope, format, moderation, licenses, assignment/lease, eligibility, open target, reviewer rules and checked exact head. A fork PR is not a submission. Record exact official receipt, acceptance, merge separately. No spam, no bypass, no unverified claims. No change to account visibility, credentials, paid API or Actions budgets. Preserve private originals, held-out data, private refs, logs and correspondence; sealed benchmark repos have policy only, never publish their contents. No laptop dependency for the scheduled cloud worker, but actual service access and compute limits apply.

## Machine gate and receipts

Canonical private control-plane gate: research/workflow/batch_gate.py (stdlib Python, offline manifest checks). Schema lemmapilot.lemma-batch.v2: theory_id, area_id, question_id, lemma_id, classification (private/public-safe), parent_paper; components[] each id, kind reduction/hypothesis/proof, parent_id, depends_on[], status, statement, paper (id, source {path,sha256}, pdf {path,sha256}, reviewed). For verified proofs additionally lean_source {path,sha256} and verification {source_sha256,statement_sha256,head_sha,verdict,statement_match,axiom_policy_pass,declaration,toolchain,checked_at,checker_url}. This is a shape/hash gate, not independent proof check: trusted worker must inspect actual evidence and semantics. It emits proposed component base/head order, batch integration tip and open obligations. Never execute generated code or trust arbitrary JSON receipts. Use source-of-record private catalogue plus public-safe views, versioning, exact commit and venue key dedup, observed checker/PR publication read-back. Retain any blocker and next action. Human attestations when venue requires them. Keep original check times separate from publication times. Read the current venue routing registry.

## Companion links

- Public evidence: https://github.com/ilakkmanoharan/LemmaPilot-evidence
- Public research catalogue: https://github.com/ilakkmanoharan/ilak-conjectures
- Public PR and venue tracking: https://github.com/ilakkmanoharan/LemmaPilot-PR-Watch
- Author identity: https://orcid.org/0009-0008-8073-5416
- Scholar: https://scholar.google.com/citations?user=15tm5G8AAAAJ

Apply only to topic-appropriate owner research; protected branches/upstream instructions and private controls remain in force. Historical work stays intact; repair missing links and genuine missing components incrementally with actual evidence.
