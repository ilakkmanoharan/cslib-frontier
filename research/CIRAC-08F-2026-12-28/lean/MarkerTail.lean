import Std
namespace MarkerTail
/-- A generic index lemma: two positive tails cannot end at the same state
of an injective sequence if the second start is marked and the first tail
has no strictly intermediate marked state. -/
theorem separated_endpoints {α : Type} {a : Nat → α} {P : α → Prop}
    (hinj : ∀ i j, a i = a j → i = j)
    {i j r s : Nat} (hij : i < j)  (hs : 0 < s)
    (hmark : P (a j)) (hfree : ∀ k, i < k → k < i+r → ¬ P (a k)) :
    a (i+r) ≠ a (j+s) := by
  intro he
  have hidx := hinj _ _ he
  exact hfree j hij (by omega) hmark
#print axioms separated_endpoints
end MarkerTail
