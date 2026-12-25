import GFGCF

namespace GFGCF.MultiscaleOverlap

/-- Two matching centered itineraries give two simultaneous divisibilities. -/
theorem centered_spacing (E M gap : Nat) (he : E ∣ gap) (hm : M ∣ gap) :
    Nat.lcm E M ∣ gap := Nat.lcm_dvd he hm

/-- Nonzero center gaps below the common spacing cannot occur. -/
theorem centered_no_close_gap (E M gap : Nat) (he : E ∣ gap) (hm : M ∣ gap)
    (hp : 0 < gap) : Nat.lcm E M ≤ gap :=
  Nat.le_of_dvd hp (centered_spacing E M gap he hm)

/-- Pullback through an affine prefix using its exact cylinder spacing. -/
theorem pullback_spacing (E H g e h k : Nat)
    (hE : E = g*e) (hH : H = g*h) (hg : 0 < g)
    (hc : Nat.gcd h e = 1) (hd : H ∣ E*k) : h ∣ k := by
  obtain ⟨v,hv⟩ := hd
  rw [hE,hH, Nat.mul_assoc, Nat.mul_assoc] at hv
  have hh : e*k = h*v := Nat.eq_of_mul_eq_mul_left hg hv
  exact GFGCF.gcd_cancel_dvd hc ⟨v,hh⟩

/-- The reduced pullback factor multiplies the seed spacing. -/
theorem multiplied_spacing (M H k : Nat) (h : H ∣ k) : M*H ∣ M*k := by
  obtain ⟨v,hv⟩ := h
  exact ⟨v, by rw [hv, Nat.mul_assoc]⟩

/-- A finite binary tree with local additive mass bounds controls its frontier.
    This algebraic bridge does not formalize the analytic moment estimate. -/
inductive MassTree where
  | leaf (mass : Nat)
  | branch (budget : Nat) (left right : MassTree)

def budget : MassTree → Nat
  | .leaf m => m
  | .branch m _ _ => m

def frontier : MassTree → Nat
  | .leaf m => m
  | .branch _ l r => frontier l + frontier r

def valid : MassTree → Prop
  | .leaf _ => True
  | .branch m l r => valid l ∧ valid r ∧ budget l + budget r ≤ m

theorem frontier_budget (t : MassTree) (h : valid t) : frontier t ≤ budget t := by
  induction t with
  | leaf m => simp [frontier, budget]
  | branch m l r il ir =>
    simp only [valid] at h
    simp only [frontier,budget]
    exact Nat.le_trans (Nat.add_le_add (il h.1) (ir h.2.1)) h.2.2

#print axioms centered_spacing
#print axioms centered_no_close_gap
#print axioms pullback_spacing
#print axioms multiplied_spacing
#print axioms frontier_budget

end GFGCF.MultiscaleOverlap
