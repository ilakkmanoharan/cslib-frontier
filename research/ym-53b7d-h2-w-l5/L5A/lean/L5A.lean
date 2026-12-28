import Lean
namespace YML5A
def twist (x : Nat × Bool) : Nat × Bool := (x.1, !x.2)
def increment (x y : Bool) : Bool := if x then !y else y
theorem twist_involutive (x : Nat × Bool) : twist (twist x) = x := by
  cases x with | mk u b => cases b <;> rfl
theorem twist_free (x : Nat × Bool) : twist x ≠ x := by
  cases x with | mk u b => cases b <;> simp [twist]
theorem orbit_invariant (x : Nat × Bool) : (twist x).1 = x.1 := rfl
theorem terminal_increment (x y : Bool) : increment x (!y) = !(increment x y) := by
  cases x <;> cases y <;> decide
#print axioms twist_involutive
#print axioms twist_free
#print axioms orbit_invariant
#print axioms terminal_increment
end YML5A
