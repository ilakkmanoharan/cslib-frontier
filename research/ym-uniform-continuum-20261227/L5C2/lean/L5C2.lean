import Lean
namespace YMC2
theorem productNumeratorBound (n : Nat) : 4^n ≤ 5^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    simp only [Nat.pow_succ]
    omega
theorem strictSingleFactor : 4 < 5 := by decide
theorem diminishingNumerator (n : Nat) : 4^(n+1) < 5*4^n := by
  rw [Nat.pow_succ]
  have h : 0 < 4^n := by
    induction n with
    | zero => decide
    | succ n ih =>
      simp only [Nat.pow_succ]
      omega
  omega
theorem tailBudget (D p t d : Nat) (h : p+t+d ≤ D) : d ≤ D-p-t := by omega
#print axioms productNumeratorBound
#print axioms strictSingleFactor
#print axioms diminishingNumerator
#print axioms tailBudget
end YMC2
