import Lean
namespace YME3
-- Formal scalar rearrangement of the norm-loss inequality (integer scaling).
theorem sweepRearrange (v w k : Nat) (hvw : w ≤ v) (h : w ≤ k*(v-w)) :
    (k+1)*w ≤ k*v := by
  have hsum : v-w+w=v := by omega
  have heq : k*(v-w)+k*w=k*v := by rw [← Nat.mul_add, hsum]
  simp only [Nat.add_mul, Nat.one_mul]
  omega
theorem orthogonalLoss (v w d e : Nat) (h1 : v=w+d) (h2 : w=e) :
    v=e+d := by omega
theorem relativeComparison (a b c : Nat) (h1 : c ≤ b) (h2 : b ≤ a) : c ≤ a := by omega
theorem zeroConflict (w : Nat) (h : w ≤ 0) : w=0 := by omega
#print axioms sweepRearrange
#print axioms orthogonalLoss
#print axioms relativeComparison
#print axioms zeroConflict
end YME3
