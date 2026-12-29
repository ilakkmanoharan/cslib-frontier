import Std

namespace GFG.S7LMAHIJK

/-- Attainment of a minimum on every infinite natural-valued suffix. -/
theorem tail_min_exists (f : Nat → Nat) (t : Nat) :
    ∃ j, t ≤ j ∧ ∀ k, t ≤ k → f j ≤ f k := by
  classical
  have aux : ∀ B : Nat, (∃ j, t ≤ j ∧ f j ≤ B) →
      ∃ j, t ≤ j ∧ ∀ k, t ≤ k → f j ≤ f k := by
    intro B
    induction B with
    | zero =>
      intro h
      obtain ⟨j,hj,hx⟩ := h
      refine ⟨j,hj,?_⟩
      intro k hk
      omega
    | succ B ih =>
      intro h
      by_cases h' : ∃ j, t ≤ j ∧ f j ≤ B
      · exact ih h'
      · obtain ⟨j,hj,hx⟩ := h
        refine ⟨j,hj,?_⟩
        intro k hk
        by_cases hle : f j ≤ f k
        · exact hle
        · exact False.elim (h' ⟨k,hk,by omega⟩)
  exact aux (f t) ⟨t,Nat.le_refl _,Nat.le_refl _⟩

noncomputable def tailIndex (f : Nat → Nat) (t : Nat) : Nat :=
  Classical.choose (tail_min_exists f t)

noncomputable def tailMin (f : Nat → Nat) (t : Nat) : Nat :=
  f (tailIndex f t)

theorem tail_attained (f : Nat → Nat) (t : Nat) :
    ∃ j, t ≤ j ∧ tailMin f t = f j := by
  exact ⟨tailIndex f t, (Classical.choose_spec (tail_min_exists f t)).1, rfl⟩

theorem tail_le (f : Nat → Nat) (t k : Nat) (h : t ≤ k) :
    tailMin f t ≤ f k :=
  (Classical.choose_spec (tail_min_exists f t)).2 k h

theorem tail_mono (f : Nat → Nat) (t u : Nat) (h : t ≤ u) :
    tailMin f t ≤ tailMin f u := by
  obtain ⟨j,hj,he⟩ := tail_attained f u
  rw [he]
  exact tail_le f t j (Nat.le_trans h hj)

def StrictRecord (f : Nat → Nat) (t : Nat) : Prop :=
  ∀ k, t < k → f t < f k

/-- Equality between strict future records and strict rises of the infinite suffix envelope. -/
theorem tail_rise_iff_record (f : Nat → Nat) (t : Nat) :
    tailMin f t < tailMin f (t+1) ↔ StrictRecord f t := by
  constructor
  · intro hr
    obtain ⟨j,hj,he⟩ := tail_attained f t
    have hje : j=t := by
      by_cases h : j=t
      · exact h
      · have hle := tail_le f (t+1) j (by omega)
        omega
    rw [hje] at he
    intro k hk
    have hle := tail_le f (t+1) k (by omega)
    omega
  · intro hr
    obtain ⟨j,hj,he⟩ := tail_attained f (t+1)
    have h := hr j (by omega)
    have hle := tail_le f t t (Nat.le_refl _)
    omega

theorem tail_increment (f : Nat → Nat) (M : Nat)
    (h : ∀ i, f (i+1) ≤ f i+M) (i : Nat) :
    tailMin f (i+1) ≤ tailMin f i+M := by
  obtain ⟨j,hj,he⟩ := tail_attained f i
  by_cases hj' : j=i
  · rw [hj'] at he
    have hle := tail_le f (i+1) (i+1) (Nat.le_refl _)
    have hs := h i
    omega
  · have hle := tail_le f (i+1) j (by omega)
    omega

def riseCount (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => riseCount f n + (if f n < f (n+1) then 1 else 0)

noncomputable def recordCount (f : Nat → Nat) (n : Nat) : Nat :=
  riseCount (tailMin f) n

theorem count_rises (f : Nat → Nat) (M : Nat)
    (h : ∀ i, f (i+1)≤f i+M) :
    ∀ n, f n≤f 0+M*riseCount f n := by
  intro n
  induction n with
  | zero => simp [riseCount]
  | succ n ih =>
    by_cases hr : f n < f (n+1)
    · have ht := h n
      simp only [riseCount, hr, if_true, Nat.mul_add, Nat.mul_one]
      omega
    · have ht : f (n+1)≤f n := by omega
      simp only [riseCount, hr, if_false, Nat.add_zero]
      omega

/-- Infinite sequence theorem: positive linear lower growth of a natural-valued
    height and bounded one-step gains imply a linear strict-future-record count.
    It does not assume that the suffix envelope exists: proved above. -/
theorem positive_infinite_record_count (f : Nat → Nat) (M d C : Nat)
    (h : ∀ i, f (i+1) ≤ f i+M)
    (hl : ∀ n, d*n ≤ f n+C) :
    ∀ n, d*n ≤ f 0+C+M*recordCount f n := by
  intro n
  obtain ⟨j,hj,he⟩ := tail_attained f n
  have hj' := Nat.mul_le_mul_left d hj
  have hlj := hl j
  have hcount := count_rises (tailMin f) M (tail_increment f M h) n
  have h0 := tail_le f 0 0 (Nat.le_refl _)
  unfold recordCount
  omega

/-- A same-block displacement difference has the exact affine coefficient. -/
theorem displacement_difference (A D B x y dx dy : Int)
    (hx : D*(x+dx)=A*x+B) (hy : D*(y+dy)=A*y+B) :
    D*(dy-dx)=(A-D)*(y-x) := by
  simp only [Int.mul_add] at hx hy
  simp only [Int.mul_sub, Int.sub_mul]
  omega

def totalLag (g : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => totalLag g n + g n

def longCount (g : Nat → Nat) (K : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => longCount g K n + (if K < g n then 1 else 0)

def shortCount (g : Nat → Nat) (K : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => shortCount g K n + (if K < g n then 0 else 1)

theorem long_lag_budget (g : Nat → Nat) (K : Nat) :
    ∀ n, K*longCount g K n ≤ totalLag g n := by
  intro n
  induction n with
  | zero => simp [longCount,totalLag]
  | succ n ih =>
    by_cases h : K < g n
    · simp only [longCount,totalLag,h,if_true,Nat.mul_add,Nat.mul_one]
      omega
    · simp only [longCount,totalLag,h,if_false,Nat.add_zero]
      omega

theorem short_long_count (g : Nat → Nat) (K : Nat) :
    ∀ n, shortCount g K n + longCount g K n=n := by
  intro n
  induction n with
  | zero => simp [shortCount,longCount]
  | succ n ih =>
    by_cases h : K < g n
    · simp only [shortCount,longCount,h,if_true,Nat.add_zero]
      omega
    · simp only [shortCount,longCount,h,if_false,Nat.add_zero]
      omega

theorem short_gain_budget (g f : Nat → Nat) (K q : Nat)
    (mono : ∀ i, f i ≤ f (i+1))
    (gain : ∀ i, g i ≤ K → f i+q ≤ f (i+1)) :
    ∀ n, f 0+q*shortCount g K n ≤ f n := by
  intro n
  induction n with
  | zero => simp [shortCount]
  | succ n ih =>
    by_cases h : K < g n
    · simp only [shortCount,h,if_true,Nat.add_zero]
      have hm := mono n
      omega
    · simp only [shortCount,h,if_false,Nat.mul_add,Nat.mul_one]
      have hg := gain n (by omega)
      omega

#print axioms tail_min_exists
#print axioms tail_rise_iff_record
#print axioms positive_infinite_record_count
#print axioms displacement_difference
#print axioms long_lag_budget
#print axioms short_long_count
#print axioms short_gain_budget
end GFG.S7LMAHIJK
