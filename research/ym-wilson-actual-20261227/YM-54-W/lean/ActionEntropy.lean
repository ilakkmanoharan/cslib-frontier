import Lean
namespace YMActual.Entropy

theorem plaquetteCount (sites : Nat) :
    3*(4*sites) = 2*(6*sites) := by omega

theorem orientationBudget (xs : List Nat) (x : Nat) (hx : x ∈ xs) :
    x ≤ xs.sum := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with he | he
    · subst y
      simp only [List.sum_cons]
      omega
    · have h := ih he
      simp only [List.sum_cons]
      omega

theorem firstMomentBudget (sum bound betascale : Nat)
    (h : betascale*sum ≤ bound) (hpos : 1 ≤ betascale) :
    sum ≤ bound := by
  have hh := Nat.mul_le_mul_right sum hpos
  simp only [Nat.one_mul] at hh
  exact Nat.le_trans hh h

theorem momentDomination (v cap w : Nat) (h : v ≤ cap) (hw : w ≤ v) :
    v*w ≤ cap*v := by
  calc
    v*w ≤ v*cap := Nat.mul_le_mul_left v (Nat.le_trans hw h)
    _ = cap*v := Nat.mul_comm _ _

theorem centeredBudget (x mean cap : Nat) (hx : x ≤ cap) (hm : mean ≤ cap) :
    x-mean ≤ cap ∧ mean-x ≤ cap := by omega

#print axioms plaquetteCount
#print axioms orientationBudget
#print axioms firstMomentBudget
#print axioms momentDomination
#print axioms centeredBudget
end YMActual.Entropy
