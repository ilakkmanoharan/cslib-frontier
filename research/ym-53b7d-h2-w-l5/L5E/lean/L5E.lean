import Lean
namespace YML5E
theorem two_component_energy (inside outside E : Nat) (h : inside+outside=E) :
    inside ≤ E ∧ outside ≤ E := by omega
theorem component_comparison (a b A B : Nat) (ha : a ≤ A) (hb : b ≤ B) :
    a+b ≤ A+B := by omega
theorem exit_weight_bound (exit cap norm : Nat) (h : exit ≤ cap) :
    exit*norm ≤ cap*norm := Nat.mul_le_mul_right norm h
theorem scale_preserving_sum (a u v : Nat) :
    (a*u)+(a*v)=a*(u+v) := by rw [Nat.mul_add]
#print axioms two_component_energy
#print axioms component_comparison
#print axioms exit_weight_bound
#print axioms scale_preserving_sum
end YML5E
