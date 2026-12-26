import Mathlib
import GFG10PR7S7LMAHIJK

namespace GFG.S7LMAHIJKLM
open GFG.S7LMAHIJK

theorem tail_index_ge (f : ℕ → ℕ) (t : ℕ) : t ≤ tailIndex f t :=
  (Classical.choose_spec (tail_min_exists f t)).1

theorem tail_index_record (f : ℕ → ℕ) (hf : Function.Injective f) (t : ℕ) :
    StrictRecord f (tailIndex f t) := by
  intro k hk
  have hle := tail_le f t k (Nat.le_trans (tail_index_ge f t) (Nat.le_of_lt hk))
  change f (tailIndex f t) ≤ f k at hle
  exact lt_of_le_of_ne hle (fun he => (Nat.ne_of_lt hk) (hf he))

noncomputable def recordTime (f : ℕ → ℕ) : ℕ → ℕ
  | 0 => tailIndex f 0
  | n+1 => tailIndex f (recordTime f n + 1)

theorem record_time_lt (f : ℕ → ℕ) (n : ℕ) :
    recordTime f n < recordTime f (n+1) := by
  rw [recordTime]
  have h := tail_index_ge f (recordTime f n + 1)
  omega

theorem record_time_record (f : ℕ → ℕ) (hf : Function.Injective f) (n : ℕ) :
    StrictRecord f (recordTime f n) := by
  cases n with
  | zero => exact tail_index_record f hf 0
  | succ n => exact tail_index_record f hf (recordTime f n+1)

theorem record_height_strict (f : ℕ → ℕ) (hf : Function.Injective f) :
    StrictMono (fun n => f (recordTime f n)) := by
  apply strictMono_nat_of_lt_succ
  intro n
  exact record_time_record f hf n _ (record_time_lt f n)

/-- Future-record values have bounded multiplicative gaps irrespective of time gaps. -/
theorem record_height_step (f : ℕ → ℕ) (R : ℕ)
    (hg : ∀ i, f (i+1) ≤ R*f i) (n : ℕ) :
    f (recordTime f (n+1)) ≤ R*f (recordTime f n) := by
  have h := tail_le f (recordTime f n+1) (recordTime f n+1) (Nat.le_refl _)
  exact le_trans h (hg (recordTime f n))

theorem record_height_bound (f : ℕ → ℕ) (R : ℕ)
    (hg : ∀ i, f (i+1) ≤ R*f i) : ∀ n,
    f (recordTime f n) ≤ R^n * f (recordTime f 0) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      f (recordTime f (n+1)) ≤ R*f (recordTime f n) := record_height_step f R hg n
      _ ≤ R*(R^n*f (recordTime f 0)) := Nat.mul_le_mul_left R ih
      _ = R^(n+1)*f (recordTime f 0) := by rw [pow_succ]; ac_rfl

/-- Each record provides a distinct point bounded by R^n times the first height. -/
theorem record_cardinality_certificate (f : ℕ → ℕ) (hf : Function.Injective f)
    (R n : ℕ) (hg : ∀ i, f (i+1) ≤ R*f i) :
    ∃ g : Fin (n+1) → ℕ, Function.Injective g ∧
      (∀ i, g i ≤ R^n * f (recordTime f 0)) ∧
      (∀ i, ∃ j, StrictRecord f j ∧ g i = f j) := by
  let g : Fin (n+1) → ℕ := fun i => f (recordTime f i)
  have hs := record_height_strict f hf
  refine ⟨g, ?_, ?_, ?_⟩
  · intro i j he
    apply Fin.ext
    exact hs.injective he
  · intro i
    exact le_trans (hs.monotone (by omega : (i : ℕ) ≤ n)) (record_height_bound f R hg n)
  · intro i
    exact ⟨recordTime f i, record_time_record f hf i, rfl⟩

/-- Local gap ending at a true strict record is exactly a consecutive record gap. -/
theorem reverse_gap_record (f : ℕ → ℕ) (i j : ℕ) (_hij : i < j)
    (h : f i < f j) (hlocal : ∀ k, i < k → k < j → f j < f k)
    (hj : StrictRecord f j) :
    StrictRecord f i ∧ (∀ k, i < k → k < j → ¬ StrictRecord f k) := by
  constructor
  · intro k hik
    rcases lt_trichotomy k j with hk | he | hk
    · exact lt_trans h (hlocal k hik hk)
    · simpa [he] using h
    · exact lt_trans h (hj k hk)
  · intro k hik hkj hr
    exact (lt_asymm (hlocal k hik hkj) (hr j hkj))

/-- Exact integer short-gap gain with nonneutral multiplier and small offset. -/
theorem short_gap_quantum (A D Q x y B : ℤ)
    (hD : 0 < D) (hQ : D ≤ Q) (hne : A ≠ D)
    (hx : 0 < x) (hxy : x < y) (hB : 2*|B| ≤ x)
    (he : D*y = A*x+B) :
    A > D ∧ (2*Q+1)*x ≤ 2*Q*y := by
  have hupper : 2*B ≤ x := by linarith [le_abs_self B]
  have hlower : -x ≤ 2*B := by linarith [neg_abs_le B]
  have hdiff : 0 < y-x := by omega
  have hp : 0 < D*(y-x) := mul_pos hD hdiff
  have hAD : D < A := by
    by_contra hn
    have hle : A ≤ D-1 := by omega
    have hh := mul_le_mul_of_nonneg_right hle (le_of_lt hx)
    nlinarith
  have hle : D+1 ≤ A := by omega
  have hh := mul_le_mul_of_nonneg_right hle (le_of_lt hx)
  have hq := mul_le_mul_of_nonneg_right hQ (le_of_lt hdiff)
  constructor
  · exact hAD
  · nlinarith

/-- Real group budget: split the gaps into long-duration and short-gain events. -/
theorem real_group_budget (g : ℕ → ℕ) (h : ℕ → ℝ) (K : ℕ) (lam : ℝ)
    (hlam : 0 < lam) (hm : ∀ i, h i ≤ h (i+1))
    (hs : ∀ i, g i ≤ K → lam ≤ h (i+1)-h i) :
    ∀ n : ℕ, (n:ℝ) ≤ (totalLag g n : ℝ)/((K:ℝ)+1)+(h n-h 0)/lam := by
  have hd : 0 < (K:ℝ)+1 := by positivity
  intro n
  induction n with
  | zero => simp [totalLag]
  | succ n ih =>
    have hinc : 0 ≤ h (n+1)-h n := sub_nonneg.mpr (hm n)
    have hg : 0 ≤ (g n:ℝ)/((K:ℝ)+1) := by positivity
    have hh : 0 ≤ (h (n+1)-h n)/lam := div_nonneg hinc (le_of_lt hlam)
    have hstep : 1 ≤ (g n:ℝ)/((K:ℝ)+1)+(h (n+1)-h n)/lam := by
      by_cases hc : g n ≤ K
      · have hg' : 1 ≤ (h (n+1)-h n)/lam := (le_div_iff₀ hlam).2 (by simpa using hs n hc)
        linarith
      · have hc' : K+1 ≤ g n := by omega
        have hc'' : (K:ℝ)+1 ≤ (g n:ℝ) := by exact_mod_cast hc'
        have hg' : 1 ≤ (g n:ℝ)/((K:ℝ)+1) := (le_div_iff₀ hd).2 (by simpa using hc'')
        linarith
    simp only [totalLag, Nat.cast_add, Nat.cast_succ, add_div]
    rw [show h (n+1)-h 0 = (h n-h 0)+(h (n+1)-h n) by ring, add_div]
    linarith
#print axioms record_cardinality_certificate
#print axioms reverse_gap_record
#print axioms short_gap_quantum
#print axioms real_group_budget
end GFG.S7LMAHIJKLM
