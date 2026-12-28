import Lean
namespace YMW2.Witness
theorem variancePositive (v lower : Nat) (hp : 0 < lower) (h : lower ≤ v) : 0 < v := by omega
theorem momentBudget (a b total : Nat) (h : a+b ≤ total) : a ≤ total ∧ b ≤ total := by omega
theorem centeredError (x y target err : Int)
    (h₁ : x-target ≤ err) (h₂ : y-x ≤ err) : y-target ≤ 2*err := by omega
theorem sumBudget (xs : List Nat) (cap : Nat) (h : ∀ x ∈ xs, x ≤ cap) :
    xs.sum ≤ xs.length*cap := by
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
#print axioms variancePositive
#print axioms momentBudget
#print axioms centeredError
#print axioms sumBudget
end YMW2.Witness
