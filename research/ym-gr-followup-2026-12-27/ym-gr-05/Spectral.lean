import Lean

/-! Exact discrete Rayleigh-numerator bounds and trial-state obstruction.
No operator construction, classical PDE, or interacting quantum theory is formalized. -/
namespace YMGR05

theorem scaled_gap (a b d ε n : Int)
    (old : d*n ≤ a) (err : a ≤ b + ε*n) :
    (d-ε)*n ≤ b := by
  rw [Int.sub_mul]
  omega

theorem lower_gap_obstruction (Q N : Nat → Int) (g : Int)
    (bound : ∀ i, g * N i ≤ Q i)
    (witness : ∃ i, Q i < g * N i) : False := by
  obtain ⟨i, hi⟩ := witness
  have h := bound i
  omega

theorem positive_gap_from_coercivity (q normSq loss gap : Int)
    (h : gap*normSq + loss ≤ q) (hl : 0 ≤ loss) :
    gap*normSq ≤ q := by omega

theorem trial_budget (kin pot num denom g : Int)
    (h : num ≤ kin+pot) (hk : kin+pot < g*denom) :
    num < g*denom := by omega

theorem nonzero_trial_denominator (n : Nat) : 0 < n+1 := Nat.succ_pos n

#print axioms scaled_gap
#print axioms lower_gap_obstruction
#print axioms positive_gap_from_coercivity
#print axioms trial_budget
#print axioms nonzero_trial_denominator
end YMGR05
