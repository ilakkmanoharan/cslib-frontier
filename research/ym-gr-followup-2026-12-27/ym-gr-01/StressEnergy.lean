import Lean

/-! Exact integer discretization of energy comparison. This is not a formalization
of Lorentzian geometry or the Yang–Mills PDE. -/
namespace YMGR01

def prefixSum (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n + 1 => prefixSum f n + f n

theorem prefix_nonnegative (f : Nat → Int) (h : ∀ i, 0 ≤ f i) :
    ∀ n, 0 ≤ prefixSum f n := by
  intro n
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    simp only [prefixSum]
    have hi := h n
    omega

theorem prefix_comparison (f g : Nat → Int) (h : ∀ i, f i ≤ g i) :
    ∀ n, prefixSum f n ≤ prefixSum g n := by
  intro n
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    simp only [prefixSum]
    have hi := h n
    omega

theorem prefix_add (f g : Nat → Int) :
    ∀ n, prefixSum (fun i => f i + g i) n = prefixSum f n + prefixSum g n := by
  intro n
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    simp only [prefixSum]
    omega

theorem two_sided_stress_budget (a b j : Int)
    (h₁ : j ≤ a+b) (h₂ : -(a+b) ≤ j) :
    0 ≤ a+b+j ∧ 0 ≤ a+b-j := by omega

theorem integrated_error (a b e : Nat → Int)
    (lo : ∀ i, a i - e i ≤ b i) (hi : ∀ i, b i ≤ a i + e i) :
    ∀ n, prefixSum a n - prefixSum e n ≤ prefixSum b n ∧
      prefixSum b n ≤ prefixSum a n + prefixSum e n := by
  intro n
  induction n with
  | zero => simp [prefixSum]
  | succ n ih =>
    simp only [prefixSum]
    have h₁ := lo n
    have h₂ := hi n
    omega

#print axioms prefix_nonnegative
#print axioms prefix_comparison
#print axioms prefix_add
#print axioms two_sided_stress_budget
#print axioms integrated_error
end YMGR01
