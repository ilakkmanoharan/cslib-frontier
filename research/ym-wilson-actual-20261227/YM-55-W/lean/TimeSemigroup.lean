import Lean
namespace YMActual.Reconstruction

theorem nullPreserved (old new : Nat) (h : new ≤ old) (hz : old = 0) :
    new = 0 := by omega

-- Arithmetic residual after expanding a contraction's norm difference.
theorem continuityResidual (normSq translatedSq overlap error : Nat)
    (h₁ : translatedSq ≤ normSq)
    (h₂ : error+2*overlap = normSq+translatedSq) :
    error ≤ 2*(normSq-overlap) := by omega

theorem bandContradiction (q p weight : Nat) (hw : 0 < weight)
    (h : q < p) (hupper : p*weight ≤ q*weight) : False := by
  have hh : q*weight < p*weight := Nat.mul_lt_mul_of_pos_right h hw
  omega

theorem zeroContraction (row gap : Nat) (h : gap ≤ row) (hz : row-gap = 0) :
    row = gap := by omega

-- Rational rotated coordinates (3/5,4/5) preserve Euclidean length
-- but change the l1 norm, a finite certificate of hypercubic non-equivalence.
theorem rotationObstruction : (3:Nat)^2+4^2 = 5^2 ∧ 3+4 > 5 := by decide

#print axioms nullPreserved
#print axioms continuityResidual
#print axioms bandContradiction
#print axioms zeroContraction
#print axioms rotationObstruction
end YMActual.Reconstruction
