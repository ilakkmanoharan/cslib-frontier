import GFGCF

namespace GFGCF.AdaptivePacking

/-- Exact congruence prevents distinct points in a translated interval
from sharing a terminal cylinder of modulus at least the interval cardinality. -/
theorem translated_no_overlap (a n x y m : Nat)
    (hx : a ≤ x) (hy : y < a+n) (hxy : x < y)
    (hm : n ≤ m) (hd : m ∣ y-x) : False := by
  have hp : 0 < y-x := by omega
  have hl := Nat.le_of_dvd hp hd
  omega

/-- The finite time horizon removes only a terminal suffix from a visit bound. -/
theorem residence_suffix (L H good cap : Nat)
    (hL : L ≤ H+good) (hg : good ≤ cap) : L ≤ H+cap := by omega

/-- A finite additive mass budget bounds the count of uniformly heavy terms. -/
def mass (w : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => mass w n + w n

theorem min_mass (w : Nat → Nat) (v : Nat) :
    ∀ n, (∀ i, i < n → v ≤ w i) → n*v ≤ mass w n := by
  intro n
  induction n with
  | zero => intro _; simp [mass]
  | succ n ih =>
    intro h
    have h₁ := ih (fun i hi => h i (by omega))
    have h₂ := h n (by omega)
    simp only [mass, Nat.succ_mul]
    omega

theorem weighted_count (w : Nat → Nat) (v n B : Nat)
    (h : ∀ i, i < n → v ≤ w i) (hb : mass w n ≤ B) : n*v ≤ B :=
  Nat.le_trans (min_mass w v n h) hb

#print axioms translated_no_overlap
#print axioms residence_suffix
#print axioms min_mass
#print axioms weighted_count

end GFGCF.AdaptivePacking
