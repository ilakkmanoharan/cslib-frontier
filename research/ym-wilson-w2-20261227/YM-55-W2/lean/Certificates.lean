import Lean
namespace YMW2.Reconstruction
theorem threeDefects (a b c d eps : Int)
    (h₁ : b-a ≤ eps) (h₂ : c-b ≤ eps) (h₃ : d-c ≤ eps) : d-a ≤ 3*eps := by omega
theorem strictContraction (q norm : Nat) (h : q < norm) : ¬ norm ≤ q := by omega
theorem limitBudget (goal approx err : Nat) (h₁ : goal ≤ approx+err)
    (h₂ : approx ≤ err) : goal ≤ 2*err := by omega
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
#print axioms threeDefects
#print axioms strictContraction
#print axioms limitBudget
#print axioms sumBudget
end YMW2.Reconstruction
