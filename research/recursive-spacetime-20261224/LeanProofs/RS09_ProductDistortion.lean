import Std
namespace RS09
/-- Integer-scaled coordinate contribution in an L1 product metric. -/
def productDist (dx dy w : Nat) := dx + w*dy
theorem projection_lower (dx dy w : Nat) : dx ≤ productDist dx dy w := by
  unfold productDist
  omega
theorem projection_upper (dx dy w D : Nat) (h : dy ≤ D) :
    productDist dx dy w ≤ dx + w*D := by
  have hm := Nat.mul_le_mul_left w h
  unfold productDist
  omega
theorem exact_distortion (dx dy w : Nat) :
    productDist dx dy w - dx = w*dy := by
  unfold productDist
  omega
theorem zero_fiber_collapses (dx dy : Nat) : productDist dx dy 0 = dx := by
  simp [productDist]
#print axioms projection_lower
#print axioms projection_upper
#print axioms exact_distortion
#print axioms zero_fiber_collapses
end RS09
