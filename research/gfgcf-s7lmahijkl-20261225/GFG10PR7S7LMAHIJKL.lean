import Std

namespace GFG.S7LMAHIJKL

/-- A whole-chain obstruction: the image of the first two cells is even,
but the next residue is odd. No seed in that progression realizes the chain. -/
theorem two_by_five_triple_obstruction (q k : Int) :
    134 + 676*q ≠ 1 + 10*k := by
  omega

/-- The Menger image is 2 mod 4; the third productive cell is 1 mod 4. -/
theorem menger_triple_obstruction (q k : Int) :
    86 + 6084*q ≠ 205 + 400*k := by
  omega

/-- General obstruction from incompatible residues with a shared divisor. -/
theorem progression_intersection_obstruction (r s h k p : Int)
    (hp : p ≠ 0) (hh : p ∣ h) (hk : p ∣ k) (hrs : ¬ p ∣ (s-r))
    (u v : Int) : r+h*u ≠ s+k*v := by
  intro he
  apply hrs
  obtain ⟨a,ha⟩ := hh
  obtain ⟨b,hb⟩ := hk
  refine ⟨a*u-b*v,?_⟩
  calc
    s-r = h*u-k*v := by omega
    _ = p*(a*u-b*v) := by simp only [ha,hb,Int.mul_sub,Int.mul_assoc]

/-- If a congruence class furnishes an unbounded witness in every finite
layer, any certified upper bound for some layer's count smaller than
the class count contradicts containment. Arithmetic counting is separate. -/
theorem count_capacity_obstruction (classCount layerCount cap : Nat)
    (hsub : classCount ≤ layerCount) (hcap : layerCount ≤ cap)
    (hstrict : cap < classCount) : False := by omega

/-- Pairwise transition edges don't imply simultaneous realizability:
the actual integer parameter must satisfy both conditions. -/
theorem shared_parameter_obstruction (q : Int)
    (h₁ : q % 2 = 0) (h₂ : q % 2 = 1) : False := by omega

#print axioms two_by_five_triple_obstruction
#print axioms menger_triple_obstruction
#print axioms progression_intersection_obstruction
#print axioms count_capacity_obstruction
#print axioms shared_parameter_obstruction
end GFG.S7LMAHIJKL
