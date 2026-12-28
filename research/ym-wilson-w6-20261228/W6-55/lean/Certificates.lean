import Lean
namespace W655
def errSum : List Nat → Nat
  | [] => 0
  | x :: xs => x + errSum xs
theorem accumulation (xs : List Nat) (c : Nat) (h : ∀ x ∈ xs, x ≤ c) :
    errSum xs ≤ xs.length*c := by
  induction xs with
  | nil => simp [errSum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, y ≤ c := by
      intro y hy
      exact h y (by simp [hy])
    calc
      errSum (x :: xs) = x + errSum xs := rfl
      _ ≤ c + xs.length*c := Nat.add_le_add hx (ih ht)
      _ = (x :: xs).length*c := by simp [Nat.succ_mul, Nat.add_comm]
theorem scaled_accumulation (n a ell : Nat) (h : n*a ≤ ell) :
    n*(a*a) ≤ ell*a := by
  simpa [Nat.mul_assoc] using Nat.mul_le_mul h (Nat.le_refl a)
theorem two_link_error (u v c : Nat) (hu : u ≤ c) (hv : v ≤ c) : u+v ≤ c+c :=
  Nat.add_le_add hu hv
#print axioms accumulation
#print axioms scaled_accumulation
#print axioms two_link_error
end W655
