import Std
namespace RS07
inductive Reach {α : Type} (step : α → α → Prop) : α → α → Prop where
  | refl (a : α) : Reach step a a
  | next {a b c : α} : Reach step a b → step b c → Reach step a c
theorem reach_mono {α : Type} {r s : α → α → Prop}
    (h : ∀ a b, r a b → s a b) {a b : α}
    (p : Reach r a b) : Reach s a b := by
  induction p with
  | refl => exact Reach.refl _
  | next path edge ih => exact Reach.next ih (h _ _ edge)
theorem reach_equiv {α : Type} {r s : α → α → Prop}
    (h : ∀ a b, r a b ↔ s a b) (a b : α) :
    Reach r a b ↔ Reach s a b := by
  constructor
  · exact reach_mono (fun x y hx => (h x y).mp hx)
  · exact reach_mono (fun x y hx => (h x y).mpr hx)
theorem escape_mono {α : Type} {r s : α → α → Prop}
    (h : ∀ a b, r a b → s a b) (E : α → Prop) (x : α)
    (p : ∃ y, E y ∧ Reach r x y) : ∃ y, E y ∧ Reach s x y := by
  obtain ⟨y, hy, hp⟩ := p
  exact ⟨y, hy, reach_mono h hp⟩
#print axioms reach_mono
#print axioms reach_equiv
#print axioms escape_mono
end RS07
