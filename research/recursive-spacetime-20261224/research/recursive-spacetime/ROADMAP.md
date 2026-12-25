# Recursive Spacetime Curvature and Spectral Dimension — Phase 2

Created 2026-12-24. All 11 scoped draft PRs are open, independent human review pending. Central question: Can recursive spacetime geometry alter observable distance, causal connectivity and effective dimensionality without changing the underlying topological dimension?

## Research approach

Use fixed-point-set metrics and explicit recursive families; distinguish smooth Riemannian and Lorentzian metrics, metric-measure limits, topological dimensions, Hausdorff dimension and finite-time spectral estimates. Separate mathematical examples, Lean certificates of restricted statements, numerical evidence and physical hypotheses. No claims of new physical dimensions or astrophysical black holes follow from the graph models.

## Milestone 4 — Recursive metrics and convergence

- [ ] **RS-01 — Recursive graph refinement and coarse-distance invariants** · [PR #20](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/20) · Draft / review · Analytical reduction + executable certificate
  - Dependencies: SG-03, SG-09. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-02 — Summable metric perturbations and a nondegenerate limit** · [PR #19](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/19) · Draft / review · Analytical reduction + Lean certificate
  - Dependencies: SG-09; RS-01 conceptual. Detailed definition, argument, limitations and acceptance criteria are in the PR.

## Milestone 5 — Fractal and spectral dimensions

- [ ] **RS-03 — Snowflake metric: same topology, different Hausdorff dimension** · [PR #25](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/25) · Draft / review · Analytical theorem + exact covering experiment
  - Dependencies: SG-10; RS-02. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-04 — Separate Hausdorff, volume-growth and spectral dimension** · [PR #22](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/22) · Draft / review · Definitions + falsifiable hypothesis
  - Dependencies: RS-03. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-05 — Sierpinski gasket recursive diffusion experiment** · [PR #24](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/24) · Draft / review · Exact finite walk experiment
  - Dependencies: RS-04. Detailed definition, argument, limitations and acceptance criteria are in the PR.

## Milestone 6 — Curvature, causality and collapse

- [ ] **RS-06 — Multiscale conformal curvature with controlled distances** · [PR #17](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/17) · Draft / review · Analytical theorem + numerical experiment
  - Dependencies: RS-02. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-07 — Conformal causal invariance and directed reachability** · [PR #18](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/18) · Draft / review · Analytical theorem + Lean certificate
  - Dependencies: SG-06; RS-06. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-08 — Horizon changes require more than conformal wrinkles** · [PR #26](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/26) · Draft / review · Analytical obstruction + finite graph counterexample
  - Dependencies: SG-04, SG-06; RS-07. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-09 — Singular collapse of a compact product and its GH bound** · [PR #21](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/21) · Draft / review · Analytical theorem + Lean certificate
  - Dependencies: SG-11; RS-02. Detailed definition, argument, limitations and acceptance criteria are in the PR.

## Milestone 7 — Observability and falsification

- [ ] **RS-10 — Lensing: multiscale perturbations versus mass-sheet degeneracy** · [PR #16](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/16) · Draft / review · Analytical reduction + exact rational tests
  - Dependencies: SG-13; RS-06. Detailed definition, argument, limitations and acceptance criteria are in the PR.
- [ ] **RS-11 — Falsification protocol and research roadmap** · [PR #23](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/pull/23) · Draft / review · Research program / open hypotheses
  - Dependencies: RS-01–RS-10. Detailed definition, argument, limitations and acceptance criteria are in the PR.

## Evidence from initial prototype (local)

23 deterministic numerical tests passed across six Python test modules, including exact rational graph refinement and lens transformations, exact gasket walk counts, and conformal quadrature. Three new Lean modules contain 9 verified restricted theorem declarations; all 9 applicable PR CI workflows passed. No bundled merge or independent peer review claimed.

## Prioritized investigation

1. RS-02 and RS-06: controlled distances vs potentially divergent curvature.
2. RS-03/04/05: same topology vs Hausdorff or effective spectral dimension; require a continuum diffusion scaling analysis.
3. RS-07/08/09: separate causal reachability from spatial distances and singular collapse.
4. RS-10/11: specify physically admissible models, lensing nuisance parameters and falsification gates before observational claims.

## Reproducibility

Run from the respective PR branch: `bash scripts/check-lean.sh` using pinned Lean 4.19.0; `python -m unittest discover -s experiments -v`. Phase 1 proofs remain part of CI. For numerical report values: `python experiments/test_rs05_gasket_diffusion.py` and `python experiments/test_rs06_conformal_curvature.py` on their branches.


## CI evidence — 2026-12-24

- RS-01: [CI run 51664873790](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664873790) — success.
- RS-02: [CI run 51664871250](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664871250) — success.
- RS-03: [CI run 51664902511](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664902511) — success.
- RS-04: documentation only (not triggered).
- RS-05: [CI run 51664889858](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664889858) — success.
- RS-06: [CI run 51664858885](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664858885) — success.
- RS-07: [CI run 51664873254](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664873254) — success.
- RS-08: [CI run 51664916222](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664916222) — success.
- RS-09: [CI run 51664882661](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664882661) — success.
- RS-10: [CI run 51664830424](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664830424) — success.
- RS-11: documentation only (not triggered).

### New Lean axiom audit

- RS-02 [job](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664871250/job/159702747438): 'RS02.bounded_drift' depends on axioms: [propext, Quot.sound]; 'RS02.positive_under_budget' depends on axioms: [propext, Quot.sound].
- RS-07 [job](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664873254/job/159702754374): 'RS07.reach_mono' does not depend on any axioms; 'RS07.reach_equiv' does not depend on any axioms; 'RS07.escape_mono' does not depend on any axioms.
- RS-09 [job](https://github.com/ilakkmanoharan/SpacetimeGeometryLab/actions/runs/51664882661/job/159702784076): 'RS09.projection_lower' depends on axioms: [propext, Quot.sound]; 'RS09.projection_upper' depends on axioms: [propext, Quot.sound]; 'RS09.exact_distortion' depends on axioms: [propext, Quot.sound]; 'RS09.zero_fiber_collapses' depends on axioms: [propext].

All new declarations use only standard Lean axioms propext and Quot.sound or no axioms; no custom axioms or sorryAx. The certificates concern discrete abstractions, not full continuous differential geometry.
