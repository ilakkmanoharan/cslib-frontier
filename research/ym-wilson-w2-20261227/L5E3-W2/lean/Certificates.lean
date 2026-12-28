import Lean
namespace YMW2.Block
theorem twoBlockBudget (parent left right loss : Nat)
    (h : parent ≤ left+right+loss) (h' : loss ≤ left+right) :
    parent ≤ 2*(left+right) := by omega
theorem aggregate (a b c d cap : Nat) (h₁ : a+b ≤ cap) (h₂ : c+d ≤ cap) :
    a+b+c+d ≤ 2*cap := by omega
theorem factorCompare (k m r : Nat) (h : m ≤ r) : k*m ≤ k*r :=
    Nat.mul_le_mul_left k h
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
#print axioms twoBlockBudget
#print axioms aggregate
#print axioms factorCompare
#print axioms sumBudget
end YMW2.Block
