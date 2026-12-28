import Lean
namespace YML5D
theorem min_weight_left (x y : Nat) : min x y ≤ x := Nat.min_le_left x y
theorem min_weight_right (x y : Nat) : min x y ≤ y := Nat.min_le_right x y
theorem weighted_pair_bound (w v e f : Nat) :
    min w v * e + min w v * f ≤ w*e+v*f := by
  have h1 := Nat.mul_le_mul_right e (Nat.min_le_left w v)
  have h2 := Nat.mul_le_mul_right f (Nat.min_le_right w v)
  omega
theorem two_pass_domination (E a b : Nat) (ha : a ≤ E) (hb : b ≤ E) :
    a+b ≤ 2*E := by omega
#print axioms min_weight_left
#print axioms min_weight_right
#print axioms weighted_pair_bound
#print axioms two_pass_domination
end YML5D
