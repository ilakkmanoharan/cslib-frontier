
/-! RS-36 restricted scalar and norm inequalities.
No tensor calculus, global Einstein evolution, or Bondi news is formalized. -/
theorem rs36_potential_factor_nonneg (m g x : ℝ)
    (hm : 0 ≤ m) (hg : |g| ≤ m/6) :
    0 ≤ (m/2 + g*x/(1+x^2))*x^2 := by
  have hd : 0 < 1+x^2 := by positivity
  have hα : 2*|x| ≤ 1+x^2 := by
    nlinarith [sq_nonneg (|x|-1), sq_abs x]
  have hβ : |x|/(1+x^2) ≤ 1/2 := by
    apply (div_le_iff₀ hd).2
    linarith
  have hγ : |g| * (|x|/(1+x^2)) ≤ m/12 := by
    have h := mul_le_mul hg hβ (by positivity) (by positivity : 0 ≤ m/6)
    linarith
  have hδ : |g*x/(1+x^2)| ≤ m/12 := by
    rw [abs_div, abs_mul, abs_of_pos hd, mul_div_assoc]
    exact hγ
  have hl := (abs_le.mp hδ).1
  exact mul_nonneg (by linarith) (sq_nonneg x)

theorem rs36_weighted_young (a x y : ℝ) (ha : 0 < a) :
    2*x*y ≤ a*x^2 + y^2/a := by
  apply (le_of_sub_nonneg)
  have h : 0 ≤ (a*x-y)^2/a := by positivity
  have he : (a*x-y)^2/a = a*x^2 + y^2/a-2*x*y := by
    field_simp
    ring
  rw [he] at h
  linarith

theorem rs36_transport_budget (d p e f w : ℝ)
    (hd : 0 < d) (hp : d ≤ p) (he : 0 ≤ e)
    (h : w + 2*p*e ≤ d*e+f) :
    w+d*e ≤ f := by
  have hpe := mul_le_mul_of_nonneg_right hp he
  linarith

theorem rs36_weighted_flux_integrated (E0 E1 D I J : ℝ)
    (hE : 0 ≤ E1) (h : E1+D*I ≤ E0+J) :
    D*I ≤ E0+J := by linarith

theorem rs36_small_gain_first (X Y a b c d : ℝ)
    (hb : 0 ≤ b) (hgap : 0 < 1-b*d)
    (hX : X ≤ a+b*Y) (hY : Y ≤ c+d*X) :
    X ≤ (a+b*c)/(1-b*d) := by
  apply (le_div_iff₀ hgap).2
  have h := mul_le_mul_of_nonneg_left hY hb
  linarith

theorem rs36_small_gain_second (X Y a b c d : ℝ)
    (hd : 0 ≤ d) (hgap : 0 < 1-b*d)
    (hX : X ≤ a+b*Y) (hY : Y ≤ c+d*X) :
    Y ≤ (c+d*a)/(1-b*d) := by
  apply (le_div_iff₀ hgap).2
  have h := mul_le_mul_of_nonneg_left hX hd
  linarith

theorem rs36_inverse_margin {E : Type*} [NormedAddCommGroup E]
    (x y : E) (d : E → E) (q B : ℝ)
    (hq : q < 1) (hd : ‖d x-d y‖ ≤ q*‖x-y‖)
    (hB : ‖(x+d x)-(y+d y)‖ ≤ B) :
    ‖x-y‖ ≤ B/(1-q) := by
  apply (le_div_iff₀ (by linarith : 0 < 1-q)).2
  have h := rs35_angular_chord_lower x y (d x) (d y) q hd
  linarith [mul_comm (‖x-y‖) (1-q)]

theorem rs36_inverse_family_stability {E : Type*} [NormedAddCommGroup E]
    (x y : E) (d e : E → E) (q B : ℝ)
    (hq : q < 1) (hd : ‖d x-d y‖ ≤ q*‖x-y‖)
    (he : x+d x=y+e y) (hB : ‖e y-d y‖ ≤ B) :
    ‖x-y‖ ≤ B/(1-q) := by
  apply rs36_inverse_margin x y d q B hq hd
  have h : (x+d x)-(y+d y)=e y-d y := by rw [he]; abel
  rw [h]
  exact hB

theorem rs36_massive_product_gap (a b m Ep Eq : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hm : 0 ≤ m)
    (hp : 0 ≤ Ep) (hq : 0 ≤ Eq)
    (hEp : Ep^2=m^2+a^2) (hEq : Eq^2=m^2+b^2) :
    m^2+a*b ≤ Ep*Eq := by
  have h₁ : (Ep*Eq)^2-(m^2+a*b)^2 = m^2*(a-b)^2 := by
    calc
      _ = Ep^2*Eq^2-(m^2+a*b)^2 := by ring
      _ = _ := by rw [hEp,hEq]; ring
  have h₂ : 0 ≤ m^2+a*b := by positivity
  have h₃ : 0 ≤ Ep*Eq := mul_nonneg hp hq
  have h₄ : 0 ≤ m^2*(a-b)^2 := by positivity
  nlinarith

theorem rs36_massive_sum_gap (m Ep Eq Ek dot : ℝ)
    (h : Ep*Eq-dot ≥ m^2)
    (hshell : (Ep+Eq)^2-Ek^2=m^2+2*(Ep*Eq-dot))
    (hs : 0 < Ep+Eq+Ek) :
    3*m^2/(Ep+Eq+Ek) ≤ Ep+Eq-Ek := by
  apply (div_le_iff₀ hs).2
  nlinarith

theorem rs36_cauchy_cutoff {E : Type*} [NormedAddCommGroup E]
    (x y u v : E) (A B C : ℝ)
    (hx : ‖x-u‖ ≤ A) (hy : ‖y-v‖ ≤ C) (hm : ‖u-v‖ ≤ B) :
    ‖x-y‖ ≤ A+B+C := by
  have he : x-y = (x-u)+(u-v)+(v-y) := by abel
  rw [he]
  have h₁ := norm_add_le ((x-u)+(u-v)) (v-y)
  have h₂ := norm_add_le (x-u) (u-v)
  rw [norm_sub_rev v y] at h₁
  linarith

theorem rs36_newton_ball_bound (K ε M r : ℝ)
    (h : K*ε^2*M ≤ r) (h₁ : 0 ≤ K*ε^2*M) :
    0 ≤ r := le_trans h₁ h

theorem rs36_fixed_point_difference (D L B : ℝ)
    (hL : L < 1) (h : D ≤ L*D+B) :
    D ≤ B/(1-L) := by
  apply (le_div_iff₀ (by linarith : 0 < 1-L)).2
  linarith

theorem rs36_pow5_lipschitz_algebra (x y : ℝ) :
    x^5-y^5=(x-y)*(x^4+x^3*y+x^2*y^2+x*y^3+y^4) := by ring

theorem rs36_potential_cubic_remainder (m g e f : ℝ) :
    (m*e^2*f^2/2+g*e^3*f^3/(1+e^2*f^2)) -
      (m*e^2*f^2/2+g*e^3*f^3) =
      -g*e^5*f^5/(1+e^2*f^2) := by
  have hd : 0 < 1+e^2*f^2 := by positivity
  field_simp
  ring

theorem rs36_odd_mass_extraction (a b e r s : ℝ)
    (he : e ≠ 0) :
    ((a*e^2+b*e^3+r)-(a*(-e)^2+b*(-e)^3+s))/(2*e^3)
      = b+(r-s)/(2*e^3) := by
  field_simp
  ring

theorem rs36_nonzero_coefficient_bound (b q E : ℝ)
    (h : |q-b| ≤ E) (hE : E < |b|) : q ≠ 0 := by
  intro hz
  rw [hz,zero_sub,abs_neg] at h
  linarith

theorem rs36_mass_coefficient_positive (g I : ℝ)
    (hg : 0 < g) (hI : 0 < I) : 0 < g*I := mul_pos hg hI

#print axioms rs36_potential_factor_nonneg
#print axioms rs36_weighted_young
#print axioms rs36_transport_budget
#print axioms rs36_weighted_flux_integrated
#print axioms rs36_small_gain_first
#print axioms rs36_small_gain_second
#print axioms rs36_inverse_margin
#print axioms rs36_inverse_family_stability
#print axioms rs36_massive_product_gap
#print axioms rs36_massive_sum_gap
#print axioms rs36_cauchy_cutoff
#print axioms rs36_newton_ball_bound
#print axioms rs36_fixed_point_difference
#print axioms rs36_pow5_lipschitz_algebra
#print axioms rs36_potential_cubic_remainder
#print axioms rs36_odd_mass_extraction
#print axioms rs36_nonzero_coefficient_bound
#print axioms rs36_mass_coefficient_positive

theorem rs36_selected_pair_denominator (m a e : ℝ)
    (he : e ≠ 0) (hs : e^2=m^2+a^2) :
    2*e*((4*e^2+m^2)/(4*e))-m^2=3*m^2/2+2*a^2 := by
  field_simp
  nlinarith

theorem rs36_selected_cubic_sum (g a D : ℝ) :
    (-12*g*a^2/D)+(-12*g*a^2/D)+0 = -24*g*a^2/D := by
  ring

theorem rs36_selected_cubic_nonzero (m a g : ℝ)
    (hm : 0 < m) (ha : a ≠ 0) (hg : g ≠ 0) :
    -24*g*a^2/(3*m^2/2+2*a^2) ≠ 0 := by
  apply div_ne_zero
  · exact mul_ne_zero (mul_ne_zero (by norm_num) hg) (pow_ne_zero _ ha)
  · positivity

theorem rs36_selected_cubic_rational (g : ℝ) :
    -24*g*(3/4 : ℝ)^2/(3*(1 : ℝ)^2/2+2*(3/4 : ℝ)^2) = -36*g/7 := by
  ring

#print axioms rs36_selected_pair_denominator
#print axioms rs36_selected_cubic_sum
#print axioms rs36_selected_cubic_nonzero
#print axioms rs36_selected_cubic_rational
