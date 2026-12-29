import Std

namespace FDALiftPropagation

/-- From a finite parent failure and suffix multiplier at least 1/V,
    the parent prefix coefficient is strictly below V. -/
theorem parent_prefix_budget (P Q U V : Nat)
    (hu : 1 ≤ U) (hf : P*U < Q*V) : P < Q*V := by
  have hm : P ≤ P*U := by
    simpa using (Nat.mul_le_mul_left P hu)
  exact Nat.lt_of_le_of_lt hm hf

/-- Applying an odd/even alternate branch with positive numerator M
    turns the prefix bound 2*D into a strict budget M*D. -/
theorem alternate_branch_budget (P Q D M : Nat)
    (hm : 0 < M) (hp : P < Q*(2*D)) :
    M*P < (M*D)*(2*Q) := by
  calc
    M*P < M*(Q*(2*D)) := Nat.mul_lt_mul_of_pos_left hp hm
    _ = (M*D)*(2*Q) := by ac_rfl

/-- A suffix contraction at most 1/B discharges a strict rational budget B. -/
theorem discharge_budget (P Q B U V : Nat)
    (hu : 0 < U) (hp : P < B*Q) (ht : B*U ≤ V) :
    P*U < Q*V := by
  calc
    P*U < (B*Q)*U := Nat.mul_lt_mul_of_pos_right hp hu
    _ = Q*(B*U) := by ac_rfl
    _ ≤ Q*V := Nat.mul_le_mul_left Q ht

/-- On a synchronized suffix, the downward alternate branch removes one
    odd factor, so the child's numerator fails when the parent's fails. -/
theorem downward_matching_failure (A D : Nat) (hf : 3*A < D) :
    A < D := by omega

/-- A terminal lift replaces the parent's final even step by an odd step.
    It cannot fail at the parent's failure horizon. -/
theorem terminal_lift_survives (A Q : Nat)
    (hprev : Q < A) (hf : A < 2*Q) :
    2*Q < 3*A ∧ 3*A < 6*Q := by omega

/-- Two subsequent even steps are enough for a terminal lift. -/
theorem terminal_two_even_failure (A Q : Nat)
    (hf : A < 2*Q) : 3*A < 8*Q := by omega

/-- An odd endpoint shift flips its parity. -/
theorem odd_shift_flips (x A : Nat) (ha : A % 2 = 1) :
    (x+A)%2 = 1-x%2 := by omega

/-- The terminal endpoint (3*(x+A)+1)/2 is divisible by four
    if x+A is congruent to five modulo eight. -/
theorem terminal_two_even_residue (y : Nat) (hy : y%8 = 5) :
    ((3*y+1)/2)%4 = 0 := by omega

def next (n : Nat) : Nat := if n%2 = 0 then n/2 else (3*n+1)/2

def prefixBudget (B x A D : Nat) : Nat → Bool
  | 0 => false
  | k+1 =>
    let A' := if x%2 = 0 then A else 3*A
    let D' := 2*D
    decide (B*A' ≤ D') || prefixBudget B (next x) A' D' k

def certificateCount (B H : Nat) : Nat :=
  (List.range (2^H)).foldl
    (fun c x => if prefixBudget B x 1 1 H then c+1 else c) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
/-- Kernel check: exactly 177 out of 256 eight-bit suffix residues
    discharge a terminal lift's uniform budget B=3. -/
theorem terminal_eight_bit_count : certificateCount 3 8 = 177 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Exact example: parent 11 fails at horizon 5, its terminal lift
    27 fails at horizon 59, not at the parent's horizon. -/
theorem delayed_terminal_example :
    prefixBudget 1 11 1 1 4 = false ∧
    prefixBudget 1 11 1 1 5 = true ∧
    prefixBudget 1 27 1 1 58 = false ∧
    prefixBudget 1 27 1 1 59 = true := by decide

#print axioms parent_prefix_budget
#print axioms alternate_branch_budget
#print axioms discharge_budget
#print axioms downward_matching_failure
#print axioms terminal_lift_survives
#print axioms terminal_two_even_failure
#print axioms odd_shift_flips
#print axioms terminal_two_even_residue
#print axioms terminal_eight_bit_count
#print axioms delayed_terminal_example
end FDALiftPropagation
