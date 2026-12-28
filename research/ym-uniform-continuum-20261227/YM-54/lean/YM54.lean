import Lean
namespace YM54
-- Finite positive form and nonzero witness arithmetic; no OS reconstruction formalization.
theorem positiveLimitInteger (x y e : Int) (h : 0 ≤ x) (hclose : x ≤ y+e) :
    -e ≤ y := by omega
theorem witnessDifference (r tail m : Nat) (h : r ≤ m+tail) (ht : tail < r) : 0 < m := by omega
theorem positiveWitness (q : Nat) (r : Nat) (h : r ≤ q) (hr : 0 < r) : 0 < q := by omega
theorem minWitness (q r : Nat) (h : 0 < r) (hr : r ≤ q) : 1 ≤ q := by omega
#print axioms positiveLimitInteger
#print axioms witnessDifference
#print axioms positiveWitness
#print axioms minWitness
end YM54
