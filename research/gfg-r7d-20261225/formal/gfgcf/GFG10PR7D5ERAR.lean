import GFGCF

namespace GFGCF.RunExcursion

/-- Coprime powers impose divisibility at both ends of a residue run. -/
theorem two_ended_divisibility (A d k X Y : Nat)
    (hc : Nat.gcd d A = 1) (he : d^k * Y = A^k * X) :
    d^k ∣ X ∧ A^k ∣ Y := by
  have h1 : d^k ∣ A^k * X := ⟨Y, he.symm⟩
  have h2 : A^k ∣ d^k * Y := ⟨X, he⟩
  have hc' : Nat.gcd A d = 1 := by rw [Nat.gcd_comm]; exact hc
  exact ⟨gcd_cancel_dvd (Nat.pow_gcd_pow_of_gcd_eq_one hc) h1,
    gcd_cancel_dvd (Nat.pow_gcd_pow_of_gcd_eq_one hc') h2⟩

theorem two_ended_height (A d k X Y : Nat)
    (hc : Nat.gcd d A = 1) (hX : 0 < X) (hY : 0 < Y)
    (he : d^k * Y = A^k * X) : d^k ≤ X ∧ A^k ≤ Y := by
  obtain ⟨h1,h2⟩ := two_ended_divisibility A d k X Y hc he
  exact ⟨Nat.le_of_dvd hX h1, Nat.le_of_dvd hY h2⟩

theorem odd_run_two_ended (k x y : Nat)
    (he : 2^k * (y+1) = 3^k * (x+1)) :
    2^k ∣ x+1 ∧ 3^k ∣ y+1 :=
  two_ended_divisibility 3 2 k (x+1) (y+1) (by decide) he

/-- Generic finite layer sum: a pointwise layer cap implies a total cap. -/
def layerSum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => layerSum f k + f (k+1)

theorem layerSum_mono (f g : Nat → Nat)
    (h : ∀ k, f k ≤ g k) (n : Nat) : layerSum f n ≤ layerSum g n := by
  induction n with
  | zero => simp [layerSum]
  | succ n ih =>
    simpa [layerSum] using Nat.add_le_add ih (h (n+1))

/-- Signed scaled-integer form of the pressure strip transfer. -/
theorem gap_pressure_interval (delta eps ell D R : Int)
    (he : 0 ≤ eps) (he' : eps ≤ R)
    (hl : 0 ≤ ell) (hl' : ell ≤ D)
    (hd : delta = eps-ell) : -D ≤ delta ∧ delta ≤ R := by omega

#print axioms two_ended_divisibility
#print axioms two_ended_height
#print axioms odd_run_two_ended
#print axioms layerSum_mono
#print axioms gap_pressure_interval
end GFGCF.RunExcursion
