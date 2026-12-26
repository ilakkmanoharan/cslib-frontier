import GFGCF

namespace GFGCF.RecordExcursion

/-- A rationally scaled correction budget, positive-pressure flag,
and exact positive record jump / excursion duration. -/
structure Bridge where
  gap : Nat
  error : Nat
  positive : Bool
  duration : Nat

def good (B D Q : Nat) (b : Bridge) : Bool :=
  b.positive && decide (B*b.error ≤ D*Q)

def gapSum : List Bridge → Nat
  | [] => 0
  | b :: bs => b.gap + gapSum bs

def errorSum : List Bridge → Nat
  | [] => 0
  | b :: bs => b.error + errorSum bs

def durationSum : List Bridge → Nat
  | [] => 0
  | b :: bs => b.duration + durationSum bs

def goodCount (B D Q : Nat) : List Bridge → Nat
  | [] => 0
  | b :: bs => (if good B D Q b then 1 else 0) + goodCount B D Q bs

/-- Every discarded bridge can be charged once, even if it is both
nonpositive-pressure and error-dominated. Q is the rational error scale. -/
theorem single_charge (B D Q : Nat) (b : Bridge)
    (hgap : b.gap ≤ D)
    (hnonpos : b.positive = false → Q*b.gap ≤ 2*(B*b.error)) :
    Q*b.gap ≤ Q*D*(if good B D Q b then 1 else 0) + 2*(B*b.error) := by
  have hmul := Nat.mul_le_mul_left Q hgap
  cases hp : b.positive with
  | false =>
      have hh := hnonpos hp
      simpa [good, hp] using hh
  | true =>
      by_cases he : B*b.error ≤ D*Q
      · simp [good, hp, he]
        omega
      · have hlt : D*Q < B*b.error := by omega
        rw [Nat.mul_comm D Q] at hlt
        simp [good, hp, he]
        omega

/-- Exact aggregate width-charge inequality, stronger than a union bound
counting nonpositive and high-error bridges twice. -/
theorem aggregate_charge (B D Q : Nat) (bs : List Bridge)
    (hgap : ∀ b ∈ bs, b.gap ≤ D)
    (hnonpos : ∀ b ∈ bs, b.positive = false → Q*b.gap ≤ 2*(B*b.error)) :
    Q*gapSum bs ≤ Q*D*goodCount B D Q bs + 2*(B*errorSum bs) := by
  induction bs with
  | nil => simp [gapSum, goodCount, errorSum]
  | cons b bs ih =>
      have hb := single_charge B D Q b (hgap b (by simp))
          (hnonpos b (by simp))
      have ht := ih (fun a ha => hgap a (by simp [ha]))
          (fun a ha => hnonpos a (by simp [ha]))
      simp only [gapSum, errorSum, goodCount, Nat.mul_add]
      omega

/-- Disjoint good excursions occupy at least their number times the
established common duration bound. -/
theorem good_duration (B D Q L : Nat) (bs : List Bridge)
    (h : ∀ b ∈ bs, good B D Q b = true → L ≤ b.duration) :
    L*goodCount B D Q bs ≤ durationSum bs := by
  induction bs with
  | nil => simp [goodCount, durationSum]
  | cons b bs ih =>
      have ht := ih (fun a ha => h a (by simp [ha]))
      cases hg : good B D Q b with
      | false =>
          simp [goodCount, durationSum, hg]
          omega
      | true =>
          have hb := h b (by simp) hg
          simp only [goodCount, durationSum, hg, if_true, Nat.mul_add, Nat.mul_one]
          omega

/-- The full finite algebraic composition of width charging, duration
separation, and total-state capacity. No real-log premise is hidden. -/
theorem height_capacity (B D Q L M : Nat) (bs : List Bridge)
    (hgap : ∀ b ∈ bs, b.gap ≤ D)
    (hnonpos : ∀ b ∈ bs, b.positive = false → Q*b.gap ≤ 2*(B*b.error))
    (hduration : ∀ b ∈ bs, good B D Q b = true → L ≤ b.duration)
    (hcap : durationSum bs ≤ M) :
    L*(Q*gapSum bs) ≤ Q*D*M + L*(2*(B*errorSum bs)) := by
  have h1 := Nat.mul_le_mul_left L (aggregate_charge B D Q bs hgap hnonpos)
  have h2 := Nat.mul_le_mul_left (Q*D)
    (Nat.le_trans (good_duration B D Q L bs hduration) hcap)
  rw [Nat.mul_add] at h1
  have he : L*(Q*D*goodCount B D Q bs) = Q*D*(L*goodCount B D Q bs) := by ac_rfl
  rw [he] at h1
  omega

/-- Exact translation of bridge displacement along an arithmetic cylinder. -/
theorem affine_gap_shift (x y M E : Int) :
    (y+E-(x+M))-(y-x) = E-M := by omega

/-- If a closed integer affine trajectory has a strictly positive affine
correction then its multiplicative coefficient is strictly contracting. -/
theorem positive_cycle_correction (x P Q C : Nat) (hx : 0 < x)
    (hc : 0 < C) (he : Q*x = P*x+C) : P < Q := by
  by_cases h : Q ≤ P
  · have hh := Nat.mul_le_mul_right x h
    omega
  · omega

def shortcut (x : Nat) : Nat := if x % 2 = 0 then x/2 else (3*x+1)/2

/-- At the end of a genuinely descending shortcut step the predecessor
is precisely twice the endpoint. -/
theorem final_descent_even (x y : Nat) (hdesc : y < x) (h : shortcut x = y) :
    x = 2*y ∧ x % 2 = 0 := by
  unfold shortcut at h
  split at h <;> omega

/-- A future minimum above 1 is necessarily odd and 3 modulo 4,
provided its next two states do not descend. -/
theorem future_min_mod_four (x : Nat) (hx : 1 < x)
    (h1 : x ≤ shortcut x) (h2 : x ≤ shortcut (shortcut x)) :
    x % 4 = 3 := by
  have he : x % 2 ≠ 0 := by
    intro hh
    simp [shortcut, hh] at h1
    omega
  by_cases h4 : x % 4 = 3
  · exact h4
  · have h41 : x % 4 = 1 := by omega
    have hev : ((3*x+1)/2) % 2 = 0 := by omega
    have hfirst : shortcut x = (3*x+1)/2 := by simp [shortcut, he]
    rw [hfirst] at h2
    simp [shortcut, hev] at h2
    omega

#print axioms single_charge
#print axioms aggregate_charge
#print axioms good_duration
#print axioms height_capacity
#print axioms affine_gap_shift
#print axioms positive_cycle_correction
#print axioms final_descent_even
#print axioms future_min_mod_four

end GFGCF.RecordExcursion
