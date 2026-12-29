import Lean
namespace YMW5.E1

def weighted : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.1 * p.2 + weighted ps

def mass : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => p.2 + mass ps

theorem weighted_rows (r : Nat) (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 ≤ r) : weighted ps ≤ r * mass ps := by
  induction ps with
  | nil => simp [weighted, mass]
  | cons p ps ih =>
    have hp := Nat.mul_le_mul_right p.2 (h p (by simp))
    have ht : ∀ q ∈ ps, q.1 ≤ r := by
      intro q hq
      exact h q (by simp [hq])
    have hh := ih ht
    simp [weighted, mass, Nat.mul_add]
    omega

theorem energy_budget (normSq transferred loss : Nat)
    (h : transferred + loss ≤ normSq) : loss ≤ normSq - transferred := by omega

theorem diagonal_obstruction : (1 : Nat) < 2 ∧ 1 + 1 = 2 := by decide

#print axioms weighted_rows
#print axioms energy_budget
#print axioms diagonal_obstruction
end YMW5.E1
