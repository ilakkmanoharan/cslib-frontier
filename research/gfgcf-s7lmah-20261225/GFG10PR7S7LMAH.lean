import Std
namespace GFG.S7LMAH

/-- Representatives listed as a sublist of a finite capacity enumeration. -/
theorem finite_capacity_of_sublist {α : Type} {xs ys : List α}
    (h : xs.Sublist ys) : xs.length ≤ ys.length :=
  h.length_le

/-- A per-band count can be capped by both a cell count and an orbit quota. -/
theorem bin_min_capacity (count slots quota : Nat)
    (hs : count ≤ slots) (hq : count ≤ quota) :
    count ≤ min slots quota := Nat.le_min.mpr ⟨hs,hq⟩

/-- Finite additive aggregation of pointwise capacity inequalities. -/
theorem aggregate_caps (l : List (Nat × Nat))
    (h : ∀ p ∈ l, p.1 ≤ p.2) :
    (l.map Prod.fst).sum ≤ (l.map Prod.snd).sum := by
  induction l with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (by
      intro z hz
      exact h z (by simp [hz]))
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Layer-cake aggregation of two nonnegative integer weight levels. -/
theorem weighted_two_levels (c₁ c₂ s₁ s₂ w₁ w₂ : Nat)
    (h₁ : c₁ ≤ s₁) (h₂ : c₂ ≤ s₂) :
    w₁*c₁+w₂*c₂ ≤ w₁*s₁+w₂*s₂ := by
  have e₁ := Nat.mul_le_mul_left w₁ h₁
  have e₂ := Nat.mul_le_mul_left w₂ h₂
  omega

/-- Arithmetic progression spacing from strict parameter separation. -/
theorem progression_spacing (r H a b : Nat) (h : a < b) :
    r+H*a+H ≤ r+H*b := by
  have e : H*(a+1) ≤ H*b := Nat.mul_le_mul_left H (by omega)
  rw [Nat.mul_add, Nat.mul_one] at e
  omega

/-- A branch image of a progression has exactly the transported stride. -/
theorem affine_progression_transport (a b q h t : Int) :
    a*(q+h*t)+b = (a*q+b)+(a*h)*t := by
  rw [Int.mul_add, ← Int.mul_assoc]
  omega

/-- If the available interval has width less than a modulus, two ordered
    distinct progression parameters cannot both occur. -/
theorem singleton_from_spacing (x y H lo hi : Nat)
    (hx : lo ≤ x) (hy : y ≤ hi) (hs : x+H ≤ y)
    (hw : hi-lo < H) : False := by omega

/-- Injectivity forbids synchronized image collisions at any future shift. -/
theorem synchronized_collision_exclusion {α : Type} (x : Nat → α)
    (inj : ∀ i j, x i = x j → i=j) (i j k : Nat)
    (h : x (i+k)=x (j+k)) : i=j := by
  have eq := inj (i+k) (j+k) h
  omega

/-- Multiplying all terms by nonnegative quantities preserves a strict
    upper product certificate when the resulting bound is strictly below the cycle target. -/
theorem cycle_product_exclusion (actual upper target : Nat)
    (hu : actual ≤ upper) (hlt : upper < target)
    (hcycle : actual = target) : False := by omega

#print axioms finite_capacity_of_sublist
#print axioms bin_min_capacity
#print axioms aggregate_caps
#print axioms weighted_two_levels
#print axioms progression_spacing
#print axioms affine_progression_transport
#print axioms singleton_from_spacing
#print axioms synchronized_collision_exclusion
#print axioms cycle_product_exclusion
end GFG.S7LMAH
