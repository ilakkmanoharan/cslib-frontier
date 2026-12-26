import Std
namespace GFG.S7LMA

/-- Two residue representatives meeting at a seed have a common-modulus
    difference certificate, expressed without a library CRT dependency. -/
theorem shared_divisor_difference (n r s d h k t u : Int)
    (hr : n = r + d*h*t) (hs : n = s + d*k*u) :
    r-s = d*(k*u-h*t) := by
  have e : r + d*h*t = s + d*k*u := hr.symm.trans hs
  rw [Int.mul_sub, ← Int.mul_assoc, ← Int.mul_assoc]
  omega

/-- Exact unit-cancellation certificate with a supplied Bezout identity. -/
theorem unit_cancel (a D e v u t : Int)
    (hb : u*a+v*D=1) (he : a*e=D*t) :
    ∃ q : Int, e=D*q := by
  refine ⟨u*t+v*e, ?_⟩
  calc
    e = (u*a+v*D)*e := by rw [hb]; simp
    _ = u*(a*e)+v*(D*e) := by rw [Int.add_mul, Int.mul_assoc, Int.mul_assoc]
    _ = u*(D*t)+v*(D*e) := by rw [he]
    _ = D*(u*t+v*e) := by rw [Int.mul_add]; congr 1 <;> ac_rfl

/-- Upper slope-side maximum: no truncating natural subtraction. -/
theorem contracting_cycle_max (A D B M y : Int)
    (ha : 0 ≤ A) (hy : y ≤ M) (h : D*M=A*y+B) :
    (D-A)*M ≤ B := by
  have hh := Int.mul_le_mul_of_nonneg_left hy ha
  rw [Int.sub_mul]
  omega

/-- Lower slope-side maximum, taking a forward block at the maximum. -/
theorem expanding_cycle_max (A D B M y : Int)
    (hy : y ≤ M) (hd : 0 ≤ D) (h : D*y=A*M+B) :
    (A-D)*M ≤ -B := by
  have hh := Int.mul_le_mul_of_nonneg_left hy hd
  rw [Int.sub_mul]
  omega

/-- Algebra of a finite union-capacity certificate after a separately
    established injection/cardinality inequality. -/
theorem capacity_contradiction (required capacity : Nat)
    (hin : required ≤ capacity) (hbad : capacity < required) : False := by
  omega

/-- A strictly positive increase cannot preserve a candidate plateau. -/
theorem positive_digit_discharge (r H d U : Nat)
    (h : 0 < d) (hH : U < H) : U < r+H*d := by
  have hh : H*1 ≤ H*d := Nat.mul_le_mul_left H (by omega)
  rw [Nat.mul_one] at hh
  omega

#print axioms shared_divisor_difference
#print axioms unit_cancel
#print axioms contracting_cycle_max
#print axioms expanding_cycle_max
#print axioms capacity_contradiction
#print axioms positive_digit_discharge
end GFG.S7LMA
