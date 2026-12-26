
/-! RS-39: finite support, mass matching, Jacobi budgets and diagonal extraction.
These are restricted arithmetic and abstract estimates, not the continuum PDE. -/

theorem rs39_odd_packet_counts (a b c d j : ℕ)
    (h : a+b+c+d = 2*j+1) : a ≠ b ∨ c ≠ d := by
  by_contra hbad
  push_neg at hbad
  omega

theorem rs39_packet_center_nonzero (a b c d j : ℕ)
    (h : a+b+c+d = 2*j+1) :
    (a : ℤ)-b ≠ 0 ∨ (c : ℤ)-d ≠ 0 := by
  by_contra hbad
  push_neg at hbad
  omega

theorem rs39_nonzero_integer_abs (z : ℤ) (h : z ≠ 0) :
    1 ≤ |z| := by
  rcases lt_or_gt_of_ne h with hz|hz
  · rw [abs_of_nonpos (le_of_lt hz)]
    omega
  · rw [abs_of_nonneg (le_of_lt hz)]
    omega

theorem rs39_center_gap (x z : ℝ)
    (h : 1 ≤ |x| ∨ 1 ≤ |z|) :
    (3/4 : ℝ)^2 ≤ (3/4*x)^2+(21/20*z)^2 := by
  rcases h with hx|hz
  · rcases le_or_gt 0 x with hnon|hneg
    · rw [abs_of_nonneg hnon] at hx
      have hprod : 0 ≤ (x-1)*(x+1) := mul_nonneg (by linarith) (by linarith)
      nlinarith [sq_nonneg z]
    · rw [abs_of_neg hneg] at hx
      have hprod : 0 ≤ (-x-1)*(-x+1) := mul_nonneg (by linarith) (by linarith)
      nlinarith [sq_nonneg z]
  · rcases le_or_gt 0 z with hnon|hneg
    · rw [abs_of_nonneg hnon] at hz
      have hprod : 0 ≤ (z-1)*(z+1) := mul_nonneg (by linarith) (by linarith)
      nlinarith [sq_nonneg x]
    · rw [abs_of_neg hneg] at hz
      have hprod : 0 ≤ (-z-1)*(-z+1) := mul_nonneg (by linarith) (by linarith)
      nlinarith [sq_nonneg x]

theorem rs39_support_exclusion {E : Type*} [NormedAddCommGroup E]
    (center err : E) (a d : ℝ) (ha : a ≤ ‖center‖)
    (hd : ‖err‖ ≤ d) (hgap : d < a) : center+err ≠ 0 := by
  intro hz
  have hc : center = -err := by
    calc
      center = center+err-err := by abel
      _ = -err := by rw [hz, zero_sub]
  rw [hc, norm_neg] at ha
  linarith

theorem rs39_even_polynomial (e a b c d : ℝ) :
    (a+(-e)^2*b+(-e)^4*c+(-e)^6*d) =
      a+e^2*b+e^4*c+e^6*d := by ring

theorem rs39_mass_odd_remainder (e K Mplus Mminus evenPart : ℝ)
    (hp : |Mplus-evenPart| ≤ K*e) (hm : |Mminus-evenPart| ≤ K*e) :
    |Mplus-Mminus| ≤ 2*K*e := by
  have he : Mplus-Mminus = (Mplus-evenPart)+(evenPart-Mminus) := by ring
  rw [he]
  have ht := abs_add_le (Mplus-evenPart) (evenPart-Mminus)
  rw [abs_sub_comm evenPart Mminus] at ht
  linarith

theorem rs39_radial_difference (r M N : ℝ)
    (hr : r ≠ 0) (hM : r-2*M ≠ 0) (hN : r-2*N ≠ 0) :
    4*M^2/(r*(r-2*M))-4*N^2/(r*(r-2*N)) =
      4*(M-N)*(r*(M+N)-2*M*N)/(r*(r-2*M)*(r-2*N)) := by
  field_simp
  <;> ring

theorem rs39_radial_denominator_lower (r M N : ℝ) (hr : 0 < r)
    (hM : 2*M ≤ r/2) (hN : 2*N ≤ r/2) :
    r^3/4 ≤ r*(r-2*M)*(r-2*N) := by
  have h1 : r/2 ≤ r-2*M := by linarith
  have h2 : r/2 ≤ r-2*N := by linarith
  have h3 : r/2*(r/2) ≤ (r-2*M)*(r-2*N) :=
    mul_le_mul h1 h2 (by positivity) (by linarith)
  have h4 := mul_le_mul_of_nonneg_left h3 (le_of_lt hr)
  nlinarith only [h4]

theorem rs39_radial_num_nonneg (r M N : ℝ) (hM : 0 ≤ M)
    (hN : 0 ≤ N) (hr : 2*M ≤ r) :
    0 ≤ r*(M+N)-2*M*N := by
  have h1 : 0 ≤ r := by linarith
  have h2 := mul_nonneg h1 hM
  have h3 := mul_nonneg (show 0 ≤ r-2*M by linarith) hN
  nlinarith only [h2,h3]

theorem rs39_radial_num_upper (r M N : ℝ) (hM : 0 ≤ M) (hN : 0 ≤ N) :
    r*(M+N)-2*M*N ≤ r*(M+N) := by
  nlinarith [mul_nonneg hM hN]

theorem rs39_mass_difference_order (e a b : ℝ) :
    (e^2*a)*(e^5*b)=e^7*a*b := by ring

theorem rs39_jacobi_small_gain (b S : ℝ) (hb : b < 1)
    (h : S ≤ 1+b*S) : S ≤ 1/(1-b) := by
  apply (le_div_iff₀ (by linarith : 0 < 1-b)).2
  nlinarith

theorem rs39_jacobi_deviation (b S D : ℝ) (hb : 0 ≤ b) (hb1 : b < 1)
    (h : S ≤ 1+b*S) (hd : D ≤ b*S) : D ≤ b/(1-b) := by
  have hs := rs39_jacobi_small_gain b S hb1 h
  calc
    D ≤ b*S := hd
    _ ≤ b*(1/(1-b)) := mul_le_mul_of_nonneg_left hs hb
    _ = b/(1-b) := by ring

theorem rs39_jacobi_no_focus (b S D : ℝ) (hb : 0 ≤ b) (hb1 : b < 1/2)
    (h : S ≤ 1+b*S) (hd : D ≤ b*S) : D < 1 := by
  have hbound := rs39_jacobi_deviation b S D hb (by linarith) h hd
  have hlt : b/(1-b) < 1 := (div_lt_iff₀ (by linarith : 0 < 1-b)).2 (by linarith)
  exact lt_of_le_of_lt hbound hlt

theorem rs39_jacobi_vector_lower {E : Type*} [NormedAddCommGroup E]
    (x y : E) (d : ℝ) (h : ‖y-x‖ ≤ d*‖x‖) :
    (1-d)*‖x‖ ≤ ‖y‖ := by
  have he : x = y + -(y-x) := by abel
  have hn := norm_add_le y (-(y-x))
  rw [norm_neg, ← he] at hn
  linarith

theorem rs39_jacobi_injective {E : Type*} [NormedAddCommGroup E]
    (x y : E) (d : ℝ) (hd : d < 1) (hx : x ≠ 0)
    (h : ‖y-x‖ ≤ d*‖x‖) : y ≠ 0 := by
  have hl := rs39_jacobi_vector_lower x y d h
  have hn : 0 < ‖x‖ := norm_pos_iff.mpr hx
  have hp : 0 < (1-d)*‖x‖ := mul_pos (by linarith) hn
  intro hz
  rw [hz, norm_zero] at hl
  linarith

theorem rs39_odd_fifth_exact (e a b c d : ℝ) (he : e ≠ 0) :
    ((e^2*a+e^3*b+e^4*c+e^5*d)-
      ((-e)^2*a+(-e)^3*b+(-e)^4*c+(-e)^5*d))/(2*e^3) =
        b+e^2*d := by
  field_simp
  <;> ring

theorem rs39_odd_fifth_bound (e C rp rm : ℝ)
    (he : 0 < e) (hp : |rp| ≤ C*e^5) (hm : |rm| ≤ C*e^5) :
    |(rp-rm)/(2*e^3)| ≤ C*e^2 := by
  have hd : 0 < 2*e^3 := by positivity
  rw [abs_div, abs_of_pos hd]
  apply (div_le_iff₀ hd).2
  have ht : |rp-rm| ≤ |rp|+|rm| := by
    simpa [sub_eq_add_neg, abs_neg] using abs_add_le rp (-rm)
  calc
    |rp-rm| ≤ |rp|+|rm| := ht
    _ ≤ 2*(C*e^5) := by linarith
    _ = C*e^2*(2*e^3) := by ring

theorem rs39_diagonal_rate_window (p d k : ℝ) (hp : 0 < p)
    (hd : 0 < d) (hk : 0 < k) (h : p < k*d) :
    ∃ s : ℝ, 0 < s ∧ 1 < s*d ∧ s*p < k := by
  let s := (1/d+k/p)/2
  have hlt : 1/d < k/p := (div_lt_div_iff₀ hd hp).2 (by linarith)
  have hpos : 0 < 1/d := by positivity
  have hs1 : 1/d < s := by dsimp [s]; linarith
  have hs2 : s < k/p := by dsimp [s]; linarith
  exact ⟨s, lt_trans hpos hs1, (div_lt_iff₀ hd).1 hs1, (lt_div_iff₀ hp).1 hs2⟩

theorem rs39_diagonal_obstruction (p d k s : ℝ)
    (hp : 0 < p) (hd : 0 < d)
    (h1 : 1 < s*d) (h2 : s*p < k) : p < k*d := by
  have ha := mul_lt_mul_of_pos_right h1 hp
  have hb := mul_lt_mul_of_pos_right h2 hd
  nlinarith only [ha,hb]

theorem rs39_cutoff_margin (B q t r : ℝ)
    (h : |q-B| ≤ t+r) (hmargin : t+r < |B|) : q ≠ 0 := by
  intro hz
  rw [hz, zero_sub, abs_neg] at h
  linarith

theorem rs39_detector_separation (x y D τ : ℝ)
    (hx : x ≥ D) (hy : y ≤ τ) (h : τ < D) : x ≠ y := by
  linarith

theorem rs39_at_least_one_news {E : Type*} [NormedAddCommGroup E]
    (a b : E) (h : a-b ≠ 0) : a ≠ 0 ∨ b ≠ 0 := by
  by_contra hn
  push_neg at hn
  apply h
  rw [hn.1, hn.2, sub_zero]

#print axioms rs39_odd_packet_counts
#print axioms rs39_packet_center_nonzero
#print axioms rs39_nonzero_integer_abs
#print axioms rs39_center_gap
#print axioms rs39_support_exclusion
#print axioms rs39_even_polynomial
#print axioms rs39_mass_odd_remainder
#print axioms rs39_radial_difference
#print axioms rs39_radial_denominator_lower
#print axioms rs39_radial_num_nonneg
#print axioms rs39_radial_num_upper
#print axioms rs39_mass_difference_order
#print axioms rs39_jacobi_small_gain
#print axioms rs39_jacobi_deviation
#print axioms rs39_jacobi_no_focus
#print axioms rs39_jacobi_vector_lower
#print axioms rs39_jacobi_injective
#print axioms rs39_odd_fifth_exact
#print axioms rs39_odd_fifth_bound
#print axioms rs39_diagonal_rate_window
#print axioms rs39_diagonal_obstruction
#print axioms rs39_cutoff_margin
#print axioms rs39_detector_separation
#print axioms rs39_at_least_one_news
