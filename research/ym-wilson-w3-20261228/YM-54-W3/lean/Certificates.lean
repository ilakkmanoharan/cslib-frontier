import Lean
namespace YMW3.Observable

theorem sparseIndexSeparation (x y : Nat) (h : x < y) : 3*x+2 < 3*y := by omega
theorem squareWeightSumBudget (xs : List Nat) (cap : Nat)
    (h : ∀ x ∈ xs, x ≤ cap) : xs.sum ≤ xs.length*cap := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ cap := by
      intro y hy
      exact h y (List.mem_cons_of_mem x hy)
    have hs := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega
theorem covariancePersistence (moment meanProduct limMoment limProduct err : Int)
    (hl : moment-meanProduct ≥ 3*err+1)
    (hm : limMoment ≥ moment-err) (hp : limProduct ≤ meanProduct+err)
    (he : 0 ≤ err) : limMoment-limProduct ≥ 1 := by omega
theorem fourthMomentBudget (moment cumulant fourthPair : Nat)
    (h : moment ≤ cumulant+3*fourthPair)
    (hc : cumulant ≤ 4) (hp : fourthPair ≤ 2) : moment ≤ 10 := by omega

#print axioms sparseIndexSeparation
#print axioms squareWeightSumBudget
#print axioms covariancePersistence
#print axioms fourthMomentBudget
end YMW3.Observable
