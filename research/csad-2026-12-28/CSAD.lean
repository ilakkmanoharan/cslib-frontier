import Std

namespace CSAD

def T (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1)/2

def iter (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => T (iter n k)

theorem iter_add (n a b : Nat) : iter n (a+b) = iter (iter n a) b := by
  induction b with
  | zero => rfl
  | succ b ih => simp [Nat.add_succ, iter, ih]

theorem T_pos {n : Nat} (h : 0 < n) : 0 < T n := by
  unfold T
  split <;> omega

theorem iter_pos {n : Nat} (h : 0 < n) (k : Nat) : 0 < iter n k := by
  induction k with
  | zero => exact h
  | succ k ih => exact T_pos ih

def Survive (n k : Nat) : Prop :=
  2 ≤ n ∧ ∀ j, 1 ≤ j → j ≤ k → n ≤ iter n j

theorem survive_mono {n a b : Nat} (h : a ≤ b) (hs : Survive n b) :
    Survive n a := by
  exact ⟨hs.1, fun j hj hja => hs.2 j hj (Nat.le_trans hja h)⟩

def Collatz : Prop := ∀ n, 0 < n → ∃ k, iter n k = 1

theorem descent_implies_collatz
    (h : ∀ n, 2 ≤ n → ∃ k, iter n k < n) : Collatz := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hp
    by_cases hn : n = 1
    · exact ⟨0, hn⟩
    · have hn2 : 2 ≤ n := by omega
      obtain ⟨k, hk⟩ := h n hn2
      obtain ⟨j, hj⟩ := ih (iter n k) hk (iter_pos hp k)
      exact ⟨k+j, (iter_add n k j).trans hj⟩

theorem collatz_implies_descent (h : Collatz) :
    ∀ n, 2 ≤ n → ∃ k, iter n k < n := by
  intro n hn
  obtain ⟨k,hk⟩ := h n (by omega)
  exact ⟨k, by omega⟩

theorem no_persistent_iff_collatz :
    (∀ n, 2 ≤ n → ∃ k, ¬ Survive n k) ↔ Collatz := by
  constructor
  · intro h
    apply descent_implies_collatz
    intro n hn
    obtain ⟨k,hk⟩ := h n hn
    classical
    by_cases hyes : ∃ j, iter n j < n
    · exact hyes
    · exfalso
      apply hk
      refine ⟨hn, ?_⟩
      intro j _ _
      by_cases hlt : iter n j < n
      · exact False.elim (hyes ⟨j, hlt⟩)
      · omega
  · intro h n hn
    obtain ⟨k,hk⟩ := collatz_implies_descent h n hn
    have hkpos : 1 ≤ k := by
      cases k with
      | zero => simp [iter] at hk
      | succ k => omega
    exact ⟨k, fun hs => by have := hs.2 k hkpos (Nat.le_refl k); omega⟩

-- Scaled exact lane inequality; no real-analysis claim.
theorem lane_survival {n x a b m : Nat} (hm : 0 < m)
    (h : m*x = a*n+b) : n ≤ x ↔ m*n ≤ a*n+b := by
  rw [← h]
  exact ⟨fun h => Nat.mul_le_mul_left m h, fun h => Nat.le_of_mul_le_mul_left h hm⟩

-- A decreasing coefficient imposes a finite upper cap.
theorem finite_cap {d a m n b x : Nat}
    (hm : m = a+d) (_hd : 0 < d) (he : m*x = a*n+b)
    (hs : n ≤ x) : d*n ≤ b := by
  have hl : m*n ≤ a*n+b := he ▸ Nat.mul_le_mul_left m hs
  rw [hm, Nat.add_mul] at hl
  omega

-- Exact split of congruence lanes (indices).
theorem index_split (q : Nat) :
    (∃ j, q = 2*j) ∨ (∃ j, q = 2*j+1) := by
  by_cases h : q % 2 = 0
  · exact Or.inl ⟨q/2, by omega⟩
  · exact Or.inr ⟨q/2, by omega⟩

theorem split_disjoint (i j : Nat) : 2*i ≠ 2*j+1 := by omega

-- If an integer survives every depth, it is a counterexample to Collatz.
theorem persistent_obstruction {n : Nat} (hn : 2 ≤ n)
    (h : ∀ k, Survive n k) : ¬ Collatz := by
  intro hc
  obtain ⟨k,hk⟩ := (no_persistent_iff_collatz.mpr hc) n hn
  exact hk (h k)

#print axioms iter_add
#print axioms T_pos
#print axioms iter_pos
#print axioms survive_mono
#print axioms descent_implies_collatz
#print axioms collatz_implies_descent
#print axioms no_persistent_iff_collatz
#print axioms lane_survival
#print axioms finite_cap
#print axioms index_split
#print axioms split_disjoint
#print axioms persistent_obstruction
end CSAD
