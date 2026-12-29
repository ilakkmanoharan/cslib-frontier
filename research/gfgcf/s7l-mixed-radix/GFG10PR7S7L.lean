import Std

namespace GFG.S7L

/-- Canonical mixed radix digit remains in the new fundamental interval. -/
theorem canonical_range (r H d q : Nat) (hr : r < H) (hd : d < q) :
    r+d*H < q*H := by
  have h : (d+1)*H ≤ q*H := Nat.mul_le_mul_right H (by omega)
  rw [Nat.add_mul, Nat.one_mul] at h
  omega

/-- The next residue class is nested, with the precise new stride. -/
theorem nested_parameter (r H d q k : Nat) :
    r+H*(d+q*k) = (r+H*d)+(H*q)*k := by
  rw [Nat.mul_add, ← Nat.mul_assoc, Nat.add_assoc]

/-- Exact endpoint refinement after solving the residue congruence.
    The premise records the Euclidean cancellation delta*q=m*a. -/
theorem endpoint_refinement (y delta d q m t s a k : Nat)
    (hy : y+delta*d = m*t+s) (hs : delta*q=m*a) :
    y+delta*(d+q*k) = m*(t+a*k)+s := by
  calc
    y+delta*(d+q*k) = (y+delta*d)+(delta*q)*k := nested_parameter y delta d q k
    _ = (m*t+s)+(m*a)*k := by rw [hy, hs]
    _ = m*(t+a*k)+s := by
      rw [Nat.mul_add, ← Nat.mul_assoc]
      ac_rfl

/-- A nonzero digit cannot leave the canonical representative fixed. -/
theorem positive_digit_moves (r H d : Nat) (hH : 0 < H) (hd : 0 < d) :
    r < r+d*H := by
  have h := Nat.mul_pos hd hH
  omega

/-- The arithmetic consequence of ruling out the first cylinder member. -/
theorem blocked_seed_gap (r H n k : Nat) (h : n=r+k*H) (hne : n≠r) :
    r+H ≤ n := by
  have hk : 0 < k := by
    by_cases hk0 : k=0
    · simp [hk0] at h
      exact False.elim (hne h)
    · omega
  have hh := Nat.mul_le_mul_right H hk
  simp at hh
  omega

/-- If a zero-digit plateau spans the two endpoints then all intervening
    canonical representatives are equal (abstract monotonicity premise). -/
theorem plateau_intermediate (f : Nat → Nat) (i j k : Nat)
    (hm : ∀ a b, a ≤ b → f a ≤ f b)
    (hik : i ≤ k) (hkj : k ≤ j) (h : f i=f j) : f k=f i := by
  have h1 := hm i k hik
  have h2 := hm k j hkj
  omega

/-- Two successive radix factors with product at least two force doubling. -/
theorem two_step_modulus_growth (H q₀ q₁ : Nat) (hq : 2 ≤ q₀*q₁) :
    2*H ≤ (H*q₀)*q₁ := by
  calc
    2*H = H*2 := Nat.mul_comm _ _
    _ ≤ H*(q₀*q₁) := Nat.mul_le_mul_left H hq
    _ = (H*q₀)*q₁ := by rw [Nat.mul_assoc]

/-- If a fixed seed belongs to every cylinder and the moduli exceed it,
    the associated digits necessarily vanish. This is not a convergence proof. -/
theorem fixed_seed_zero_tail (r M d : Nat → Nat) (n N : Nat)
    (hrep : ∀ k, ∃ t, n=r k+t*M k)
    (hs : ∀ k, r (k+1)=r k+d k*M k)
    (hlarge : ∀ k, N ≤ k → n < M k) :
    ∀ k, N ≤ k → d k=0 := by
  intro k hk
  obtain ⟨t, ht⟩ := hrep (k+1)
  have hbound : r (k+1) ≤ n := by omega
  by_cases hd : d k=0
  · exact hd
  · have hmul := Nat.mul_le_mul_right (M k) (show 0 < d k by omega)
    simp at hmul
    have hl := hlarge k hk
    have he := hs k
    omega

/-- A nonneutral fixed-block affine equation has at most one solution. -/
theorem nonneutral_cycle_unique (A B D x y : Int) (hAD : A≠D)
    (hx : D*x=A*x+B) (hy : D*y=A*y+B) : x=y := by
  have h1 : (D-A)*x=B := by rw [Int.sub_mul]; omega
  have h2 : (D-A)*y=B := by rw [Int.sub_mul]; omega
  exact Int.eq_of_mul_eq_mul_left (a := D-A) (by omega) (h1.trans h2.symm)

/-- A neutral nonzero translation cannot be a cycle. -/
theorem neutral_cycle_offset_zero (A B x : Int) (h : A*x=A*x+B) : B=0 := by
  omega

/-- A matching-factor separation certificate combined with an independent
    affine gap upper bound yields a necessary arithmetic seed inequality. -/
theorem matching_seed_budget (Q gap a b n : Nat)
    (hsep : Q ≤ gap) (hbound : gap ≤ a*n+b) : Q ≤ a*n+b :=
  Nat.le_trans hsep hbound

#print axioms canonical_range
#print axioms nested_parameter
#print axioms endpoint_refinement
#print axioms positive_digit_moves
#print axioms blocked_seed_gap
#print axioms plateau_intermediate
#print axioms two_step_modulus_growth
#print axioms fixed_seed_zero_tail
#print axioms nonneutral_cycle_unique
#print axioms neutral_cycle_offset_zero
#print axioms matching_seed_budget

end GFG.S7L
