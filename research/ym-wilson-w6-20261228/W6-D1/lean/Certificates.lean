import Lean
namespace W6D1
def prod : List Nat → Nat
  | [] => 1
  | x :: xs => x * prod xs
theorem prod_cap (xs : List Nat) (m : Nat) (h : ∀ x ∈ xs, x ≤ m) : prod xs ≤ m ^ xs.length := by
  induction xs with
  | nil => simp [prod]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ m := by
      intro y hy
      exact h y (by simp [hy])
    calc
      prod (x :: xs) = x * prod xs := rfl
      _ ≤ m * m ^ xs.length := Nat.mul_le_mul hx (ih ht)
      _ = m ^ (x :: xs).length := by simp [Nat.pow_succ, Nat.mul_comm]
theorem selected_product_cap (l m : Nat) (xs : List Nat) (h : ∀ x ∈ xs, x ≤ m) :
    l * prod xs ≤ l * m ^ xs.length :=
  Nat.mul_le_mul (Nat.le_refl l) (prod_cap xs m h)
theorem two_stage_budget (a b A B : Nat) (ha : a ≤ A) (hb : b ≤ B) :
    a + b ≤ A + B := Nat.add_le_add ha hb
#print axioms prod_cap
#print axioms selected_product_cap
#print axioms two_stage_budget
end W6D1
