import Lean
namespace YMActual.Influence

-- Six incident plaquettes, three other edges each, in four dimensions.
theorem fourDimensionalIncidence : 2 * (4-1 : Nat) * 3 = 18 := by decide

theorem incidenceSum (ns : List Nat) (h : ns.sum ≤ 18) (betaN : Nat) :
    betaN * ns.sum ≤ betaN * 18 := Nat.mul_le_mul_left betaN h

theorem scaledDobrushin (den betaN : Nat) (h : 18*betaN < den) :
    0 < den-18*betaN := by omega

-- Summed influence-defect inequality for a uniform random-site update.
theorem randomScanStep (sites defects cap newDefects : Nat)
    (hcap : cap ≤ defects)
    (hupdate : newDefects + defects ≤ sites*defects + cap) :
    newDefects ≤ sites*defects - (defects-cap) := by omega

theorem tensorizationRearrange (q v E scale : Nat)
    (hq : 0 < q) (h : q*v ≤ scale*E) : 0 < v → 0 < E := by
  intro hv
  by_cases he : E = 0
  · have ht := Nat.mul_pos hq hv
    simp [he] at h
    omega
  · omega

#print axioms fourDimensionalIncidence
#print axioms incidenceSum
#print axioms scaledDobrushin
#print axioms randomScanStep
#print axioms tensorizationRearrange
end YMActual.Influence
