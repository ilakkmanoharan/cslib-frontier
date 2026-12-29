import Lean
namespace YML5F
theorem ceiling_bound (a tau ab : Nat) (ha : a ≤ tau) (hab : ab ≤ tau+a) : ab ≤ 2*tau := by omega
theorem comparison_chain (t g B : Nat) (h1 : t ≤ g) (h2 : g ≤ B) : t ≤ B := Nat.le_trans h1 h2
theorem scaled_transfer (B g b theta : Nat) (h1 : theta*B ≤ b*g) (h2 : b*g ≤ b*B) :
    theta*B ≤ b*B := Nat.le_trans h1 h2
theorem microscopic_rounding (a tau g b : Nat)
    (ha : a ≤ tau) (hb : b ≤ tau+a) : b*g ≤ (2*tau)*g :=
  Nat.mul_le_mul_right g (by omega)
#print axioms ceiling_bound
#print axioms comparison_chain
#print axioms scaled_transfer
#print axioms microscopic_rounding
end YML5F
