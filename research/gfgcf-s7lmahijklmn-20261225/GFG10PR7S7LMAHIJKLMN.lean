import Mathlib
import GFG10PR7S7LMAHIJKLM

namespace GFG.S7LMAHIJKLMN
open GFG.S7LMAHIJK GFG.S7LMAHIJKLM

/-- Counting actual strict-record values (not finite-prefix survivors). -/
noncomputable def survivorCount (P : ℕ → Prop) (X : ℕ) : ℕ :=
  by classical exact ((Finset.range (X+1)).filter P).card

theorem record_count_bound (f : ℕ → ℕ) (hf : Function.Injective f)
    (R : ℕ) (hg : ∀ i, f (i+1) ≤ R*f i)
    (P : ℕ → Prop) (hP : ∀ i, StrictRecord f i → P (f i)) (X : ℕ) :
    X < R ^ survivorCount P X * f (recordTime f 0) := by
  classical
  by_contra hn
  have hle : R ^ survivorCount P X * f (recordTime f 0) ≤ X := Nat.le_of_not_gt hn
  let s := (Finset.range (X+1)).filter P
  obtain ⟨g, hinj, hb, hr⟩ :=
    record_cardinality_certificate f hf R (survivorCount P X) hg
  let e : Fin (survivorCount P X+1) → s := fun i =>
    ⟨g i, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by have := le_trans (hb i) hle; omega),
      by obtain ⟨j,hj,he⟩ := hr i; rw [he]; exact hP j hj⟩⟩
  have he : Function.Injective e := by
    intro i j hij
    exact hinj (congrArg Subtype.val hij)
  have hc := Fintype.card_le_of_injective e he
  simp [s, survivorCount] at hc

/-- A pointwise logarithmic lower bound, stronger than an asymptotic statement. -/
theorem logarithmic_count_bound (f : ℕ → ℕ) (hf : Function.Injective f)
    (hp : ∀ i, 0 < f i) (R : ℕ) (hR : 1 < R)
    (hg : ∀ i, f (i+1) ≤ R*f i)
    (P : ℕ → Prop) (hP : ∀ i, StrictRecord f i → P (f i))
    (X : ℕ) (hX : 0 < X) :
    Real.log (X : ℝ) <
      (survivorCount P X : ℝ) * Real.log (R : ℝ) +
       Real.log (f (recordTime f 0) : ℝ) := by
  have h := record_count_bound f hf R hg P hP X
  have hR0 : 0 < (R : ℝ) := by exact_mod_cast (show 0 < R by omega)
  have hv : 0 < (f (recordTime f 0) : ℝ) := by exact_mod_cast hp _
  have hx : 0 < (X : ℝ) := by exact_mod_cast hX
  have hh : (X : ℝ) < (R : ℝ) ^ survivorCount P X * (f (recordTime f 0) : ℝ) := by exact_mod_cast h
  have hl := Real.log_lt_log hx hh
  rw [Real.log_mul (pow_ne_zero _ (ne_of_gt hR0)) (ne_of_gt hv), Real.log_pow] at hl
  exact hl

/-- The epsilon/subsequence form of zero logarithmic lower rate, with natural
heights. A genuine escaping record sequence is incompatible with this property. -/
def LogSparse (P : ℕ → Prop) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ B : ℕ, ∃ X : ℕ, B ≤ X ∧ 1 < X ∧
    (survivorCount P X : ℝ) ≤ ε * Real.log (X : ℝ)

theorem not_logSparse (f : ℕ → ℕ) (hf : Function.Injective f)
    (hp : ∀ i, 0 < f i) (R : ℕ) (hR : 1 < R)
    (hg : ∀ i, f (i+1) ≤ R*f i)
    (P : ℕ → Prop) (hP : ∀ i, StrictRecord f i → P (f i)) :
    ¬ LogSparse P := by
  intro hs
  have hR' : 1 < (R : ℝ) := by exact_mod_cast hR
  have hlogR : 0 < Real.log (R : ℝ) := Real.log_pos hR'
  let v := f (recordTime f 0)
  have hv : 0 < (v : ℝ) := by exact_mod_cast hp _
  have hvlog := Real.log_nonneg (show 1 ≤ (v : ℝ) by exact_mod_cast (show 1 ≤ v by dsimp [v]; exact hp _))
  obtain ⟨X,hX,hX1,hcount⟩ := hs (1/(2*Real.log (R : ℝ))) (by positivity) (v*v+1)
  have hXpos : 0 < (X : ℝ) := by exact_mod_cast (show 0 < X by omega)
  have hXbig : (v : ℝ)^2 < (X : ℝ) := by
    have hh : v^2 < X := by rw [pow_two]; omega
    exact_mod_cast hh
  have hlogX := Real.log_lt_log (pow_pos hv 2) hXbig
  rw [Real.log_pow] at hlogX
  have hbound := logarithmic_count_bound f hf hp R hR hg P hP X (by omega)
  change Real.log (X : ℝ) < (survivorCount P X : ℝ) * Real.log (R : ℝ) + Real.log (v : ℝ) at hbound
  have haux := mul_le_mul_of_nonneg_right hcount hlogR.le
  have hid : (1/(2*Real.log (R : ℝ))) * Real.log (X : ℝ) * Real.log (R : ℝ) = Real.log (X : ℝ)/2 := by
    field_simp [ne_of_gt hlogR] <;> ring
  rw [hid] at haux
  norm_num at hlogX
  linarith only [hlogX, hbound, haux]

/-- By injectivity, every finite height is visited only finitely often.
Last-exit witness: the last visit at or below X is followed only by values above X. -/
theorem last_exit (f : ℕ → ℕ) (hf : Function.Injective f) (X : ℕ)
    (hstart : f 0 ≤ X) :
    ∃ t, f t ≤ X ∧ ∀ j, t < j → X < f j := by
  classical
  have hs : Set.Finite {t : ℕ | f t ≤ X} := by
    have hfinite : Set.Finite (Set.Iic X) := Set.finite_Iic X
    have h := hfinite.preimage (f := f) hf.injOn
    simpa [Set.preimage, Set.Iic] using h
  let s := hs.toFinset
  have h0 : 0 ∈ s := by simpa [s] using hstart
  have hne : s.Nonempty := ⟨0,h0⟩
  let t := s.max' hne
  have ht : t ∈ s := Finset.max'_mem s hne
  refine ⟨t, by simpa [s] using ht, ?_⟩
  intro j hj
  by_contra hn
  have hm : j ∈ s := by simpa [s] using (Nat.le_of_not_gt hn)
  have hle := Finset.le_max' s j hm
  exact (Nat.not_le_of_lt hj) hle

/-- An explicit natural-valued orbit, including the initial point. -/
def orbit (T : ℕ → ℕ) (n : ℕ) : ℕ → ℕ
  | 0 => n
  | j+1 => T (orbit T n j)

theorem orbit_add (T : ℕ → ℕ) (n i j : ℕ) :
    orbit T n (i+j) = orbit T (orbit T n i) j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    change T (orbit T n (i+j)) = T (orbit T (orbit T n i) j)
    exact congrArg T ih

def StrictSurvivor (T : ℕ → ℕ) (C : ℕ → Prop) (n : ℕ) : Prop :=
  0 < n ∧ ¬ C n ∧ ∀ j : ℕ, 0 < j →
    n < orbit T n j ∧ ¬ C (orbit T n j)

theorem record_actual_survivor (T : ℕ → ℕ) (C : ℕ → Prop) (n i : ℕ)
    (hp : ∀ t, 0 < orbit T n t) (ha : ∀ t, ¬ C (orbit T n t))
    (hr : StrictRecord (orbit T n) i) : StrictSurvivor T C (orbit T n i) := by
  refine ⟨hp i, ha i, ?_⟩
  intro j hj
  have h := hr (i+j) (by omega)
  have hh := ha (i+j)
  rw [orbit_add] at h hh
  exact ⟨h,hh⟩

theorem not_logSparse_actual (T : ℕ → ℕ) (C : ℕ → Prop) (n R : ℕ)
    (hf : Function.Injective (orbit T n))
    (hp : ∀ t, 0 < orbit T n t)
    (ha : ∀ t, ¬ C (orbit T n t))
    (hR : 1 < R) (hg : ∀ t, orbit T n (t+1) ≤ R * orbit T n t) :
    ¬ LogSparse (StrictSurvivor T C) :=
  not_logSparse (orbit T n) hf hp R hR hg _ (fun i => record_actual_survivor T C n i hp ha)

def ReturnBarrier (T : ℕ → ℕ) (X L : ℕ) : Prop :=
  ∀ n, 0 < n → n ≤ X → ∃ j, 0 < j ∧ j ≤ L ∧ orbit T n j ≤ X

theorem no_injective_of_barrier (T : ℕ → ℕ) (n X L : ℕ)
    (hp : ∀ t, 0 < orbit T n t) (hn : n ≤ X)
    (hb : ReturnBarrier T X L) : ¬ Function.Injective (orbit T n) := by
  intro hinj
  obtain ⟨t,ht,hafter⟩ := last_exit (orbit T n) hinj X (by simpa [orbit] using hn)
  obtain ⟨j,hj,_,hle⟩ := hb (orbit T n t) (hp t) ht
  have hgt := hafter (t+j) (by omega)
  rw [orbit_add] at hgt
  exact (Nat.not_lt_of_ge hle) hgt

/-- Conditional convergence of all positive seeds; cycle exclusion and actual
survivor sparsity are separate hypotheses, not axioms or conclusions. -/
theorem convergence_of_logSparse_and_cycle_exclusion
    (T : ℕ → ℕ) (C : ℕ → Prop) (R : ℕ)
    (hR : 1 < R) (hpos : ∀ x, 0 < x → 0 < T x)
    (hg : ∀ x, 0 < x → T x ≤ R*x)
    (hcycle : ∀ n, 0 < n → ¬ Function.Injective (orbit T n) → ∃ j, C (orbit T n j))
    (hs : LogSparse (StrictSurvivor T C)) :
    ∀ n, 0 < n → ∃ j, C (orbit T n j) := by
  intro n hn
  by_contra h
  have hp : ∀ t, 0 < orbit T n t := by
    intro t
    induction t with
    | zero => exact hn
    | succ t ih => exact hpos _ ih
  have ha : ∀ t, ¬ C (orbit T n t) := fun t hc => h ⟨t,hc⟩
  have hinj : Function.Injective (orbit T n) := by
    by_contra hnot
    exact h (hcycle n hn hnot)
  exact (not_logSparse_actual T C n R hinj hp ha hR (fun t => hg _ (hp t))) hs

#print axioms record_count_bound
#print axioms logarithmic_count_bound
#print axioms not_logSparse
#print axioms last_exit
#print axioms record_actual_survivor
#print axioms not_logSparse_actual
#print axioms no_injective_of_barrier
#print axioms convergence_of_logSparse_and_cycle_exclusion
end GFG.S7LMAHIJKLMN
