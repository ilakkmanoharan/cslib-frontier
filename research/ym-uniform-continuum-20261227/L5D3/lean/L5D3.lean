import Lean
namespace YMD3
-- Exact integer telescope for a two-edge signed path.
theorem signedPath (x y : Int) : (x-y)+(y+x)=2*x := by omega
theorem threeEdgePhase (x y z : Int) : (x-y)+(y-z)+(z+x)=2*x := by omega
theorem directedCongestion (w c n : Nat) (h : n ≤ c*w) : n ≤ w*c := by
  simpa [Nat.mul_comm] using h
theorem sumBudget (a b c d : Nat) (h1 : a ≤ c) (h2 : b ≤ d) :
    a+b ≤ c+d := by omega
#print axioms signedPath
#print axioms threeEdgePhase
#print axioms directedCongestion
#print axioms sumBudget
end YMD3
