/-! RS-33: optical short-range residual, coercive fixed-background energy,
parameter-uniform tail extraction, conditional normal-form and gauge margins.
These certificates do not formalize the global coupled Einstein equations. -/

theorem rs33_energy_potential_lower (m g x : ℝ) (hm : 0 ≤ m)
    (hg : |g| ≤ m/6) :
    5*m*x^2/12 ≤ m*x^2/2+g*(x^3/(1+x^2)) := by
  have h := rs27_potential_lower m g x
  have hh := mul_le_mul_of_nonneg_right hg (sq_nonneg x)
  nlinarith only [h,hh]

theorem rs33_energy_potential_upper (m g x : ℝ) (hm : 0 ≤ m)
    (hg : |g| ≤ m/6) :
    m*x^2/2+g*(x^3/(1+x^2)) ≤ 7*m*x^2/12 := by
  have h := rs27_potential_upper m g x
  have hh := mul_le_mul_of_nonneg_right hg (sq_nonneg x)
  nlinarith only [h,hh]

theorem rs33_energy_comparison (k p E : ℝ) (hk : 0 ≤ k) (hp : 0 ≤ p)
    (hE : k/2+5*p/12 ≤ E) : 5*(k+p)/12 ≤ E := by linarith

theorem rs33_schwarzschild_radial_residual (r M : ℝ) (hr : r ≠ 0)
    (hM : r-2*M ≠ 0) :
    r/(r-2*M)-1-2*M/r = 4*M^2/(r*(r-2*M)) := by
  field_simp [hr,hM] <;> ring

theorem rs33_schwarzschild_denominator (r M : ℝ) (hr : 0 < r)
    (h : 4*M ≤ r) : r^2/2 ≤ r*(r-2*M) := by
  have hh := mul_le_mul_of_nonneg_left h hr.le
  nlinarith only [hh]

theorem rs33_schwarzschild_short_range (r M : ℝ) (hr : 0 < r)
    (h : 4*M ≤ r) :
    4*M^2/(r*(r-2*M)) ≤ 8*M^2/r^2 := by
  have hd : 0 < r*(r-2*M) := by
    have hp : 0 < r-2*M := by linarith
    positivity
  apply (div_le_div_iff₀ hd (show 0 < r^2 by positivity)).mpr
  have hh := mul_le_mul_of_nonneg_left (rs33_schwarzschild_denominator r M hr h)
      (show 0 ≤ 8*M^2 by positivity)
  nlinarith only [hh]

theorem rs33_radial_eikonal (f : ℝ) (hf : f ≠ 0) :
    -(1/f)+f*(1/f)^2 = 0 := by
  field_simp [hf] <;> ring

theorem rs33_reciprocal_difference (r a b : ℝ)
    (ha : r-2*a ≠ 0) (hb : r-2*b ≠ 0) :
    r/(r-2*a)-r/(r-2*b)=2*r*(a-b)/((r-2*a)*(r-2*b)) := by
  field_simp [ha,hb] <;> ring

theorem rs33_log_shift_cubic_unchanged (e a b q : ℝ) :
    e^2*(b+e^2*q)+e^3*a-(e^2*b+e^3*a)=e^4*q := by ring

theorem rs33_first_order_frame_changes_cubic (e a b q : ℝ) :
    e^2*(b+e*q)+e^3*a=e^2*b+e^3*(a+q) := by ring

theorem rs33_quartic_frame_odd_remainder (e b a c q s : ℝ) :
    (e^2*b+e^3*a+e^4*c+e^5*q)-
      (e^2*b-e^3*a+e^4*c+e^5*s)=2*e^3*a+e^5*(q-s) := by ring

theorem rs33_short_range_shell_bound (a b t : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ht : 0 ≤ t) : (a*t)*(b*t)=a*b*t^2 := by ring

theorem rs33_product_difference (a b c d : ℝ) :
    a*b-c*d=(a-c)*b+c*(b-d) := by ring

theorem rs33_product_difference_bound (a b c d A B C D : ℝ)
    (hac : |a-c| ≤ A) (hb : |b| ≤ B) (hc : |c| ≤ C) (hbd : |b-d| ≤ D) :
    |a*b-c*d| ≤ A*B+C*D := by
  rw [rs33_product_difference]
  calc
    |(a-c)*b+c*(b-d)| ≤ |(a-c)*b|+|c*(b-d)| := abs_add_le _ _
    _ = |a-c| * |b| + |c| * |b-d| := by rw [abs_mul,abs_mul]
    _ ≤ A*B+C*D := add_le_add
      (mul_le_mul hac hb (abs_nonneg _) ((abs_nonneg _).trans hac))
      (mul_le_mul hc hbd (abs_nonneg _) ((abs_nonneg _).trans hc))

theorem rs33_source_budget_sum (n : ℕ) (f a b : ℕ → ℝ) (w : ℝ)
    (hw : 0 ≤ w) (h : ∀ k ∈ Finset.range n, |f k| ≤ a k+b k*w) :
    (∑ k ∈ Finset.range n, |f k|) ≤
      (∑ k ∈ Finset.range n, a k)+w*(∑ k ∈ Finset.range n, b k) := by
  calc
    (∑ k ∈ Finset.range n, |f k|) ≤ ∑ k ∈ Finset.range n, (a k+b k*w) :=
      Finset.sum_le_sum h
    _ = _ := by rw [Finset.sum_add_distrib, ← Finset.sum_mul]; ring

theorem rs33_normal_form_telescope (D Q : ℕ → ℝ) (n : ℕ) :
    (∑ k ∈ Finset.range n, (D k+Q (k+1)-Q k)) =
      (∑ k ∈ Finset.range n, D k)+Q n-Q 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
    ring

theorem rs33_normal_form_limit (D Q : ℕ → ℝ) (d q : ℝ)
    (hd : Tendsto (fun n => ∑ k ∈ Finset.range n, D k) atTop (𝓝 d))
    (hq : Tendsto Q atTop (𝓝 q)) :
    Tendsto (fun n => ∑ k ∈ Finset.range n, (D k+Q (k+1)-Q k)) atTop
      (𝓝 (d+q-Q 0)) := by
  simp only [rs33_normal_form_telescope]
  exact (hd.add hq).sub tendsto_const_nhds

theorem rs33_normal_form_tail {E : Type*} [NormedAddCommGroup E]
    (S T q r : E) (A B : ℝ) (h1 : ‖S-T‖ ≤ A) (h2 : ‖q-r‖ ≤ B) :
    ‖(S+q)-(T+r)‖ ≤ A+B := by
  rw [show (S+q)-(T+r)=(S-T)+(q-r) by abel]
  exact (norm_add_le _ _).trans (add_le_add h1 h2)

theorem rs33_uniform_tail_limit {I E : Type*} [MetricSpace E] [CompleteSpace E]
    (x : ℕ → I → E) (b : ℕ → ℝ)
    (hb : Tendsto b atTop (𝓝 0))
    (ht : ∀ n m i, n ≤ m → dist (x n i) (x m i) ≤ b n) :
    ∃ z : I → E, (∀ i, Tendsto (fun n => x n i) atTop (𝓝 (z i))) ∧
      ∀ n i, dist (x n i) (z i) ≤ b n := by
  classical
  have h : ∀ i, ∃ z : E, Tendsto (fun n => x n i) atTop (𝓝 z) := by
    intro i
    apply cauchySeq_tendsto_of_complete
    apply cauchySeq_of_le_tendsto_0' b
    · intro n m hn
      exact ht n m i hn
    · exact hb
  choose z hz using h
  refine ⟨z,hz,?_⟩
  intro n i
  have hlim : Tendsto (fun m => dist (x n i) (x m i)) atTop
      (𝓝 (dist (x n i) (z i))) := tendsto_const_nhds.dist (hz i)
  apply le_of_tendsto hlim
  filter_upwards [eventually_ge_atTop n] with m hm
  exact ht n m i hm

theorem rs33_uniform_tail_uniformity {I E : Type*} [MetricSpace E]
    (x : ℕ → I → E) (z : I → E) (b : ℕ → ℝ)
    (hb : Tendsto b atTop (𝓝 0))
    (h : ∀ n i, dist (x n i) (z i) ≤ b n) (δ : ℝ) (hδ : 0 < δ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ i, dist (x n i) (z i) < δ := by
  have he : ∀ᶠ n in atTop, b n < δ := hb.eventually (gt_mem_nhds hδ)
  obtain ⟨N,hN⟩ := eventually_atTop.1 he
  exact ⟨N,fun n hn i => (h n i).trans_lt (hN n hn)⟩

theorem rs33_two_limit_distance {E : Type*} [MetricSpace E]
    (x y a b : E) (t s : ℝ) (hx : dist x a ≤ t)
    (hy : dist y b ≤ t) (hab : dist a b ≤ s) :
    dist x y ≤ 2*t+s := by
  have h1 := dist_triangle x a y
  have h2 := dist_triangle a b y
  rw [dist_comm b y] at h2
  linarith

theorem rs33_common_frame_coefficient_error {E : Type*} [NormedAddCommGroup E]
    (A B C : E) (a e : ℝ) (hA : a ≤ ‖A‖)
    (hAB : ‖A-B‖ ≤ e) (hBC : ‖B-C‖ ≤ e) : a-2*e ≤ ‖C‖ := by
  have h1 := norm_add_le (A-B) B
  have h2 := norm_add_le (B-C) C
  rw [sub_add_cancel] at h1 h2
  linarith

theorem rs33_noise_and_template_margin {E : Type*} [NormedAddCommGroup E]
    (a b A B : E) (e σ : ℝ)
    (ha : ‖a-A‖ ≤ e) (hb : ‖b-B‖ ≤ e)
    (hgap : 2*(e+σ) < ‖A-B‖) :
    2*σ < ‖a-b‖ := by
  have h1 := norm_add_le (A-a) (a-b)
  have h2 := norm_add_le ((A-a)+(a-b)) (b-B)
  have hEq : (A-a)+(a-b)+(b-B)=A-B := by abel
  rw [hEq] at h2
  rw [norm_sub_rev] at h1
  linarith

#print axioms rs33_energy_potential_lower
#print axioms rs33_energy_potential_upper
#print axioms rs33_energy_comparison
#print axioms rs33_schwarzschild_radial_residual
#print axioms rs33_schwarzschild_denominator
#print axioms rs33_schwarzschild_short_range
#print axioms rs33_radial_eikonal
#print axioms rs33_reciprocal_difference
#print axioms rs33_log_shift_cubic_unchanged
#print axioms rs33_first_order_frame_changes_cubic
#print axioms rs33_quartic_frame_odd_remainder
#print axioms rs33_short_range_shell_bound
#print axioms rs33_product_difference
#print axioms rs33_product_difference_bound
#print axioms rs33_source_budget_sum
#print axioms rs33_normal_form_telescope
#print axioms rs33_normal_form_limit
#print axioms rs33_normal_form_tail
#print axioms rs33_uniform_tail_limit
#print axioms rs33_uniform_tail_uniformity
#print axioms rs33_two_limit_distance
#print axioms rs33_common_frame_coefficient_error
#print axioms rs33_noise_and_template_margin
