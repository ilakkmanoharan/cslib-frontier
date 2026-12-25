import GFGCF

namespace GFGCF.CyclePacking

/-- A shift on periodic points of a common period is injective, for a
shift no longer than the period. No assumption about the itinerary is used. -/
theorem periodic_shift_injective (T : Nat → Nat) (x y t p : Nat)
    (ht : t ≤ p) (hx : orbit T x p = x) (hy : orbit T y p = y)
    (he : orbit T x t = orbit T y t) : x = y := by
  have hp : t + (p-t) = p := by omega
  calc
    x = orbit T x p := hx.symm
    _ = orbit T (orbit T x t) (p-t) := by rw [← orbit_add, hp]
    _ = orbit T (orbit T y t) (p-t) := by rw [he]
    _ = orbit T y p := by rw [← orbit_add, hp]
    _ = y := hy

/-- Count-bound recursion with a strict smaller-scale endpoint and a
pre-established budget. This is the discrete induction interface,
not the analytical proof of the power-function budget. -/
theorem compression_induction (V B cost horizon next : Nat → Nat) (N0 : Nat)
    (hbase : ∀ n, n ≤ N0 → V n ≤ B n)
    (hsmall : ∀ n, N0 < n → next n < n)
    (hrec : ∀ n, N0 < n → V n ≤ cost n + horizon n * V (next n))
    (hbudget : ∀ n, N0 < n → cost n + horizon n * B (next n) ≤ B n) :
    ∀ n, V n ≤ B n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n ≤ N0
    · exact hbase n h
    · have hn : N0 < n := by omega
      have hi := ih (next n) (hsmall n hn)
      have hm := Nat.mul_le_mul_left (horizon n) hi
      exact Nat.le_trans (hrec n hn)
        (Nat.le_trans (Nat.add_le_add_left hm (cost n)) (hbudget n hn))

/-- A verified finite seed prefix excludes a competing periodic minimum
provided target membership propagates back along that cycle. -/
theorem excluded_cycle_minimum (C : Nat → Prop) (T : Nat → Nat) (B n : Nat)
    (hn : 0 < n) (hB : n ≤ B) (hnot : ¬ C n)
    (hentry : ∀ x, 0 < x → x ≤ B → ∃ k, C (orbit T x k))
    (hback : ∀ k, C (orbit T n k) → C n) : False := by
  obtain ⟨k, hk⟩ := hentry n hn hB
  exact hnot (hback k hk)

#print axioms periodic_shift_injective
#print axioms compression_induction
#print axioms excluded_cycle_minimum

end GFGCF.CyclePacking
