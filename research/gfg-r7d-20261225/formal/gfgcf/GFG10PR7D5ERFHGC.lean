import GFGCF

namespace GFGCF.RunCylinder

/-- Linearized affine branch; no division or real analysis. -/
theorem branch_linearization (m a c x y : Int) (h : m*y = a*x+c) :
    m*((a-m)*y+c) = a*((a-m)*x+c) := by
  calc
    m*((a-m)*y+c) = (a-m)*(m*y)+m*c := by
      rw [Int.mul_add]
      have he : m*((a-m)*y) = (a-m)*(m*y) := by ac_rfl
      rw [he]
    _ = (a-m)*(a*x+c)+m*c := by rw [h]
    _ = a*((a-m)*x+c) := by
      rw [Int.mul_add, Int.mul_add]
      have he : (a-m)*(a*x) = a*((a-m)*x) := by ac_rfl
      rw [he, Int.sub_mul a m c]
      omega

/-- Finite denominator obstruction applied to the absolute linearized
coordinate of one residue run. -/
theorem finite_run_denominator (u v k X Y : Nat)
    (hcop : Nat.gcd v u = 1) (h : v^k*Y = u^k*X) :
    v^k ∣ X := by
  have hp : v^k ∣ u^k*X := ⟨Y, h.symm⟩
  exact gcd_cancel_dvd (Nat.pow_gcd_pow_of_gcd_eq_one hcop) hp

theorem finite_run_height (u v k X Y : Nat)
    (hcop : Nat.gcd v u = 1) (hX : 0 < X)
    (h : v^k*Y = u^k*X) : v^k ≤ X := by
  exact Nat.le_of_dvd hX (finite_run_denominator u v k X Y hcop h)

theorem odd_shift (x y : Nat) (h : 2*y = 3*x+1) :
    2*(y+1) = 3*(x+1) := by omega

theorem odd_run_divisibility (k x y : Nat)
    (h : 2^k*(y+1) = 3^k*(x+1)) : 2^k ∣ x+1 := by
  have hc : Nat.gcd 2 3 = 1 := by decide
  exact finite_run_denominator 3 2 k (x+1) (y+1) hc h

/-- Exact return equation on an arithmetic cylinder. -/
theorem cylinder_return_iff (u M y E t : Int) :
    y+E*t = u+M*t ↔ (E-M)*t = u-y := by
  rw [Int.sub_mul]
  omega

theorem nonneutral_return_unique (u M y E s t : Int)
    (hne : E-M ≠ 0)
    (hs : y+E*s = u+M*s) (ht : y+E*t = u+M*t) :
    s=t := by
  have h1 := (cylinder_return_iff u M y E s).mp hs
  have h2 := (cylinder_return_iff u M y E t).mp ht
  exact Int.eq_of_mul_eq_mul_left hne (h1.trans h2.symm)

theorem neutral_return_iff (u M y t : Int) :
    y+M*t = u+M*t ↔ y=u := by omega

/-- Exact rotated numerator identity for a shortcut fixed point. -/
theorem rotated_numerator (D c c' x y e a : Int)
    (hx : D*x=c) (hy : D*y=c') (h : 2*y=a*x+e) :
    2*c'=a*c+e*D := by
  rw [← hx, ← hy]
  calc
    2*(D*y) = D*(2*y) := by ac_rfl
    _ = D*(a*x+e) := by rw [h]
    _ = a*(D*x)+e*D := by
      rw [Int.mul_add]
      have h1 : D*(a*x)=a*(D*x) := by ac_rfl
      have h2 : D*e=e*D := by ac_rfl
      rw [h1,h2]

#print axioms branch_linearization
#print axioms finite_run_denominator
#print axioms finite_run_height
#print axioms odd_shift
#print axioms odd_run_divisibility
#print axioms cylinder_return_iff
#print axioms nonneutral_return_unique
#print axioms neutral_return_iff
#print axioms rotated_numerator

end GFGCF.RunCylinder
