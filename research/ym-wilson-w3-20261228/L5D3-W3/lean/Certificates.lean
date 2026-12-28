import Lean
namespace YMW3.Charged

theorem perimeterBudget (m v h : Nat) (hv : v ≤ 2*m) (hh : h ≤ 2) :
    v+h ≤ 2*m+2 := by omega
theorem interpolationBudget (m v h extra : Nat)
    (hv : v ≤ 2*m) (hh : h ≤ 2) (he : extra ≤ 4) :
    v+h+extra ≤ 2*m+6 := by omega
theorem nestedIncrement (x y z : Nat) (hxy : x ≤ y) (hyz : y ≤ z) :
    (y-x)+(z-y)=z-x := by omega
theorem bridgeCancellation (path endpoint bridge cap : Nat)
    (h : path = endpoint+bridge) (hcap : path ≤ bridge+cap) :
    endpoint ≤ cap := by omega

#print axioms perimeterBudget
#print axioms interpolationBudget
#print axioms nestedIncrement
#print axioms bridgeCancellation
end YMW3.Charged
