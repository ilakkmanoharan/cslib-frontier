import Lean
namespace YMW4.YM_54_W4

theorem squareBudget (a x square : Nat) (h : (a+x)*(a+x) = 4*a*x+square) :
    4*a*x ≤ (a+x)*(a+x) := by omega

theorem spectralSplit (inside outside ratio cap : Nat)
    (h : ratio ≤ inside+outside) (hc : outside ≤ cap) :
    ratio-cap ≤ inside := by omega

theorem normPersistence (input filtered low : Nat)
    (hf : filtered ≥ low) (hi : input ≥ filtered) :
    input ≥ low := by omega

theorem residualEnergyBudget (energy norm budget : Nat)
    (h : 4*energy ≤ budget) (hb : budget ≤ 4*norm) :
    energy ≤ norm := by omega

#print axioms squareBudget
#print axioms spectralSplit
#print axioms normPersistence
#print axioms residualEnergyBudget
end YMW4.YM_54_W4
