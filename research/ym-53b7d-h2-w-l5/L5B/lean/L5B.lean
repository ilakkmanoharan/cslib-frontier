import Lean
namespace YML5B
def seed (x y : Nat) : Nat := x+y
theorem seed_invariant (x y : Nat) : seed x y = seed y x := by simp [seed, Nat.add_comm]
theorem binary_overlap (x y : Nat) : min x y + min y x = 2 * min x y := by
  rw [Nat.min_comm y x]
  omega
theorem binary_marginal (x y m : Nat) (h : x+y=m) : seed y x=m := by
  simp [seed, Nat.add_comm y x, h]
theorem bounded_mass_split (total small large m : Nat)
    (hs : total = small+large) (ht : m ≤ 2*total) (hsmall : 4*small ≤ m) :
    m ≤ 4*large := by omega
#print axioms seed_invariant
#print axioms binary_overlap
#print axioms binary_marginal
#print axioms bounded_mass_split
end YML5B
