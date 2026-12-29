import Std

namespace GFG.S7

/-- A canonical digit lift never decreases its least nonnegative representative. -/
theorem digit_lift_mono (r d M : Nat) : r ≤ r + d*M := by omega

/-- A nonzero new digit forces the representative above the old modulus. -/
theorem nonzero_digit_forces_bound (r d M : Nat) (hd : 0 < d) :
    M ≤ r+d*M := by
  have h := Nat.mul_le_mul_right M hd
  simp at h
  omega

/-- A known seed must equal a representative when its modulus exceeds the seed. -/
theorem fixed_seed_stabilizes (n r d M : Nat) (h : n = r+d*M) (hM : n < M) :
    r = n := by
  by_cases hd : d = 0
  · simp [hd] at h
    omega
  · have hh := nonzero_digit_forces_bound r d M (by omega)
    omega

/-- Bounded monotone natural representatives eventually stabilize. -/
theorem bounded_monotone_stabilizes (f : Nat → Nat)
    (hm : ∀ i j, i ≤ j → f i ≤ f j) (B : Nat) (hb : ∀ k, f k ≤ B) :
    ∃ j, ∀ k, j ≤ k → f k = f j := by
  induction B with
  | zero =>
    refine ⟨0, ?_⟩
    intro k _
    have h0 := hb 0
    have hk := hb k
    omega
  | succ B ih =>
    by_cases h : ∃ k, f k = B+1
    · obtain ⟨j,hj⟩ := h
      refine ⟨j, ?_⟩
      intro k hk
      have h1 := hm j k hk
      have h2 := hb k
      omega
    · apply ih
      intro k
      have h1 := hb k
      have h2 : f k ≠ B+1 := fun h3 => h ⟨k,h3⟩
      omega

/-- An infinite ladder of nonzero canonical digits contradicts any fixed bound,
    expressed using arbitrary large moduli at such steps. -/
theorem unbounded_nonzero_lifts (f M d : Nat → Nat)
    (hs : ∀ k, f (k+1) = f k + d k * M k)
    (hu : ∀ B, ∃ k, B < M k ∧ 0 < d k) :
    ∀ B, ∃ k, B < f k := by
  intro B
  obtain ⟨k,hM,hd⟩ := hu B
  refine ⟨k+1, ?_⟩
  have h := nonzero_digit_forces_bound (f k) (d k) (M k) hd
  rw [hs k]
  omega

#print axioms digit_lift_mono
#print axioms nonzero_digit_forces_bound
#print axioms fixed_seed_stabilizes
#print axioms bounded_monotone_stabilizes
#print axioms unbounded_nonzero_lifts
end GFG.S7
