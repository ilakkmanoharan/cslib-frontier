/-
Copyright (c) 2026 Ilakkuvaselvi Manoharan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/

module
-- upstream: local-only (result registry collection)
import CslibFrontierResults.Registry
import CslibFrontier.Logics.Propositional.CNF.Boundary

/-!
# Collected result: boundary agreement for CNF restriction
-/

register_result "cnf-boundary-agreement-restriction" where
  title := "Boundary agreement preserves the residual CNF"
  topic := "propositional logic"
  sources := [
    { paper := Manoharan2026SatBoundary, theorem := "SatBoundary.residual_eq_of_agree_on_boundary",
      locator := "SatBoundary.lean at a4b6be7d065ab797dac7c3460eab0f260081fbc7, lines 48–70" }
  ]
  theorems := [Cslib.Logic.PL.CNF.Boundary.restrictBy_eq_of_agree_on_boundary]
  review := .agentReviewed
  reviewNote := "Independent non-author agent six-point source check on 2026-12-25 at \
    67b17055e: pinned SatBoundary.lean lines 48–70 and Frontier Boundary.lean definitions, \
    hypotheses, quantifiers, and residual semantics agree under the documented representation \
    translation. No human review or Lean build claimed."
  scope := "The source uses a Boolean assigned-domain predicate and a total Boolean assignment; \
    Frontier represents both with an Option Bool partial assignment and uses CNF.restrictBy \
    rather than the source's filterMap residual. Both assignments share their assigned domain, \
    satisfy every fully assigned clause, and agree at assigned variables in mixed clauses. \
    This establishes residual equality, not the later task-count bound."
