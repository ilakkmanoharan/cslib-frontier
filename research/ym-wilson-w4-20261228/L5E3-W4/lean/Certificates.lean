import Lean
namespace YMW4.L5E3_W4

theorem conditionalResidual (total explained residual loss : Nat)
    (h : total = explained + residual) (he : explained + loss ≤ total) :
    loss ≤ residual := by omega

theorem aggregateComparison (d1 d2 e1 e2 v : Nat)
    (h : v ≤ d1+d2) (h1 : d1 ≤ e1) (h2 : d2 ≤ e2) :
    v ≤ e1+e2 := by omega

theorem twoBlockEnergy (variance blockSum energy : Nat)
    (hv : variance ≤ blockSum) (he : blockSum ≤ 4*energy) :
    variance ≤ 4*energy := by omega

theorem physicalTimeBudget (b step fixed : Nat)
    (h : fixed ≤ b * step) (hb : b ≤ 2) : fixed ≤ 2*step :=
  Nat.le_trans h (Nat.mul_le_mul_right step hb)

#print axioms conditionalResidual
#print axioms aggregateComparison
#print axioms twoBlockEnergy
#print axioms physicalTimeBudget
end YMW4.L5E3_W4
