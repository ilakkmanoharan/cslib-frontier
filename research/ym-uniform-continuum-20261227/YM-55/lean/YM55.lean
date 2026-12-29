import Lean
namespace YM55
-- Exact scaled spectral-band exclusion arithmetic.
theorem bandContradiction (energyLower formUpper norm : Nat)
    (hn : 0 < norm) (hlt : formUpper < energyLower)
    (h : energyLower*norm ≤ formUpper*norm) : False := by
  have hh := Nat.mul_lt_mul_of_pos_right hlt hn
  omega
theorem positiveGapNumerator (B theta : Nat) (hB : 0 < B) (ht : 0 < theta) :
    0 < theta*B := Nat.mul_pos ht hB
theorem timeCalibration (a tau dt : Nat) (ha : a ≤ tau) (hd : dt ≤ tau+a) : dt ≤ 2*tau := by omega
theorem nontrivialFiniteBand (q r : Nat) (hr : 0 < r) (h : r ≤ q) : q ≠ 0 := by omega
#print axioms bandContradiction
#print axioms positiveGapNumerator
#print axioms timeCalibration
#print axioms nontrivialFiniteBand
end YM55
