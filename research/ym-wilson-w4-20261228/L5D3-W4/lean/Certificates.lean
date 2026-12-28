import Lean
namespace YMW4.L5D3_W4

theorem bridgeBudget (path bridge endpoint cap : Nat)
    (h : path = bridge + endpoint) (hcap : path ≤ bridge + cap) :
    endpoint ≤ cap := by omega

theorem commonEventBudget (good total floor overlap : Nat)
    (h : overlap ≥ good * floor) (hg : good ≥ total) :
    overlap ≥ total * floor := by
  exact Nat.le_trans (Nat.mul_le_mul_right floor hg) h

theorem posteriorDeficit (m u : Nat) (h : u ≤ m) :
    (m - u) + u = m := by omega

theorem averagedBudget (x y cap : Nat) (hx : x ≤ cap) (hy : y ≤ cap) :
    x+y ≤ 2*cap := by omega

#print axioms bridgeBudget
#print axioms commonEventBudget
#print axioms posteriorDeficit
#print axioms averagedBudget
end YMW4.L5D3_W4
