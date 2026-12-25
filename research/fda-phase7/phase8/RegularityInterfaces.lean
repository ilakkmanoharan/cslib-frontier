import Std

namespace FDACoefficient

/-- A finite sequence in any total transitive reflexive relation has a minimum. -/
theorem finite_minimum {α : Type} (f : Nat → α) (rel : α → α → Prop)
    (hr : ∀ x, rel x x) (ht : ∀ x y z, rel x y → rel y z → rel x z)
    (hlin : ∀ x y, rel x y ∨ rel y x) (N : Nat) :
    ∃ k, k ≤ N ∧ ∀ j, j ≤ N → rel (f k) (f j) := by
  induction N with
  | zero =>
    refine ⟨0, Nat.le_refl _, ?_⟩
    intro j hj
    have h : j = 0 := by omega
    rw [h]
    exact hr _
  | succ N ih =>
    obtain ⟨k, hk, hm⟩ := ih
    rcases hlin (f k) (f (N+1)) with h | h
    · refine ⟨k, by omega, ?_⟩
      intro j hj
      by_cases he : j = N+1
      · rw [he]
        exact h
      · exact hm j (by omega)
    · refine ⟨N+1, by omega, ?_⟩
      intro j hj
      by_cases he : j = N+1
      · rw [he]
        exact hr _
      · exact ht _ _ _ h (hm j (by omega))

/-- A finite prefix contains a global minimum if the tail dominates the first value. -/
theorem attained_minimum {α : Type} (f : Nat → α) (rel : α → α → Prop)
    (hr : ∀ x, rel x x) (ht : ∀ x y z, rel x y → rel y z → rel x z)
    (hlin : ∀ x y, rel x y ∨ rel y x) (N : Nat)
    (tail : ∀ j, N ≤ j → rel (f 0) (f j)) :
    ∃ k, ∀ j, rel (f k) (f j) := by
  obtain ⟨k, hk, hm⟩ := finite_minimum f rel hr ht hlin N
  refine ⟨k, ?_⟩
  intro j
  by_cases hj : j ≤ N
  · exact hm j hj
  · exact ht _ _ _ (hm 0 (by omega)) (tail j (by omega))

/-- A noncontracting multiplicative coefficient in a nonnegative affine map prevents descent. -/
theorem affine_no_descent (A D C x y : Nat) (hD : 0 < D)
    (hc : D ≤ A) (he : D*y = A*x+C) : x ≤ y := by
  have h := Nat.mul_le_mul_right x hc
  have h' : D*x ≤ D*y := by omega
  exact Nat.le_of_mul_le_mul_left h' hD

/-- A closed positive affine chain with positive additive part is contracting. -/
theorem closed_affine_contracts (A D C x : Nat)
    (hC : 0 < C) (he : D*x = A*x+C) : A < D := by
  by_cases h : A < D
  · exact h
  · have hlo : D ≤ A := by omega
    have hh := Nat.mul_le_mul_right x hlo
    omega

/-- Lifting by the modulus changes next parity because the endpoint multiplier is odd. -/
theorem lift_parity_flip (y A : Nat) (hA : A % 2 = 1) :
    (y+A)%2 ≠ y%2 := by omega

/-- The affine endpoint moves by A when the starting representative is lifted by D. -/
theorem affine_lift_endpoint (A D C r y z : Nat) (hD : 0 < D)
    (hy : D*y = A*r+C) (hz : D*z = A*(r+D)+C) : z = y+A := by
  have hh : D*z = D*(y+A) := by
    rw [hz, Nat.mul_add, Nat.mul_add, hy]
    ac_rfl
  exact Nat.le_antisymm
    (Nat.le_of_mul_le_mul_left (Nat.le_of_eq hh) hD)
    (Nat.le_of_mul_le_mul_left (Nat.le_of_eq hh.symm) hD)

/-- Two successive positive residue representatives either stay or lift.
    A sub-modulus next representative rules out the lift. -/
theorem small_representative_stays (r s modulus : Nat)
    (h : s = r ∨ s = r+modulus) (hs : s < modulus) : s = r := by
  rcases h with h | h
  · exact h
  · omega

/-- A binary lift ray is monotone. -/
theorem lift_ray_monotone (r : Nat → Nat)
    (h : ∀ k, r (k+1) = r k ∨ r (k+1) = r k + 2^k)
    (i j : Nat) (hij : i ≤ j) : r i ≤ r j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    rw [he]
    exact Nat.le_refl _
  | succ j ih =>
    by_cases he : i = j+1
    · rw [he]
      exact Nat.le_refl _
    · have hs : r j ≤ r (j+1) := by
        rcases h j with hv | hv
        · rw [hv]
          exact Nat.le_refl _
        · rw [hv]
          exact Nat.le_add_right _ _
      exact Nat.le_trans (ih (by omega)) hs

/-- A bounded lift ray eventually stabilizes: the finite-integer bridge. -/
theorem bounded_lift_ray_stabilizes (r : Nat → Nat)
    (h : ∀ k, r (k+1) = r k ∨ r (k+1) = r k + 2^k)
    (B : Nat) (hb : ∀ k, r k ≤ B) :
    ∃ k, ∀ j, k ≤ j → r j = r k := by
  induction B with
  | zero =>
    refine ⟨0, ?_⟩
    intro j hj
    have h1 := hb j
    have h0 := hb 0
    omega
  | succ B ih =>
    by_cases hit : ∃ k, r k = B+1
    · obtain ⟨k,hk⟩ := hit
      refine ⟨k, ?_⟩
      intro j hj
      have h1 := lift_ray_monotone r h k j hj
      have h2 := hb j
      omega
    · apply ih
      intro k
      have h1 := hb k
      have h2 : r k ≠ B+1 := fun he => hit ⟨k,he⟩
      omega

/-- If two different one-step representatives are offered, one must lift. -/
theorem distinct_extensions_force_lift (r s t D : Nat)
    (hs : s = r ∨ s = r+D) (ht : t = r ∨ t = r+D)
    (hne : s ≠ t) : s = r+D ∨ t = r+D := by
  rcases hs with hs | hs
  · rcases ht with ht | ht
    · exact False.elim (hne (hs.trans ht.symm))
    · exact Or.inr ht
  · exact Or.inl hs

#print axioms finite_minimum
#print axioms attained_minimum
#print axioms affine_no_descent
#print axioms closed_affine_contracts
#print axioms lift_parity_flip
#print axioms affine_lift_endpoint
#print axioms small_representative_stays
#print axioms lift_ray_monotone
#print axioms bounded_lift_ray_stabilizes
#print axioms distinct_extensions_force_lift
end FDACoefficient
