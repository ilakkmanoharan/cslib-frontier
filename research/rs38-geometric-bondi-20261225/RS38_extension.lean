
/-! RS-38: norm and algebra certificates for third-order radiation transfer.
These are abstract estimates, not a formalization of the Bondi geometry or PDE. -/

theorem rs38_quadrature_identity (a b c d : ℝ) :
    (a+d)^2+(b-c)^2+(a-d)^2+(b+c)^2 =
      2*(a^2+b^2+c^2+d^2) := by ring

theorem rs38_quadrature_nonzero (a b c d : ℝ)
    (h : 0 < a^2+b^2+c^2+d^2) :
    0 < (a+d)^2+(b-c)^2+(a-d)^2+(b+c)^2 := by
  rw [rs38_quadrature_identity]
  linarith

theorem rs38_velocity_detected (a b c d : ℝ)
    (h : c ≠ 0 ∨ d ≠ 0) :
    0 < (a+d)^2+(b-c)^2+(a-d)^2+(b+c)^2 := by
  apply rs38_quadrature_nonzero
  rcases h with h|h
  · have hc := sq_pos_of_ne_zero h
    nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg d]
  · have hd := sq_pos_of_ne_zero h
    nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c]

theorem rs38_shift_phase_energy (x y c s : ℝ) (h : c^2+s^2=1) :
    (c*x-s*y)^2+(s*x+c*y)^2=x^2+y^2 := by
  calc
    _ = (c^2+s^2)*(x^2+y^2) := by ring
    _ = _ := by rw [h, one_mul]

theorem rs38_frame_order (e a b c : ℝ) :
    (1+e^2*a)*(e^2*b+e^3*c) -
    (e^2*b+e^3*c) = e^4*(a*b+e*a*c) := by ring

theorem rs38_first_order_mixing (e a b c : ℝ) :
    (1+e*a)*(e^2*b+e^3*c) =
    e^2*b+e^3*(c+a*b)+e^4*a*c := by ring

theorem rs38_frame_odd_quotient (e a b c : ℝ) (he : e ≠ 0) :
    ((1+e^2*a)*(e^2*b+e^3*c) -
      (1+(-e)^2*a)*((-e)^2*b+(-e)^3*c))/(2*e^3)
      = c+e^2*a*c := by
  field_simp
  <;> ring

theorem rs38_odd_remainder (e a b r s : ℝ) (he : e ≠ 0) :
    ((e^2*a+e^3*b+r)-((-e)^2*a+(-e)^3*b+s))/(2*e^3)
      = b+(r-s)/(2*e^3) := by
  field_simp
  <;> ring

theorem rs38_odd_extraction_error (e C r s : ℝ)
    (he : 0 < e) (hC : 0 ≤ C)
    (hr : |r| ≤ C*e^4) (hs : |s| ≤ C*e^4) :
    |(r-s)/(2*e^3)| ≤ C*e := by
  have hd : 0 < 2*e^3 := by positivity
  rw [abs_div, abs_of_pos hd]
  apply (div_le_iff₀ hd).2
  have ht : |r-s| ≤ |r|+|s| := by
    simpa [sub_eq_add_neg, abs_neg] using abs_add_le r (-s)
  calc
    |r-s| ≤ |r|+|s| := ht
    _ ≤ 2*(C*e^4) := by linarith
    _ = C*e*(2*e^3) := by ring

theorem rs38_norm_persistence {E : Type*} [NormedAddCommGroup E]
    (a b : E) (δ : ℝ)
    (h : ‖a-b‖ ≤ δ) (hδ : δ < ‖b‖) :
    a ≠ 0 := by
  intro hz
  rw [hz, zero_sub, norm_neg] at h
  linarith

theorem rs38_norm_margin {E : Type*} [NormedAddCommGroup E]
    (a b : E) (δ : ℝ) (h : ‖a-b‖ ≤ δ) :
    ‖b‖-δ ≤ ‖a‖ := by
  have he : b = a + -(a-b) := by abel
  have hn := norm_add_le a (-(a-b))
  rw [norm_neg, ← he] at hn
  linarith

theorem rs38_pair_nonzero_bound {E : Type*} [NormedAddCommGroup E]
    (a b : E) (δ : ℝ) (h : ‖a‖+‖b‖ ≤ δ) (hδ : δ < 0) : False := by
  linarith [norm_nonneg a, norm_nonneg b]

theorem rs38_retiming_inverse (e a u : ℝ) :
    (u+e^2*a)-e^2*a=u := by ring

theorem rs38_retiming_model (u e a b c : ℝ) :
    e^2*b*(u+e^2*a)+e^3*c*(u+e^2*a) -
      (e^2*b*u+e^3*c*u) = e^4*(b*a+e*c*a) := by ring

theorem rs38_energy_even_extraction (e a b : ℝ) :
    (e^2*a+e^3*b)^2+((-e)^2*a+(-e)^3*b)^2 =
      2*(e^4*a^2+e^6*b^2) := by ring

theorem rs38_energy_odd_interference (e a b : ℝ) :
    (e^2*a+e^3*b)^2-((-e)^2*a+(-e)^3*b)^2 =
      4*e^5*a*b := by ring

theorem rs38_energy_sign_blind (a : ℝ) : (-a)^2=a^2 := by ring

theorem rs38_tail_margin (v q b d : ℝ)
    (h : |q-v| ≤ b+d) (hgap : b+d < |v|) : q ≠ 0 := by
  intro hz
  rw [hz, zero_sub, abs_neg] at h
  linarith

theorem rs38_quadrature_lower_bound (a b c d : ℝ) :
    2*(c^2+d^2) ≤ (a+d)^2+(b-c)^2+(a-d)^2+(b+c)^2 := by
  rw [rs38_quadrature_identity]
  nlinarith [sq_nonneg a, sq_nonneg b]

theorem rs38_error_budget_sum (a b c d L : ℝ)
    (ha : a ≤ L/4) (hb : b ≤ L/4) (hc : c ≤ L/4) (hd : d ≤ L/4) :
    a+b+c+d ≤ L := by linarith

theorem rs38_radial_subtraction (r M : ℝ)
    (hr : r ≠ 0) (hd : r-2*M ≠ 0) :
    r/(r-2*M)-1-2*M/r = 4*M^2/(r*(r-2*M)) := by
  field_simp
  <;> ring

theorem rs38_radial_nonneg (r M : ℝ) (hr : 0 < r)
    (hm : 2*M ≤ r/2) : 0 ≤ 4*M^2/(r*(r-2*M)) := by
  have h : 0 < r-2*M := by linarith
  positivity

theorem rs38_radial_upper (r M : ℝ) (hr : 0 < r)
    (hm : 2*M ≤ r/2) : 4*M^2/(r*(r-2*M)) ≤ 8*M^2/r^2 := by
  have hd : 0 < r*(r-2*M) := mul_pos hr (by linarith)
  have hr2 : 0 < r^2 := by positivity
  apply (div_le_div_iff₀ hd hr2).2
  have h : 0 ≤ (r*M^2)*(r-4*M) :=
    mul_nonneg (by positivity) (by linarith)
  nlinarith only [h]

#print axioms rs38_quadrature_identity
#print axioms rs38_quadrature_nonzero
#print axioms rs38_velocity_detected
#print axioms rs38_shift_phase_energy
#print axioms rs38_frame_order
#print axioms rs38_first_order_mixing
#print axioms rs38_frame_odd_quotient
#print axioms rs38_odd_remainder
#print axioms rs38_odd_extraction_error
#print axioms rs38_norm_persistence
#print axioms rs38_norm_margin
#print axioms rs38_pair_nonzero_bound
#print axioms rs38_retiming_inverse
#print axioms rs38_retiming_model
#print axioms rs38_energy_even_extraction
#print axioms rs38_energy_odd_interference
#print axioms rs38_energy_sign_blind
#print axioms rs38_tail_margin
#print axioms rs38_quadrature_lower_bound
#print axioms rs38_error_budget_sum
#print axioms rs38_radial_subtraction
#print axioms rs38_radial_nonneg
#print axioms rs38_radial_upper
