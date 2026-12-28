import Lean
namespace YMW5.D1

def productLeft : List (Nat × Nat) → Nat
  | [] => 1
  | p :: ps => p.1 * productLeft ps

def productRight : List (Nat × Nat) → Nat
  | [] => 1
  | p :: ps => p.2 * productRight ps

theorem mul_budget (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, p.1 ≤ p.2) : productLeft ps ≤ productRight ps := by
  induction ps with
  | nil => simp [productLeft, productRight]
  | cons p ps ih =>
    have hp : p.1 ≤ p.2 := h p (by simp)
    have ht : ∀ q ∈ ps, q.1 ≤ q.2 := by
      intro q hq
      exact h q (by simp [hq])
    exact Nat.mul_le_mul hp (ih ht)

def total : List Nat → Nat
  | [] => 0
  | x :: xs => x + total xs

def tailCount (t : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => if t ≤ x then 1 + tailCount t xs else tailCount t xs

theorem tail_budget (t : Nat) (xs : List Nat) :
    t * tailCount t xs ≤ total xs := by
  induction xs with
  | nil => simp [tailCount, total]
  | cons x xs ih =>
    by_cases hx : t ≤ x
    · simp [tailCount, total, hx, Nat.mul_add]
      omega
    · simp [tailCount, total, hx]
      omega

theorem loss_budget (normSq common residual transferred : Nat)
    (h : normSq = common + residual) (ht : transferred ≤ residual) :
    transferred + common ≤ normSq := by omega

#print axioms mul_budget
#print axioms tail_budget
#print axioms loss_budget
end YMW5.D1
