import Lean
namespace YMW3.Neutral

theorem telescopingLoss (x y z : Nat) (hxy : y ≤ x) (hyz : z ≤ y) :
    (x-y)+(y-z)=x-z := by omega
theorem squaredLossNumerator (n q t : Nat) (hq : q ≤ n) :
    (n+q)*t ≤ (2*n)*t :=
  Nat.mul_le_mul_right t (by omega)
theorem bridgeBudget (localVar avg energy : Nat) (hl : localVar ≤ avg)
    (ha : avg ≤ 2*energy) : localVar ≤ 2*energy := by omega
theorem normalizedVarianceComparison (variance block energy : Nat)
    (h1 : variance ≤ 3*block) (h2 : block ≤ 2*energy) :
    variance ≤ 6*energy := by omega

#print axioms telescopingLoss
#print axioms squaredLossNumerator
#print axioms bridgeBudget
#print axioms normalizedVarianceComparison
end YMW3.Neutral
