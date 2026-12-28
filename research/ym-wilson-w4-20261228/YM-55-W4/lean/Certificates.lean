import Lean
namespace YMW4.YM_55_W4

theorem edgeBudget (u v slack : Nat) (h : u*u+v*v = 2*u*v+slack) :
    2*u*v ≤ u*u+v*v := by omega

theorem scoreAggregate (diagonal offdegree degree : Nat)
    (h : offdegree ≤ degree*diagonal) :
    diagonal + offdegree ≤ (degree+1)*diagonal := by
  simpa [Nat.add_mul, Nat.add_comm] using Nat.add_le_add_left h diagonal

theorem rotationBudget (discrete score error total : Nat)
    (h : total ≤ discrete+score+error) (hd : discrete ≤ 1)
    (hs : score ≤ 2) (he : error ≤ 3) : total ≤ 6 := by omega

theorem normLimitBudget (err1 err2 err3 cap : Nat)
    (h1 : err1 ≤ cap) (h2 : err2 ≤ cap) (h3 : err3 ≤ cap) :
    err1+err2+err3 ≤ 3*cap := by omega

#print axioms edgeBudget
#print axioms scoreAggregate
#print axioms rotationBudget
#print axioms normLimitBudget
end YMW4.YM_55_W4
