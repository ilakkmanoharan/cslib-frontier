import Lean

/-! Integer energy budgets, exact discrete reductions rather than PDE stability. -/
namespace YMGR04

def budget (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => budget f n + f n

theorem weighted_step (x y X Y a b u v : Int)
    (hx : X - x ≤ -a + b + u)
    (hy : Y - y ≤ a - b + v) :
    X + Y ≤ x + y + u + v := by omega

theorem dissipative_step (x y X Y d e a b u v : Int)
    (hx : X - x ≤ -d - a + b + u)
    (hy : Y - y ≤ -e + a - b + v) :
    X + Y + d + e ≤ x + y + u + v := by omega

theorem telescoping_energy (E d f : Nat → Int)
    (step : ∀ n, E (n+1) + d n ≤ E n + f n) :
    ∀ n, E n + budget d n ≤ E 0 + budget f n := by
  intro n
  induction n with
  | zero => simp [budget]
  | succ n ih =>
    simp only [budget]
    have h := step n
    omega

theorem invariant_barrier (E : Nat → Int) (B : Int)
    (init : E 0 ≤ B)
    (step : ∀ n, E n ≤ B → E (n+1) ≤ B) :
    ∀ n, E n ≤ B := by
  intro n
  induction n with
  | zero => exact init
  | succ n ih => exact step n ih

theorem absorption_bound (E D F E0 : Int)
    (h : E + D ≤ E0 + F) (hD : 0 ≤ D) : E ≤ E0 + F := by omega

#print axioms weighted_step
#print axioms dissipative_step
#print axioms telescoping_energy
#print axioms invariant_barrier
#print axioms absorption_bound
end YMGR04
