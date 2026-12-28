import Lean
namespace YMW5.S55

theorem degree_budget (degree diagonal cross : Nat)
    (hcross : cross ≤ degree * diagonal) :
    diagonal + cross ≤ (degree + 1) * diagonal := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem equal_radius_anisotropy :
    (5 : Nat)^2 = 3^2 + 4^2 ∧ (5 : Nat)^4 ≠ 3^4 + 4^4 := by decide

theorem error_budget (discrete matching score total : Nat)
    (h : total ≤ discrete + matching + score) :
    total ≤ score + matching + discrete := by omega

#print axioms degree_budget
#print axioms equal_radius_anisotropy
#print axioms error_budget
end YMW5.S55
