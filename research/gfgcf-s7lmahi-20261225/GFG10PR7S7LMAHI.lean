import Std
namespace GFG.S7LMAHI

/-- A shared affine collision determines at most one seed. -/
theorem unique_collision_root (a b x y : Int)
    (ha : a ≠ 0) (hx : a*x=b) (hy : a*y=b) : x=y := by
  have h : a*(x-y)=0 := by rw [Int.mul_sub, hx, hy]; omega
  have hz := Int.mul_eq_zero.mp h
  rcases hz with h₀ | h₁
  · exact False.elim (ha h₀)
  · omega

/-- Cross multiplication retains the common-seed equality. -/
theorem collision_cross_product (A B D a b d n : Int)
    (h : (A*n+B)*d=(a*n+b)*D) :
    (A*d-a*D)*n=b*D-B*d := by
  calc
    (A*d-a*D)*n = (A*n)*d-(a*n)*D := by
      rw [Int.sub_mul]
      ac_rfl
    _ = b*D-B*d := by
      rw [Int.add_mul, Int.add_mul] at h
      omega

/-- An injective sequence has no equality at translated distinct indices. -/
theorem shifted_collision_impossible {α : Type} (x : Nat → α)
    (hinj : ∀ i j, x i = x j → i=j) (i j k : Nat)
    (hlt : i < j) (h : x (i+k)=x (j+k)) : False := by
  have := hinj (i+k) (j+k) h
  omega

/-- Two finite sets of candidate roots cover no more seeds than their list. -/
theorem cover_count {α : Type} {seeds roots : List α}
    (h : seeds.Sublist roots) : seeds.length ≤ roots.length := h.length_le

/-- Iterated uniform integer lower growth, phase by phase. -/
theorem iterated_growth (x : Nat → Nat) (h r t : Nat)
    (hg : ∀ i, r*x i ≤ x (i+h)) (k : Nat) :
    r^k*x t ≤ x (t+k*h) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have e := Nat.mul_le_mul_left r ih
    have z := hg (t+k*h)
    rw [Nat.pow_succ, Nat.mul_comm (r^k) r, Nat.mul_assoc]
    rw [Nat.succ_mul, ← Nat.add_assoc]
    exact Nat.le_trans e z

/-- Product bounds contradict the exact product around a cycle. -/
theorem cyclic_product_interval (actual lower upper target : Nat)
    (hl : lower ≤ actual) (hu : actual ≤ upper) (hc : actual=target)
    (hout : target < lower ∨ upper < target) : False := by omega

/-- If a positive prime deficit occurs on the period, it cannot have
    identical numerator and denominator valuations. -/
theorem prime_deficit_nonidentity (numval denval : Nat)
    (h : numval < denval) (heq : numval=denval) : False := by omega

/-- A fixed point in affine integer form must satisfy its root equation. -/
theorem cycle_root_equation (A B D n : Int)
    (h : A*n+B=D*n) : (D-A)*n=B := by
  rw [Int.sub_mul]
  omega

/-- A per-phase bound gives an additive two-phase bound. -/
theorem two_phase_quota (a b q : Nat) (ha : a≤q) (hb : b≤q) :
    a+b≤2*q := by omega

#print axioms unique_collision_root
#print axioms collision_cross_product
#print axioms shifted_collision_impossible
#print axioms cover_count
#print axioms iterated_growth
#print axioms cyclic_product_interval
#print axioms prime_deficit_nonidentity
#print axioms cycle_root_equation
#print axioms two_phase_quota
end GFG.S7LMAHI
