
/-! RS-37: exact algebraic certificates for the retarded wave reduction.
The continuum PDE, constraints, coarea argument and Bondi map are not formalized here. -/

theorem rs37_packet_mass_shell :
    (5/4 : ℝ)^2 = 1+(3/4)^2 ∧
    (29/20 : ℝ)^2 = 1+(21/20)^2 ∧
    2*(5/4 : ℝ)-29/20=21/20 := by norm_num

theorem rs37_mixed_denominator :
    (1 : ℝ)+(3/4)^2+(21/20)^2-(5/4-29/20)^2=21/8 := by norm_num

theorem rs37_equal_pair_denominator :
    (1 : ℝ)-(2*(5/4))^2 = -21/4 := by norm_num

theorem rs37_signed_pair_gap (m A : ℝ) (hm : 0 < m) (h : A ≤ 0) :
    m^2 ≤ m^2-A := by linarith

theorem rs37_same_sign_pair_gap (m A : ℝ) (h : 4*m^2 ≤ A) :
    m^2-A ≤ -3*m^2 := by linarith

theorem rs37_mixed_frequency_unique (x y z : ℤ)
    (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1)
    (hz : z = 1 ∨ z = -1) (h : 25*x+25*y+29*z=21) :
    x=1 ∧ y=1 ∧ z= -1 := by
  rcases hx with hx|hx <;> rcases hy with hy|hy <;>
    rcases hz with hz|hz <;> omega

theorem rs37_mixed_negative_frequency_unique (x y z : ℤ)
    (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1)
    (hz : z = 1 ∨ z = -1) (h : 25*x+25*y+29*z= -21) :
    x= -1 ∧ y= -1 ∧ z=1 := by
  rcases hx with hx|hx <;> rcases hy with hy|hy <;>
    rcases hz with hz|hz <;> omega

theorem rs37_axial_frequency_excluded (x y z : ℤ)
    (hx : x = 1 ∨ x = -1) (hy : y = 1 ∨ y = -1)
    (hz : z = 1 ∨ z = -1) :
    29*(x+y+z) ≠ 21 ∧ 29*(x+y+z) ≠ -21 := by omega

theorem rs37_packet_transversality :
    (0 : ℝ) - (21/20)/(29/20) = -21/29 := by norm_num

theorem rs37_packet_transversality_nonzero :
    (-21/29 : ℝ) ≠ 0 := by norm_num

theorem rs37_full_center_coefficient (g : ℝ) :
    -12*g*(3/4 : ℝ)^2/(21/8) +
    -12*g*(3/4 : ℝ)^2/(21/8)+0 = -36*g/7 := by ring

theorem rs37_center_sign (g : ℝ) (hg : 0 < g) :
    -36*g/7 < 0 := by linarith

theorem rs37_sign_margin (g c : ℝ) (hg : 0 < g)
    (h : |c-(-36*g/7)| ≤ 18*g/7) : c < 0 := by
  have h' := le_trans (le_abs_self (c-(-36*g/7))) h
  linarith

theorem rs37_abel_kernel_nonneg (η d : ℝ) (hη : 0 < η) :
    0 ≤ η/(η^2+d^2) := by positivity

theorem rs37_abel_kernel_gap (η d : ℝ) (hη : 0 < η) (hd : d ≠ 0) :
    η/(η^2+d^2) ≤ η/d^2 := by
  have h₁ : 0 < d^2 := sq_pos_of_ne_zero hd
  have h₂ : 0 < η^2+d^2 := by positivity
  apply (div_le_div_iff₀ h₂ h₁).2
  nlinarith [sq_nonneg η, mul_nonneg hη.le (sq_nonneg η)]

theorem rs37_abel_kernel_peak (η : ℝ) (hη : η ≠ 0) :
    η/(η^2+0^2)=1/η := by field_simp <;> ring

theorem rs37_sign_preserving_weight (c w : ℝ)
    (hc : c < 0) (hw : 0 < w) : c*w < 0 := mul_neg_of_neg_of_pos hc hw

theorem rs37_tail_triangle (a b c : ℝ)
    (h₁ : |a-b| ≤ c) (h₂ : |b| ≤ c) : |a| ≤ 2*c := by
  have ht := abs_add_le (a-b) b
  have he : a-b+b=a := by ring
  rw [he] at ht
  linarith

theorem rs37_transfer_nonzero (v n δ : ℝ)
    (h : |n-v| ≤ δ) (hδ : δ < |v|) : n ≠ 0 := by
  intro hz
  rw [hz, zero_sub, abs_neg] at h
  linarith

theorem rs37_perturbative_order_separation (a b : ℝ) :
    (a^2*b)^2 = a^4*b^2 := by ring

#print axioms rs37_packet_mass_shell
#print axioms rs37_mixed_denominator
#print axioms rs37_equal_pair_denominator
#print axioms rs37_signed_pair_gap
#print axioms rs37_same_sign_pair_gap
#print axioms rs37_mixed_frequency_unique
#print axioms rs37_mixed_negative_frequency_unique
#print axioms rs37_axial_frequency_excluded
#print axioms rs37_packet_transversality
#print axioms rs37_packet_transversality_nonzero
#print axioms rs37_full_center_coefficient
#print axioms rs37_center_sign
#print axioms rs37_sign_margin
#print axioms rs37_abel_kernel_nonneg
#print axioms rs37_abel_kernel_gap
#print axioms rs37_abel_kernel_peak
#print axioms rs37_sign_preserving_weight
#print axioms rs37_tail_triangle
#print axioms rs37_transfer_nonzero
#print axioms rs37_perturbative_order_separation
