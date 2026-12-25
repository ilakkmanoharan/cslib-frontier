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
# Boundary agreement for CNF restriction

Records the pinned source endpoint and Frontier representation difference for the
boundary-agreement residual theorem.
-/

register_result "cnf-boundary-agreement-restriction" where
  title := "Boundary agreement preserves the residual CNF"
  topic := "propositional logic"
  sources := [
    { paper := Manoharan2026SatBoundary, theorem := "SatBoundary.residual_eq_of_agree_on_boundary",
      locator := "SatBoundary.lean, revision a4b6be7d065ab797dac7c3460eab0f260081fbc7, line 48" }
  ]
  theorems := [Cslib.Logic.PL.CNF.Boundary.restrictBy_eq_of_agree_on_boundary]
  scope := "The source uses its own residual encoding. Frontier instead uses CNF.restrictBy on \
    Option Bool partial assignments. Both assignments have the same assigned domain, satisfy \
    every fully assigned clause, and agree on assigned variables co-occurring with an unassigned \
    variable in a clause. The result proves equality of residual CNFs; it does not assert a \
    task-count bound. Source correspondence is recorded pending independent primary-source review."
