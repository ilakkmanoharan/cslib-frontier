import Lean
namespace YMActual.Charged
-- Integer-scale counterpart of the common endpoint minorization.
theorem floorResidual (row common floor : Nat) (h₁ : floor ≤ common) (h₂ : common ≤ row) :
    row - common ≤ row - floor := by omega

theorem floorSum (xs : List Nat) (k : Nat) (h : ∀ x ∈ xs, k ≤ x) :
    xs.length * k ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : k ≤ x := h x (by simp)
    have ht : ∀ y ∈ xs, k ≤ y := by
      intro y hy
      exact h y (List.mem_cons_of_mem x hy)
    have hs := ih ht
    simp only [List.length_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

-- Each exponent difference on the twist support is bounded in both directions.
theorem exponentBudget (m : Nat) (u v : Int)
    (h₁ : u-v ≤ 2*(m : Int)) (h₂ : v-u ≤ 2*(m : Int)) :
    u - 2*(m : Int) ≤ v ∧ v ≤ u + 2*(m : Int) := by omega

theorem twoEdgePhase (p q r : Int) :
    (q-p) + (p-r) = q-r := by omega

theorem physicalCertificate (b e : Nat) (h : b*e ≤ 1) : e ≤ 1 ∨ b = 0 := by
  by_cases hb : b = 0
  · exact Or.inr hb
  · have hpos : 1 ≤ b := by omega
    have hh := Nat.mul_le_mul_right e hpos
    simp only [Nat.one_mul] at hh
    exact Or.inl (Nat.le_trans hh h)

#print axioms floorResidual
#print axioms floorSum
#print axioms exponentBudget
#print axioms twoEdgePhase
#print axioms physicalCertificate
end YMActual.Charged
