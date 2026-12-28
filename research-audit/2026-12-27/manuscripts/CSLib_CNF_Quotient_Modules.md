# Four modular results on CNF residuals and quotient Markov chains

Ilakkuvaselvi Manoharan · Independent Researcher · ORCID 0009-0008-8073-5416 · 2026-12-27 · archival companion v1

## Abstract
This companion retrospectively documents exact existing owner-fork research milestones as independently addressable modules. The mathematical explanations are AI-assisted reconstructions from the existing source/PR records, not claims of novel independent theorems. Original contributor attribution and reviews remain attached to their respective PRs. No fresh build is claimed for these historical ports. Independent review is pending.

## CS-01 — Anchored residual renaming

**Question and objective.** Isolate the exact reusable result of [fork PR #1](https://github.com/ilakkmanoharan/cslib-frontier/pull/1).

**Statement.** Anchored selector residuals related by injective variable renaming, clause permutation and literal permutations determine equal partial selector states; the signed occurrence-count lemma is the primary invariant.

**Proof and reduction.** Permutations preserve occurrence multiplicities, and injection prevents distinct names from contributing to a single renamed variable. In the anchored construction these signed counts identify the partial selector states. The exact anchor hypotheses are essential; use the Lean source for the case analysis, rather than asserting arbitrary CNFs uniquely determine assignments.

**Formal evidence and prior work.** Current historical source at head fdbaa867e6262547e6cab79655b120389d5c31b8:
- [CslibFrontier.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/fdbaa867e6262547e6cab79655b120389d5c31b8/CslibFrontier.lean) (blob cbd1204646c495f5d6f5387cdda62cb4d13350fa)
- [CslibFrontier/Logics/Propositional/CNF/SelectorResidual.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/fdbaa867e6262547e6cab79655b120389d5c31b8/CslibFrontier/Logics/Propositional/CNF/SelectorResidual.lean) (blob 3000f0fdcb8eef6f24be4a66c6df29a4329e6fe2)
- https://github.com/cslib-community/cslib-frontier/pull/17580
- https://github.com/cslib-community/cslib-frontier/commit/30318ab2e16d882ed675d22c80e8ec53d15c331b
- https://sci-layer.vercel.app/articles/review-decisions-cycle-entry-and-lean-evidence
- https://github.com/cslib-community/cslib-frontier/actions/runs/49708986937
- https://github.com/cslib-community/cslib-frontier/actions/runs/49714028832

**Open obligation.** Verify the precise source hypotheses and reproduce the pinned historical toolchain before presenting a fresh checker receipt. Any broader conjecture or claimed application needs its own proof. Keep prior contributor attribution and upstream status distinct.

## CS-02 — Exhaustive selector cache cardinality

**Question and objective.** Isolate the exact reusable result of [fork PR #2](https://github.com/ilakkmanoharan/cslib-frontier/pull/2).

**Statement.** A finite cache contains the root key and both child keys for a selected unassigned selector at every cached incomplete partial state. If equal complete keys satisfy the prescribed soundness condition, its cardinality is at least 2^n.

**Proof and reduction.** For each complete Boolean assignment follow the selected-variable decision tree using the value of that assignment at the chosen selector. The unassigned count decreases every step, so a complete leaf key belongs to the cache. Distinct complete assignments cannot share a key by the anchored residual invariant and complete collision soundness; inject the 2^n assignments into the cache. This is a lower bound under a particular cache contract, not P≠NP.

**Formal evidence and prior work.** Current historical source at head 14adbfecac8d203e9d1d8a9b68d2103692374358:
- [CslibFrontier.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/14adbfecac8d203e9d1d8a9b68d2103692374358/CslibFrontier.lean) (blob dc6811193cb455af3af0485035291a42a005a17a)
- [CslibFrontier/Logics/Propositional/CNF/SelectorCache.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/14adbfecac8d203e9d1d8a9b68d2103692374358/CslibFrontier/Logics/Propositional/CNF/SelectorCache.lean) (blob c4cdb771cb01a510b1872f0cf1723a8e3731d8d0)
- https://github.com/cslib-community/cslib-frontier/pull/17643
- https://sci-layer.vercel.app/articles/review-decisions-cycle-entry-and-lean-evidence
- https://github.com/cslib-community/cslib-frontier/actions/runs/49925914428
- https://github.com/cslib-community/cslib-frontier/actions/runs/49925914294

**Open obligation.** Verify the precise source hypotheses and reproduce the pinned historical toolchain before presenting a fresh checker receipt. Any broader conjecture or claimed application needs its own proof. Keep prior contributor attribution and upstream status distinct.

## CS-03 — Unique quotient Markov chain

**Question and objective.** Isolate the exact reusable result of [fork PR #3](https://github.com/ilakkmanoharan/cslib-frontier/pull/3).

**Statement.** A surjection q from a discrete state space to a macro space admits a unique quotient transition kernel exactly when the pushforward transition distributions agree on every q-fiber.

**Proof and reduction.** Necessity: a quotient row at q(x) equals the pushforward of the row at x. Sufficiency: choose a representative for every fiber and define the row by pushing forward its transition distribution; fiber agreement gives independence from representative and the intertwining equation. Every other quotient has the same rows by surjectivity. Iteration and stationary pushforward then follow from the intertwining identity.

**Formal evidence and prior work.** Current historical source at head 540fd98f75fa8a2cdfc5a7d074d83fc65dc8c8fc:
- [CslibFrontier/Probability/MarkovChain/Factor.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/540fd98f75fa8a2cdfc5a7d074d83fc65dc8c8fc/CslibFrontier/Probability/MarkovChain/Factor.lean) (blob f1b3e4c177f1349aebaaf610d71ff534fab89271)
- https://github.com/cslib-community/cslib-frontier/pull/17850

**Open obligation.** Verify the precise source hypotheses and reproduce the pinned historical toolchain before presenting a fresh checker receipt. Any broader conjecture or claimed application needs its own proof. Keep prior contributor attribution and upstream status distinct.

## CS-04 — CNF restriction boundary

**Question and objective.** Isolate the exact reusable result of [fork PR #4](https://github.com/ilakkmanoharan/cslib-frontier/pull/4).

**Statement.** Two partial assignments on the same domain, each satisfying every fully assigned clause, yield equal CNF restrictions if they agree on all assigned variables occurring in a clause with an unassigned variable.

**Proof and reduction.** Fully assigned clauses are satisfied and disappear under either restriction. Fully unassigned clauses stay unchanged. In mixed clauses, boundary agreement makes every assigned literal evaluate identically; the same clauses vanish and the same unassigned literals remain in all retained clauses. This establishes equality, preserving the hypotheses rather than claiming every partial assignment has equivalent residual.

**Formal evidence and prior work.** Current historical source at head e55f643e02af93de27cd9d34a30b3004f660146c:
- [CslibFrontier/Logics/Propositional/CNF/Boundary.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/e55f643e02af93de27cd9d34a30b3004f660146c/CslibFrontier/Logics/Propositional/CNF/Boundary.lean) (blob 6069135bf9c86009f5240ce01ba5d5050dbef4f0)
- [CslibFrontierResults/Entries.lean](https://github.com/ilakkmanoharan/cslib-frontier/blob/e55f643e02af93de27cd9d34a30b3004f660146c/CslibFrontierResults/Entries.lean) (blob ff7faa3f98996076315acb67a45eda61a301cb90)
- https://github.com/cslib-community/cslib-frontier/pull/17580
- https://github.com/cslib-community/cslib-frontier/pull/17643

**Open obligation.** Verify the precise source hypotheses and reproduce the pinned historical toolchain before presenting a fresh checker receipt. Any broader conjecture or claimed application needs its own proof. Keep prior contributor attribution and upstream status distinct.

## Reproducibility and limitations
Check out the exact linked commits, use the repository's pinned Lean toolchain and dependency revision, build the changed module, then run `#print axioms` on every relevant declaration. Compare with historical CI and preserve any failures. No new DOI, upstream acceptance, or solution to an open problem is asserted. This is an archival companion to existing research and should not be deposited independently as duplicate work.
