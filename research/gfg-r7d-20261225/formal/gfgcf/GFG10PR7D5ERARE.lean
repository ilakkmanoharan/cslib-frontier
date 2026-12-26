import GFGCF

namespace GFGCF.AdjacentRecords

/-- Two congruences with coprime moduli give product divisibility. -/
theorem coprime_joint_spacing (m n delta : Nat)
    (hc : Nat.gcd n m = 1) (hm : m ∣ delta) (hn : n ∣ delta) :
    m*n ∣ delta := by
  obtain ⟨t, ht⟩ := hm
  have ht' : n ∣ m*t := by rw [← ht]; exact hn
  obtain ⟨k, hk⟩ := gcd_cancel_dvd hc ht'
  exact ⟨k, by rw [ht, hk, Nat.mul_assoc]⟩

theorem two_adic_three_adic_spacing (p o delta : Nat)
    (hl : 3^o ∣ delta) (hr : 2^p ∣ delta)
    (hc : Nat.gcd (2^p) (3^o) = 1) : 3^o*2^p ∣ delta :=
  coprime_joint_spacing _ _ _ hc hl hr

theorem joint_spacing_separation (m n delta : Nat)
    (hc : Nat.gcd n m = 1) (hm : m ∣ delta)
    (hn : n ∣ delta) (hd : 0 < delta) : m*n ≤ delta :=
  Nat.le_of_dvd hd (coprime_joint_spacing m n delta hc hm hn)

/-- Both gaps translate affinely along a common central cylinder. -/
theorem gap_translation (x y dx dy t : Int) :
    ((y+dy*t)-(x+dx*t))-(y-x) = (dy-dx)*t := by
  rw [Int.sub_mul]
  omega

/-- Two fixed affine state traces either have unequal slopes or cannot
coincide at an isolated parameter. -/
theorem collision_root_unique (a b c d s t : Int)
    (hne : b-d ≠ 0) (hs : a+b*s=c+d*s)
    (ht : a+b*t=c+d*t) : s=t := by
  have hs' : (b-d)*s=c-a := by rw [Int.sub_mul]; omega
  have ht' : (b-d)*t=c-a := by rw [Int.sub_mul]; omega
  exact Int.eq_of_mul_eq_mul_left hne (hs'.trans ht'.symm)

/-- The repeating affine-block obstruction: no expanding positive fixed
point can support an infinite repeated block with coprime denominator. -/
theorem expanding_repeat_impossible (A D : Nat) (C : Int) (X : Nat → Int)
    (hD : 2 ≤ D) (hcop : Nat.gcd D A = 1) (hA : D < A)
    (hC : 0 ≤ C) (hx : 0 < X 0)
    (h : ∀ t, (D : Int)*X (t+1) = (A : Int)*X t+C) : False := by
  have hf : X 1 = X 0 :=
    periodic_affine_rigidity 1 A D C X (by decide) hD hcop (by simpa using h)
  have h0 := h 0
  rw [hf] at h0
  have hp : 0 < ((A : Int)-(D : Int))*X 0 := Int.mul_pos (by omega) hx
  rw [Int.sub_mul] at hp
  omega

#print axioms coprime_joint_spacing
#print axioms two_adic_three_adic_spacing
#print axioms joint_spacing_separation
#print axioms gap_translation
#print axioms collision_root_unique
#print axioms expanding_repeat_impossible
end GFGCF.AdjacentRecords
