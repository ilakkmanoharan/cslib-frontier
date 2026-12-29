import Std
namespace GFG.S7LM

/-- Exact cross-multiplication: the prefix slope gap numerator factors
    into the old numerator and the nonneutral block defect. -/
theorem slope_gap_factor (Ai Di A D Aj Dj : Nat)
    (hA : Aj=Ai*A) (hD : Dj=Di*D) :
    Aj*Di=Ai*Di*A ∧ Ai*Dj=Ai*Di*D := by
  constructor
  · rw [hA]; ac_rfl
  · rw [hD]; ac_rfl

/-- Nonzero positive integral defect costs at least one unit of the old scale. -/
theorem integral_defect_gap (P a b g : Nat)
    (h : a=b+g) (hne : a≠b) :
    P ≤ P*g := by
  have hg : 1 ≤ g := by omega
  simpa using Nat.mul_le_mul_left P hg

/-- For a forward displacement, the arithmetic defect is at least one. -/
theorem scaled_difference_gap (P a b : Nat) (h : b<a) :
    P ≤ P*a-P*b := by
  have hh : P*(b+1) ≤ P*a := Nat.mul_le_mul_left P (by omega)
  rw [Nat.mul_add, Nat.mul_one] at hh
  omega

/-- If the modulus is no larger than an independent upper bound on
    the offset, the signed matching certificate cannot be positive. -/
theorem offset_dominates (H B G : Nat) (h : H ≤ B) :
    H ≤ B+G := by omega

/-- Integer form of a scaled upper bound on the matching numerator.
    The hypotheses are finite inequalities, not asymptotic claims. -/
theorem scaled_certificate_bound (H B G K : Nat)
    (h : H ≤ B+G*K) : H-B ≤ G*K := by omega

/-- A family bounded by a finite integer envelope cannot be unbounded. -/
theorem bounded_family_not_unbounded (f : Nat → Nat) (B : Nat)
    (h : ∀ k, f k ≤ B) : ¬ (∀ M, ∃ k, M < f k) := by
  intro hu
  obtain ⟨k,hk⟩ := hu B
  have hb := h k
  omega

#print axioms slope_gap_factor
#print axioms integral_defect_gap
#print axioms scaled_difference_gap
#print axioms offset_dominates
#print axioms scaled_certificate_bound
#print axioms bounded_family_not_unbounded
end GFG.S7LM
