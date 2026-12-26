
/-! RS-34: nonspherical optical Hamiltonian, focusing budgets,
frequency-localized normal forms, and waveform quotient reductions.
Real algebra, finite budgets, and norm inequalities only. No PDE or Bondi theorem. -/

theorem rs34_optical_discriminant (A B C b : ℝ)
    (hA : 0 ≤ A) (hB : b ≤ -B) (hb : 0 ≤ b)
    (hC : A*C ≤ b^2/2) : b^2/2 ≤ B^2-A*C := by
  have hs : b^2 ≤ B^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hB) (show 0 ≤ -B+b by linarith)]
  linarith

theorem rs34_optical_denominator (B s b : ℝ) (hb : 0 < b)
    (hB : b ≤ -B) (hs : 0 ≤ s) : 0 < -B+s := by linarith

theorem rs34_optical_root (A B C s : ℝ)
    (hs : s^2 = B^2-A*C) (hd : -B+s ≠ 0) :
    A*(C/(-B+s))^2+2*B*(C/(-B+s))+C=0 := by
  field_simp
  linear_combination C * hs

theorem rs34_optical_root_bound (B C s b : ℝ) (hb : 0 < b)
    (hB : b ≤ -B) (hs : 0 ≤ s) :
    |C/(-B+s)| ≤ |C|/b := by
  rw [abs_div, abs_of_pos (rs34_optical_denominator B s b hb hB hs)]
  exact div_le_div_of_nonneg_left (abs_nonneg C) hb (by linarith)

theorem rs34_optical_root_residual (A B C s p : ℝ)
    (hs : s^2 = B^2-A*C) (hp : p*(-B+s)=C)
    (hd : -B+s ≠ 0) :
    A*p+B = -s := by
  have h : (A*p+B+s)*(-B+s)=0 := by
    calc
      (A*p+B+s)*(-B+s) = A*(p*(-B+s))+s^2-B^2 := by ring
      _ = 0 := by rw [hp, hs]; ring
  exact (add_eq_zero_iff_eq_neg.mp ((mul_eq_zero.mp h).resolve_right hd))

theorem rs34_hamiltonian_homogeneous (C d k : ℝ)
    (hk : k ≠ 0) (hd : d ≠ 0) : (k^2*C)/(k*d)=k*(C/d) := by
  field_simp

theorem rs34_flow_injective {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (f : X → Y) (a : ℝ) (ha : 0 < a)
    (hf : ∀ x y, a*dist x y ≤ dist (f x) (f y)) : Function.Injective f := by
  intro x y hxy
  have h := hf x y
  rw [hxy, dist_self] at h
  by_contra hn
  have hp : 0 < a*dist x y := mul_pos ha (dist_pos.mpr hn)
  linarith

theorem rs34_singular_margin (x e : ℝ) (hx : 0 < x) (he : e < 1) :
    0 < (1-e)*x := mul_pos (by linarith) hx

theorem rs34_focusing_lower {E : Type*} [NormedAddCommGroup E]
    (x y : E) (a : ℝ) (h : ‖y-x‖ ≤ a*‖x‖) :
    (1-a)*‖x‖ ≤ ‖y‖ := by
  have ht := norm_add_le (x-y) y
  rw [sub_add_cancel, norm_sub_rev x y] at ht
  linarith

theorem rs34_focusing_upper {E : Type*} [NormedAddCommGroup E]
    (x y : E) (a : ℝ) (h : ‖y-x‖ ≤ a*‖x‖) :
    ‖y‖ ≤ (1+a)*‖x‖ := by
  have ht := norm_add_le (y-x) x
  rw [sub_add_cancel] at ht
  linarith

theorem rs34_jacobi_kernel (s v : ℝ) (hv : 0 ≤ v) (hs : 0 < s)
    (hvs : v ≤ s) : 0 ≤ 1-v/s ∧ 1-v/s ≤ 1 := by
  constructor
  · have hh : v/s ≤ 1 := (div_le_iff₀ hs).2 (by simpa using hvs)
    linarith
  · have hh : 0 ≤ v/s := div_nonneg hv hs.le
    linarith

theorem rs34_massive_phase_identity (Ep Eq k m dot : ℝ)
    (h : (Ep+Eq)^2-k^2=2*m^2+2*dot) :
    (Ep+Eq-k)*(Ep+Eq+k)=2*m^2+2*dot := by nlinarith

theorem rs34_massive_sum_gap (Ep Eq k m dot : ℝ)
    (h : (Ep+Eq)^2-k^2=2*m^2+2*dot)
    (hdot : m^2 ≤ dot) (hden : 0 < Ep+Eq+k) :
    4*m^2/(Ep+Eq+k) ≤ Ep+Eq-k := by
  apply (div_le_iff₀ hden).2
  nlinarith [rs34_massive_phase_identity Ep Eq k m dot h]

theorem rs34_massive_velocity_gap (E P m : ℝ) (hE : 0 < E)
    (hEP : 0 ≤ P) (h : E^2=P^2+m^2) :
    1-P/E=m^2/(E*(E+P)) := by
  have hden : E+P ≠ 0 := by linarith
  field_simp
  nlinarith

theorem rs34_difference_phase_gap (k E P d : ℝ)
    (hE : 0 < E) (hk : 0 ≤ k) (hd : |d| ≤ P/E*k) :
    (1-P/E)*k ≤ k-|d| := by linarith

theorem rs34_wave_triangle_defect (a b k c : ℝ)
    (h : k^2=a^2+b^2+2*a*b*c) :
    (a+b-k)*(a+b+k)=2*a*b*(1-c) := by nlinarith

theorem rs34_wave_difference_defect (a b k c : ℝ)
    (h : k^2=a^2+b^2-2*a*b*c) :
    (k-(a-b))*(k+(a-b))=2*a*b*(1-c) := by nlinarith

theorem rs34_null_symbol_quotient (a b k c : ℝ)
    (h : k^2=a^2+b^2+2*a*b*c) (hphase : a+b-k ≠ 0) :
    (a*b*(1-c))/(a+b-k)=(a+b+k)/2 := by
  apply (div_eq_iff hphase).2
  nlinarith [rs34_wave_triangle_defect a b k c h]

theorem rs34_normal_form_factor (φ B D : ℝ) (hφ : φ ≠ 0) :
    φ*(B/φ)+D/φ = B+D/φ := by field_simp

theorem rs34_normal_form_budget (B φ κ : ℝ) (hκ : 0 < κ)
    (hφ : κ ≤ |φ|) : |B/φ| ≤ |B|/κ := by
  rw [abs_div]
  exact div_le_div_of_nonneg_left (abs_nonneg B) hκ hφ

theorem rs34_cutoff_partition (full reg near : ℝ) (h : full=reg+near) :
    full-reg=near := by linarith

theorem rs34_quotient_orthogonal_gap (A B c : ℝ)
    (h : A*B=0) : A^2 ≤ (A-c*B)^2 := by
  nlinarith [sq_nonneg (c*B), show A*(c*B)=0 by rw [mul_left_comm, h, mul_zero]]

theorem rs34_projection_error_margin {E : Type*} [NormedAddCommGroup E]
    (x y : E) (a e : ℝ) (hx : a ≤ ‖x‖) (he : ‖x-y‖ ≤ e) :
    a-e ≤ ‖y‖ := by
  have ht := norm_add_le (x-y) y
  rw [sub_add_cancel] at ht
  linarith

#print axioms rs34_optical_discriminant
#print axioms rs34_optical_denominator
#print axioms rs34_optical_root
#print axioms rs34_optical_root_bound
#print axioms rs34_optical_root_residual
#print axioms rs34_hamiltonian_homogeneous
#print axioms rs34_flow_injective
#print axioms rs34_singular_margin
#print axioms rs34_focusing_lower
#print axioms rs34_focusing_upper
#print axioms rs34_jacobi_kernel
#print axioms rs34_massive_phase_identity
#print axioms rs34_massive_sum_gap
#print axioms rs34_massive_velocity_gap
#print axioms rs34_difference_phase_gap
#print axioms rs34_wave_triangle_defect
#print axioms rs34_wave_difference_defect
#print axioms rs34_null_symbol_quotient
#print axioms rs34_normal_form_factor
#print axioms rs34_normal_form_budget
#print axioms rs34_cutoff_partition
#print axioms rs34_quotient_orthogonal_gap
#print axioms rs34_projection_error_margin
