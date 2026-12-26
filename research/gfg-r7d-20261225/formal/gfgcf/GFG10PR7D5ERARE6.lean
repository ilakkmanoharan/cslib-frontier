import GFGCF

namespace GFGCF.MultiscaleRecords

/-- Exact transfer of the two endpoint differences under a common word. -/
theorem endpoint_difference (A D C x x' y y' : Int)
    (h : D*y = A*x+C) (h' : D*y' = A*x'+C) :
    D*(y'-y) = A*(x'-x) := by
  rw [Int.mul_sub, Int.mul_sub, h, h']
  omega

/-- Uniform finite context capacity: k steps of separation M cannot fit in a
band narrower than k*M. The gaps need not be constant. -/
theorem multiscale_spacing (Y : Nat → Nat) (M : Nat)
    (h : ∀ j, Y j + M ≤ Y (j+1)) :
    ∀ k, Y 0 + k*M ≤ Y k := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul]
    have hh := h k
    omega

/-- Uniformly capped gaps bound the total span of any k successive records. -/
theorem gap_cap_span (Y : Nat → Nat) (D : Nat)
    (h : ∀ j, Y (j+1) ≤ Y j + D) :
    ∀ k, Y k ≤ Y 0 + k*D := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul]
    have hh := h k
    omega

theorem forced_gap_budget (Y : Nat → Nat) (D M k : Nat)
    (h : ∀ j, Y (j+1) ≤ Y j + D)
    (hm : Y 0 + M ≤ Y k) : M ≤ k*D := by
  have hh := gap_cap_span Y D h k
  omega

/-- The common-prefix/coprime-denominator bound for two integer endpoints. -/
theorem prefix_gap_floor (A D g h : Nat)
    (hc : Nat.gcd D A = 1) (he : D*h = A*g)
    (hg : 0 < g) : D ≤ g := by
  have hd : D ∣ A*g := ⟨h, he.symm⟩
  exact Nat.le_of_dvd hg (gcd_cancel_dvd hc hd)

/-- Collapse of a repeated finite context inside a bounded band. -/
theorem bounded_context_unique (m n x y W : Nat)
    (hc : Nat.gcd n m = 1) (hxy : x ≤ y)
    (hm : m ∣ y-x) (hn : n ∣ y-x)
    (hw : y ≤ x+W) (hW : W < m*n) : x=y := by
  apply Classical.byContradiction
  intro hne
  have hd : 0 < y-x := by omega
  obtain ⟨k,hk⟩ := hm
  have hh : n ∣ m*k := by rw [← hk]; exact hn
  obtain ⟨z,hz⟩ := gcd_cancel_dvd hc hh
  have hmn : m*n ∣ y-x := ⟨z, by rw [hk,hz,Nat.mul_assoc]⟩
  have hle := Nat.le_of_dvd hd hmn
  omega

/-- The affine numerator difference for swapping 0 v 1 into 1 v 0,
where A,D,C are the middle word's affine coefficients. -/
theorem middle_swap_identity (A D C : Int) :
    (3*(2*C)+2*D)-(A+2*C) = 4*C+2*D-A := by omega

/-- A common exterior factor coprime to the cycle denominator cancels. -/
theorem cyclic_swap_divisibility (D P Q H x y : Nat)
    (hp : Nat.gcd D P = 1) (hq : Nat.gcd D Q = 1)
    (h : D*x = D*y+P*(Q*H)) : D ∣ H := by
  have hs : D*(x-y) = P*(Q*H) := by
    rw [Nat.mul_sub_left_distrib, h]
    omega
  have hd : D ∣ P*(Q*H) := ⟨x-y, hs.symm⟩
  exact gcd_cancel_dvd hq (gcd_cancel_dvd hp hd)

/-- Adjacent swaps force the positive denominator to be one. -/
theorem adjacent_cycle_denominator (D P Q x y : Nat)
    (hD : 0 < D) (hp : Nat.gcd D P = 1) (hq : Nat.gcd D Q = 1)
    (h : D*x = D*y+P*(Q*1)) : D=1 := by
  have hd := cyclic_swap_divisibility D P Q 1 x y hp hq h
  have hle := Nat.le_of_dvd (by decide : 0 < (1:Nat)) hd
  omega

/-- Powers of three are congruent to one or three modulo eight. -/
theorem three_power_mod_eight (o : Nat) :
    3^o % 8 = 1 ∨ 3^o % 8 = 3 := by
  induction o with
  | zero => decide
  | succ o ih =>
    rw [Nat.pow_succ, Nat.mul_mod]
    rcases ih with h|h <;> rw [h] <;> decide

/-- If p is at least three, 2^p minus 3^o cannot equal one. -/
theorem no_large_unit_denominator (p o : Nat) (hp : 3 ≤ p)
    (he : 2^p = 3^o+1) : False := by
  have hsplit : p = (p-3)+3 := by omega
  have hzero : 2^p % 8 = 0 := by
    calc
      2^p % 8 = (2^(p-3+3)) % 8 := by rw [← hsplit]
      _ = 0 := by rw [Nat.pow_add, Nat.mul_mod]; simp
  have hmod := congrArg (fun n : Nat => n % 8) he
  change 2^p % 8 = (3^o+1)%8 at hmod
  rw [hzero, Nat.add_mod] at hmod
  rcases three_power_mod_eight o with h|h <;> rw [h] at hmod <;> omega

/-- Discrete conditional cycle exclusion from the adjacent-swap certificate. -/
theorem adjacent_swap_cycle_period (p o D P Q x y : Nat)
    (hD : 0 < D) (hpow : 2^p = 3^o+D)
    (hp : Nat.gcd D P = 1) (hq : Nat.gcd D Q = 1)
    (h : D*x = D*y+P*(Q*1)) : p ≤ 2 := by
  have hu := adjacent_cycle_denominator D P Q x y hD hp hq h
  rw [hu] at hpow
  apply Classical.byContradiction
  intro hh
  exact no_large_unit_denominator p o (by omega) hpow

/-- One-step growth for the shortcut map in its two affine cases. -/
theorem shortcut_growth (x y : Nat)
    (h : 2*y=x ∨ 2*y=3*x+1) : 2*(y+1) ≤ 3*(x+1) := by
  rcases h with h|h <;> omega

/-- Exact fixed-seed upper bound, avoiding real logarithms. -/
theorem fixed_seed_growth (X : Nat → Nat)
    (h : ∀ t, 2*(X (t+1)+1) ≤ 3*(X t+1)) :
    ∀ t, 2^t*(X t+1) ≤ 3^t*(X 0+1) := by
  intro t
  induction t with
  | zero => simp
  | succ t ih =>
    calc
      2^(t+1)*(X (t+1)+1) = 2^t*(2*(X (t+1)+1)) := by rw [Nat.pow_succ,Nat.mul_assoc]
      _ ≤ 2^t*(3*(X t+1)) := Nat.mul_le_mul_left _ (h t)
      _ = 3*(2^t*(X t+1)) := by ac_rfl
      _ ≤ 3*(3^t*(X 0+1)) := Nat.mul_le_mul_left _ ih
      _ = 3^(t+1)*(X 0+1) := by rw [Nat.pow_succ]; ac_rfl

#print axioms endpoint_difference
#print axioms multiscale_spacing
#print axioms gap_cap_span
#print axioms forced_gap_budget
#print axioms prefix_gap_floor
#print axioms bounded_context_unique
#print axioms middle_swap_identity
#print axioms cyclic_swap_divisibility
#print axioms adjacent_cycle_denominator
#print axioms three_power_mod_eight
#print axioms no_large_unit_denominator
#print axioms adjacent_swap_cycle_period
#print axioms shortcut_growth
#print axioms fixed_seed_growth

end GFGCF.MultiscaleRecords
