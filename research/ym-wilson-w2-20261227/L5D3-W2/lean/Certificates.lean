import Lean
namespace YMW2.Charged
theorem averageBudget (mass loss e v : Nat) (h : loss ≤ v)
    (h₁ : mass ≤ 2*e+2*v+loss) : mass ≤ 2*e+3*v := by omega
theorem combinedBudget (mu e v lost : Nat) (h₁ : mu ≤ 2*e+2*v+lost)
    (h₂ : v ≤ e) (h₃ : lost ≤ v) : mu ≤ 5*e := by omega
theorem edgeTelescopes (x y z : Int) : (y-x)+(z-y)=z-x := by omega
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
#print axioms averageBudget
#print axioms combinedBudget
#print axioms edgeTelescopes
#print axioms sumBudget
end YMW2.Charged
