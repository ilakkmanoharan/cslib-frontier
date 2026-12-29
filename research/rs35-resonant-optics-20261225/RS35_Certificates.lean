import Mathlib

namespace SpacetimeResearch

/-! RS-35: trace, differentiated budget, soft-frequency algebra,
renormalized tails, and cubic radiation obstructions.
These are restricted reductions, not formalized Einstein evolution. -/

theorem rs35_null_contraction (c x potential gkk : ℝ)
    (hg : gkk = 0) :
    c * (x^2 + potential*gkk) = c*x^2 := by rw [hg]; ring

theorem rs35_null_contraction_nonneg (c x : ℝ) (hc : 0 ≤ c) :
    0 ≤ c*x^2 := mul_nonneg hc (sq_nonneg x)

theorem rs35_trace_screen_split (t a b : ℝ) (h : a+b=t) :
    (a-t/2)+(b-t/2)=0 := by linarith

theorem rs35_ricci_weighted_product (s x y : ℝ) (hs : 0 ≤ s) :
    s * |x*y| ≤ (s*x^2+s*y^2)/2 := by
  rw [abs_mul]
  have h := sq_nonneg (|x|-|y|)
  have hx : |x|^2=x^2 := sq_abs x
  have hy : |y|^2=y^2 := sq_abs y
  have hxy : 2 * |x| * |y| ≤ x^2+y^2 := by nlinarith
  have hh := mul_le_mul_of_nonneg_left hxy hs
  nlinarith

theorem rs35_screen_margin (K W R : ℝ) (h : K ≤ W+R)
    (hsmall : W+R < 1) : K < 1 := lt_of_le_of_lt h hsmall

theorem rs35_angular_chord_lower {E : Type*} [NormedAddCommGroup E]
    (x y dx dy : E) (q : ℝ)
    (h : ‖dx-dy‖ ≤ q*‖x-y‖) :
    (1-q)*‖x-y‖ ≤ ‖(x+dx)-(y+dy)‖ := by
  have he : ((x+dx)-(y+dy))-(dx-dy)=x-y := by abel
  have ht := norm_sub_le ((x+dx)-(y+dy)) (dx-dy)
  rw [he] at ht
  linarith

theorem rs35_angular_chord_upper {E : Type*} [NormedAddCommGroup E]
    (x y dx dy : E) (q : ℝ)
    (h : ‖dx-dy‖ ≤ q*‖x-y‖) :
    ‖(x+dx)-(y+dy)‖ ≤ (1+q)*‖x-y‖ := by
  have he : (x+dx)-(y+dy)=(x-y)+(dx-dy) := by abel
  rw [he]
  linarith [norm_add_le (x-y) (dx-dy)]

theorem rs35_angular_injective {E : Type*} [NormedAddCommGroup E]
    (x y : E) (d : E → E) (q : ℝ) (hq : q < 1)
    (h : ‖d x-d y‖ ≤ q*‖x-y‖)
    (he : x+d x=y+d y) : x=y := by
  have ht := rs35_angular_chord_lower x y (d x) (d y) q h
  rw [he, sub_self, norm_zero] at ht
  by_contra hn
  have hp : 0 < ‖x-y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hn)
  have hh := mul_pos (sub_pos.mpr hq) hp
  linarith

theorem rs35_soft_weight_identity (r : ℝ) (hr : r ≠ 0) :
    r^2*(1/r)^2=1 := by field_simp

theorem rs35_soft_gap_weight (m E P k phi : ℝ)
    (hm : 0 < m) (hE : 0 < E) (hEP : 0 < E+P) (hk : 0 < k)
    (hgap : m^2*k/(E*(E+P)) ≤ |phi|) :
    k ≤ (E*(E+P)/m^2)*|phi| := by
  have hd : 0 < E*(E+P) := mul_pos hE hEP
  have hm2 : 0 < m^2 := sq_pos_of_pos hm
  have h := (div_le_iff₀ hd).mp hgap
  have he : k ≤ |phi| * (E*(E+P)/m^2) := by
    rw [← mul_div_assoc]
    apply (le_div_iff₀ hm2).2
    nlinarith
  simpa [mul_comm] using he

theorem rs35_inverse_gap_product (k phi C b : ℝ)
    (hk : 0 < k) (hp : 0 < |phi|) (hC : 0 ≤ C)
    (h : k ≤ C * |phi|) :
    |b/phi| ≤ C * |b|/k := by
  rw [abs_div]
  apply (div_le_div_iff₀ hp hk).2
  have hh := mul_le_mul_of_nonneg_left h (abs_nonneg b)
  nlinarith

theorem rs35_weighted_loss (a b P : ℝ) (hP : 1 ≤ P)
    (ha : 0 ≤ a) (hb : 0 ≤ b) :
    a*b ≤ (P^2*a)*(P^2*b) := by
  have hP2 : 1 ≤ P^2 := by nlinarith
  have h1 : a ≤ P^2*a := by nlinarith
  have h2 : b ≤ P^2*b := by nlinarith
  exact mul_le_mul h1 h2 hb (by positivity)

theorem rs35_renormalized_residual (v u L w : ℝ) (h : v=u^2*L+w) :
    v-u^2*L=w := by linarith

theorem rs35_renormalized_difference (v₁ v₂ u₁ u₂ L w₁ w₂ : ℝ)
    (h₁ : v₁=u₁^2*L+w₁) (h₂ : v₂=u₂^2*L+w₂) :
    (v₁-v₂)-(u₁^2-u₂^2)*L=w₁-w₂ := by rw [h₁,h₂]; ring

theorem rs35_log_growth_obstruction (u L M : ℝ)
    (hu : u ≠ 0) (hL : M/u^2 < L) : M < u^2*L := by
  have h := (div_lt_iff₀ (sq_pos_of_ne_zero hu)).mp hL
  simpa [mul_comm] using h

theorem rs35_cubic_shell_energy (e m : ℝ) (he : e ≠ 0) :
    ((4*e^2+m^2)/(4*e))^2-((4*e^2-m^2)/(4*e))^2=m^2 := by
  field_simp
  ring

theorem rs35_cubic_shell_resonance (e m : ℝ) (he : e ≠ 0) :
    2*e-(4*e^2+m^2)/(4*e)-(4*e^2-m^2)/(4*e)=0 := by
  field_simp
  ring

theorem rs35_cubic_shell_transversal (r E : ℝ) (hr : 0 ≤ r) (hE : 0 < E) :
    1 ≤ 1+r/E := by linarith [div_nonneg hr hE.le]

theorem rs35_rotation_invariant_tracefree (a b c : ℝ)
    (htrace : a+b=0) (hrot : a=b) (hoff : c = -c) :
    a=0 ∧ b=0 ∧ c=0 := by
  constructor
  · linarith
  constructor <;> linarith

theorem rs35_even_response_odd_zero (f : ℝ → ℝ) (e : ℝ)
    (heven : f (-e)=f e) : f e-f (-e)=0 := by rw [heven,sub_self]

theorem rs35_matched_model_zero_gap (x y : ℝ) (h : x=y) :
    |x-y|=0 := by rw [h,sub_self,abs_zero]

#print axioms rs35_null_contraction
#print axioms rs35_null_contraction_nonneg
#print axioms rs35_trace_screen_split
#print axioms rs35_ricci_weighted_product
#print axioms rs35_screen_margin
#print axioms rs35_angular_chord_lower
#print axioms rs35_angular_chord_upper
#print axioms rs35_angular_injective
#print axioms rs35_soft_weight_identity
#print axioms rs35_soft_gap_weight
#print axioms rs35_inverse_gap_product
#print axioms rs35_weighted_loss
#print axioms rs35_renormalized_residual
#print axioms rs35_renormalized_difference
#print axioms rs35_log_growth_obstruction
#print axioms rs35_cubic_shell_energy
#print axioms rs35_cubic_shell_resonance
#print axioms rs35_cubic_shell_transversal
#print axioms rs35_rotation_invariant_tracefree
#print axioms rs35_even_response_odd_zero
#print axioms rs35_matched_model_zero_gap

end SpacetimeResearch
