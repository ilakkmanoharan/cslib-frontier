import Lean
namespace YML5C
theorem good_bad_budget (good bad g b : Nat) (hg : good ≤ g) (hb : bad ≤ b) :
    good+bad ≤ g+b := by omega
theorem three_level_budget (d1 d2 d3 c1 c2 c3 : Nat)
    (h1 : d1 ≤ c1) (h2 : d2 ≤ c2) (h3 : d3 ≤ c3) :
    d1+d2+d3 ≤ c1+c2+c3 := by omega
theorem prefix_tail_slack (D pref tail delta : Nat)
    (h : pref+tail+delta ≤ D) : delta ≤ D-pref-tail := by omega
theorem scaled_two_level_loss (D a b : Nat) (ha : a ≤ D) (hb : b ≤ D) :
    D * (D - a - b) ≤ (D - a) * (D - b) := by
  by_cases h : b ≤ D - a
  · have h1 : D - a - b + b = D - a := by omega
    have h2 : D - b + b = D := by omega
    have h6 : (D - a - b) * D = (D - a - b) * (D - b) + (D - a - b) * b := by
      rw [← Nat.mul_add, h2]
    have h7 : (D - a) * (D - b) = (D - a - b) * (D - b) + b * (D - b) := by
      rw [← Nat.add_mul, h1]
    have h9 : (D - a - b) * b ≤ b * (D - b) := by
      rw [Nat.mul_comm (D - a - b) b]
      exact Nat.mul_le_mul_left b (by omega)
    rw [Nat.mul_comm D (D - a - b), h6, h7]
    omega
  · have hz : D - a - b = 0 := by omega
    simp [hz]
#print axioms good_bad_budget
#print axioms three_level_budget
#print axioms prefix_tail_slack
#print axioms scaled_two_level_loss
end YML5C
