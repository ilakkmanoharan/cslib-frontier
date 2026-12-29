import Lean

/-! Discrete certificates for scaled loss budgets and hidden Z2 charge.
    The Wilson measure, affinity integrals, and continuum limit are not formalized here. -/
namespace LemmaPilot.LocalizedMidpoint

theorem refinement_deficit (D a b : Nat) (ha : a ≤ D) (hb : b ≤ D) :
    D * (D - a - b) ≤ (D - a) * (D - b) := by
  by_cases h : b ≤ D - a
  · have h1 : D - a - b + b = D - a := by omega
    have h2 : D - b + b = D := by omega
    have h3 : (D - a - b) * b ≤ (D - a) * b :=
      Nat.mul_le_mul_right b (by omega)
    have h4 : (D - a - b) * (D - b) ≤ (D - a) * (D - b) :=
      Nat.mul_le_mul_right (D - b) (by omega)
    have h5 : D * (D - a - b) ≤ (D - a) * (D - b) := by
      have h6 : (D - a - b) * D = (D - a - b) * (D - b) + (D - a - b) * b := by
        rw [← Nat.mul_add, h2]
      have h7 : (D - a) * (D - b) = (D - a - b) * (D - b) + b * (D - b) := by
        rw [← Nat.add_mul, h1]
      have h8 : D - a - b ≤ D - b := by omega
      have h9 : (D - a - b) * b ≤ b * (D - b) := by
        rw [Nat.mul_comm (D - a - b) b]
        exact Nat.mul_le_mul_left b h8
      rw [Nat.mul_comm D (D - a - b), h6, h7]
      omega
    exact h5
  · have hz : D - a - b = 0 := by omega
    simp [hz]

theorem product_lower_bound (a b x y : Nat) (ha : a ≤ x) (hb : b ≤ y) :
    a*b ≤ x*y := Nat.mul_le_mul ha hb

theorem screened_sum_budget (a b c A B C : Nat)
    (ha : a ≤ A) (hb : b ≤ B) (hc : c ≤ C) :
    a+b+c ≤ A+B+C := by omega

def parity2 (x y : Bool) : Bool := if x then !y else y

theorem parity_flip_left (x y : Bool) :
    parity2 (!x) y = !(parity2 x y) := by cases x <;> cases y <;> decide

theorem parity_flip_right (x y : Bool) :
    parity2 x (!y) = !(parity2 x y) := by cases x <;> cases y <;> decide

theorem missing_bit_exists (x p : Bool) :
    parity2 x (parity2 x p) = p := by cases x <;> cases p <;> decide

theorem missing_bit_unique (x y p : Bool) :
    parity2 x y = p → y = parity2 x p := by
  cases x <;> cases y <;> cases p <;> decide

theorem missing_bit_pair (x : Bool) :
    parity2 x false ≠ parity2 x true := by cases x <;> decide

#print axioms refinement_deficit
#print axioms product_lower_bound
#print axioms screened_sum_budget
#print axioms parity_flip_left
#print axioms parity_flip_right
#print axioms missing_bit_exists
#print axioms missing_bit_unique
#print axioms missing_bit_pair
end LemmaPilot.LocalizedMidpoint
