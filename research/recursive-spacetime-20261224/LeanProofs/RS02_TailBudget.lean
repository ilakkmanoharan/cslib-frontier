import Std
namespace RS02
/-- Finite accumulated additive error; a precursor to the logarithmic budget. -/
def budget (e : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => budget e n + e n
theorem bounded_drift (a e : Nat → Nat)
    (hup : ∀ n, a (n+1) ≤ a n + e n)
    (hdown : ∀ n, a n ≤ a (n+1) + e n) :
    ∀ n, a n ≤ a 0 + budget e n ∧ a 0 ≤ a n + budget e n := by
  intro n
  induction n with
  | zero => simp [budget]
  | succ n ih =>
    have hu := hup n
    have hd := hdown n
    have h1 := ih.1
    have h2 := ih.2
    simp only [budget]
    constructor <;> omega
theorem positive_under_budget (a e : Nat → Nat)
    (hup : ∀ n, a (n+1) ≤ a n + e n)
    (hdown : ∀ n, a n ≤ a (n+1) + e n)
    (n : Nat) (h : budget e n < a 0) : 0 < a n := by
  have hb := (bounded_drift a e hup hdown n).2
  omega
#print axioms bounded_drift
#print axioms positive_under_budget
end RS02
