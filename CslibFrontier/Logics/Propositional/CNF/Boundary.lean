/-
Copyright (c) 2026 Ilakkuvaselvi Manoharan. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ilakkuvaselvi Manoharan
-/

module
-- upstream: candidate

public import CslibFrontier.Logics.Propositional.Resolution.Proof

/-!
# Boundary agreement for CNF restriction

Fix a CNF and two partial assignments with the same assigned domain. A *boundary variable* is an
assigned variable that occurs in a clause that still has an unassigned variable. If both
assignments satisfy every fully assigned clause and agree at every boundary variable, then their
`CNF.restrictBy` residuals are equal: mixed clauses keep the same truth status on assigned
literals, the filter of unassigned literals is identical, and every fully assigned clause drops
out.

Adapted from Ilakkuvaselvi Manoharan's
[`SatBoundary.residual_eq_of_agree_on_boundary`](https://github.com/ilakkmanoharan/LemmaPilot-evidence/blob/a4b6be7d065ab797dac7c3460eab0f260081fbc7/research/pnp-resolution-replay/SatBoundary.lean#L48),
restated against Frontier's `CNF.restrictBy` partial-assignment API.

## Main definitions

* `Cslib.Logic.PL.CNF.Boundary.IsBoundary`: assigned variables that co-occur with an unassigned
  variable in some clause.
* `Cslib.Logic.PL.CNF.Boundary.Survives`: every fully assigned clause is satisfied by the
  partial assignment.
* `Cslib.Logic.PL.CNF.Boundary.sharedFormula`, `Cslib.Logic.PL.CNF.Boundary.pairAssign`: shared-`z`
  client formula and its three-variable partial assignments.

## Main results

* `Cslib.Logic.PL.CNF.Boundary.restrictBy_eq_of_agree_on_boundary`: residuals depend only on
  values at boundary variables, among live partial assignments with a common domain.
* `Cslib.Logic.PL.CNF.Boundary.matching_pair_restrictBy_eq`: checked client — matching values on a
  decided first pair share a residual even when the matching Boolean differs.
-/

public section

namespace Cslib.Logic.PL.CNF.Boundary

variable {V : Type*}

/-- An assigned variable of `ρ` that occurs in a clause of `φ` together with some variable that
`ρ` does not fix. -/
@[expose] def IsBoundary (φ : CNF V) (ρ : V → Option Bool) (v : V) : Prop :=
  ρ v ≠ none ∧ ∃ c ∈ φ, (∃ l ∈ c, l.1 = v) ∧ ∃ u ∈ c, ρ u.1 = none

/-- Every clause of `φ` whose variables are all fixed by `ρ` is satisfied by `ρ`. -/
@[expose] def Survives (φ : CNF V) (ρ : V → Option Bool) : Prop :=
  ∀ c ∈ φ, (∀ l ∈ c, ρ l.1 ≠ none) → ∃ l ∈ c, ρ l.1 = some l.2

private theorem satisfied_eq_of_agree_on_boundary {φ : CNF V} {ρ σ : V → Option Bool}
    {c : Clause V} (hdom : ∀ v, ρ v = none ↔ σ v = none)
    (agree : ∀ v, IsBoundary φ ρ v → ρ v = σ v)
    (hc : c ∈ φ) (hmixed : ∃ u ∈ c, ρ u.1 = none) :
    (∀ l ∈ c, ρ l.1 ≠ some l.2) ↔ (∀ l ∈ c, σ l.1 ≠ some l.2) := by
  refine ⟨fun hρ l hl hσ => ?_, fun hσ l hl hρ => ?_⟩
  · cases hρl : ρ l.1 with
    | none =>
      have : σ l.1 = none := (hdom l.1).1 hρl
      simp [this] at hσ
    | some b =>
      have hbound : IsBoundary φ ρ l.1 :=
        ⟨by simp [hρl], c, hc, ⟨l, hl, rfl⟩, hmixed⟩
      exact hρ l hl ((agree l.1 hbound).trans hσ)
  · cases hσl : σ l.1 with
    | none =>
      have : ρ l.1 = none := (hdom l.1).2 hσl
      simp [this] at hρ
    | some b =>
      have hbound : IsBoundary φ ρ l.1 :=
        ⟨fun h => by simp [(hdom l.1).1 h] at hσl, c, hc, ⟨l, hl, rfl⟩, hmixed⟩
      exact hσ l hl ((agree l.1 hbound).symm.trans hρ)

/-- Residuals under `CNF.restrictBy` depend only on values at boundary variables: if `ρ` and `σ`
share an assigned domain, both survive on `φ`, and they agree on every boundary variable of `φ`
under that domain, then `φ.restrictBy ρ = φ.restrictBy σ`. -/
theorem restrictBy_eq_of_agree_on_boundary {φ : CNF V} {ρ σ : V → Option Bool}
    (hdom : ∀ v, ρ v = none ↔ σ v = none)
    (hρ : Survives φ ρ) (hσ : Survives φ σ)
    (agree : ∀ v, IsBoundary φ ρ v → ρ v = σ v) :
    φ.restrictBy ρ = φ.restrictBy σ := by
  -- The filtered clause list coincides: mixed clauses keep the same satisfaction status because
  -- assigned literals in them are boundary values, and fully assigned clauses are dropped by
  -- `Survives`. The subsequent literal filter depends only on the shared domain.
  unfold CNF.restrictBy
  have hfilter :
      (φ.filter fun c => decide (∀ l ∈ c, ρ l.1 ≠ some l.2)) =
        φ.filter fun c => decide (∀ l ∈ c, σ l.1 ≠ some l.2) := by
    refine List.filter_congr fun c hc => ?_
    rw [decide_eq_decide]
    by_cases hmixed : ∃ u ∈ c, ρ u.1 = none
    · exact satisfied_eq_of_agree_on_boundary hdom agree hc hmixed
    · have hfullρ : ∀ l ∈ c, ρ l.1 ≠ none := fun l hl hnone => hmixed ⟨l, hl, hnone⟩
      have hfullσ : ∀ l ∈ c, σ l.1 ≠ none := fun l hl hnone =>
        hfullρ l hl ((hdom l.1).2 hnone)
      obtain ⟨l, hl, hlρ⟩ := hρ c hc hfullρ
      obtain ⟨l', hl', hlσ⟩ := hσ c hc hfullσ
      exact ⟨fun h => (h l hl hlρ).elim, fun h => (h l' hl' hlσ).elim⟩
  rw [hfilter]
  refine List.map_congr_left fun c _ => ?_
  refine List.filter_congr fun l _ => ?_
  simp [hdom]

/-! ### Shared-variable client

After assigning `{z, x, y}` on the formula with a shared connecting variable `z` and two pairs,
matching values on the first pair leave only the second pair. The two matching assignments differ
off the boundary and still produce the same residual.
-/

/-- Shared-`z` formula with two selector-style pairs from the source formalization. -/
def sharedFormula : CNF Nat :=
  [[(1, false), (2, true), (0, true)],
   [(1, true), (2, false), (0, true)],
   [(3, false), (4, true), (0, true)],
   [(3, true), (4, false), (0, true)]]

/-- Partial assignment fixing `0,1,2` to `(z, x, y)` and leaving the rest free. -/
def pairAssign (z x y : Bool) : Nat → Option Bool
  | 0 => some z
  | 1 => some x
  | 2 => some y
  | _ => none

private theorem pairAssign_domain (z₁ x₁ y₁ z₂ x₂ y₂ : Bool) (v : Nat) :
    pairAssign z₁ x₁ y₁ v = none ↔ pairAssign z₂ x₂ y₂ v = none := by
  match v with
  | 0 | 1 | 2 => simp [pairAssign]
  | _ + 3 => simp [pairAssign]

private theorem pairAssign_survives_match (b : Bool) :
    Survives sharedFormula (pairAssign false b b) := by
  intro c hc hfull
  simp only [sharedFormula, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl
  · -- `[(1,false),(2,true),(0,true)]`: satisfied by the literal matching `b`
    cases b
    · exact ⟨(1, false), by simp, by simp [pairAssign]⟩
    · exact ⟨(2, true), by simp, by simp [pairAssign]⟩
  · cases b
    · exact ⟨(2, false), by simp, by simp [pairAssign]⟩
    · exact ⟨(1, true), by simp, by simp [pairAssign]⟩
  · exact (hfull (3, false) (by simp) rfl).elim
  · exact (hfull (3, true) (by simp) rfl).elim

private theorem pairAssign_boundary_eq (b₁ b₂ : Bool) {v : Nat}
    (hv : IsBoundary sharedFormula (pairAssign false b₁ b₁) v) :
    pairAssign false b₁ b₁ v = pairAssign false b₂ b₂ v := by
  -- Only `0` can be a boundary variable among `{0,1,2}`: `1` and `2` appear only in the first
  -- pair of clauses, which are fully assigned once `{0,1,2}` are fixed.
  rcases hv with ⟨hne, c, hc, ⟨l, hl, rfl⟩, u, hu, hun⟩
  simp only [sharedFormula, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl | rfl | rfl
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl | rfl <;> simp [pairAssign] at hun
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with rfl | rfl | rfl <;> simp [pairAssign] at hun
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at hl
    rcases hl with rfl | rfl | rfl
    · simp [pairAssign] at hne
    · simp [pairAssign] at hne
    · rfl
  · simp only [List.mem_cons, List.not_mem_nil, or_false] at hl
    rcases hl with rfl | rfl | rfl
    · simp [pairAssign] at hne
    · simp [pairAssign] at hne
    · rfl

/-- Matching assignments on the decided first pair yield the same residual. -/
theorem matching_pair_restrictBy_eq (b₁ b₂ : Bool) :
    sharedFormula.restrictBy (pairAssign false b₁ b₁) =
      sharedFormula.restrictBy (pairAssign false b₂ b₂) :=
  restrictBy_eq_of_agree_on_boundary
    (pairAssign_domain false b₁ b₁ false b₂ b₂)
    (pairAssign_survives_match b₁)
    (pairAssign_survives_match b₂)
    (fun _ hv => pairAssign_boundary_eq b₁ b₂ hv)

end Cslib.Logic.PL.CNF.Boundary
