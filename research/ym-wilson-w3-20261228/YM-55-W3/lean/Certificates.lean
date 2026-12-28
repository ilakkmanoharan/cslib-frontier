import Lean
namespace YMW3.Rotation

theorem commutatorDifference (x y u v : Int) :
    (x-y)-(u-v)=(x-u)-(y-v) := by omega
theorem rotationBudget (ward interpolation defect : Nat)
    (h : defect ≤ ward+interpolation) : defect ≤ interpolation+ward := by omega
theorem threeRotationSteps (x y z w : Int) :
    (y-x)+(z-y)+(w-z)=w-x := by omega
theorem reflectedGramBudget (gram limit err : Int) (h : 0 ≤ gram)
    (h' : gram ≤ limit+err) : -err ≤ limit := by omega

#print axioms commutatorDifference
#print axioms rotationBudget
#print axioms threeRotationSteps
#print axioms reflectedGramBudget
end YMW3.Rotation
