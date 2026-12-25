import GFGCF

namespace GFGCF.NearNeutrality

/-- Exact rational comparison interface: a strict upper multiplicative
budget forces rank exit, regardless of repetitions in the input segment. -/
theorem scaled_upper_forces_descent (x y P Q : Nat)
    (hx : 0 < x) (hPQ : P < Q) (h : y*Q ≤ x*P) : y < x := by
  by_cases hxy : x ≤ y
  · have h₁ : x*Q ≤ y*Q := Nat.mul_le_mul_right Q hxy
    have h₂ : x*P < x*Q := Nat.mul_lt_mul_of_pos_left hPQ hx
    omega
  · omega

/-- The lower-budget analogue. -/
theorem scaled_lower_forces_increase (x y P Q : Nat)
    (hx : 0 < x) (hQP : Q < P) (h : x*P ≤ y*Q) : x < y := by
  by_cases hyx : y ≤ x
  · have h₁ : y*Q ≤ x*Q := Nat.mul_le_mul_right Q hyx
    have h₂ : x*Q < x*P := Nat.mul_lt_mul_of_pos_left hQP hx
    omega
  · omega

/-- A complete bracket of record minima with maximum gap H. -/
theorem additive_jump_cover (z : Nat → Nat) (H : Nat)
    (h : ∀ i, z (i+1) ≤ z i + H) :
    ∀ n, z n ≤ z 0 + n*H := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hh := h n
    rw [Nat.succ_mul]
    omega

/-- A spatial bracket crossing gives a lower bound on the number of gaps.
This is a discrete interface; it does not assert small gaps on all orbits. -/
theorem bracket_lower_packing (z : Nat → Nat) (H U V k : Nat)
    (h : ∀ i, z (i+1) ≤ z i + H)
    (hU : z 0 ≤ U) (hV : V < z (k+1)) :
    V < U + (k+1)*H := by
  have hh := additive_jump_cover z H h (k+1)
  omega

/-- Bounded multiplicative jumps along a record chain. -/
theorem multiplicative_jump_cover (z : Nat → Nat) (J : Nat)
    (h : ∀ i, z (i+1) ≤ J*z i) :
    ∀ n, z n ≤ J^n*z 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      z (n+1) ≤ J*z n := h n
      _ ≤ J*(J^n*z 0) := Nat.mul_le_mul_left J ih
      _ = J^(n+1)*z 0 := by rw [Nat.pow_succ]; ac_rfl

#print axioms scaled_upper_forces_descent
#print axioms scaled_lower_forces_increase
#print axioms additive_jump_cover
#print axioms bracket_lower_packing
#print axioms multiplicative_jump_cover

end GFGCF.NearNeutrality
