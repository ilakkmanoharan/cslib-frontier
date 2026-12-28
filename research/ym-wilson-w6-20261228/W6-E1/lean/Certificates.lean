import Lean
namespace W6E1
theorem absorb_budget (a eta v c k : Nat) (h1 : a ≤ c*eta + v) (h2 : k*v ≤ eta) :
    k*a ≤ (k*c+1)*eta := by
  have h := Nat.mul_le_mul (Nat.le_refl k) h1
  calc
    k*a ≤ k*(c*eta)+k*v := by simpa [Nat.mul_add] using h
    _ ≤ k*(c*eta)+eta := Nat.add_le_add (Nat.le_refl _) h2
    _ = (k*c+1)*eta := by simp [Nat.add_mul, Nat.mul_assoc]
theorem weighted_first : 48+5 ≤ 57 := by decide
theorem weighted_second : 4+15 ≤ 19 := by decide
#print axioms absorb_budget
#print axioms weighted_first
#print axioms weighted_second
end W6E1
