import Mathlib
import GFG10PR7S7LMAHIJK

namespace GFG.S7LMAHIJKL

open GFG.S7LMAHIJK

/-- Epsilon formulation of zero lower normalized rate for a nonnegative sequence.
The affine constant is immaterial for the liminf and avoids division by n=0. -/
def AffineSmallAlong (f : ℕ → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ N : ℕ, ∃ n : ℕ,
    N ≤ n ∧ f n ≤ C + ε*(n : ℝ)

/-- The affine formulation is exactly the standard epsilon subsequence
definition of zero lower rate (for nonnegative sequences). -/
theorem affineSmallAlong_iff (f : ℕ → ℝ) :
    AffineSmallAlong f ↔
    ∀ ε : ℝ, 0 < ε → ∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ 0 < n ∧ f n ≤ ε*(n:ℝ) := by
  constructor
  · intro h ε hε N
    obtain ⟨C,hC⟩ := h (ε/2) (by positivity)
    obtain ⟨B,hB⟩ := exists_nat_gt (2*C/ε)
    obtain ⟨n,hn,hfn⟩ := hC (max N (max 1 B))
    have hN : N ≤ n := le_trans (le_max_left _ _) hn
    have hn1 : 1 ≤ n := le_trans (le_max_left 1 B) (le_trans (le_max_right N _) hn)
    have hBn : B ≤ n := le_trans (le_max_right 1 B) (le_trans (le_max_right N _) hn)
    have hBn' : (B:ℝ) ≤ (n:ℝ) := by exact_mod_cast hBn
    have hc : 2*C < (n:ℝ)*ε := by
      apply (div_lt_iff₀ hε).1
      exact lt_of_lt_of_le hB hBn'
    refine ⟨n,hN,by omega,?_⟩
    linarith
  · intro h ε hε
    refine ⟨0,?_⟩
    intro N
    obtain ⟨n,hn,_,hh⟩ := h ε hε N
    exact ⟨n,hn,by simpa using hh⟩

noncomputable def height (x : ℕ → ℕ) (n : ℕ) : ℝ :=
  Real.log (x n : ℝ)
noncomputable def envelope (x : ℕ → ℕ) (n : ℕ) : ℝ :=
  Real.log (tailMin x n : ℝ)

theorem envelope_pos (x : ℕ → ℕ) (hp : ∀ n, 0 < x n) (n : ℕ) :
    0 < tailMin x n := by
  obtain ⟨j,hj,he⟩ := tail_attained x n
  rw [he]
  exact hp j

theorem envelope_le (x : ℕ → ℕ) (hp : ∀ n, 0 < x n) (i j : ℕ)
    (hij : i ≤ j) : envelope x i ≤ height x j := by
  apply Real.log_le_log
  · exact_mod_cast envelope_pos x hp i
  · exact_mod_cast tail_le x i j hij

theorem envelope_step (x : ℕ → ℕ) (hp : ∀ n, 0 < x n) (G : ℝ)
    (hG : 0 ≤ G) (hg : ∀ n, height x (n+1) ≤ height x n + G)
    (n : ℕ) : envelope x (n+1) ≤ envelope x n + G := by
  obtain ⟨j,hj,he⟩ := tail_attained x n
  have he' : envelope x n = height x j := by simp [envelope,height,he]
  by_cases h : j=n
  · rw [h] at he'
    have h1 := envelope_le x hp (n+1) (n+1) (le_refl _)
    linarith [hg n]
  · have hj' : n+1 ≤ j := by omega
    have h1 := envelope_le x hp (n+1) j hj'
    linarith

theorem envelope_record_bound (x : ℕ → ℕ) (hp : ∀ n, 0 < x n)
    (G : ℝ) (hG : 0 ≤ G)
    (hg : ∀ n, height x (n+1) ≤ height x n + G) :
    ∀ n, envelope x n ≤ envelope x 0 + G*(recordCount x n : ℝ) := by
  intro n
  induction n with
  | zero => simp [recordCount,riseCount]
  | succ n ih =>
    by_cases hr : tailMin x n < tailMin x (n+1)
    · have hs := envelope_step x hp G hG hg n
      simp only [recordCount,riseCount,hr,if_true,Nat.cast_add,Nat.cast_one]
      change envelope x (n+1) ≤ envelope x 0 +
        G*((riseCount (tailMin x) n : ℝ)+1)
      change envelope x n ≤ envelope x 0+G*(riseCount (tailMin x) n : ℝ) at ih
      linarith
    · have hs : envelope x (n+1) ≤ envelope x n := by
        apply Real.log_le_log
        · exact_mod_cast envelope_pos x hp (n+1)
        · exact_mod_cast (Nat.le_of_not_gt hr)
      simp only [recordCount,riseCount,hr,if_false,Nat.add_zero]
      change envelope x n ≤ envelope x 0+G*(riseCount (tailMin x) n : ℝ) at ih
      linarith

/-- Direct logarithmic implication proved from the infinite suffix minimum. -/
theorem zero_record_rate_implies_zero_height_rate (x : ℕ → ℕ)
    (hp : ∀ n, 0 < x n) (G : ℝ) (hG : 0 ≤ G)
    (hg : ∀ n, height x (n+1) ≤ height x n + G)
    (hs : AffineSmallAlong (fun n => (recordCount x n : ℝ))) :
    AffineSmallAlong (height x) := by
  intro ε hε
  have hden : 0 < G+1 := by linarith
  obtain ⟨C,hC⟩ := hs (ε/(G+1)) (div_pos hε hden)
  refine ⟨envelope x 0 + G*C,?_⟩
  intro N
  obtain ⟨n,hn,hr⟩ := hC N
  obtain ⟨j,hj,he⟩ := tail_attained x n
  refine ⟨j,le_trans hn hj,?_⟩
  have he' : envelope x n = height x j := by simp [envelope,height,he]
  have hbound := envelope_record_bound x hp G hG hg n
  have hmul := mul_le_mul_of_nonneg_left hr hG
  have hcoef : G*(ε/(G+1)) ≤ ε := by
    rw [← mul_div_assoc]
    apply (div_le_iff₀ hden).2
    nlinarith
  have hnn : 0 ≤ (n : ℝ) := by positivity
  have hnj : (n:ℝ) ≤ (j:ℝ) := by exact_mod_cast hj
  have hc := mul_le_mul_of_nonneg_right hcoef hnn
  have hjc := mul_le_mul_of_nonneg_left hnj hε.le
  rw [he'] at hbound
  nlinarith

/-- Converse analytical transfer, using the quantitative bounded-gap tradeoff
proved in the paper. This assumption still needs catalogue-specific assembly. -/
theorem zero_height_rate_implies_zero_record_rate (x : ℕ → ℕ)
    (htrade : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 ≤ C ∧ ∀ n : ℕ,
      (recordCount x n : ℝ) ≤ ε*(n:ℝ)+C+C*height x n)
    (hs : AffineSmallAlong (height x)) :
    AffineSmallAlong (fun n => (recordCount x n : ℝ)) := by
  intro ε hε
  obtain ⟨C,hC,htrade'⟩ := htrade (ε/2) (by positivity)
  have hden : 0 < 2*(C+1) := by linarith
  obtain ⟨D,hD⟩ := hs (ε/(2*(C+1))) (div_pos hε hden)
  refine ⟨C+C*D,?_⟩
  intro N
  obtain ⟨n,hn,hheight⟩ := hD N
  refine ⟨n,hn,?_⟩
  have ht := htrade' n
  have hm := mul_le_mul_of_nonneg_left hheight hC
  have hc : C*(ε/(2*(C+1))) ≤ ε/2 := by
    rw [← mul_div_assoc]
    apply (div_le_iff₀ hden).2
    nlinarith
  have hnn : 0 ≤ (n:ℝ) := by positivity
  have hcn := mul_le_mul_of_nonneg_right hc hnn
  nlinarith

theorem density_height_equiv (x : ℕ → ℕ) (hp : ∀ n, 0 < x n)
    (G : ℝ) (hG : 0 ≤ G)
    (hg : ∀ n, height x (n+1) ≤ height x n + G)
    (htrade : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 ≤ C ∧ ∀ n : ℕ,
      (recordCount x n : ℝ) ≤ ε*(n:ℝ)+C+C*height x n) :
    AffineSmallAlong (fun n => (recordCount x n : ℝ)) ↔
      AffineSmallAlong (height x) :=
  ⟨zero_record_rate_implies_zero_height_rate x hp G hG hg,
   zero_height_rate_implies_zero_record_rate x htrade⟩

#print axioms affineSmallAlong_iff
#print axioms envelope_record_bound
#print axioms zero_record_rate_implies_zero_height_rate
#print axioms zero_height_rate_implies_zero_record_rate
#print axioms density_height_equiv
end GFG.S7LMAHIJKL
