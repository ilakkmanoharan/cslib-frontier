import Mathlib

namespace SpacetimeResearch

/-!
RS-40: restricted scalar reductions for exact initial-data support gaps,
outgoing observation kernels, optical budgets, and signed diagonal tails.
Continuum analytic arguments are separate; candidate certificates pending actual Lean checking.
-/

theorem rs40_gap_dilate (n δ c : ℝ) (hn : 0 ≤ n) (hd : 0 ≤ δ)
    (h : n * δ < c) (x : ℝ) (hx : c ≤ |x|) (y : ℝ) (hy : |y| ≤ n * δ) :
    x + y ≠ 0 := by
  intro hz
  have hxy : x = -y := by linarith
  rw [hxy, abs_neg] at hx
  linarith

theorem rs40_signed_initial_odd_polynomial (e a b c d f g : ℝ) :
    (1+e^2*a+e^3*b+e^4*c+e^5*d+e^6*f+e^7*g) -
      (1+(-e)^2*a+(-e)^3*b+(-e)^4*c+(-e)^5*d+(-e)^6*f+(-e)^7*g) =
      2*(e^3*b+e^5*d+e^7*g) := by ring

theorem rs40_fourth_power_factor (a b : ℝ) :
    a^4 - b^4 = (a-b)*(a+b)*(a^2+b^2) := by ring

theorem rs40_optical_focusing_potential (shear flux c : ℝ) (hc : 0 ≤ c) :
    0 ≤ shear^2/2+c*flux^2 := by positivity

theorem rs40_optical_area_envelope (r a b j : ℝ)
    (hr : 0 ≤ r) (hb : 0 ≤ b) (hj : 0 ≤ j) (h : j ≤ b*r)
    (ha : a = r-j) : (1-b)*r ≤ a ∧ a ≤ r := by
  constructor <;> linarith

theorem rs40_optical_area_positive (r a b : ℝ) (hr : 0 < r) (hb : b < 1)
    (h : (1-b)*r ≤ a) : 0 < a := by
  exact lt_of_lt_of_le (mul_pos (by linarith) hr) h

theorem rs40_optical_derivative_envelope (a' b j : ℝ)
    (hj : 0 ≤ j) (h : j ≤ b) (ha : a' = 1-j) :
    1-b ≤ a' ∧ a' ≤ 1 := by constructor <;> linarith

theorem rs40_optical_signed_volterra (z b D : ℝ) (hb : b < 1)
    (h : z ≤ b*z + D) : z ≤ D/(1-b) := by
  apply (le_div_iff₀ (by linarith : 0 < 1-b)).2
  nlinarith

theorem rs40_signed_scalar_square_exact (e f h : ℝ) :
    (e*f+e^2*h)^2-(-e*f+e^2*h)^2 = 4*e^3*f*h := by ring

theorem rs40_focusing_square_difference_bound (x y : ℝ) :
    |x^2-y^2| ≤ (|x|+|y|)*|x-y| := by
  have h : x^2-y^2 = (x+y)*(x-y) := by ring
  rw [h, abs_mul]
  exact mul_le_mul_of_nonneg_right (abs_add_le x y) (abs_nonneg _)

theorem rs40_angular_incoming_factor (z : ℝ) (hz : z = -1) : 1+z = 0 := by
  linarith

theorem rs40_angular_outgoing_factor (z : ℝ) (hz : z = 1) : 1+z = 2 := by
  linarith

theorem rs40_tail_exponent_rescale (k h p d s ν : ℝ)
    (hs : s*(p+d) = k+h) (hν : ν = s*d-h) :
    k-s*p = ν ∧ s*d = ν+h := by constructor <;> nlinarith

theorem rs40_signed_window_balanced (k h p d : ℝ)
    (hk : 0 < k) (hh : 0 ≤ h) (hp : 0 ≤ p) (hd : 0 < d)
    (hm : h*p < k*d) :
    ∃ s ν : ℝ, 0 < s ∧ 0 < ν ∧ k-s*p = ν ∧ s*d-h = ν := by
  have hpd : 0 < p+d := by linarith
  let s := (k+h)/(p+d)
  let ν := (k*d-h*p)/(p+d)
  have hs : 0 < s := div_pos (by linarith) hpd
  have hν : 0 < ν := div_pos (by linarith) hpd
  have hs' : s*(p+d) = k+h := by
    dsimp [s]
    field_simp
  have hν' : ν*(p+d) = k*d-h*p := by
    dsimp [ν]
    field_simp
  have he : (s*d-h-ν)*(p+d)=0 := by
    calc
      (s*d-h-ν)*(p+d) = d*(s*(p+d))-h*(p+d)-ν*(p+d) := by ring
      _ = 0 := by rw [hs',hν']; ring
  have hzero : s*d-h-ν = 0 := (mul_eq_zero.mp he).resolve_right (ne_of_gt hpd)
  refine ⟨s,ν,hs,hν,?_,by linarith⟩
  nlinarith [hs',hzero]

theorem rs40_signed_window_obstruction (k h p d s : ℝ)
    (hp : 0 < p) (hd : 0 < d) (h1 : h < s*d) (h2 : s*p < k) :
    h*p < k*d := by
  have ha := mul_lt_mul_of_pos_right h1 hp
  have hb := mul_lt_mul_of_pos_right h2 hd
  nlinarith only [ha,hb]

theorem rs40_full_cubic_signed_no_power_obstruction (k p d : ℝ)
    (hk : 0 < k) (hp : 0 ≤ p) (hd : 0 < d) :
    ∃ s ν : ℝ, 0 < s ∧ 0 < ν ∧ k-s*p = ν ∧ s*d = ν := by
  obtain ⟨s,ν,hs,hν,ha,hb⟩ :=
    rs40_signed_window_balanced k 0 p d hk (le_refl 0) hp hd (by positivity)
  refine ⟨s,ν,hs,hν,ha,?_⟩
  simpa using hb

theorem rs40_signed_taylor_cubic_bound (e C rp rm : ℝ)
    (he : 0 < e) (hp : |rp| ≤ C*e^3/6) (hm : |rm| ≤ C*e^3/6) :
    |rp-rm| ≤ C*e^3/3 := by
  have ht : |rp-rm| ≤ |rp|+|rm| := by
    simpa [sub_eq_add_neg, abs_neg] using abs_add_le rp (-rm)
  linarith

theorem rs40_signed_tail_normalization (e D h : ℝ)
    (he : e ≠ 0) : (2*D*e^3*h)/(2*e^3) = D*h := by
  field_simp

theorem rs40_tested_persistence (b x δ : ℝ)
    (h : |x-b| ≤ δ) (hm : δ < |b|) : x ≠ 0 := by
  intro hz
  rw [hz, zero_sub, abs_neg] at h
  linarith

theorem rs40_tested_at_least_one (a b : ℝ) (h : a-b ≠ 0) :
    a ≠ 0 ∨ b ≠ 0 := by
  by_contra hn
  push_neg at hn
  apply h
  rw [hn.1,hn.2,sub_zero]

#print axioms rs40_gap_dilate
#print axioms rs40_signed_initial_odd_polynomial
#print axioms rs40_fourth_power_factor
#print axioms rs40_optical_focusing_potential
#print axioms rs40_optical_area_envelope
#print axioms rs40_optical_area_positive
#print axioms rs40_optical_derivative_envelope
#print axioms rs40_optical_signed_volterra
#print axioms rs40_signed_scalar_square_exact
#print axioms rs40_focusing_square_difference_bound
#print axioms rs40_angular_incoming_factor
#print axioms rs40_angular_outgoing_factor
#print axioms rs40_tail_exponent_rescale
#print axioms rs40_signed_window_balanced
#print axioms rs40_signed_window_obstruction
#print axioms rs40_full_cubic_signed_no_power_obstruction
#print axioms rs40_signed_taylor_cubic_bound
#print axioms rs40_signed_tail_normalization
#print axioms rs40_tested_persistence
#print axioms rs40_tested_at_least_one

end SpacetimeResearch
