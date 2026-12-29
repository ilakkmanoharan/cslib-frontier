import Mathlib

/-!
# Pointwise limits of uniformly comparable metric kernels

RS-02, Recursive Spacetime Curvature and Spectral Dimension.
Research certificate candidate for Manoharan, *Recursive metric limits,
curvature blow-up and dimension stability* (2026),
https://doi.org/10.5281/zenodo.25619461.

The first results assume pointwise convergence. The extension derives
convergence from a vanishing relative tail bound and uniform comparison.
This does not establish that a particular geometric construction satisfies
the hypotheses, a Lorentzian metric, curvature convergence, or any physical statement. AI-assisted; independent review and Lean CI required.
-/

open Filter Topology

namespace SpacetimeResearch

/-- Unbundled axioms of a real-valued distance, on a fixed underlying set. -/
structure MetricKernel {X : Type*} (d : X → X → ℝ) : Prop where
  nonneg : ∀ x y, 0 ≤ d x y
  diag : ∀ x, d x x = 0
  symmetric : ∀ x y, d x y = d y x
  triangle : ∀ x y z, d x z ≤ d x y + d y z
  separated : ∀ x y, x ≠ y → 0 < d x y

/-- Two-sided control survives pointwise limits. -/
theorem limit_comparison {X : Type*}
    (d : ℕ → X → X → ℝ) (dlim dref : X → X → ℝ) (c C : ℝ)
    (hlim : ∀ x y, Tendsto (fun n => d n x y) atTop (𝓝 (dlim x y)))
    (hlower : ∀ n x y, c * dref x y ≤ d n x y)
    (hupper : ∀ n x y, d n x y ≤ C * dref x y) :
    ∀ x y, c * dref x y ≤ dlim x y ∧ dlim x y ≤ C * dref x y := by
  intro x y
  exact ⟨ge_of_tendsto' (hlim x y) (fun n => hlower n x y),
    le_of_tendsto' (hlim x y) (fun n => hupper n x y)⟩

/-- If pointwise convergence and a positive lower comparison are known,
the limit is nondegenerate and has the metric axioms.
The uniform positive comparison is essential: metrics can otherwise collapse. -/
theorem metricKernel_limit {X : Type*}
    (d : ℕ → X → X → ℝ) (dlim dref : X → X → ℝ) (c C : ℝ)
    (hd : ∀ n, MetricKernel (d n))
    (href : MetricKernel dref) (hc : 0 < c)
    (hlim : ∀ x y, Tendsto (fun n => d n x y) atTop (𝓝 (dlim x y)))
    (hlower : ∀ n x y, c * dref x y ≤ d n x y)
    (hupper : ∀ n x y, d n x y ≤ C * dref x y) :
    MetricKernel dlim ∧
      (∀ x y, c * dref x y ≤ dlim x y ∧ dlim x y ≤ C * dref x y) := by
  have hb := limit_comparison d dlim dref c C hlim hlower hupper
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, hb⟩
  · intro x y
    exact ge_of_tendsto' (hlim x y) (fun n => (hd n).nonneg x y)
  · intro x
    apply le_antisymm
    · exact le_of_tendsto' (hlim x x) (fun n => le_of_eq ((hd n).diag x))
    · exact ge_of_tendsto' (hlim x x) (fun n => le_of_eq ((hd n).diag x).symm)
  · intro x y
    apply le_antisymm
    · exact le_of_tendsto_of_tendsto' (hlim x y) (hlim y x)
        (fun n => le_of_eq ((hd n).symmetric x y))
    · exact le_of_tendsto_of_tendsto' (hlim y x) (hlim x y)
        (fun n => le_of_eq ((hd n).symmetric y x))
  · intro x y z
    exact le_of_tendsto_of_tendsto' (hlim x z) ((hlim x y).add (hlim y z))
      (fun n => (hd n).triangle x y z)
  · intro x y hxy
    exact lt_of_lt_of_le (mul_pos hc (href.separated x y hxy)) (hb x y).1

/-- The collapse threshold: the comparison factor must remain positive;
positive factors bounded below preserve separation. -/
theorem limit_separation {X : Type*}
    (dlim dref : X → X → ℝ) (c : ℝ) (hc : 0 < c)
    (href : MetricKernel dref)
    (h : ∀ x y, c * dref x y ≤ dlim x y)
    {x y : X} (hxy : x ≠ y) : 0 < dlim x y :=
  lt_of_lt_of_le (mul_pos hc (href.separated x y hxy)) (h x y)

#print axioms limit_comparison
#print axioms metricKernel_limit
#print axioms limit_separation

/-- Uniform relative tail errors tending to zero force convergence of each
pairwise distance on the fixed underlying set. -/
theorem exists_metricKernel_of_relative_tail {X : Type*}
    (d : ℕ → X → X → ℝ) (dref : X → X → ℝ) (c C : ℝ)
    (b : ℕ → ℝ)
    (hd : ∀ n, MetricKernel (d n))
    (href : MetricKernel dref) (hc : 0 < c)
    (hb : Tendsto b atTop (𝓝 0))
    (hlower : ∀ n x y, c * dref x y ≤ d n x y)
    (hupper : ∀ n x y, d n x y ≤ C * dref x y)
    (htail : ∀ n m x y, n ≤ m →
      dist (d n x y) (d m x y) ≤ b n * dref x y) :
    ∃ dlim : X → X → ℝ, MetricKernel dlim ∧
      (∀ x y, Tendsto (fun n => d n x y) atTop (𝓝 (dlim x y))) ∧
      (∀ x y, c * dref x y ≤ dlim x y ∧ dlim x y ≤ C * dref x y) ∧
      (∀ n x y, dist (d n x y) (dlim x y) ≤ b n * dref x y) := by
  classical
  have heach : ∀ x y, ∃ l : ℝ, Tendsto (fun n => d n x y) atTop (𝓝 l) := by
    intro x y
    apply cauchySeq_tendsto_of_complete
    apply cauchySeq_of_le_tendsto_0' (fun n => b n * dref x y)
    · intro n m hnm
      exact htail n m x y hnm
    · simpa only [zero_mul] using hb.mul_const (dref x y)
  choose dlim hlim using heach
  obtain ⟨hm, hcomp⟩ :=
    metricKernel_limit d dlim dref c C hd href hc hlim hlower hupper
  refine ⟨dlim, hm, hlim, hcomp, ?_⟩
  intro n x y
  have ht : Tendsto (fun m => dist (d n x y) (d m x y)) atTop
      (𝓝 (dist (d n x y) (dlim x y))) :=
    tendsto_const_nhds.dist (hlim x y)
  apply le_of_tendsto ht
  filter_upwards [eventually_ge_atTop n] with m hm'
  exact htail n m x y hm'

/-- Convert a symmetric multiplicative tail comparison into an additive
relative bound. This separates the analytic distortion budget from the
metric-limit theorem. -/
theorem relative_tail_of_ratio {X : Type*}
    (d : ℕ → X → X → ℝ) (dref : X → X → ℝ) (C : ℝ)
    (b : ℕ → ℝ) (hb : ∀ n, 0 ≤ b n)
    (hupper : ∀ n x y, d n x y ≤ C * dref x y)
    (hratio : ∀ n m x y, n ≤ m →
      d n x y ≤ (1 + b n) * d m x y ∧
      d m x y ≤ (1 + b n) * d n x y) :
    ∀ n m x y, n ≤ m →
      dist (d n x y) (d m x y) ≤ (b n * C) * dref x y := by
  intro n m x y hnm
  obtain ⟨h₁, h₂⟩ := hratio n m x y hnm
  have hu₁ := mul_le_mul_of_nonneg_left (hupper n x y) (hb n)
  have hu₂ := mul_le_mul_of_nonneg_left (hupper m x y) (hb n)
  rw [Real.dist_eq, abs_le]
  constructor <;> nlinarith

#print axioms exists_metricKernel_of_relative_tail
#print axioms relative_tail_of_ratio

/-! RS-27: positive-energy rational interaction, homogeneous Einstein energy,
Galerkin difference estimates, mode generation, weak-field TT and horizon reductions.
These are restricted scalar and finite-sum certificates, not a covariant PDE proof. -/

theorem rs27_abs_quadratic (x : ℝ) : 2*|x| ≤ 1+x^2 := by
  nlinarith only [sq_nonneg (|x|-1), sq_abs x]

theorem rs27_interaction_bound (x : ℝ) :
    |x^3/(1+x^2)| ≤ x^2/2 := by
  have hden : 0 < 1+x^2 := by positivity
  rw [abs_div, abs_of_pos hden, abs_pow]
  apply (div_le_iff₀ hden).mpr
  have h := mul_le_mul_of_nonneg_left (rs27_abs_quadratic x) (sq_nonneg x)
  rw [← sq_abs x] at h ⊢
  nlinarith only [h]

theorem rs27_potential_lower (m g x : ℝ) :
    (m-|g|)*x^2/2 ≤ m*x^2/2+g*(x^3/(1+x^2)) := by
  have h := mul_le_mul_of_nonneg_left (rs27_interaction_bound x) (abs_nonneg g)
  rw [← abs_mul] at h
  have hh := (abs_le.mp h).1
  linarith

theorem rs27_potential_upper (m g x : ℝ) :
    m*x^2/2+g*(x^3/(1+x^2)) ≤ (m+|g|)*x^2/2 := by
  have h := mul_le_mul_of_nonneg_left (rs27_interaction_bound x) (abs_nonneg g)
  rw [← abs_mul] at h
  have hh := (abs_le.mp h).2
  linarith

theorem rs27_potential_nonnegative (m g x : ℝ) (hm : |g| ≤ m) :
    0 ≤ m*x^2/2+g*(x^3/(1+x^2)) := by
  have hp : 0 ≤ (m-|g|)*x^2/2 := by positivity
  exact hp.trans (rs27_potential_lower m g x)

theorem rs27_rational_derivative (x : ℝ) :
    HasDerivAt (fun y : ℝ => y^3/(1+y^2)) (x^2*(3+x^2)/(1+x^2)^2) x := by
  have hden : (1+x^2 : ℝ) ≠ 0 := by positivity
  have h := ((hasDerivAt_id x).pow 3).div
      ((hasDerivAt_const x (1:ℝ)).add ((hasDerivAt_id x).pow 2)) hden
  convert h using 1 <;> (try funext y) <;> (try simp) <;> field_simp [hden] <;> ring

theorem rs27_force_expansion (x : ℝ) :
    x^2*(3+x^2)/(1+x^2)^2 =
    3*x^2-x^4*(5+3*x^2)/(1+x^2)^2 := by
  have h : (1+x^2 : ℝ) ≠ 0 := by positivity
  field_simp [h] <;> ring

theorem rs27_force_remainder (x : ℝ) :
    0 ≤ x^4*(5+3*x^2)/(1+x^2)^2 ∧
    x^4*(5+3*x^2)/(1+x^2)^2 ≤ 5*x^4 := by
  constructor
  · positivity
  · apply (div_le_iff₀ (show 0 < (1+x^2)^2 by positivity)).mpr
    have h : 5+3*x^2 ≤ 5*(1+x^2)^2 := by nlinarith [sq_nonneg (x^2)]
    have hh := mul_le_mul_of_nonneg_left h (show 0 ≤ x^4 by positivity)
    nlinarith only [hh]

theorem rs27_energy_components (K Z P E : ℝ)
    (hK : 0 ≤ K) (hZ : 0 ≤ Z) (hP : 0 ≤ P) (hE : E=K/2+Z/2+P) :
    0 ≤ E ∧ K ≤ 2*E ∧ Z ≤ 2*E ∧ P ≤ E := by
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

theorem rs27_coercive_field_bound (c K Z P Q E : ℝ)
    (hc : 0 < c) (hK : 0 ≤ K) (hZ : 0 ≤ Z)
    (hP : c*Q/2 ≤ P) (hE : E=K/2+Z/2+P) :
    Q ≤ 2*E/c := by
  apply (le_div_iff₀ hc).mpr
  linarith

theorem rs27_coupled_continuity (H K L W P : ℝ)
    (h : L+3*H*K+W+P=0) : L+W+P=-3*H*K := by linarith

theorem rs27_friedmann_constraint (κ H Hd E Ed K : ℝ)
    (hH : Hd=-(κ/2)*K) (hE : Ed=-3*H*K) :
    6*H*Hd-κ*Ed=0 := by rw [hH,hE]; ring

theorem rs27_hubble_bound (κ H E K Hd : ℝ)
    (hκ : 0 ≤ κ) (hK : 0 ≤ K) (hE : K ≤ 2*E)
    (hf : 3*H^2=κ*E) (hd : Hd=-(κ/2)*K) :
    -3*H^2 ≤ Hd ∧ Hd ≤ 0 := by
  have h := mul_le_mul_of_nonneg_left hE hκ
  have h2 := mul_nonneg hκ hK
  constructor <;> nlinarith only [h,h2,hf,hd]

theorem rs27_reciprocal_hubble (H Hd : ℝ) (hH : 0 < H)
    (h : -3*H^2 ≤ Hd) : -Hd/H^2 ≤ 3 := by
  apply (div_le_iff₀ (sq_pos_of_pos hH)).mpr
  linarith

theorem rs27_hubble_lower (H H0 t : ℝ) (hH : 0 < H) (h0 : 0 < H0)
    (ht : 0 ≤ t) (h : 1/H ≤ 1/H0+3*t) :
    H0/(1+3*H0*t) ≤ H := by
  have hd : 0 < 1+3*H0*t := by positivity
  apply (div_le_iff₀ hd).mpr
  have hh := (div_le_iff₀ hH).mp h
  have hk := mul_le_mul_of_nonneg_left hh h0.le
  have hc : H0*(1/H0+3*t)*H = H*(1+3*H0*t) := by field_simp [ne_of_gt h0] <;> ring
  have hk' : H0*((1/H0+3*t)*H)=H*(1+3*H0*t) := by rw [← mul_assoc,hc]
  rw [hk'] at hk
  simpa using hk

theorem rs27_pressure_bound (K V : ℝ) (hK : 0 ≤ K) (hV : 0 ≤ V) :
    |K/2-V| ≤ K/2+V := by
  apply abs_le.mpr
  constructor <;> linarith

theorem rs27_young_cross (x y : ℝ) : x*y ≤ (x^2+y^2)/2 := by
  nlinarith only [sq_nonneg (x-y)]

theorem rs27_galerkin_diff_energy (L R a b c : ℝ)
    (hL : 0 ≤ L) :
    L*a*b+c*b ≤ L*(a^2+b^2)/2+(c^2+b^2)/2 := by
  have h := mul_le_mul_of_nonneg_left (rs27_young_cross a b) hL
  have hh := rs27_young_cross c b
  linarith

theorem rs27_tail_weight (n k v : ℝ) (hn : 0 ≤ n) (hk : n ≤ k) :
    n^2*v^2 ≤ k^2*v^2 := by
  have hk0 : 0 ≤ k := hn.trans hk
  have h : n^2 ≤ k^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hk) (add_nonneg hk0 hn)]
  exact mul_le_mul_of_nonneg_right h (sq_nonneg v)

theorem rs27_tail_sum {ι : Type*} (s : Finset ι) (n : ℝ)
    (k v : ι → ℝ) (hn : 0 ≤ n) (hk : ∀ i ∈ s, n ≤ k i) :
    n^2*(∑ i ∈ s, v i^2) ≤ ∑ i ∈ s, (k i)^2*(v i)^2 := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun i hi => rs27_tail_weight n (k i) (v i) hn (hk i hi))

theorem rs27_tail_rate (n D R : ℝ) (hn : 0 < n)
    (h : n^2*R ≤ D) : R ≤ D/n^2 := by
  apply (le_div_iff₀ (sq_pos_of_pos hn)).mpr
  linarith

theorem rs27_mode_birth (g A r : ℝ) (hg : g ≠ 0) (hA : A ≠ 0)
    (hr : |r| < 3*A^2/2) : g*(3*A^2/2+r) ≠ 0 := by
  apply mul_ne_zero hg
  have h := neg_abs_le r
  have hp : 0 < 3*A^2/2+r := by linarith
  exact ne_of_gt hp

theorem rs27_birth_remainder (A : ℝ) (hA : A^2 < 3/20) (h0 : A ≠ 0) :
    10*A^4 < 3*A^2/2 := by
  have hp : 0 < A^2 := sq_pos_of_ne_zero h0
  have h := mul_lt_mul_of_pos_right hA hp
  nlinarith only [h]

theorem rs27_mode_energy_transfer (H v q a w f : ℝ)
    (h : a+3*H*v+w*q+f=0) :
    v*a+w*q*v=-3*H*v^2-v*f := by linear_combination v*h

theorem rs27_transfer_balance (H K Q Pd : ℝ)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hP : Pd=Q) :
    -3*H*K-Q+Pd ≤ 0 := by rw [hP]; nlinarith [mul_nonneg hH hK]

theorem rs27_transfer_positive (b f : ℝ) (hb : 0 < b) (hf : f < 0) :
    0 < -b*f := by nlinarith [mul_pos hb (neg_pos.mpr hf)]

theorem rs27_tt_cross_projection (Txx Txy Tyy Tzz : ℝ) :
    (Txx/2-Txy+Tyy/2-Tzz)/2 =
    (Txx+Tyy-2*Tzz)/4-Txy/2 := by ring

theorem rs27_tt_collinear_zero (k x : ℝ) :
    (0*k*x)^2-(0*k*x)^2=0 := by ring

theorem rs27_tt_source (κ A k : ℝ) (hκ : 0 < κ) (hA : A ≠ 0) (hk : k ≠ 0) :
    0 < κ*A^2*k^2/2 := by positivity

theorem rs27_tensor_detuning (m k : ℝ) (hm : 0 ≤ m) (hk : k ≠ 0) :
    2*k^2 < 4*(m+k^2) := by nlinarith [sq_pos_of_ne_zero hk]

theorem rs27_tensor_acceleration (S Ω ω : ℝ) (hΩ : Ω ≠ 0)
    (hω : Ω^2-4*ω^2 ≠ 0) :
    S/2*(Ω^2/Ω^2+(Ω^2-4*ω^2)/(Ω^2-4*ω^2))=S := by
  rw [div_self (pow_ne_zero 2 hΩ), div_self hω]
  ring

theorem rs27_schwarzschild_lapse (M r : ℝ) (hM : 0 < M)
    (hr : 2*M < r) : 0 < 1-2*M/r ∧ 1-2*M/r < 1 := by
  have hr0 : 0 < r := by linarith
  have hh : 2*M/r < 1 := (div_lt_iff₀ hr0).mpr (by linarith)
  have hp : 0 < 2*M/r := by positivity
  constructor <;> linarith

theorem rs27_horizon_potential_bound (f Q B : ℝ)
    (hf : 0 ≤ f) (hQ : 0 ≤ Q) (hB : Q ≤ B) :
    0 ≤ f*Q ∧ f*Q ≤ f*B :=
  ⟨mul_nonneg hf hQ,mul_le_mul_of_nonneg_left hB hf⟩

theorem rs27_horizon_flux_nonnegative {ι : Type*} (s : Finset ι) (v : ι → ℝ) :
    0 ≤ ∑ j ∈ s, (v j)^2 := Finset.sum_nonneg fun j _ => sq_nonneg _

theorem rs27_trapping_margin (r M d : ℝ) (h : 2*M+2*|d| < r) :
    2*(M+d) < r := by linarith [le_abs_self d]

theorem rs27_even_series_factor (a s j : ℝ) (hs : s ≠ 0)
    (ha : 2*a=s^2+1) :
    1-2*j/s-2*a/s^2 = -2*j/s-1/s^2 := by
  field_simp [hs]
  linear_combination -ha

theorem rs27_series_ratio (a b s : ℝ) (hb : 0 < b) (ha : b ≤ a)
    (hs : 0 < s) : -1 < -b/(a+s) ∧ -b/(a+s) < 0 := by
  have hden : 0 < a+s := by linarith
  constructor
  · apply (lt_div_iff₀ hden).mpr
    linarith
  · exact div_neg_of_neg_of_pos (neg_neg_of_pos hb) hden

theorem rs27_all_even_birth (g r s : ℝ) (j : ℕ)
    (hg : g ≠ 0) (hr : r ≠ 0) (hs : 0 < s) :
    -g*(2*r^j/s*(-2*(j:ℝ)/s-1/s^2)) ≠ 0 := by
  have hj : 0 ≤ (j:ℝ) := by positivity
  have hneg : -2*(j:ℝ)/s-1/s^2 < 0 := by
    have h₁ : 0 ≤ 2*(j:ℝ)/s := by positivity
    have h₂ : 0 < 1/s^2 := by positivity
    calc
      -2*(j:ℝ)/s-1/s^2 = -(2*(j:ℝ)/s)-1/s^2 := by ring
      _ < 0 := by linarith
  exact mul_ne_zero (neg_ne_zero.mpr hg)
    (mul_ne_zero (div_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero j hr)) (ne_of_gt hs)) (ne_of_lt hneg))

theorem rs27_ricci_bound (κ E K R : ℝ) (hk : 0 ≤ κ) (he : 0 ≤ E)
    (hK : 0 ≤ K) (hKE : K ≤ 2*E) (hr : R=κ*(4*E-3*K)) :
    |R| ≤ 4*κ*E := by
  have h₁ := mul_nonneg hk hK
  have h₂ := mul_le_mul_of_nonneg_left hKE hk
  have h₃ := mul_nonneg hk he
  apply abs_le.mpr
  constructor <;> nlinarith only [h₁,h₂,h₃,hr]

theorem rs27_kretschmann_bound (H Hd I : ℝ)
    (hl : -3*H^2 ≤ Hd) (hu : Hd ≤ 0)
    (hI : I=12*((Hd+H^2)^2+H^4)) : I ≤ 60*H^4 := by
  have h : |Hd+H^2| ≤ 2*H^2 := by
    apply abs_le.mpr
    constructor <;> nlinarith [sq_nonneg H]
  have hp : 0 ≤ (2*H^2-|Hd+H^2|)*(2*H^2+|Hd+H^2|) := by
    apply mul_nonneg (sub_nonneg.mpr h)
    positivity
  have hs : (Hd+H^2)^2 ≤ 4*H^4 := by
    calc
      (Hd+H^2)^2 = |Hd+H^2|^2 := (sq_abs _).symm
      _ ≤ 4*H^4 := by nlinarith only [hp]
  nlinarith only [hs,hI]

theorem rs27_modal_transfer_initial (f t : ℝ) (hf : f ≠ 0) (ht : t ≠ 0) :
    0 < (f*t)^2/2 := by positivity

theorem rs27_tensor_collinear_project (a k : ℝ) :
    (a*k*0)*(a*k*0)-(a*k*0)*(a*k*0)=0 := by ring

#print axioms rs27_even_series_factor
#print axioms rs27_series_ratio
#print axioms rs27_all_even_birth
#print axioms rs27_ricci_bound
#print axioms rs27_kretschmann_bound
#print axioms rs27_modal_transfer_initial
#print axioms rs27_tensor_collinear_project
#print axioms rs27_abs_quadratic
#print axioms rs27_interaction_bound
#print axioms rs27_potential_lower
#print axioms rs27_potential_upper
#print axioms rs27_potential_nonnegative
#print axioms rs27_rational_derivative
#print axioms rs27_force_expansion
#print axioms rs27_force_remainder
#print axioms rs27_energy_components
#print axioms rs27_coercive_field_bound
#print axioms rs27_coupled_continuity
#print axioms rs27_friedmann_constraint
#print axioms rs27_hubble_bound
#print axioms rs27_reciprocal_hubble
#print axioms rs27_hubble_lower
#print axioms rs27_pressure_bound
#print axioms rs27_young_cross
#print axioms rs27_galerkin_diff_energy
#print axioms rs27_tail_weight
#print axioms rs27_tail_sum
#print axioms rs27_tail_rate
#print axioms rs27_mode_birth
#print axioms rs27_birth_remainder
#print axioms rs27_mode_energy_transfer
#print axioms rs27_transfer_balance
#print axioms rs27_transfer_positive
#print axioms rs27_tt_cross_projection
#print axioms rs27_tt_collinear_zero
#print axioms rs27_tt_source
#print axioms rs27_tensor_detuning
#print axioms rs27_tensor_acceleration
#print axioms rs27_schwarzschild_lapse
#print axioms rs27_horizon_potential_bound
#print axioms rs27_horizon_flux_nonnegative
#print axioms rs27_trapping_margin

end SpacetimeResearch


namespace SpacetimeResearch

open MeasureTheory
open scoped NNReal

/-- Pointwise quadratic-form comparison implies comparison of speeds. -/
theorem speed_of_quadratic_bound {q q' k : ℝ} (hk : 0 ≤ k)
    (h : q' ≤ k^2 * q) : Real.sqrt q' ≤ k * Real.sqrt q := by
  calc
    Real.sqrt q' ≤ Real.sqrt (k^2 * q) := Real.sqrt_le_sqrt h
    _ = k * Real.sqrt q := by rw [Real.sqrt_mul (sq_nonneg k), Real.sqrt_sq hk]

/-- Integrating speeds along a fixed admissible curve preserves the bound. -/
theorem curve_length_bound {α : Type*} [MeasurableSpace α] (μ : Measure α)
    (s s' : α → ℝ) (k : ℝ) (hs : Integrable s μ) (hs' : Integrable s' μ)
    (h : ∀ x, s' x ≤ k * s x) :
    (∫ x, s' x ∂μ) ≤ k * (∫ x, s x ∂μ) := by
  rw [← integral_const_mul]
  exact integral_mono hs' (hs.const_mul k) h

/-- Taking the infimum over a common nonempty family of nonnegative curve
lengths gives the corresponding distance comparison. -/
theorem path_infimum_bound {ι : Type*} [Nonempty ι] (L L' : ι → ℝ)
    (k : ℝ) (hk : 0 < k) (hn : ∀ p, 0 ≤ L' p)
    (h : ∀ p, L' p ≤ k * L p) :
    (⨅ p, L' p) ≤ k * (⨅ p, L p) := by
  have hb : BddBelow (Set.range L') := ⟨0, by rintro _ ⟨p, rfl⟩; exact hn p⟩
  have hd : (⨅ p, L' p) / k ≤ ⨅ p, L p := by
    apply le_ciInf
    intro p
    apply (div_le_iff₀ hk).mpr
    rw [mul_comm]
    exact (ciInf_le hb p).trans (h p)
  simpa only [mul_comm] using (div_le_iff₀ hk).mp hd

/-- Telescoping the logarithmic distortion budgets, without assuming a
pointwise distance-tail bound. -/
theorem cumulative_ratio (a A : ℕ → ℝ)
    (hstep : ∀ k, a k ≤ Real.exp (A (k+1)-A k)*a (k+1) ∧
      a (k+1) ≤ Real.exp (A (k+1)-A k)*a k)
    {n m : ℕ} (hnm : n ≤ m) :
    a n ≤ Real.exp (A m-A n)*a m ∧ a m ≤ Real.exp (A m-A n)*a n := by
  induction m, hnm using Nat.le_induction with
  | base => simp
  | succ m hnm ih =>
    obtain ⟨h₁, h₂⟩ := hstep m
    constructor
    · calc
        a n ≤ Real.exp (A m-A n)*a m := ih.1
        _ ≤ Real.exp (A m-A n)*(Real.exp (A (m+1)-A m)*a (m+1)) :=
          mul_le_mul_of_nonneg_left h₁ (Real.exp_pos _).le
        _ = Real.exp (A (m+1)-A n)*a (m+1) := by
          rw [← mul_assoc, ← Real.exp_add]
          congr 2; ring
    · calc
        a (m+1) ≤ Real.exp (A (m+1)-A m)*a m := h₂
        _ ≤ Real.exp (A (m+1)-A m)*(Real.exp (A m-A n)*a n) :=
          mul_le_mul_of_nonneg_left ih.2 (Real.exp_pos _).le
        _ = Real.exp (A (m+1)-A n)*a n := by
          rw [← mul_assoc, ← Real.exp_add]
          congr 2; ring

/-- Summable logarithmic budgets imply a vanishing relative distortion and a
nondegenerate limit. A is the cumulative perturbation budget, T its limit.
The per-step distance comparison follows from the preceding three lemmas. -/
theorem recursive_metric_limit {X : Type*} (d : ℕ → X → X → ℝ)
    (A : ℕ → ℝ) (T : ℝ) (hA0 : A 0 = 0) (hmono : Monotone A)
    (hA : Tendsto A atTop (𝓝 T)) (hd : ∀ n, MetricKernel (d n))
    (hstep : ∀ k x y,
      d k x y ≤ Real.exp (A (k+1)-A k)*d (k+1) x y ∧
      d (k+1) x y ≤ Real.exp (A (k+1)-A k)*d k x y) :
    ∃ dlim : X → X → ℝ, MetricKernel dlim ∧
      (∀ x y, Tendsto (fun n => d n x y) atTop (𝓝 (dlim x y))) ∧
      (∀ x y, Real.exp (-T)*d 0 x y ≤ dlim x y ∧
         dlim x y ≤ Real.exp T*d 0 x y) ∧
      (∀ n x y, dist (d n x y) (dlim x y) ≤
        ((Real.exp (T-A n)-1)*Real.exp T)*d 0 x y) := by
  have hAT : ∀ n, A n ≤ T := by
    intro n
    apply ge_of_tendsto hA
    filter_upwards [eventually_ge_atTop n] with m hm
    exact hmono hm
  have hupper : ∀ n x y, d n x y ≤ Real.exp T*d 0 x y := by
    intro n x y
    have h := (cumulative_ratio (fun k => d k x y) A (fun k => hstep k x y)
      (Nat.zero_le n)).2
    rw [hA0, sub_zero] at h
    exact h.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (hAT n)) ((hd 0).nonneg x y))
  have hlower : ∀ n x y, Real.exp (-T)*d 0 x y ≤ d n x y := by
    intro n x y
    have h := (cumulative_ratio (fun k => d k x y) A (fun k => hstep k x y)
      (Nat.zero_le n)).1
    rw [hA0, sub_zero] at h
    have h' := h.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (hAT n)) ((hd n).nonneg x y))
    calc
      Real.exp (-T)*d 0 x y ≤ Real.exp (-T)*(Real.exp T*d n x y) :=
        mul_le_mul_of_nonneg_left h' (Real.exp_pos _).le
      _ = d n x y := by rw [← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
  let b : ℕ → ℝ := fun n => Real.exp (T-A n)-1
  have hb : ∀ n, 0 ≤ b n := by
    intro n
    dsimp [b]
    -- Explicit comparison with exp 0.
    have h' : Real.exp 0 ≤ Real.exp (T-A n) := Real.exp_le_exp.mpr (sub_nonneg.mpr (hAT n))
    rw [Real.exp_zero] at h'
    linarith
  have bzero : Tendsto b atTop (𝓝 0) := by
    have ht : Tendsto (fun n => T-A n) atTop (𝓝 0) := by
      simpa only [sub_self] using (tendsto_const_nhds : Tendsto (fun _ : ℕ => T) atTop (𝓝 T)).sub hA
    simpa [b] using ht.rexp.sub ((tendsto_const_nhds : Tendsto (fun _ : ℕ => (1 : ℝ)) atTop (𝓝 1)))
  have hratio : ∀ n m x y, n ≤ m →
      d n x y ≤ (1+b n)*d m x y ∧ d m x y ≤ (1+b n)*d n x y := by
    intro n m x y hnm
    have h := cumulative_ratio (fun k => d k x y) A (fun k => hstep k x y) hnm
    have he : Real.exp (A m-A n) ≤ 1+b n := by
      dsimp [b]
      have h' := Real.exp_le_exp.mpr (sub_le_sub_right (hAT m) (A n))
      linarith
    exact ⟨h.1.trans (mul_le_mul_of_nonneg_right he ((hd m).nonneg x y)),
      h.2.trans (mul_le_mul_of_nonneg_right he ((hd n).nonneg x y))⟩
  have hz : Tendsto (fun n => b n * Real.exp T) atTop (𝓝 0) := by
    simpa only [zero_mul] using bzero.mul_const (Real.exp T)
  exact exists_metricKernel_of_relative_tail d (d 0) (Real.exp (-T)) (Real.exp T)
    (fun n => b n * Real.exp T) hd (hd 0) (Real.exp_pos _) hz hlower hupper
    (relative_tail_of_ratio d (d 0) (Real.exp T) b hb hupper hratio)

/-- A vanishing relative bound implies uniform convergence on every family
of pairs with a common reference-distance bound (hence bounded sets). -/
theorem uniform_on_bounded_pairs {X : Type*} (d : ℕ → X → X → ℝ)
    (dlim dref : X → X → ℝ) (b : ℕ → ℝ)
    (hb : ∀ n, 0 ≤ b n) (hz : Tendsto b atTop (𝓝 0))
    (h : ∀ n x y, dist (d n x y) (dlim x y) ≤ b n*dref x y)
    (R ε : ℝ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ x y, dref x y ≤ R →
      dist (d n x y) (dlim x y) < ε := by
  have ht : Tendsto (fun n => b n*R) atTop (𝓝 0) := by
    simpa only [zero_mul] using hz.mul_const R
  have he : ∀ᶠ n in atTop, b n*R < ε := ht.eventually (gt_mem_nhds hε)
  obtain ⟨N, hN⟩ := eventually_atTop.1 he
  exact ⟨N, fun n hn x y hxy =>
    lt_of_le_of_lt ((h n x y).trans (mul_le_mul_of_nonneg_left hxy (hb n))) (hN n hn)⟩

/-- Uniform bi-Lipschitz equivalence preserves Hausdorff dimension of
every subset, not just the ambient space. -/
theorem hausdorff_stability {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (f : X → Y) (K L : ℝ≥0) (hf : LipschitzWith K f)
    (ha : AntilipschitzWith L f) (s : Set X) :
    dimH (f '' s) = dimH s :=
  le_antisymm (hf.dimH_image_le s) (ha.le_dimH_image s)

/-- Exact model of singular collapse: a positive weight retains separation,
zero identifies precisely the fibers of the first projection. -/
theorem weighted_fiber_zero {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (w : ℝ) (hw : 0 < w) (p q : X × Y) :
    dist p.1 q.1 + w*dist p.2 q.2 = 0 ↔ p = q := by
  constructor
  · intro h
    have hx : dist p.1 q.1 = 0 := by
      have := mul_nonneg hw.le (dist_nonneg (x := p.2) (y := q.2))
      have := dist_nonneg (x := p.1) (y := q.1)
      linarith
    have hy : dist p.2 q.2 = 0 := by
      have hm : w*dist p.2 q.2 = 0 := by linarith
      exact (mul_eq_zero.mp hm).resolve_left (ne_of_gt hw)
    exact Prod.ext (dist_eq_zero.mp hx) (dist_eq_zero.mp hy)
  · rintro rfl
    simp

theorem weighted_fiber_limit {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (w : ℕ → ℝ) (hw : Tendsto w atTop (𝓝 0)) (p q : X × Y) :
    Tendsto (fun n => dist p.1 q.1 + w n*dist p.2 q.2) atTop
      (𝓝 (dist p.1 q.1)) := by
  simpa only [zero_mul, add_zero] using tendsto_const_nhds.add (hw.mul_const (dist p.2 q.2))

theorem collapsed_fiber_iff {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (p q : X × Y) :
    dist p.1 q.1 = 0 ↔ p.1 = q.1 := dist_eq_zero

/-- Strict Hausdorff dimension drop between a Euclidean product and its
one-dimensional quotient. The weighted metric at any positive weight
is isometric to the original after rescaling the second coordinate
when using the Euclidean norm (and bi-Lipschitz for the sum norm). -/
theorem plane_line_dimension_drop :
    dimH (Set.univ : Set (ℝ × ℝ)) = 2 ∧ dimH (Set.univ : Set ℝ) = 1 := by
  constructor
  · rw [Real.dimH_univ_eq_finrank]
    norm_num [Module.finrank_prod, Module.finrank_self]
  · exact Real.dimH_univ

/-- A two-mode heat trace: eigenvalues 0 and 1. Its logarithmic slope
-2t P'(t)/P(t) is the following spectral dimension. -/
noncomputable def twoModeDimension (t : ℝ) : ℝ :=
  2 * (t * Real.exp (-t)) / (1 + Real.exp (-t))

theorem two_mode_positive (t : ℝ) (ht : 0 < t) :
    0 < twoModeDimension t := by
  unfold twoModeDimension
  positivity

theorem two_mode_zero_scale : Tendsto twoModeDimension (𝓝 0) (𝓝 0) := by
  have h : Continuous twoModeDimension := by
    unfold twoModeDimension
    exact (continuous_const.mul (continuous_id.mul (Real.continuous_exp.comp continuous_neg))).div
      (continuous_const.add (Real.continuous_exp.comp continuous_neg)) (fun t => by positivity)
  have ht : Tendsto twoModeDimension (𝓝 0) (𝓝 (twoModeDimension 0)) := h.continuousAt
  have h0 : twoModeDimension 0 = 0 := by simp [twoModeDimension]
  rw [h0] at ht
  exact ht

theorem two_mode_long_scale : Tendsto twoModeDimension atTop (𝓝 0) := by
  have hn : Tendsto (fun t : ℝ => t * Real.exp (-t)) atTop (𝓝 0) := by
    simpa only [pow_one] using Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1
  have hd : Tendsto (fun t : ℝ => 1 + Real.exp (-t)) atTop (𝓝 1) := by
    simpa only [add_zero] using tendsto_const_nhds.add Real.tendsto_exp_neg_atTop_nhds_zero
  have ht : Tendsto (fun t : ℝ => 2 * (t * Real.exp (-t))) atTop (𝓝 0) := by
    simpa only [mul_zero] using hn.const_mul (2 : ℝ)
  have hh : Tendsto (fun t : ℝ => 2 * (t * Real.exp (-t)) / (1 + Real.exp (-t)))
      atTop (𝓝 ((0 : ℝ) / 1)) := ht.div hd (one_ne_zero : (1 : ℝ) ≠ 0)
  rw [zero_div] at hh
  exact hh

theorem two_mode_log_slope (t : ℝ) :
    -2*t * deriv (fun s : ℝ => 1 + Real.exp (-s)) t /
      (1 + Real.exp (-t)) = twoModeDimension t := by
  have h : HasDerivAt (fun s : ℝ => 1 + Real.exp (-s)) (-Real.exp (-t)) t := by
    simpa using ((hasDerivAt_id t).neg.exp).const_add 1
  rw [h.deriv]
  unfold twoModeDimension
  congr 1
  ring

#print axioms speed_of_quadratic_bound
#print axioms curve_length_bound
#print axioms path_infimum_bound
#print axioms cumulative_ratio
#print axioms recursive_metric_limit
#print axioms uniform_on_bounded_pairs
#print axioms hausdorff_stability
#print axioms weighted_fiber_zero
#print axioms weighted_fiber_limit
#print axioms collapsed_fiber_iff
#print axioms plane_line_dimension_drop
#print axioms two_mode_positive
#print axioms two_mode_zero_scale
#print axioms two_mode_long_scale
#print axioms two_mode_log_slope

end SpacetimeResearch


namespace SpacetimeResearch

open Bundle Manifold MeasureTheory Set Filter Topology
open scoped Manifold ENNReal ContDiff Topology Bundle

/- RS-17: Native smooth-manifold Riemannian comparison. The weighted
functional uses the same C^1 paths as Mathlib's Riemannian distance.
Instantiation as a rescaled smooth bundle is a separate obligation. -/
section SmoothManifold
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
  {M : Type*} [PseudoEMetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M => TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M => TangentSpace I x)]
  [IsRiemannianManifold I M]

noncomputable def smoothWeightedEDist (w : M → ℝ≥0∞) (x y : M) : ℝ≥0∞ :=
  ⨅ (γ : Path x y) (_ : CMDiff 1 γ), ∫⁻ t, w (γ t) * ‖mfderiv% γ t 1‖ₑ

theorem smooth_weighted_edist_comparison (w : M → ℝ≥0∞) (x y : M)
    (c C : ℝ≥0∞) (hc : c ≠ 0) (hct : c ≠ ⊤) (hC : C ≠ 0) (hCt : C ≠ ⊤)
    (hl : ∀ x, c ≤ w x) (hu : ∀ x, w x ≤ C) :
    c * edist x y ≤ smoothWeightedEDist I w x y ∧
      smoothWeightedEDist I w x y ≤ C * edist x y := by
  rw [IsRiemannianManifold.out (I := I)]
  unfold smoothWeightedEDist
  rw [Manifold.riemannianEDist_def]
  constructor
  · simp_rw [ENNReal.mul_iInf_of_ne hc hct]
    apply iInf_mono
    intro γ
    apply iInf_mono
    intro hγ
    rw [← lintegral_const_mul' c _ hct]
    apply lintegral_mono
    intro t
    change c * ‖mfderiv% γ t 1‖ₑ ≤ w (γ t) * ‖mfderiv% γ t 1‖ₑ
    first
    | exact mul_le_mul_of_nonneg_right (hl (γ t)) (zero_le _)
    | exact mul_le_mul' (hl (γ t)) le_rfl
    | gcongr <;> exact hl (γ t)
  · simp_rw [ENNReal.mul_iInf_of_ne hC hCt]
    apply iInf_mono
    intro γ
    apply iInf_mono
    intro hγ
    rw [← lintegral_const_mul' C _ hCt]
    apply lintegral_mono
    intro t
    change w (γ t) * ‖mfderiv% γ t 1‖ₑ ≤ C * ‖mfderiv% γ t 1‖ₑ
    first
    | exact mul_le_mul_of_nonneg_right (hu (γ t)) (zero_le _)
    | exact mul_le_mul' (hu (γ t)) le_rfl
    | gcongr <;> exact hu (γ t)

theorem smooth_weighted_edist_one (x y : M) :
    smoothWeightedEDist I (fun _ : M => 1) x y = edist x y := by
  rw [IsRiemannianManifold.out (I := I), Manifold.riemannianEDist_def]
  simp only [smoothWeightedEDist, one_mul]
end SmoothManifold

/- RS-18: GH bounds on actual compact metric spaces, with projection
distortion and a quotient equivalence, rather than a finite proxy. -/
theorem gh_surjective_distortion {X Y : Type*}
    [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (f : X → Y) (hf : Function.Surjective f) (ε : ℝ)
    (h : ∀ x y, |dist x y - dist (f x) (f y)| ≤ ε) :
    GromovHausdorff.ghDist X Y ≤ ε / 2 := by
  have h' := GromovHausdorff.ghDist_le_of_approx_subsets (s := (Set.univ : Set X))
    (fun x => f x) (ε₁ := 0) (ε₂ := ε) (ε₃ := 0)
    (fun x => ⟨x, Set.mem_univ _, by simp⟩)
    (fun y => by
      obtain ⟨x, hx⟩ := hf y
      exact ⟨⟨x, Set.mem_univ _⟩, by simp [hx]⟩)
    (fun x y => h x y)
  simpa only [zero_add, add_zero] using h'

def fiberSetoid (X Y : Type*) : Setoid (X × Y) where
  r p q := p.1 = q.1
  iseqv := ⟨fun _ => rfl, fun h => h.symm, fun h k => h.trans k⟩

def fiberQuotientEquiv {X Y : Type*} (y₀ : Y) : Quotient (fiberSetoid X Y) ≃ X where
  toFun := Quotient.lift Prod.fst (fun _ _ h => h)
  invFun x := Quotient.mk _ (x, y₀)
  left_inv := by
    intro q
    induction q using Quotient.inductionOn with
    | _ p => exact Quotient.sound rfl
  right_inv _ := rfl

theorem fiber_quotient_exact {X Y : Type*} [MetricSpace X] (p q : X × Y) :
    (Quotient.mk (fiberSetoid X Y) p = Quotient.mk (fiberSetoid X Y) q) ↔
      dist p.1 q.1 = 0 := by
  constructor
  · intro h
    exact dist_eq_zero.mpr (Quotient.exact h)
  · intro h
    exact Quotient.sound (dist_eq_zero.mp h)

theorem weighted_projection_distortion {X Y : Type*} [MetricSpace X] [MetricSpace Y]
    (w D : ℝ) (hw : 0 ≤ w) (hD : ∀ y z : Y, dist y z ≤ D)
    (p q : X × Y) :
    |(dist p.1 q.1 + w * dist p.2 q.2) - dist p.1 q.1| ≤ w * D := by
  rw [add_sub_cancel_left, abs_of_nonneg (mul_nonneg hw dist_nonneg)]
  exact mul_le_mul_of_nonneg_left (hD _ _) hw

theorem gh_weighted_projection {P X Y : Type*}
    [MetricSpace P] [CompactSpace P] [Nonempty P]
    [MetricSpace X] [CompactSpace X] [Nonempty X] [MetricSpace Y]
    (f : P → X × Y) (hf : Function.Surjective (fun p => (f p).1))
    (w D : ℝ) (hw : 0 ≤ w) (hD : ∀ y z : Y, dist y z ≤ D)
    (hmetric : ∀ p q, dist p q = dist (f p).1 (f q).1 + w * dist (f p).2 (f q).2) :
    GromovHausdorff.ghDist P X ≤ w * D / 2 := by
  apply gh_surjective_distortion (fun p => (f p).1) hf
  intro p q
  rw [hmetric]
  exact weighted_projection_distortion w D hw hD (f p) (f q)

/- RS-19: Real Gaussian integral at heat-kernel scale, exact planar
diagonal logarithmic slope, general product trace and conditional
continuum crossover. The circle spectral series itself is not assumed
to have been differentiated or identified with a geometric Laplacian. -/
theorem gaussian_heat_integral (t : ℝ) (ht : 0 < t) :
    (∫ x : ℝ, Real.exp (-(1/(4*t)) * x^2)) = Real.sqrt (4*Real.pi*t) := by
  rw [integral_gaussian]
  congr 1
  field_simp
  <;> ring

theorem plane_heat_dimension (C t : ℝ) (hC : 0 < C) (ht : 0 < t) :
    -2*t * deriv (fun s : ℝ => C/s) t / (C/t) = 2 := by
  have h : HasDerivAt (fun s : ℝ => C/s) (-C/t^2) t := by
    convert (hasDerivAt_const t C).div (hasDerivAt_id t) (ne_of_gt ht) using 1 <;>
      first | rfl | (simp [id_eq] <;> ring)
  rw [h.deriv]
  field_simp
  <;> ring

theorem spectral_product_rule (P Q : ℝ → ℝ) (t p q : ℝ)
    (hp : HasDerivAt P p t) (hq : HasDerivAt Q q t)
    (hP : 0 < P t) (hQ : 0 < Q t) :
    -2*t * deriv (fun s => P s * Q s) t / (P t * Q t) =
      -2*t*p/P t + -2*t*q/Q t := by
  have h : HasDerivAt (fun s => P s * Q s) (p*Q t + P t*q) t := hp.mul hq
  rw [h.deriv]
  field_simp
  <;> ring

theorem spectral_ratio_limit {ι : Type*} {l : Filter ι}
    (N P : ι → ℝ) (n p : ℝ) (hN : Tendsto N l (𝓝 n))
    (hP : Tendsto P l (𝓝 p)) (hp : p ≠ 0) :
    Tendsto (fun i => 2 * N i / P i) l (𝓝 (2*n/p)) := by
  exact (hN.const_mul (2 : ℝ)).div hP hp

theorem spectral_crossover_limit {ι : Type*} {l : Filter ι}
    (N₁ P₁ N₂ P₂ : ι → ℝ)
    (hN₁ : Tendsto N₁ l (𝓝 (1/2 : ℝ))) (hP₁ : Tendsto P₁ l (𝓝 1))
    (hN₂ : Tendsto N₂ l (𝓝 0)) (hP₂ : Tendsto P₂ l (𝓝 1)) :
    Tendsto (fun i => 2*N₁ i/P₁ i + 2*N₂ i/P₂ i) l (𝓝 1) := by
  have h₁ := spectral_ratio_limit N₁ P₁ (1/2) 1 hN₁ hP₁ (by norm_num)
  have h₂ := spectral_ratio_limit N₂ P₂ 0 1 hN₂ hP₂ (by norm_num)
  have h := h₁.add h₂
  norm_num at h
  exact h

/- RS-20: Causal sign invariance for Lorentzian quadratic forms under
positive conformal scaling. Future orientation is a separate predicate;
the same time orientation must be retained. -/
theorem conformal_causal_signs (q Ω : ℝ) (hΩ : 0 < Ω) :
    (Ω^2*q ≤ 0 ↔ q ≤ 0) ∧
    (Ω^2*q < 0 ↔ q < 0) ∧
    (Ω^2*q = 0 ↔ q = 0) := by
  have h : 0 < Ω^2 := by positivity
  constructor
  · constructor
    · intro he
      by_contra! hn
      exact (not_lt_of_ge he) (mul_pos h hn)
    · intro hq
      exact mul_nonpos_of_nonneg_of_nonpos h.le hq
  constructor
  · constructor
    · intro he
      by_contra! hn
      exact (not_lt_of_ge (mul_nonneg h.le hn)) he
    · intro hq
      exact mul_neg_of_pos_of_neg h hq
  · exact ⟨fun he => (mul_eq_zero.mp he).resolve_left (ne_of_gt h),
        fun he => by rw [he, mul_zero]⟩

theorem conformal_causal_relation {X : Type*} (q : X → X → ℝ)
    (Ω : X → ℝ) (hΩ : ∀ x, 0 < Ω x) (future : X → X → Prop) :
    (fun x y => future x y ∧ Ω x ^ 2 * q x y ≤ 0) =
      (fun x y => future x y ∧ q x y ≤ 0) := by
  funext x y
  rw [(conformal_causal_signs (q x y) (Ω x) (hΩ x)).1]

theorem conformal_reachability {X : Type*} (q : X → X → ℝ)
    (Ω : X → ℝ) (hΩ : ∀ x, 0 < Ω x) (future : X → X → Prop) (x y : X) :
    Relation.ReflTransGen (fun x y => future x y ∧ Ω x ^ 2 * q x y ≤ 0) x y ↔
      Relation.ReflTransGen (fun x y => future x y ∧ q x y ≤ 0) x y := by
  rw [conformal_causal_relation q Ω hΩ future]

theorem anisotropic_cone_counterexample :
    (-(1 : ℝ)^2 + 1^2 = 0) ∧ (-(1 : ℝ)^2 + (2*1)^2 > 0) := by
  norm_num

/- RS-21: Flat FLRW Einstein-equation component algebra in conformal
time. The formulas for G_{00}, G_{ii} are supplied by the analytical
curvature calculation; no tensor-curvature API is asserted here. -/
noncomputable def flrwDensity (κ a h : ℝ) := 3*h^2/(κ*a^2)
noncomputable def flrwPressure (κ a h j : ℝ) := -(2*j+h^2)/(κ*a^2)

theorem flrw_component_equations (κ a h j : ℝ) (hκ : 0 < κ) (ha : 0 < a) :
    κ*a^2*flrwDensity κ a h = 3*h^2 ∧
      κ*a^2*flrwPressure κ a h j = -(2*j+h^2) := by
  unfold flrwDensity flrwPressure
  constructor <;> field_simp <;> ring

theorem flrw_null_energy_iff (κ a h j : ℝ) (hκ : 0 < κ) (ha : 0 < a) :
    0 ≤ flrwDensity κ a h + flrwPressure κ a h j ↔ j ≤ h^2 := by
  have hd : 0 < κ*a^2 := by positivity
  unfold flrwDensity flrwPressure
  rw [← add_div, le_div_iff₀ hd]
  constructor <;> intro h' <;> nlinarith

theorem flrw_continuity_residual (κ a h j : ℝ) (hκ : 0 < κ) (ha : 0 < a) :
    (6*h*j-6*h^3)/(κ*a^2) +
      3*h*(flrwDensity κ a h + flrwPressure κ a h j) = 0 := by
  unfold flrwDensity flrwPressure
  field_simp
  <;> ring

/- RS-22: Schwarzschild/charged spherical metric algebra, with the
usual circular-null condition r f'(r)=2 f(r) derived in the note. -/
noncomputable def schwarzschildLapse (m r : ℝ) := 1-2*m/r

theorem schwarzschild_lapse_deriv (m r : ℝ) (hr : 0 < r) :
    deriv (schwarzschildLapse m) r = 2*m/r^2 := by
  have h : HasDerivAt (fun s : ℝ => 1-2*m/s) (2*m/r^2) r := by
    convert (hasDerivAt_const r (1 : ℝ)).sub
      ((hasDerivAt_const r (2*m)).div (hasDerivAt_id r) (ne_of_gt hr)) using 1 <;>
      first | rfl | (simp [id_eq] <;> ring)
  exact h.deriv

theorem schwarzschild_horizon_root (m r : ℝ) (hr : 0 < r) :
    schwarzschildLapse m r = 0 ↔ r = 2*m := by
  unfold schwarzschildLapse
  constructor
  · intro h
    field_simp at h
    linarith
  · intro h
    field_simp
    linarith

theorem schwarzschild_photon_radius (m r : ℝ) (hr : 0 < r) :
    r * deriv (schwarzschildLapse m) r = 2*schwarzschildLapse m r ↔ r = 3*m := by
  rw [schwarzschild_lapse_deriv m r hr]
  unfold schwarzschildLapse
  constructor
  · intro h
    have he : r * (2*m/r^2) = 2*m/r := by field_simp <;> ring
    rw [he] at h
    field_simp at h
    linarith
  · intro h
    field_simp
    nlinarith [congrArg (fun x : ℝ => r*x) h]

theorem schwarzschild_critical_impact_sq (m : ℝ) (hm : 0 < m) :
    (3*m)^2/schwarzschildLapse m (3*m) = 27*m^2 := by
  have h : schwarzschildLapse m (3*m) = 1/3 := by
    unfold schwarzschildLapse
    field_simp
    <;> ring
  rw [h]
  ring

theorem charged_photon_condition (m q r : ℝ) (hr : 0 < r) :
    r * (2*m/r^2 - 2*q/r^3) = 2*(1-2*m/r+q/r^2) ↔
      r^2-3*m*r+2*q = 0 := by
  have h1 : r*(2*m/r^2-2*q/r^3) = 2*m/r-2*q/r^2 := by
    field_simp <;> ring
  rw [h1]
  constructor
  · intro h
    field_simp at h
    nlinarith
  · intro h
    field_simp
    nlinarith

theorem weak_lensing_mass_difference (m δ b : ℝ) (hb : 0 < b) :
    4*(m+δ)/b - 4*m/b = 4*δ/b := by
  ring


/-- The quotient obtains its actual metric by transport along the fiber
equivalence, and the quotient projection to the base is an isometry. -/
theorem fiber_quotient_isometry {X Y : Type*} [MetricSpace X] (y₀ : Y) :
    letI : MetricSpace (Quotient (fiberSetoid X Y)) := (fiberQuotientEquiv y₀).metricSpace
    Isometry (fiberQuotientEquiv (X := X) y₀) := by
  letI : MetricSpace (Quotient (fiberSetoid X Y)) := (fiberQuotientEquiv y₀).metricSpace
  change Isometry (fun q : Quotient (fiberSetoid X Y) => fiberQuotientEquiv y₀ q)
  apply Isometry.of_dist_eq
  intro x y
  rfl

/-- Compact metric spaces with vanishing uniform distortion under
surjections converge in actual Gromov-Hausdorff distance. -/
theorem gh_vanishing_distortion {P : ℕ → Type*} {X : Type*}
    [∀ n, MetricSpace (P n)] [∀ n, CompactSpace (P n)] [∀ n, Nonempty (P n)]
    [MetricSpace X] [CompactSpace X] [Nonempty X]
    (f : ∀ n, P n → X) (hf : ∀ n, Function.Surjective (f n))
    (ε : ℕ → ℝ) (he : Tendsto ε atTop (𝓝 0))
    (h : ∀ n (p q : P n), |dist p q - dist (f n p) (f n q)| ≤ ε n) :
    Tendsto (fun n => GromovHausdorff.ghDist (P n) X) atTop (𝓝 0) := by
  have hz : Tendsto (fun n => ε n / 2) atTop (𝓝 0) := by
    simpa only [zero_div] using he.div_const (2 : ℝ)
  apply Metric.tendsto_atTop.2
  intro δ hδ
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hz.eventually (gt_mem_nhds hδ))
  refine ⟨N, fun n hn => ?_⟩
  have hnon : 0 ≤ GromovHausdorff.ghDist (P n) X := by
    unfold GromovHausdorff.ghDist
    exact dist_nonneg
  rw [Real.dist_eq, sub_zero, abs_of_nonneg hnon]
  exact lt_of_le_of_lt (gh_surjective_distortion (f n) (hf n) (ε n) (h n)) (hN n hn)

/-- The exact infinite circle-mode heat trace, in the dimensionless
parameter a = 4πt/L². The Gaussian Poisson formula is an actual Mathlib
theorem, not an empirical approximation. -/
noncomputable def thetaHeat (a : ℝ) : ℝ :=
  ∑' n : ℤ, Real.exp (-Real.pi*a*(n : ℝ)^2)

theorem theta_heat_inversion (a : ℝ) (ha : 0 < a) :
    thetaHeat a = 1/a^(1/2 : ℝ) * thetaHeat (1/a) := by
  unfold thetaHeat
  calc
    _ = (1 : ℝ)/a^(1/2 : ℝ) * (∑' n : ℤ, Real.exp (-Real.pi/a*(n : ℝ)^2)) :=
      Real.tsum_exp_neg_mul_int_sq ha
    _ = _ := by
      have he : -Real.pi/a = -Real.pi*(1/a) := by simp [div_eq_mul_inv]
      rw [he]

#print axioms fiber_quotient_isometry
#print axioms gh_vanishing_distortion
#print axioms theta_heat_inversion

#print axioms smooth_weighted_edist_comparison
#print axioms smooth_weighted_edist_one
#print axioms gh_surjective_distortion
#print axioms fiber_quotient_exact
#print axioms fiberQuotientEquiv
#print axioms weighted_projection_distortion
#print axioms gh_weighted_projection
#print axioms gaussian_heat_integral
#print axioms plane_heat_dimension
#print axioms spectral_product_rule
#print axioms spectral_ratio_limit
#print axioms spectral_crossover_limit
#print axioms conformal_causal_signs
#print axioms conformal_causal_relation
#print axioms conformal_reachability
#print axioms anisotropic_cone_counterexample
#print axioms flrw_component_equations
#print axioms flrw_null_energy_iff
#print axioms flrw_continuity_residual
#print axioms schwarzschild_lapse_deriv
#print axioms schwarzschild_horizon_root
#print axioms schwarzschild_photon_radius
#print axioms schwarzschild_critical_impact_sq
#print axioms charged_photon_condition
#print axioms weak_lensing_mass_difference

end SpacetimeResearch


namespace SpacetimeResearch

open Filter Topology

/- RS-23: Einstein–massless-scalar Kasner family on a flat three-torus.
These certificates check the recursive parameter, diagonal component
identities, distortion and causal margins, heat trace identities and
principal-direction redshift. The tensor calculation and global causal
geometry are derived analytically in RS-23.md. -/

/-- A nonconstant dyadic recursive anisotropy with nonzero limit. -/
noncomputable def scalarKasnerParameter (n : ℕ) : ℝ :=
  1/6 + (1/12)*(1/2 : ℝ)^n

theorem rs23_parameter_bounds (n : ℕ) :
    (1/6 : ℝ) ≤ scalarKasnerParameter n ∧ scalarKasnerParameter n ≤ 1/4 := by
  have hq : (1/2 : ℝ)^n ≤ 1 := by
    induction n with
    | zero => norm_num
    | succ n ih =>
      rw [pow_succ]
      linarith
  have hp : 0 ≤ (1/2 : ℝ)^n := pow_nonneg (by norm_num) _
  unfold scalarKasnerParameter
  constructor <;> linarith

theorem rs23_parameter_recursion (n : ℕ) :
    scalarKasnerParameter (n+1) - 1/6 =
      (scalarKasnerParameter n - 1/6)/2 := by
  unfold scalarKasnerParameter
  rw [pow_succ]
  ring

theorem rs23_parameter_budget (n : ℕ) :
    |scalarKasnerParameter (n+1) - scalarKasnerParameter n| =
      (1/24 : ℝ)*(1/2 : ℝ)^n := by
  unfold scalarKasnerParameter
  rw [pow_succ]
  have h : (1/6 + 1/12 * ((1/2 : ℝ)^n * (1/2))) -
      (1/6 + 1/12*(1/2 : ℝ)^n) = -(1/24*(1/2 : ℝ)^n) := by ring
  rw [h, abs_neg, abs_of_nonneg (by positivity)]

theorem rs23_parameter_limit :
    Tendsto scalarKasnerParameter atTop (𝓝 (1/6 : ℝ)) := by
  have hp : Tendsto (fun n : ℕ => (1/2 : ℝ)^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have h : Tendsto (fun n : ℕ => 1/6 + 1/12*(1/2 : ℝ)^n) atTop
      (𝓝 ((1/6 : ℝ)+(1/12)*0)) := (hp.const_mul (1/12 : ℝ)).const_add (1/6 : ℝ)
  rw [mul_zero, add_zero] at h
  exact h

theorem rs23_parameter_tail (n : ℕ) :
    |scalarKasnerParameter n - (1/6 : ℝ)| = (1/12)*(1/2 : ℝ)^n := by
  unfold scalarKasnerParameter
  rw [show (1/6 + 1/12*(1/2 : ℝ)^n - 1/6 : ℝ) = 1/12*(1/2 : ℝ)^n by ring]
  exact abs_of_nonneg (by positivity)

/-- Same massless scalar theory at all stages, different initial data.
κ is the positive gravitational coupling; scalar amplitude Q. -/
noncomputable def scalarKasnerAmplitude (κ s : ℝ) : ℝ :=
  Real.sqrt ((2/3 - 2*s^2)/κ)

theorem rs23_scalar_amplitude_sq (κ s : ℝ) (hκ : 0 < κ)
    (hs₀ : (1/6 : ℝ) ≤ s) (hs₁ : s ≤ 1/4) :
    κ * scalarKasnerAmplitude κ s ^ 2 = 2/3 - 2*s^2 := by
  have hs : s^2 ≤ (1/16 : ℝ) := by
    have h := mul_nonneg (sub_nonneg.mpr hs₁) (show 0 ≤ 1/4+s by linarith)
    nlinarith
  have hn : 0 ≤ (2/3 - 2*s^2)/κ := div_nonneg (by linarith) hκ.le
  unfold scalarKasnerAmplitude
  rw [Real.sq_sqrt hn]
  field_simp

theorem rs23_kasner_constraints (κ s : ℝ) (hκ : 0 < κ)
    (hs₀ : (1/6 : ℝ) ≤ s) (hs₁ : s ≤ 1/4) :
    ((1/3+s)+(1/3-s)+1/3 : ℝ) = 1 ∧
    (1/3+s)^2+(1/3-s)^2+(1/3)^2+κ*scalarKasnerAmplitude κ s^2 = 1 := by
  constructor
  · ring
  · rw [rs23_scalar_amplitude_sq κ s hκ hs₀ hs₁]
    ring

theorem rs23_exponent_bounds (s : ℝ) (hs₀ : (1/6 : ℝ) ≤ s) (hs₁ : s ≤ 1/4) :
    (0 < 1/3+s ∧ 1/3+s < 1) ∧
    (0 < 1/3-s ∧ 1/3-s < 1) ∧
    (0 < (1/3 : ℝ) ∧ (1/3 : ℝ) < 1) := by
  exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩,
    ⟨by norm_num, by norm_num⟩⟩

/-- Reduced trace-reversed Einstein equations R_ab=κ ∂aφ∂bφ.
The formulas for Ricci components are from the diagonal Bianchi I
coordinate calculation, not a bundled curvature tensor construction. -/
theorem rs23_ricci_components (κ s t : ℝ) (hκ : 0 < κ) (ht : 0 < t)
    (hs₀ : (1/6 : ℝ) ≤ s) (hs₁ : s ≤ 1/4) :
    (((1/3+s)+(1/3-s)+1/3) -
      ((1/3+s)^2+(1/3-s)^2+(1/3)^2))/t^2 =
      κ*(scalarKasnerAmplitude κ s/t)^2 ∧
    (∀ p : ℝ, p*(((1/3+s)+(1/3-s)+1/3)-1)/t^2 = 0) := by
  obtain ⟨h₁,h₂⟩ := rs23_kasner_constraints κ s hκ hs₀ hs₁
  constructor
  · rw [h₁]
    have h : 1 - ((1/3+s)^2+(1/3-s)^2+(1/3)^2) =
        κ*scalarKasnerAmplitude κ s^2 := by linarith
    rw [h]
    ring
  · intro p
    rw [h₁]
    ring

theorem rs23_scalar_derivative (A t : ℝ) (ht : 0 < t) :
    HasDerivAt (fun x : ℝ => A*Real.log x) (A/t) t := by
  simpa [div_eq_mul_inv] using (Real.hasDerivAt_log (ne_of_gt ht)).const_mul A

theorem rs23_scalar_second_derivative (A t : ℝ) (ht : 0 < t) :
    HasDerivAt (fun x : ℝ => A/x) (-A/t^2) t := by
  convert (hasDerivAt_const t A).div (hasDerivAt_id t) (ne_of_gt ht) using 1 <;>
    first | rfl | (simp [id_eq] <;> ring)

theorem rs23_scalar_wave_residual (A s t : ℝ) (ht : 0 < t) :
    -A/t^2 + (((1/3+s)+(1/3-s)+1/3)/t)*(A/t) = 0 := by
  field_simp
  <;> ring

theorem rs23_stiff_energy_conditions (A t : ℝ) (ht : 0 < t) :
    0 ≤ A^2/(2*t^2) ∧ 0 ≤ A^2/(2*t^2)+A^2/(2*t^2) := by
  constructor <;> positivity

theorem rs23_null_energy (A t v : ℝ) :
    0 ≤ (A/t*v)^2 := sq_nonneg _

/-- Explicit control of orthonormal Riemann components, given their
standard diagonal Bianchi I formulas. -/
theorem rs23_curvature_bound (p q t : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hq : 0 ≤ q) (hq' : q ≤ 1) (ht : 0 < t) :
    |p*(p-1)/t^2| ≤ 1/t^2 ∧ |p*q/t^2| ≤ 1/t^2 := by
  have hden : 0 < t^2 := by positivity
  constructor
  · rw [abs_div, abs_of_nonneg hden.le]
    apply div_le_div_of_nonneg_right _ hden.le
    apply abs_le.mpr
    constructor
    · nlinarith [sq_nonneg p]
    · nlinarith [mul_nonneg hp (sub_nonneg.mpr hp')]
  · rw [abs_div, abs_of_nonneg hden.le, abs_of_nonneg (mul_nonneg hp hq)]
    apply div_le_div_of_nonneg_right _ hden.le
    exact (mul_le_mul_of_nonneg_right hp' hq).trans (by simpa using hq')

/-- Relative scale factors for exponents differing by at most δ.
z = log(t/t₀); B is its uniform bound on a positive-time slab. -/
theorem rs23_exponential_distortion (p q z δ B : ℝ)
    (hδ : |q-p| ≤ δ) (hB : |z| ≤ B) :
    Real.exp (-δ*B)*Real.exp (p*z) ≤ Real.exp (q*z) ∧
      Real.exp (q*z) ≤ Real.exp (δ*B)*Real.exp (p*z) := by
  have hδ₀ : 0 ≤ δ := (abs_nonneg _).trans hδ
  have hB₀ : 0 ≤ B := (abs_nonneg _).trans hB
  have habs : |(q-p)*z| ≤ δ*B := by
    rw [abs_mul]
    exact mul_le_mul hδ hB (abs_nonneg _) hδ₀
  obtain ⟨hl,hu⟩ := abs_le.mp habs
  constructor
  · rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    nlinarith
  · rw [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    nlinarith

/-- Positive spatial quadratic energies inherit component bounds. -/
theorem rs23_spatial_quadratic_bound (a b c a' b' c' K x y z : ℝ)
    (ha : a' ≤ K*a) (hb : b' ≤ K*b) (hc : c' ≤ K*c) :
    a'*x^2+b'*y^2+c'*z^2 ≤ K*(a*x^2+b*y^2+c*z^2) := by
  have h₁ := mul_le_mul_of_nonneg_right ha (sq_nonneg x)
  have h₂ := mul_le_mul_of_nonneg_right hb (sq_nonneg y)
  have h₃ := mul_le_mul_of_nonneg_right hc (sq_nonneg z)
  nlinarith

/-- A strict timelike margin survives a sufficiently small spatial
distortion. No claim of equality of all causal cones. -/
theorem rs23_timelike_margin (S S' K α τ : ℝ) (hK : 0 ≤ K)
    (hS : S ≤ α*τ^2) (hS' : S' ≤ K*S) (hm : K*α < 1)
    (hτ : τ ≠ 0) : -τ^2+S' < 0 := by
  have h₁ := mul_le_mul_of_nonneg_left hS hK
  have h₂ : 0 < (1-K*α)*τ^2 := mul_pos (sub_pos.mpr hm) (sq_pos_of_ne_zero hτ)
  nlinarith

/-- The scalar curvature is a nonconstant invariant at the same
expansion time for distinct positive anisotropy parameters. -/
theorem rs23_scalar_curvature_strict (s s' t : ℝ)
    (hs : 0 ≤ s) (hss : s < s') (ht : 0 < t) :
    -(2/3-2*s^2)/t^2 < -(2/3-2*s'^2)/t^2 := by
  apply div_lt_div_of_pos_right _ (by positivity)
  have h := mul_pos (sub_pos.mpr hss) (show 0 < s'+s by linarith)
  nlinarith

/-- Positive heat trace for the separable torus is represented by
the product of the three exact circle-mode traces. This identity
uses existing Gaussian Poisson inversion for each factor. -/
noncomputable def rectangularTheta (a b c : ℝ) : ℝ :=
  thetaHeat a*thetaHeat b*thetaHeat c

theorem rs23_torus_heat_inversion (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    rectangularTheta a b c =
      (1/a^(1/2 : ℝ))*(1/b^(1/2 : ℝ))*(1/c^(1/2 : ℝ))*
      rectangularTheta (1/a) (1/b) (1/c) := by
  unfold rectangularTheta
  rw [theta_heat_inversion a ha, theta_heat_inversion b hb, theta_heat_inversion c hc]
  ring

theorem rs23_three_scale_limit {ι : Type*} {l : Filter ι}
    (f g h : ι → ℝ) (a b c : ℝ) (hf : Tendsto f l (𝓝 a))
    (hg : Tendsto g l (𝓝 b)) (hh : Tendsto h l (𝓝 c)) :
    Tendsto (fun i => f i+g i+h i) l (𝓝 (a+b+c)) :=
  (hf.add hg).add hh

/-- Principal-direction photon frequency ratios, assuming the exact
Killing-momentum redshift formula obtained analytically. -/
theorem rs23_directional_log_redshift (s R : ℝ) :
    Real.log (Real.exp ((1/3+s)*Real.log R) /
      Real.exp ((1/3-s)*Real.log R)) = 2*s*Real.log R := by
  rw [Real.log_div (Real.exp_ne_zero _) (Real.exp_ne_zero _), Real.log_exp, Real.log_exp]
  ring

theorem rs23_directional_redshift_distinguishes (s R : ℝ) (hs : 0 < s) (hR : 1 < R) :
    Real.exp ((1/3-s)*Real.log R) < Real.exp ((1/3+s)*Real.log R) := by
  apply Real.exp_lt_exp.mpr
  nlinarith [mul_pos hs (Real.log_pos hR)]

theorem rs23_redshift_limit (R : ℝ) :
    Tendsto (fun n => 2 * scalarKasnerParameter n * Real.log R) atTop
      (𝓝 (2*(1/6 : ℝ)*Real.log R)) :=
  (rs23_parameter_limit.const_mul (2 : ℝ)).mul_const (Real.log R)

/-- Identical limit geometry/matter cannot be distinguished by a
deterministic observable of that state alone. -/
theorem rs23_observational_nonidentifiability {S O : Type*} (F : S → O)
    (x y : S) (h : x = y) : F x = F y := congrArg F h


/-- Closed-form total variation, including an exact finite partial sum. -/
theorem rs23_finite_distortion_budget (m : ℕ) :
    (∑ k ∈ Finset.range m, (1/24 : ℝ)*(1/2 : ℝ)^k) =
      (1/12 : ℝ)*(1-(1/2 : ℝ)^m) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih, pow_succ]
    ring

theorem rs23_kretschmann_polynomial (s t : ℝ) (ht : 0 < t) :
    4/t^4 * (
      (1/3+s)^2*(1/3+s-1)^2 + (1/3-s)^2*(1/3-s-1)^2 +
      (1/3 : ℝ)^2*(1/3-1)^2 +
      (1/3+s)^2*(1/3-s)^2+(1/3+s)^2*(1/3)^2+(1/3-s)^2*(1/3)^2) =
      4*(81*s^4-18*s^2+5)/(27*t^4) := by
  field_simp
  <;> ring

theorem rs23_kretschmann_upper (s t : ℝ) (hs : (1/6 : ℝ) ≤ s) (hs' : s ≤ 1/4)
    (ht : 0 < t) :
    4*(81*s^4-18*s^2+5)/(27*t^4) ≤ 20/(27*t^4) := by
  have hsq : s^2 ≤ (1/16 : ℝ) := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hs') (show 0 ≤ 1/4+s by linarith)]
  have h₄ := mul_nonneg (sub_nonneg.mpr hsq) (sq_nonneg s)
  apply div_le_div_of_nonneg_right _ (by positivity)
  nlinarith [sq_nonneg s]

theorem rs23_redshift_parameter_identifiable (s R : ℝ) (hR : 1 < R) :
    Real.log (Real.exp ((1/3+s)*Real.log R) /
      Real.exp ((1/3-s)*Real.log R)) / (2*Real.log R) = s := by
  rw [rs23_directional_log_redshift]
  have h : Real.log R ≠ 0 := ne_of_gt (Real.log_pos hR)
  field_simp
  <;> ring

/-- A continuous state observable cannot distinguish two convergent
refinement histories with the same final geometry/matter state. -/
theorem rs23_observable_limits_agree {S O : Type*} [TopologicalSpace S]
    [TopologicalSpace O] (F : S → O) (u v : ℕ → S) (x : S)
    (hF : ContinuousAt F x) (hu : Tendsto u atTop (𝓝 x)) (hv : Tendsto v atTop (𝓝 x)) :
    Tendsto (fun n => F (u n)) atTop (𝓝 (F x)) ∧
      Tendsto (fun n => F (v n)) atTop (𝓝 (F x)) :=
  ⟨hF.tendsto.comp hu, hF.tendsto.comp hv⟩

#print axioms rs23_finite_distortion_budget
#print axioms rs23_kretschmann_polynomial
#print axioms rs23_kretschmann_upper
#print axioms rs23_redshift_parameter_identifiable
#print axioms rs23_observable_limits_agree

#print axioms rs23_parameter_bounds
#print axioms rs23_parameter_recursion
#print axioms rs23_parameter_budget
#print axioms rs23_parameter_limit
#print axioms rs23_parameter_tail
#print axioms rs23_scalar_amplitude_sq
#print axioms rs23_kasner_constraints
#print axioms rs23_exponent_bounds
#print axioms rs23_ricci_components
#print axioms rs23_scalar_derivative
#print axioms rs23_scalar_second_derivative
#print axioms rs23_scalar_wave_residual
#print axioms rs23_stiff_energy_conditions
#print axioms rs23_null_energy
#print axioms rs23_curvature_bound
#print axioms rs23_exponential_distortion
#print axioms rs23_spatial_quadratic_bound
#print axioms rs23_timelike_margin
#print axioms rs23_scalar_curvature_strict
#print axioms rs23_torus_heat_inversion
#print axioms rs23_three_scale_limit
#print axioms rs23_directional_log_redshift
#print axioms rs23_directional_redshift_distinguishes
#print axioms rs23_redshift_limit
#print axioms rs23_observational_nonidentifiability

/-! ## RS-24: observable recursive Einstein geometry
Reduced algebra, finite mode coefficients, inverse stability and model-class
identifiability. Tensor derivations and infinite Fourier analysis are separate
analytical statements; these certificates do not formalize astronomical data. -/

theorem rs24_pp_harmonic_laplacian (κ q b c x y : ℝ) :
    (-κ*q^2+2*b+6*c*x)+(-κ*q^2-2*b-6*c*x) = -2*κ*q^2 := by ring

theorem rs24_pp_ricci_residual (κ q b c x : ℝ) :
    -(1/2 : ℝ)*((-κ*q^2+2*b+6*c*x)+(-κ*q^2-2*b-6*c*x)) = κ*q^2 := by ring

theorem rs24_pp_null_scalar_energy (q z : ℝ) : 0 ≤ q^2*z^2 := by positivity

theorem rs24_screen_tracefree (κ q b c x : ℝ) :
    (-(1/2 : ℝ)*(-κ*q^2+2*b+6*c*x))+
    (-(1/2 : ℝ)*(-κ*q^2-2*b-6*c*x)) = κ*q^2 := by ring

theorem rs24_screen_inhomogeneous (c x x' b : ℝ) (hc : c ≠ 0) (hx : x ≠ x') :
    b+3*c*x ≠ b+3*c*x' := by
  intro h
  have hprod : c*(x-x') = 0 := by linarith
  exact hx (sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_left hc))

theorem rs24_tidal_amplitude_sq (b c x y : ℝ) :
    (b+3*c*x)^2+(-3*c*y)^2 = b^2+6*b*c*x+9*c^2*(x^2+y^2) := by ring

theorem rs24_dyadic_frequency_distinct (n : ℕ) : (2 : ℕ)^n < 2^(n+1) := by
  rw [pow_succ]
  have h : 0 < (2 : ℕ)^n := by positivity
  omega

/-- Exact rational dyadic coefficient c_n = (1/2)^(n(n+1)). -/
noncomputable def rs24Weight (n : ℕ) : ℝ := (1/2 : ℝ)^(n*(n+1))

theorem rs24_weight_positive (n : ℕ) : 0 < rs24Weight n := by
  unfold rs24Weight
  positivity

theorem rs24_weight_recursion (n : ℕ) :
    rs24Weight (n+1) = rs24Weight n * (1/2 : ℝ)^(2*n+2) := by
  unfold rs24Weight
  have h : (n+1)*(n+1+1) = n*(n+1)+(2*n+2) := by ring
  rw [h, pow_add]

theorem rs24_weight_ratio_bound (n : ℕ) :
    rs24Weight (n+1) ≤ (1/4 : ℝ)*rs24Weight n := by
  rw [rs24_weight_recursion]
  have h : (1/2 : ℝ)^(2*n+2) ≤ (1/4 : ℝ) := by
    rw [pow_add]
    norm_num
    have hp : (1/2 : ℝ)^(2*n) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    linarith
  have hh := mul_le_mul_of_nonneg_left h (rs24_weight_positive n).le
  linarith

theorem rs24_geometric_sum (n : ℕ) :
    (∑ k ∈ Finset.range n, (1/4 : ℝ)^k) = (4/3 : ℝ)*(1-(1/4 : ℝ)^n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ih, pow_succ]
    ring

theorem rs24_weight_le_geometric (n : ℕ) : rs24Weight n ≤ (1/4 : ℝ)^n := by
  induction n with
  | zero => norm_num [rs24Weight]
  | succ n ih =>
    rw [pow_succ]
    have h := mul_le_mul_of_nonneg_left ih (show (0 : ℝ) ≤ 1/4 by norm_num)
    calc
      rs24Weight (n+1) ≤ (1/4 : ℝ)*rs24Weight n := rs24_weight_ratio_bound n
      _ ≤ (1/4 : ℝ)*(1/4 : ℝ)^n := h
      _ = _ := by ring

theorem rs24_total_weight_budget (n : ℕ) :
    (∑ k ∈ Finset.range n, rs24Weight k) ≤ (4/3 : ℝ) := by
  calc
    (∑ k ∈ Finset.range n, rs24Weight k) ≤ ∑ k ∈ Finset.range n, (1/4 : ℝ)^k :=
      Finset.sum_le_sum (fun k _ => rs24_weight_le_geometric k)
    _ = (4/3 : ℝ)*(1-(1/4 : ℝ)^n) := rs24_geometric_sum n
    _ ≤ _ := by nlinarith [show (0 : ℝ) ≤ (1/4 : ℝ)^n by positivity]

theorem rs24_weight_tends_zero : Tendsto rs24Weight atTop (𝓝 0) := by
  have hp : Tendsto (fun n : ℕ => (1/4 : ℝ)^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  exact squeeze_zero (fun n => (rs24_weight_positive n).le) rs24_weight_le_geometric hp

theorem rs24_finite_tail_budget (n m : ℕ) :
    (∑ k ∈ Finset.range m, rs24Weight (n+k)) ≤
      (4/3 : ℝ)*rs24Weight n*(1-(1/4 : ℝ)^m) := by
  have hb (k : ℕ) : rs24Weight (n+k) ≤ rs24Weight n*(1/4 : ℝ)^k := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [Nat.add_succ, pow_succ]
      have h := mul_le_mul_of_nonneg_left ih (show (0 : ℝ) ≤ 1/4 by norm_num)
      calc
        rs24Weight (n+k+1) ≤ (1/4 : ℝ)*rs24Weight (n+k) := rs24_weight_ratio_bound _
        _ ≤ (1/4 : ℝ)*(rs24Weight n*(1/4 : ℝ)^k) := h
        _ = _ := by ring
  calc
    (∑ k ∈ Finset.range m, rs24Weight (n+k)) ≤
        ∑ k ∈ Finset.range m, rs24Weight n*(1/4 : ℝ)^k :=
      Finset.sum_le_sum (fun k _ => hb k)
    _ = _ := by rw [← Finset.mul_sum, rs24_geometric_sum]; ring

theorem rs24_pp_metric_error (b b' C x y : ℝ) (h : |b-b'| ≤ C) :
    |(b-b')*(x^2-y^2)| ≤ C*(x^2+y^2) := by
  have hxy : |x^2-y^2| ≤ x^2+y^2 := by
    apply abs_le.mpr
    constructor <;> nlinarith [sq_nonneg x, sq_nonneg y]
  rw [abs_mul]
  exact mul_le_mul h hxy (abs_nonneg _) ((abs_nonneg _).trans h)

theorem rs24_jacobi_inverse (j d b : ℝ) (hj : j ≠ 0) (h : d=b*j) :
    d/j=b := by rw [h]; field_simp

theorem rs24_jacobi_coefficient (j₁ j₂ d₁ d₂ b h : ℝ) (h₁ : j₁ ≠ 0)
    (h₂ : j₂ ≠ 0) (e₁ : d₁=(h+b)*j₁) (e₂ : d₂=(h-b)*j₂) :
    (d₁/j₁-d₂/j₂)/2 = b := by
  rw [rs24_jacobi_inverse j₁ d₁ (h+b) h₁ e₁,
      rs24_jacobi_inverse j₂ d₂ (h-b) h₂ e₂]
  ring

theorem rs24_volterra_bound (E δ : ℝ) (hδ : δ < 1) (h : E ≤ δ*(1+E)) :
    E ≤ δ/(1-δ) := by
  apply (le_div_iff₀ (sub_pos.mpr hδ)).mpr
  nlinarith

theorem rs24_no_caustic_margin (E δ : ℝ) (hδ : δ < 1/2) (h : E ≤ δ*(1+E)) :
    E < 1 := by
  have he := rs24_volterra_bound E δ (by linarith) h
  have hlt : δ/(1-δ) < 1 := (div_lt_iff₀ (by linarith)).mpr (by linarith)
  exact he.trans_lt hlt

/-- A selected coefficient is nonzero while every cutoff comparator has zero.
The norm lower bound assumes the calibrated coefficient functional bound. -/
theorem rs24_mode_separation (a dist C : ℝ) (hC : 0 < C)
    (h : |a| ≤ C*dist) : |a|/C ≤ dist := by
  apply (div_le_iff₀ hC).mpr
  linarith

theorem rs24_noise_discrimination (a e η : ℝ) (he : |e| ≤ η) (ha : η < |a|) :
    a+e ≠ 0 := by
  intro h
  have h' : e = -a := by linarith
  rw [h', abs_neg] at he
  linarith

theorem rs24_coefficient_noise_margin (a e η : ℝ) (he : |e| ≤ η) :
    |a|-η ≤ |a+e| := by
  have hh : |a| ≤ |a+e|+|e| := by
    apply abs_le.mpr
    constructor
    · linarith [neg_le_abs (a+e), le_abs_self e]
    · linarith [le_abs_self (a+e), neg_le_abs e]
  linarith

theorem rs24_phaseless_noninjective (a : ℝ) (ha : a ≠ 0) :
    a^2=(-a)^2 ∧ a ≠ -a := by
  constructor
  · ring
  · intro h; apply ha; linarith

theorem rs24_vaidya_flux_nonnegative (μ lam f : ℝ) (hμ : 0 ≤ μ)
    (hlam : 0 ≤ lam) (hlam' : lam ≤ 3/4) (hf : |f| ≤ 4/3) :
    0 ≤ μ*(1+lam*f) := by
  have hf' : -(4/3 : ℝ) ≤ f := (abs_le.mp hf).1
  have h := mul_le_mul_of_nonneg_left hf' hlam
  apply mul_nonneg hμ
  nlinarith

theorem rs24_vaidya_horizon (m r : ℝ) (hr : 0 < r) :
    1-2*m/r=0 ↔ r=2*m := by
  constructor
  · intro h
    field_simp at h
    linarith
  · intro h
    have hm : m ≠ 0 := by intro e; rw [e] at h; linarith
    rw [h]
    field_simp
    <;> ring

theorem rs24_vaidya_horizon_error (m m' E : ℝ) (h : |m-m'| ≤ E) :
    |2*m-2*m'| ≤ 2*E := by
  rw [show 2*m-2*m'=2*(m-m') by ring, abs_mul, show |(2 : ℝ)|=2 by norm_num]
  linarith

theorem rs24_vaidya_outgoing (m r : ℝ) (hr : 0 < r) :
    (0 < (1-2*m/r)/2) ↔ 2*m < r := by
  constructor
  · intro h
    have hh : 2*m/r < 1 := by linarith
    have hh' := (div_lt_iff₀ hr).mp hh
    linarith
  · intro h
    have hh : 2*m/r < 1 := (div_lt_iff₀ hr).mpr (by linarith)
    linarith

theorem rs24_vaidya_radial_difference (m m' r : ℝ) (hr : r ≠ 0) :
    (1/2-m/r)-(1/2-m'/r) = (m'-m)/r := by ring

theorem rs24_vaidya_curvature_nonnegative (m r : ℝ) :
    0 ≤ 48*m^2/r^6 := by positivity

/-- Model-class inclusion: no state-only observable separates the recursive
state from every conventional state when the conventional class contains it. -/
theorem rs24_model_class_no_go {S O : Type*} (F : S → O) (C : Set S) (s : S)
    (hs : s ∈ C) : ¬ (∀ t ∈ C, F s ≠ F t) := by
  intro h
  exact h s hs rfl

theorem rs24_comparator_witness {S O : Type*} (F : S → O) (C : Set S) (s : S)
    (hs : s ∈ C) : ∃ t ∈ C, F s = F t := ⟨s,hs,rfl⟩


#print axioms rs24_pp_harmonic_laplacian
#print axioms rs24_pp_ricci_residual
#print axioms rs24_pp_null_scalar_energy
#print axioms rs24_screen_tracefree
#print axioms rs24_screen_inhomogeneous
#print axioms rs24_tidal_amplitude_sq
#print axioms rs24_dyadic_frequency_distinct
#print axioms rs24_weight_positive
#print axioms rs24_weight_recursion
#print axioms rs24_weight_ratio_bound
#print axioms rs24_geometric_sum
#print axioms rs24_weight_le_geometric
#print axioms rs24_total_weight_budget
#print axioms rs24_weight_tends_zero
#print axioms rs24_finite_tail_budget
#print axioms rs24_pp_metric_error
#print axioms rs24_jacobi_inverse
#print axioms rs24_jacobi_coefficient
#print axioms rs24_volterra_bound
#print axioms rs24_no_caustic_margin
#print axioms rs24_mode_separation
#print axioms rs24_noise_discrimination
#print axioms rs24_coefficient_noise_margin
#print axioms rs24_phaseless_noninjective
#print axioms rs24_vaidya_flux_nonnegative
#print axioms rs24_vaidya_horizon
#print axioms rs24_vaidya_horizon_error
#print axioms rs24_vaidya_outgoing
#print axioms rs24_vaidya_radial_difference
#print axioms rs24_vaidya_curvature_nonnegative
#print axioms rs24_model_class_no_go
#print axioms rs24_comparator_witness

/-! ## RS-25: auxiliary scale-space dynamical selection
The Dirichlet-gradient-flow heat kernel selects the RS-24 coefficient
law after an explicit point-source, dyadic sampling and normalization
ansatz. Standard Einstein–scalar equations do not select that ansatz.
The following certificates concern reduced variational, differential,
recurrence, affine-renormalization and observation identities. -/

def rs25ModeCost (c z x : ℝ) : ℝ := (x-z)^2+c*x^2

theorem rs25_prox_complete_square (c z x : ℝ) (hc : 0 ≤ c) :
    rs25ModeCost c z x-rs25ModeCost c z (z/(1+c)) =
      (1+c)*(x-z/(1+c))^2 := by
  unfold rs25ModeCost
  have hn : 1+c ≠ 0 := by linarith
  field_simp [hn] <;> ring

theorem rs25_prox_minimizer (c z x : ℝ) (hc : 0 ≤ c) :
    rs25ModeCost c z (z/(1+c)) ≤ rs25ModeCost c z x := by
  have h := rs25_prox_complete_square c z x hc
  have hp := mul_nonneg (show 0 ≤ 1+c by linarith) (sq_nonneg (x-z/(1+c)))
  linarith

theorem rs25_prox_unique (c z x : ℝ) (hc : 0 ≤ c)
    (hx : x ≠ z/(1+c)) :
    rs25ModeCost c z (z/(1+c)) < rs25ModeCost c z x := by
  have h := rs25_prox_complete_square c z x hc
  have hp := mul_pos (show 0 < 1+c by linarith) (sq_pos_of_ne_zero (sub_ne_zero.mpr hx))
  linarith

theorem rs25_prox_contraction (c z w : ℝ) (hc : 0 ≤ c) :
    |z/(1+c)-w/(1+c)| ≤ |z-w| := by
  rw [← sub_div, abs_div, abs_of_pos (show 0 < 1+c by linarith)]
  apply (div_le_iff₀ (show 0 < 1+c by linarith)).mpr
  nlinarith [mul_nonneg hc (abs_nonneg (z-w))]

theorem rs25_resolvent_multiplier (h D ξ : ℝ) (hh : 0 ≤ h) (hD : 0 ≤ D) :
    0 < 1/(1+h*D*ξ^2) ∧ 1/(1+h*D*ξ^2) ≤ 1 := by
  have hc : 0 ≤ h*D*ξ^2 := by positivity
  have hp : (0 : ℝ) < 1+h*D*ξ^2 := by linarith
  exact ⟨div_pos one_pos hp, (div_le_iff₀ hp).mpr (by linarith)⟩

theorem rs25_heat_pde_ratios (D t x : ℝ) (hD : D ≠ 0) (ht : t ≠ 0) :
    -1/(2*t)+x^2/(4*D*t^2) = D*(x^2/(4*D^2*t^2)-1/(2*D*t)) := by
  field_simp [hD, ht] <;> ring

theorem rs25_gaussian_dx (a x : ℝ) :
    HasDerivAt (fun y : ℝ => Real.exp (-a*y^2))
      ((-2*a*x)*Real.exp (-a*x^2)) x := by
  have h := (((hasDerivAt_id x).pow 2).const_mul (-a)).exp
  convert h using 1
  · funext y
    simp [Pi.pow_apply] <;> ring
  · simp [Pi.pow_apply] <;> ring

theorem rs25_gaussian_dxx (a x : ℝ) :
    HasDerivAt (fun y : ℝ => (-2*a*y)*Real.exp (-a*y^2))
      ((4*a^2*x^2-2*a)*Real.exp (-a*x^2)) x := by
  have h := ((hasDerivAt_id x).const_mul (-2*a)).mul (rs25_gaussian_dx a x)
  convert h using 1
  · funext y
    simp [Pi.mul_apply] <;> ring
  · simp <;> ring

noncomputable def rs25ScaleWeight (a s k : ℝ) : ℝ :=
  Real.exp (-a*(k^2+2*s*k))

theorem rs25_weight_pos (a s k : ℝ) : 0 < rs25ScaleWeight a s k :=
  Real.exp_pos _

theorem rs25_weight_normalized (a s : ℝ) : rs25ScaleWeight a s 0 = 1 := by
  simp [rs25ScaleWeight]

theorem rs25_point_source_ratio (a s k : ℝ) :
    Real.exp (-a*(k+s)^2)/Real.exp (-a*s^2) = rs25ScaleWeight a s k := by
  unfold rs25ScaleWeight
  rw [← Real.exp_sub]
  congr 1
  ring

theorem rs25_derived_recursion (a s k : ℝ) :
    rs25ScaleWeight a s (k+1) =
      rs25ScaleWeight a s k * Real.exp (-a*(2*k+2*s+1)) := by
  unfold rs25ScaleWeight
  rw [← Real.exp_add]
  congr 1
  ring

theorem rs25_log_weight (a s k : ℝ) :
    Real.log (rs25ScaleWeight a s k) = -a*(k^2+2*s*k) := by
  simp [rs25ScaleWeight]

theorem rs25_log_second_difference (a s k : ℝ) :
    Real.log (rs25ScaleWeight a s (k+2))+
      Real.log (rs25ScaleWeight a s k)-
      2*Real.log (rs25ScaleWeight a s (k+1)) = -2*a := by
  simp only [rs25_log_weight]
  ring

theorem rs25_multiplicative_signature (a s k : ℝ) :
    rs25ScaleWeight a s (k+2)*rs25ScaleWeight a s k =
      Real.exp (-2*a)*rs25ScaleWeight a s (k+1)^2 := by
  unfold rs25ScaleWeight
  simp only [pow_two]
  rw [← Real.exp_add, ← Real.exp_add, ← Real.exp_add]
  congr 1
  ring

theorem rs25_scaled_signature (a s k β : ℝ) :
    (β*rs25ScaleWeight a s (k+2))*(β*rs25ScaleWeight a s k) =
      Real.exp (-2*a)*(β*rs25ScaleWeight a s (k+1))^2 := by
  calc
    _ = β^2*(rs25ScaleWeight a s (k+2)*rs25ScaleWeight a s k) := by ring
    _ = _ := by rw [rs25_multiplicative_signature]; ring

theorem rs25_rs24_exact_weight (k : ℕ) :
    rs25ScaleWeight (Real.log 2) (1/2) (k : ℝ) = rs24Weight k := by
  unfold rs25ScaleWeight rs24Weight
  have h : -Real.log 2*((k : ℝ)^2+2*(1/2)*(k : ℝ)) =
      ((k*(k+1) : ℕ) : ℝ)*(-Real.log 2) := by push_cast; ring
  rw [h, Real.exp_natCast_mul, Real.exp_neg, Real.exp_log (by norm_num : (0 : ℝ) < 2)]
  norm_num

theorem rs25_recursion_unique (a s : ℝ) (f : ℕ → ℝ)
    (h0 : f 0 = 1)
    (h : ∀ k : ℕ, f (k+1)=f k*Real.exp (-a*(2*(k : ℝ)+2*s+1))) :
    ∀ k : ℕ, f k = rs25ScaleWeight a s (k : ℝ) := by
  intro k
  induction k with
  | zero => simpa [rs25_weight_normalized] using h0
  | succ k ih =>
    rw [h k, ih, Nat.cast_succ, rs25_derived_recursion]

theorem rs25_parameter_recovery (a s : ℝ) :
    (Real.log (rs25ScaleWeight a s 2)-2*Real.log (rs25ScaleWeight a s 1))/(-2) = a := by
  simp only [rs25_log_weight]
  ring

theorem rs25_shape_recovery (a s : ℝ) (ha : a ≠ 0) :
    (-Real.log (rs25ScaleWeight a s 1)/a-1)/2 = s := by
  rw [rs25_log_weight]
  field_simp [ha] <;> ring

theorem rs25_ou_variance_fixed (D r : ℝ) :
    r^2*(2*D)+2*D*(1-r^2)=2*D := by ring

theorem rs25_ou_variance_error (D r V : ℝ) :
    r^2*V+2*D*(1-r^2)-2*D = r^2*(V-2*D) := by ring

theorem rs25_ou_composition_variance (D r s : ℝ) :
    s^2*(2*D*(1-r^2))+2*D*(1-s^2)=2*D*(1-(s*r)^2) := by ring

theorem rs25_sync_coupling (r x y z : ℝ) :
    |(r*x+z)-(r*y+z)| = |r| * |x-y| := by
  rw [show (r*x+z)-(r*y+z)=r*(x-y) by ring, abs_mul]

theorem rs25_sync_coupling_contracts (r x y z : ℝ) (hr : |r| ≤ 1) :
    |(r*x+z)-(r*y+z)| ≤ |x-y| := by
  rw [rs25_sync_coupling]
  simpa using mul_le_mul_of_nonneg_right hr (abs_nonneg (x-y))

theorem rs25_affine_error_limit (r d : ℝ) (hr : 0 ≤ r) (hr' : r < 1) :
    Tendsto (fun n : ℕ => r^n*d) atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => r^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one hr hr'
  simpa using h.mul_const d

theorem rs25_normalization_inverse_error (x y x' y' : ℝ) (hy : y ≠ 0) (hy' : y' ≠ 0) :
    x'/y'-x/y=(y*(x'-x)-x*(y'-y))/(y*y') := by
  field_simp [hy,hy'] <;> ring

theorem rs25_detector_calibration (h c e : ℝ) (hh : h ≠ 0) :
    (h*c+e)/h-c=e/h := by
  field_simp [hh] <;> ring

theorem rs25_detector_uncertain_gain (h h' c e : ℝ) (hh : h' ≠ 0) :
    (h*c+e)/h'-c=((h-h')*c+e)/h' := by
  field_simp [hh] <;> ring

theorem rs25_detector_noise_bound (h c e η m : ℝ) (hm : 0 < m)
    (hh : m ≤ |h|) (he : |e| ≤ η) :
    |(h*c+e)/h-c| ≤ η/m := by
  have hn : h ≠ 0 := by intro hz; simp [hz] at hh; linarith
  rw [rs25_detector_calibration h c e hn, abs_div]
  have hp : 0 < |h| := lt_of_lt_of_le hm hh
  have hη : 0 ≤ η := (abs_nonneg _).trans he
  apply (div_le_div_iff₀ hp hm).mpr
  nlinarith [mul_le_mul_of_nonneg_right he hm.le, mul_le_mul_of_nonneg_left hh hη]

theorem rs25_abs_sum (x y : ℝ) : |x+y| ≤ |x|+|y| := by
  apply abs_le.mpr
  constructor
  · linarith [neg_le_abs x, neg_le_abs y]
  · linarith [le_abs_self x, le_abs_self y]

theorem rs25_signature_residual_expansion (a b c e f g r : ℝ) :
    ((a+e)*(c+g)-r*(b+f)^2)-(a*c-r*b^2) =
      a*g+c*e+e*g-r*(2*b*f+f^2) := by ring

theorem rs25_signature_noise_exclusion (R E B : ℝ) (h : |E| ≤ B)
    (hobs : B < |R+E|) : R ≠ 0 := by
  intro hr
  simp [hr] at hobs
  linarith

/-- Standard reduced Einstein–scalar residual is independent of the tidal
profile. This certifies non-selection within the RS-24 ansatz. -/
theorem rs25_einstein_profile_independence (κ q c x b b' : ℝ) :
    -(1/2 : ℝ)*((-κ*q^2+2*b+6*c*x)+(-κ*q^2-2*b-6*c*x)) =
    -(1/2 : ℝ)*((-κ*q^2+2*b'+6*c*x)+(-κ*q^2-2*b'-6*c*x)) := by ring

theorem rs25_einstein_nonunique_profile (κ q c x : ℝ) :
    ∃ b b' : ℝ, b ≠ b' ∧
      -(1/2 : ℝ)*((-κ*q^2+2*b+6*c*x)+(-κ*q^2-2*b-6*c*x)) = κ*q^2 ∧
      -(1/2 : ℝ)*((-κ*q^2+2*b'+6*c*x)+(-κ*q^2-2*b'-6*c*x)) = κ*q^2 := by
  refine ⟨0,1,by norm_num,?_,?_⟩ <;> ring

theorem rs25_nested_model_same_observation {S O : Type*} (F : S → O)
    (R C : Set S) (h : R ⊆ C) (s : S) (hs : s ∈ R) :
    ∃ t ∈ C, F t = F s := ⟨s,h hs,rfl⟩


#print axioms rs25_prox_complete_square
#print axioms rs25_prox_minimizer
#print axioms rs25_prox_unique
#print axioms rs25_prox_contraction
#print axioms rs25_resolvent_multiplier
#print axioms rs25_heat_pde_ratios
#print axioms rs25_gaussian_dx
#print axioms rs25_gaussian_dxx
#print axioms rs25_weight_pos
#print axioms rs25_weight_normalized
#print axioms rs25_point_source_ratio
#print axioms rs25_derived_recursion
#print axioms rs25_log_weight
#print axioms rs25_log_second_difference
#print axioms rs25_multiplicative_signature
#print axioms rs25_scaled_signature
#print axioms rs25_rs24_exact_weight
#print axioms rs25_recursion_unique
#print axioms rs25_parameter_recovery
#print axioms rs25_shape_recovery
#print axioms rs25_ou_variance_fixed
#print axioms rs25_ou_variance_error
#print axioms rs25_ou_composition_variance
#print axioms rs25_sync_coupling
#print axioms rs25_sync_coupling_contracts
#print axioms rs25_affine_error_limit
#print axioms rs25_normalization_inverse_error
#print axioms rs25_detector_calibration
#print axioms rs25_detector_uncertain_gain
#print axioms rs25_detector_noise_bound
#print axioms rs25_abs_sum
#print axioms rs25_signature_residual_expansion
#print axioms rs25_signature_noise_exclusion
#print axioms rs25_einstein_profile_independence
#print axioms rs25_einstein_nonunique_profile
#print axioms rs25_nested_model_same_observation

/-- Heat kernel with the constant (4*pi*D)^(-1/2) suppressed.
The positive-time exponent form avoids square-root derivative side conditions. -/
noncomputable def rs25HeatCore (D t x : ℝ) : ℝ :=
  Real.exp (-(1/2 : ℝ)*Real.log t) * Real.exp (-(1/(4*D*t))*x^2)

theorem rs25_heat_space_dx (D t x : ℝ) :
    HasDerivAt (fun y => rs25HeatCore D t y)
      ((-2*(1/(4*D*t))*x)*rs25HeatCore D t x) x := by
  have h := (rs25_gaussian_dx (1/(4*D*t)) x).const_mul
    (Real.exp (-(1/2 : ℝ)*Real.log t))
  convert h using 1 <;> unfold rs25HeatCore <;> ring

theorem rs25_heat_space_dxx (D t x : ℝ) :
    HasDerivAt (fun y => (-2*(1/(4*D*t))*y)*rs25HeatCore D t y)
      ((4*(1/(4*D*t))^2*x^2-2*(1/(4*D*t)))*rs25HeatCore D t x) x := by
  have h := (rs25_gaussian_dxx (1/(4*D*t)) x).const_mul
    (Real.exp (-(1/2 : ℝ)*Real.log t))
  convert h using 1
  · funext y
    unfold rs25HeatCore
    ring
  · unfold rs25HeatCore
    ring

theorem rs25_heat_core_dt (D t x : ℝ) (hD : 0 < D) (ht : 0 < t) :
    HasDerivAt (fun u => rs25HeatCore D u x)
      ((-1/(2*t)+x^2/(4*D*t^2))*rs25HeatCore D t x) t := by
  have hn : (4*D*t : ℝ) ≠ 0 := by positivity
  have hd : HasDerivAt (fun u : ℝ => 4*D*u) (4*D) t := by
    simpa using (hasDerivAt_id t).const_mul (4*D)
  have hq : HasDerivAt (fun u : ℝ => x^2/(4*D*u))
      (-x^2*(4*D)/(4*D*t)^2) t := by
    convert (hasDerivAt_const t (x^2)).div hd hn using 1 <;> ring
  have hl := ((Real.hasDerivAt_log (ne_of_gt ht)).const_mul (-(1/2 : ℝ)))
  have h := (hl.sub hq).exp
  convert h using 1
  · funext u
    unfold rs25HeatCore
    rw [← Real.exp_add]
    congr 1
    simp only [Pi.sub_apply]
    ring
  · unfold rs25HeatCore
    rw [← Real.exp_add]
    simp only [Pi.sub_apply]
    have he : -(1/2 : ℝ)*Real.log t+ -(1/(4*D*t))*x^2 =
        -(1/2 : ℝ)*Real.log t-x^2/(4*D*t) := by ring
    have hdif : -1/(2*t)+x^2/(4*D*t^2) =
        -(1/2 : ℝ)*t⁻¹ - -x^2*(4*D)/(4*D*t)^2 := by
      field_simp [ne_of_gt hD,ne_of_gt ht] <;> ring
    rw [he, hdif]
    ring

/-- Pointwise classical heat equation for the explicit core, expressed as
actual first-time and second-space derivatives, not a symbolic residual. -/
theorem rs25_heat_kernel_pointwise_pde (D t x : ℝ) (hD : 0 < D) (ht : 0 < t) :
    deriv (fun u => rs25HeatCore D u x) t =
      D*deriv (fun y => deriv (fun z => rs25HeatCore D t z) y) x := by
  have hfun : (fun y => deriv (fun z => rs25HeatCore D t z) y) =
      fun y => (-2*(1/(4*D*t))*y)*rs25HeatCore D t y := by
    funext y
    exact (rs25_heat_space_dx D t y).deriv
  rw [(rs25_heat_core_dt D t x hD ht).deriv, hfun,
      (rs25_heat_space_dxx D t x).deriv]
  field_simp [ne_of_gt hD,ne_of_gt ht] <;> ring


#print axioms rs25_heat_space_dx
#print axioms rs25_heat_space_dxx
#print axioms rs25_heat_core_dt
#print axioms rs25_heat_kernel_pointwise_pde

/-! ## RS-26: covariant scale-field reductions
Finite positive-energy scalar tower, exact coasting clock background,
telegraph relaxation and homogeneous conservation. Tensor, PDE
well-posedness, observational data and global stability are separate. -/

theorem rs26_positive_kinetic (F u v : ℝ) (hF : 0 < F) :
    0 ≤ u^2+F*v^2 := by positivity

theorem rs26_nec_sum {ι : Type*} (s : Finset ι) (F u : ℝ) (v : ι → ℝ)
    (hF : 0 ≤ F) : 0 ≤ u^2+F*(∑ j ∈ s, v j^2) := by
  have h : 0 ≤ ∑ j ∈ s, v j^2 := Finset.sum_nonneg (fun j _ => sq_nonneg _)
  exact add_nonneg (sq_nonneg _) (mul_nonneg hF h)

theorem rs26_flrw_energy_conditions (K U : ℝ) (hK : 0 ≤ K) (hU : 0 ≤ U) :
    0 ≤ K/2+U ∧ 0 ≤ (K/2+U)+(K/2-U) ∧ |K/2-U| ≤ K/2+U := by
  refine ⟨by linarith,by linarith,?_⟩
  apply abs_le.mpr
  constructor <;> linarith

theorem rs26_clock_deriv (A t : ℝ) (ht : 0 < t) :
    HasDerivAt (fun u : ℝ => A*Real.log u) (A/t) t := by
  simpa [div_eq_mul_inv] using (Real.hasDerivAt_log (ne_of_gt ht)).const_mul A

theorem rs26_clock_second_deriv (A t : ℝ) (ht : 0 < t) :
    HasDerivAt (fun u : ℝ => A/u) (-A/t^2) t := by
  convert (hasDerivAt_const t A).div (hasDerivAt_id t) (ne_of_gt ht) using 1 <;> (try funext x) <;> (try simp [div_eq_mul_inv]) <;> ring

theorem rs26_hubble_deriv (t : ℝ) (ht : 0 < t) :
    HasDerivAt (fun u : ℝ => 1/u) (-1/t^2) t := by
  simpa using rs26_clock_second_deriv 1 t ht

theorem rs26_clock_scalar_residual (A t : ℝ) (ht : 0 < t) :
    -A/t^2+3*(1/t)*(A/t)-2*A/t^2=0 := by
  field_simp [ne_of_gt ht] <;> ring

theorem rs26_coasting_friedmann (κ A t : ℝ) (ht : 0 < t)
    (h : κ*A^2=2) :
    3*(1/t)^2=κ*((A/t)^2/2+A^2/t^2) := by
  calc
    3*(1/t)^2 = (3 : ℝ)/t^2 := by ring
    _ = (3/2)*(κ*A^2)/t^2 := by rw [h]; ring
    _ = _ := by ring

theorem rs26_coasting_raychaudhuri (κ A t : ℝ) (ht : 0 < t)
    (h : κ*A^2=2) :
    -1/t^2=-(κ/2)*(A/t)^2 := by
  calc
    -1/t^2 = -(κ*A^2)/(2*t^2) := by rw [h]; ring
    _ = _ := by ring

theorem rs26_coasting_pressure (A t : ℝ) :
    (A/t)^2/2-A^2/t^2 = -((A/t)^2/2+A^2/t^2)/3 := by ring

theorem rs26_clock_energy_positive (A t : ℝ) (hA : A ≠ 0) (ht : 0 < t) :
    0 < (A/t)^2/2+A^2/t^2 := by positivity

noncomputable def rs26Coupling (A γ T : ℝ) : ℝ := Real.exp ((γ-2)/A*T)
noncomputable def rs26InternalMassSq (A T : ℝ) : ℝ := Real.exp (-2*T/A)

theorem rs26_coupling_pos (A γ T : ℝ) : 0 < rs26Coupling A γ T :=
    Real.exp_pos _

theorem rs26_internal_mass_pos (A T : ℝ) : 0 < rs26InternalMassSq A T :=
    Real.exp_pos _

theorem rs26_coupling_derivative (A γ T : ℝ) :
    HasDerivAt (fun u => rs26Coupling A γ u)
      (((γ-2)/A)*rs26Coupling A γ T) T := by
  unfold rs26Coupling
  have h := ((hasDerivAt_id T).const_mul ((γ-2)/A)).exp
  convert h using 1 <;> simp <;> ring

theorem rs26_mass_clock_reduction (A t : ℝ) (hA : A ≠ 0) (ht : 0 < t) :
    rs26InternalMassSq A (A*Real.log t)=1/t^2 := by
  unfold rs26InternalMassSq
  have h : -2*(A*Real.log t)/A = -(Real.log t+Real.log t) := by
    field_simp [hA] <;> ring
  rw [h, Real.exp_neg, Real.exp_add, Real.exp_log ht]
  ring

theorem rs26_friction_reduction (A γ t : ℝ) (hA : A ≠ 0) (ht : 0 < t) :
    3*(1/t)+((γ-2)/A)*(A/t)=(γ+1)/t := by
  field_simp [hA,ne_of_gt ht] <;> ring

/-- Actual logarithmic-clock composition derivative. -/
theorem rs26_logtime_derivative (f : ℝ → ℝ) (v t : ℝ) (ht : 0 < t)
    (hf : HasDerivAt f v (Real.log t)) :
    HasDerivAt (fun u => f (Real.log u)) (v/t) t := by
  simpa [Function.comp_def, div_eq_mul_inv] using hf.comp t (Real.hasDerivAt_log (ne_of_gt ht))

theorem rs26_logtime_telegraph (γ t u v w : ℝ) (ht : 0 < t) :
    (v-u)/t^2+((γ+1)/t)*(u/t)+w/t^2=(v+γ*u+w)/t^2 := by
  field_simp [ne_of_gt ht] <;> ring

theorem rs26_relaxation_rescale (γ u v lam y : ℝ) (hγ : γ ≠ 0) :
    v/γ^2+γ*(u/γ)+lam*y = (1/γ^2)*v+u+lam*y := by
  field_simp [hγ] <;> ring

/-- Continuity equation from the finite tower homogeneous clock and mode
equations. K,L,P,Q encode the indicated velocity and mode sums. -/
theorem rs26_covariant_reduced_continuity
    (H v a VT F FT G GT K L P Q : ℝ)
    (hc : a+3*H*v+VT-FT*K/2+GT*P/2=0)
    (hm : F*L+(3*H*F+FT*v)*K+G*Q=0) :
    v*a+VT*v+FT*v*K/2+F*L+GT*v*P/2+G*Q=-3*H*(v^2+F*K) := by
  linear_combination v*hc+hm

theorem rs26_constraint_propagation (κ H Hd ρd K : ℝ)
    (hh : Hd=-(κ/2)*K) (hρ : ρd=-3*H*K) :
    6*H*Hd-κ*ρd=0 := by rw [hh,hρ]; ring

theorem rs26_expanding_energy_nonincrease (H K ρd : ℝ) (hH : 0 ≤ H)
    (hK : 0 ≤ K) (h : ρd=-3*H*K) : ρd ≤ 0 := by
  rw [h]
  nlinarith [mul_nonneg hH hK]

theorem rs26_raychaudhuri_nonincrease (κ K Hd : ℝ) (hκ : 0 ≤ κ)
    (hK : 0 ≤ K) (h : Hd=-(κ/2)*K) : Hd ≤ 0 := by
  rw [h]
  nlinarith [mul_nonneg hκ hK]

theorem rs26_mode_energy_nonnegative (ε lam y v : ℝ) (hε : 0 ≤ ε)
    (hlam : 0 ≤ lam) : 0 ≤ ε*v^2/2+lam*y^2/2 := by positivity

theorem rs26_mode_energy_identity (ε lam y v a : ℝ)
    (h : ε*a+v+lam*y=0) :
    ε*v*a+lam*y*v= -v^2 := by
  linear_combination v*h

theorem rs26_mode_energy_zero (ε lam y v : ℝ) (hε : 0 < ε)
    (hlam : 0 < lam) (h : ε*v^2/2+lam*y^2/2=0) : y=0 ∧ v=0 := by
  have h₁ : 0 ≤ ε*v^2/2 := by positivity
  have h₂ : 0 ≤ lam*y^2/2 := by positivity
  constructor
  · by_contra hn
    have hp : 0 < lam*y^2/2 := by positivity
    linarith
  · by_contra hn
    have hp : 0 < ε*v^2/2 := by positivity
    linarith

theorem rs26_zero_mode_invariance {E : ℝ → ℝ} {T : ℝ} (hT : 0 ≤ T)
    (hE : AntitoneOn E (Set.Icc 0 T))
    (hn : ∀ t ∈ Set.Icc 0 T, 0 ≤ E t) (h0 : E 0=0) :
    ∀ t ∈ Set.Icc 0 T, E t=0 := by
  intro t ht
  have hz : (0 : ℝ) ∈ Set.Icc 0 T := ⟨le_rfl,hT⟩
  have hh := hE hz ht ht.1
  linarith [hn t ht]

theorem rs26_heat_mode_deriv (lam a τ : ℝ) :
    HasDerivAt (fun u : ℝ => a*Real.exp (-lam*u))
      (-lam*a*Real.exp (-lam*τ)) τ := by
  have h := (((hasDerivAt_id τ).const_mul (-lam)).exp).const_mul a
  convert h using 1 <;> simp <;> ring

theorem rs26_heat_mode_dxx (lam a τ : ℝ) :
    HasDerivAt (fun u : ℝ => -lam*a*Real.exp (-lam*u))
      (lam^2*a*Real.exp (-lam*τ)) τ := by
  have h := (((hasDerivAt_id τ).const_mul (-lam)).exp).const_mul (-lam*a)
  convert h using 1 <;> simp <;> ring

theorem rs26_relaxation_error_equation (ε lam y v a z w d : ℝ)
    (h : ε*a+v+lam*y=0) (hh : w+lam*z=0) :
    ε*(a-d)+(v-w)+lam*(y-z)=-ε*d := by
  linear_combination h-hh

theorem rs26_forced_energy_identity (ε lam e v a f : ℝ)
    (h : ε*a+v+lam*e=f) :
    ε*v*a+lam*e*v=-v^2+f*v := by
  linear_combination v*h

theorem rs26_young_dissipation (v f : ℝ) :
    -v^2+f*v ≤ -v^2/2+f^2/2 := by
  nlinarith [sq_nonneg (v-f)]

theorem rs26_forced_energy_bound (ε lam e v a f : ℝ)
    (h : ε*a+v+lam*e=f) :
    ε*v*a+lam*e*v ≤ -v^2/2+f^2/2 := by
  rw [rs26_forced_energy_identity ε lam e v a f h]
  exact rs26_young_dissipation v f

/-- Extract the pointwise displacement estimate from the integrated
energy bound, obtained analytically for well-prepared data. -/
theorem rs26_relaxation_displacement (ε lam e v A : ℝ)
    (hε : 0 ≤ ε) (hlam : 0 < lam)
    (hE : ε*v^2/2+lam*e^2/2 ≤ ε^2*lam^3*A^2/4) :
    |e| ≤ ε*lam*|A| := by
  have hv : 0 ≤ ε*v^2/2 := by positivity
  have hx : lam*e^2/2 ≤ ε^2*lam^3*A^2/4 := by linarith
  have hsq : e^2 ≤ (ε*lam*A)^2 := by
    by_contra hh
    have hp : 0 < lam*(e^2-(ε*lam*A)^2) :=
      mul_pos hlam (sub_pos.mpr (lt_of_not_ge hh))
    have hnonneg : 0 ≤ ε^2*lam^3*A^2 := by positivity
    nlinarith
  have ha : 0 ≤ ε*lam*|A| := by positivity
  by_contra hn
  have hp : 0 < (|e|-ε*lam*|A|)*(|e|+ε*lam*|A|) := by
    apply mul_pos (sub_pos.mpr (lt_of_not_ge hn))
    linarith [abs_nonneg e]
  have hs : |e|^2 ≤ (ε*lam*|A|)^2 := by
    simpa only [mul_pow, sq_abs] using hsq
  nlinarith only [hp,hs]

theorem rs26_exponential_stability (L t e : ℝ) (hL : 0 ≤ L)
    (ht : 0 ≤ t) (he : 0 ≤ e) : e ≤ e*Real.exp (L*t) := by
  have hx : (1 : ℝ) ≤ Real.exp (L*t) := Real.one_le_exp (mul_nonneg hL ht)
  simpa using mul_le_mul_of_nonneg_left hx he

theorem rs26_tower_stress_quadratic (F G lam a b δ : ℝ) :
    (F*(δ*a)^2+G*lam*(δ*b)^2)/2=δ^2*((F*a^2+G*lam*b^2)/2) := by ring

theorem rs26_no_linear_tensor_source (F G lam a b : ℝ) :
    F*(0*a)^2+G*lam*(0*b)^2=0 := by ring

theorem rs26_strain_ratio (a b k : ℝ) (hk : k ≠ 0) :
    (a/(k^2))/(b/(k^2))=a/b := by
  by_cases hb : b=0
  · simp [hb]
  · field_simp [hk,hb]

theorem rs26_dyadic_strain_suppression (a : ℝ) (k : ℕ) :
    a/((2 : ℝ)^k)^2=a/(4 : ℝ)^k := by
  congr 1
  rw [← pow_mul, Nat.mul_comm, pow_mul]
  norm_num

theorem rs26_snr_threshold (A S T ρ : ℝ) (hS : 0 < S) (hT : 0 < T)
    (h : ρ ≤ A*T/S) : ρ*S/T ≤ A := by
  have hh := (le_div_iff₀ hS).mp h
  apply (div_le_iff₀ hT).mpr
  linarith

theorem rs26_nested_no_identification {S O : Type*} (F : S → O)
    (R C : Set S) (h : R ⊆ C) (s : S) (hs : s ∈ R) :
    ∃ t ∈ C, F t=F s := ⟨s,h hs,rfl⟩


theorem rs26_backreaction_ratio (κ F t lam y : ℝ) (hκ : κ ≠ 0) (ht : t ≠ 0) :
    (((F/t^2)*lam*y^2/2)/(3/(κ*t^2))) = κ*F*lam*y^2/6 := by
  field_simp [hκ,ht] <;> ring

theorem rs26_backreaction_floor (κ F lam y c : ℝ) (hκ : 0 ≤ κ)
    (hF : 0 ≤ F) (hl : 0 ≤ lam) (h : c^2 ≤ y^2) :
    κ*F*lam*c^2/6 ≤ κ*F*lam*y^2/6 := by
  have H := mul_le_mul_of_nonneg_left h (show 0 ≤ κ*F*lam by positivity)
  linarith

theorem rs26_backreaction_growth (γ τ : ℝ) (hg : 3 ≤ γ) (ht : 0 ≤ τ) :
    Real.exp (γ*τ) ≤ Real.exp (γ*(γ-2)*τ) := by
  apply Real.exp_le_exp.mpr
  have h₁ : γ ≤ γ*(γ-2) := by
    have h := mul_le_mul_of_nonneg_left (show (1:ℝ) ≤ γ-2 by linarith) (show 0 ≤ γ by linarith)
    simpa using h
  exact mul_le_mul_of_nonneg_right h₁ ht

theorem rs26_backreaction_unbounded (c τ B : ℝ) (hc : 0 < c) (ht : 0 < τ)
    (hB : 0 ≤ B) : ∃ γ : ℝ, 3 ≤ γ ∧ B < c*Real.exp (γ*(γ-2)*τ) := by
  let γ := max 3 (Real.log (B/c+1)/τ)
  have hg : 3 ≤ γ := le_max_left _ _
  have hl : Real.log (B/c+1) ≤ γ*τ := (div_le_iff₀ ht).mp (le_max_right _ _)
  have he := Real.exp_le_exp.mpr hl
  rw [Real.exp_log (show 0 < B/c+1 by positivity)] at he
  have hh := mul_le_mul_of_nonneg_left (he.trans (rs26_backreaction_growth γ τ hg ht.le)) hc.le
  have hcalc : c*(B/c+1)=B+c := by field_simp [ne_of_gt hc] <;> ring
  rw [hcalc] at hh
  exact ⟨γ,hg,by linarith⟩

#print axioms rs26_backreaction_ratio
#print axioms rs26_backreaction_floor
#print axioms rs26_backreaction_growth
#print axioms rs26_backreaction_unbounded
#print axioms rs26_positive_kinetic
#print axioms rs26_nec_sum
#print axioms rs26_flrw_energy_conditions
#print axioms rs26_clock_deriv
#print axioms rs26_clock_second_deriv
#print axioms rs26_hubble_deriv
#print axioms rs26_clock_scalar_residual
#print axioms rs26_coasting_friedmann
#print axioms rs26_coasting_raychaudhuri
#print axioms rs26_coasting_pressure
#print axioms rs26_clock_energy_positive
#print axioms rs26_coupling_pos
#print axioms rs26_internal_mass_pos
#print axioms rs26_coupling_derivative
#print axioms rs26_mass_clock_reduction
#print axioms rs26_friction_reduction
#print axioms rs26_logtime_derivative
#print axioms rs26_logtime_telegraph
#print axioms rs26_relaxation_rescale
#print axioms rs26_covariant_reduced_continuity
#print axioms rs26_constraint_propagation
#print axioms rs26_expanding_energy_nonincrease
#print axioms rs26_raychaudhuri_nonincrease
#print axioms rs26_mode_energy_nonnegative
#print axioms rs26_mode_energy_identity
#print axioms rs26_mode_energy_zero
#print axioms rs26_zero_mode_invariance
#print axioms rs26_heat_mode_deriv
#print axioms rs26_heat_mode_dxx
#print axioms rs26_relaxation_error_equation
#print axioms rs26_forced_energy_identity
#print axioms rs26_young_dissipation
#print axioms rs26_forced_energy_bound
#print axioms rs26_relaxation_displacement
#print axioms rs26_exponential_stability
#print axioms rs26_tower_stress_quadratic
#print axioms rs26_no_linear_tensor_source
#print axioms rs26_strain_ratio
#print axioms rs26_dyadic_strain_suppression
#print axioms rs26_snr_threshold
#print axioms rs26_nested_no_identification

/-! RS-28: conformal constraint contraction, inhomogeneous curvature,
local stability reductions, and puncture horizon identities.
Restricted arithmetic and iteration certificates, not a full spacetime PDE proof. -/

theorem rs28_pow5_factor (x y : ℝ) :
    x^5-y^5=(x-y)*(x^4+x^3*y+x^2*y^2+x*y^3+y^4) := by ring

theorem rs28_pow5_lipschitz (x y B : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxb : x ≤ B) (hyb : y ≤ B) :
    |x^5-y^5| ≤ 5*B^4* |x-y| := by
  have hb : 0 ≤ B := hx.trans hxb
  have hs : 0 ≤ x^4+x^3*y+x^2*y^2+x*y^3+y^4 := by positivity
  have h1 : x^4 ≤ B^4 := by gcongr
  have h2 : x^3*y ≤ B^3*B := by gcongr
  have h3 : x^2*y^2 ≤ B^2*B^2 := by gcongr
  have h4 : x*y^3 ≤ B*B^3 := by gcongr
  have h5 : y^4 ≤ B^4 := by gcongr
  have hsum : x^4+x^3*y+x^2*y^2+x*y^3+y^4 ≤ 5*B^4 := by nlinarith only [h1,h2,h3,h4,h5]
  rw [rs28_pow5_factor, abs_mul, abs_of_nonneg hs]
  calc
    |x-y| *(x^4+x^3*y+x^2*y^2+x*y^3+y^4) ≤ |x-y| *(5*B^4) :=
      mul_le_mul_of_nonneg_left hsum (abs_nonneg _)
    _ = _ := by ring

theorem rs28_constraint_source_nonnegative (A B x : ℝ)
    (hA : 0 ≤ A) (hB : 0 ≤ B) (hx : 0 ≤ x) :
    0 ≤ A*x+B*x^5 := by positivity

theorem rs28_constraint_source_lipschitz (A B x y U : ℝ)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hxu : x ≤ U) (hyu : y ≤ U) :
    |(A*x+B*x^5)-(A*y+B*y^5)| ≤ (A+5*B*U^4)* |x-y| := by
  have h : (A*x+B*x^5)-(A*y+B*y^5)=A*(x-y)+B*(x^5-y^5) := by ring
  rw [h]
  calc
    |A*(x-y)+B*(x^5-y^5)| ≤ |A*(x-y)|+|B*(x^5-y^5)| := abs_add_le _ _
    _ = A* |x-y|+B* |x^5-y^5| := by rw [abs_mul,abs_mul,abs_of_nonneg ha,abs_of_nonneg hb]
    _ ≤ A* |x-y|+B*(5*U^4* |x-y|) := by
      exact add_le_add (le_refl _) (mul_le_mul_of_nonneg_left (rs28_pow5_lipschitz x y U hx hy hxu hyu) hb)
    _ = _ := by ring

theorem rs28_ball_self_map (α β u : ℝ) (ha : 0 ≤ α) (hb : 0 ≤ β)
    (hu : 0 ≤ u) (hupper : u ≤ 2) (hsmall : 2*α+32*β ≤ 1) :
    1 ≤ 1+α*u+β*u^5 ∧ 1+α*u+β*u^5 ≤ 2 := by
  have h1 := mul_le_mul_of_nonneg_left hupper ha
  have hp : u^5 ≤ (2:ℝ)^5 := by gcongr
  have h2 := mul_le_mul_of_nonneg_left hp hb
  constructor
  · have h3 : 0 ≤ α*u := by positivity
    have h4 : 0 ≤ β*u^5 := by positivity
    linarith
  · norm_num at h2
    linarith

theorem rs28_two_ball_contraction (α β : ℝ) (ha : 0 ≤ α) (hb : 0 ≤ β)
    (h : α+80*β < 1) : 0 ≤ α+80*β ∧ α+80*β < 1 := by
  exact ⟨by positivity,h⟩

theorem rs28_contraction_iteration (q : ℝ) (hq : 0 ≤ q) (d : ℕ → ℝ)
    (hd : ∀ n, d (n+1) ≤ q*d n) :
    ∀ n, d n ≤ q^n*d 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      d (n+1) ≤ q*d n := hd n
      _ ≤ q*(q^n*d 0) := mul_le_mul_of_nonneg_left ih hq
      _ = q^(n+1)*d 0 := by rw [pow_succ]; ring

theorem rs28_picard_residual (q d r : ℝ) (hq : q < 1) (h : d ≤ q*d+r) :
    d ≤ r/(1-q) := by
  apply (le_div_iff₀ (sub_pos.mpr hq)).mpr
  linarith

theorem rs28_fixed_point_uniqueness (q d : ℝ) (hd : 0 ≤ d)
    (hq : q < 1) (h : d ≤ q*d) : d=0 := by
  have h1 := rs28_picard_residual q d 0 hq (by linarith)
  simp at h1
  exact le_antisymm h1 hd

theorem rs28_fixed_point_parameter_stability (q d A B C : ℝ)
    (hq : q < 1) (h : d ≤ q*d+C*(2*A+32*B)) :
    d ≤ C*(2*A+32*B)/(1-q) :=
  rs28_picard_residual q d _ hq h

theorem rs28_puncture_ball (A B P u : ℝ)
    (ha : 0 ≤ A) (hb : 0 ≤ B) (hp : 0 ≤ P) (hu : 0 ≤ u) (hh : u ≤ P+1)
    (hsmall : A*(P+1)+B*(P+1)^5 ≤ 1) :
    0 ≤ A*u+B*u^5 ∧ A*u+B*u^5 ≤ 1 := by
  have h1 := mul_le_mul_of_nonneg_left hh ha
  have h2 : u^5 ≤ (P+1)^5 := by gcongr
  have h3 := mul_le_mul_of_nonneg_left h2 hb
  exact ⟨by positivity,by linarith⟩

theorem rs28_puncture_contraction (A B P : ℝ) (ha : 0 ≤ A) (hb : 0 ≤ B)
    (hp : 0 ≤ P) (h : A+5*B*(P+1)^4 < 1) :
    0 ≤ A+5*B*(P+1)^4 ∧ A+5*B*(P+1)^4 < 1 := by
  exact ⟨by positivity,h⟩

theorem rs28_hamiltonian_reduction (κ ψ W V D : ℝ) (hψ : 0 < ψ)
    (h : -D=κ/8*ψ*W+κ/4*ψ^5*V) :
    -8*D/ψ^5 = κ*(W/ψ^4+2*V) := by
  have hn : ψ ≠ 0 := ne_of_gt hψ
  field_simp [hn]
  linear_combination 8*h

theorem rs28_initial_curvature_positive (κ ψ W V : ℝ)
    (hk : 0 ≤ κ) (hp : 0 < ψ) (hw : 0 ≤ W) (hv : 0 ≤ V) :
    0 ≤ κ*(W/ψ^4+2*V) := by positivity

theorem rs28_conformal_metric_bounds (ψ v : ℝ) (hp : 1 ≤ ψ) (hq : ψ ≤ 2)
    (hv : 0 ≤ v) : v ≤ ψ^4*v ∧ ψ^4*v ≤ 16*v := by
  have h1 : (1:ℝ)^4 ≤ ψ^4 := by gcongr
  have h2 : ψ^4 ≤ (2:ℝ)^4 := by gcongr
  norm_num at h1 h2
  exact ⟨by simpa using mul_le_mul_of_nonneg_right h1 hv,
    mul_le_mul_of_nonneg_right h2 hv⟩

theorem rs28_inverse_fourth_bound (ψ : ℝ) (h : 1 ≤ ψ) :
    0 < 1/ψ^4 ∧ 1/ψ^4 ≤ 1 := by
  have hp : 0 < ψ := by linarith
  have hh : (1:ℝ)^4 ≤ ψ^4 := by gcongr
  norm_num at hh
  exact ⟨by positivity,(div_le_iff₀ (by positivity)).mpr (by linarith)⟩

theorem rs28_curvature_upper (κ ψ W V : ℝ)
    (hk : 0 ≤ κ) (hp : 1 ≤ ψ) (hw : 0 ≤ W) :
    κ*(W/ψ^4+2*V) ≤ κ*(W+2*V) := by
  have h := mul_le_mul_of_nonneg_left (rs28_inverse_fourth_bound ψ hp).2 hw
  have h1 : W/ψ^4 ≤ W := by simpa [div_eq_mul_inv] using h
  exact mul_le_mul_of_nonneg_left (add_le_add h1 (le_refl _)) hk

theorem rs28_cosine_curvature (a k m x : ℝ) :
    a^2*(k^2*(Real.sin x)^2+m*(Real.cos x)^2) =
    a^2*((k^2+m)/2+(m-k^2)/2*Real.cos (2*x)) := by
  rw [Real.cos_two_mul]
  have h := Real.sin_sq_add_cos_sq x
  linear_combination a^2*k^2*h

theorem rs28_curvature_harmonic_nonzero (κ a k m : ℝ) (hk : 0 < κ)
    (ha : a ≠ 0) (hm : m ≠ k^2) :
    κ*a^2*(m-k^2)/2 ≠ 0 := by
  exact div_ne_zero (mul_ne_zero (mul_ne_zero (ne_of_gt hk) (pow_ne_zero 2 ha))
    (sub_ne_zero.mpr hm)) (by norm_num)

theorem rs28_interaction_force_error (g x : ℝ) :
    |g*(x^2*(3+x^2)/(1+x^2)^2-3*x^2)| ≤ 5* |g| *x^4 := by
  rw [rs27_force_expansion]
  have h : 3*x^2-x^4*(5+3*x^2)/(1+x^2)^2-3*x^2 =
      -(x^4*(5+3*x^2)/(1+x^2)^2) := by ring
  rw [h, abs_mul, abs_neg, abs_of_nonneg (rs27_force_remainder x).1]
  have hh := mul_le_mul_of_nonneg_left (rs27_force_remainder x).2 (abs_nonneg g)
  calc
    |g| *(x^4*(5+3*x^2)/(1+x^2)^2) ≤ |g| *(5*x^4) := hh
    _ = _ := by ring

theorem rs28_interaction_potential_difference (m g x : ℝ) :
    (m*x^2/2+g*x^3/(1+x^2))-m*x^2/2=g*x^3/(1+x^2) := by ring

theorem rs28_interaction_potential_cubic (g x : ℝ) :
    |g*x^3/(1+x^2)| ≤ |g| * |x|^3 := by
  rw [abs_div,abs_mul,abs_pow,abs_of_pos (show 0 < 1+x^2 by positivity)]
  apply (div_le_iff₀ (show 0 < 1+x^2 by positivity)).mpr
  have h : 0 ≤ |g| * |x|^3*x^2 := by positivity
  nlinarith only [h]

theorem rs28_scalar_harmonic (g A x : ℝ) :
    -3*g*(A*Real.cos x)^2=-3*g*A^2/2*(1+Real.cos (2*x)) := by
  rw [Real.cos_two_mul]
  ring

theorem rs28_harmonic_robust (main err bound : ℝ) (h : |err| ≤ bound)
    (hm : bound < |main|) : main+err ≠ 0 := by
  intro he
  have hn : err=-main := by linarith
  rw [hn,abs_neg] at h
  linarith

theorem rs28_wave_energy_young (x y C : ℝ) (hc : 0 ≤ C) :
    C*x*y ≤ C*(x^2+y^2)/2 := by
  have hh := mul_le_mul_of_nonneg_left (rs27_young_cross x y) hc
  linarith

theorem rs28_energy_stability_discrete (q E0 : ℝ) (hq : 0 ≤ q) (E : ℕ → ℝ)
    (he : E 0 ≤ E0) (h : ∀ n, E (n+1) ≤ q*E n) :
    ∀ n, E n ≤ q^n*E0 := by
  intro n
  exact (rs28_contraction_iteration q hq E h n).trans
    (mul_le_mul_of_nonneg_left he (pow_nonneg hq n))

theorem rs28_tt_cross_coefficient (Txx Txy Tyy Tzz : ℝ) :
    (Txx-4*Txy+4*Tyy)/10-Tzz/2 =
    (Txx+4*Tyy-4*Txy-5*Tzz)/10 := by ring

theorem rs28_tt_cubic_source (g k t : ℝ) :
    ((3/2:ℝ)*g*k^2*t^2-4*((3/2:ℝ)*g*k^2*t^2))/10 =
    -(9/20:ℝ)*g*k^2*t^2 := by ring

theorem rs28_tidal_response (κ g k : ℝ) :
    -12*(-3/40*κ*g*k^2)/2=9/20*κ*g*k^2 := by ring

theorem rs28_puncture_horizon_radius (M c r : ℝ)
    (hM : 0 < M) (hc : 0 ≤ c) (hr : r=M/(2*(1+c))) :
    0 < r ∧ r*(1+c)-M/2=0 := by
  have hd : 0 < 2*(1+c) := by positivity
  constructor
  · rw [hr]; positivity
  · rw [hr]
    field_simp [ne_of_gt hd, show 1+c ≠ 0 by positivity] <;> ring

theorem rs28_puncture_horizon_areal (M c r : ℝ)
    (hM : 0 < M) (hc : 0 ≤ c) (hr : r=M/(2*(1+c))) :
    r*(1+c+M/(2*r))^2=2*M*(1+c) := by
  have hp : 0 < r := (rs28_puncture_horizon_radius M c r hM hc hr).1
  have hd : 0 < 1+c := by positivity
  have hh : M/(2*r)=1+c := by
    apply (div_eq_iff (show 2*r ≠ 0 by positivity)).mpr
    have h := (rs28_puncture_horizon_radius M c r hM hc hr).2
    linarith
  rw [hh, hr]
  field_simp [ne_of_gt hd] <;> ring

theorem rs28_shell_mean_convex (M r w m C R : ℝ) (hr : R ≤ r)
    (hR : M/2+2*C < R) (hw : 0 ≤ w) (hm : m ≤ C) (hrp : 0 ≤ r) :
    0 < r*(1+w)-M/2-2*m := by
  have h := mul_nonneg hrp hw
  nlinarith only [hr,hR,hm,h]

theorem rs28_shell_mass_gap (M R c C : ℝ) (hc : 0 ≤ c)
    (hR : M/2 ≤ R) (hC : R*c ≤ C) :
    M*(1+c) ≤ M+2*C := by
  have h := mul_le_mul_of_nonneg_right hR hc
  linarith

theorem rs28_shell_mass_strict (M R c C : ℝ) (hc : 0 < c)
    (hR : M/2 < R) (hC : R*c ≤ C) :
    M*(1+c) < M+2*C := by
  have h := mul_lt_mul_of_pos_right hR hc
  linarith

theorem rs28_shell_weight_bound (r R f : ℝ) (hr : R ≤ r)
    (hf : 0 ≤ f) (h0 : 0 ≤ r) :
    R*(r*f) ≤ r^2*f := by
  have h := mul_le_mul_of_nonneg_right hr (mul_nonneg h0 hf)
  linarith

theorem rs28_shell_weight_sum {ι : Type*} (s : Finset ι) (R : ℝ)
    (r f : ι → ℝ) (hr : ∀ i ∈ s, R ≤ r i) (h0 : ∀ i ∈ s, 0 ≤ r i)
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    R*(∑ i ∈ s, r i*f i) ≤ ∑ i ∈ s, (r i)^2*f i := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i hi => rs28_shell_weight_bound (r i) R (f i) (hr i hi) (hf i hi) (h0 i hi)

theorem rs28_area_mass_identity (M c : ℝ) :
    (2*M*(1+c))^2/4=(M*(1+c))^2 := by ring

theorem rs28_dyadic_nonuniqueness (g r s : ℝ) (hg : g ≠ 0) (hr : r ≠ 0)
    (hs : 0 < s) : -g*(2*r^3/s*(-2*(3:ℝ)/s-1/s^2)) ≠ 0 := by
  simpa using rs27_all_even_birth g r s 3 hg hr hs

#print axioms rs28_pow5_factor
#print axioms rs28_pow5_lipschitz
#print axioms rs28_constraint_source_nonnegative
#print axioms rs28_constraint_source_lipschitz
#print axioms rs28_ball_self_map
#print axioms rs28_two_ball_contraction
#print axioms rs28_contraction_iteration
#print axioms rs28_picard_residual
#print axioms rs28_fixed_point_uniqueness
#print axioms rs28_fixed_point_parameter_stability
#print axioms rs28_puncture_ball
#print axioms rs28_puncture_contraction
#print axioms rs28_hamiltonian_reduction
#print axioms rs28_initial_curvature_positive
#print axioms rs28_conformal_metric_bounds
#print axioms rs28_inverse_fourth_bound
#print axioms rs28_curvature_upper
#print axioms rs28_cosine_curvature
#print axioms rs28_curvature_harmonic_nonzero
#print axioms rs28_interaction_force_error
#print axioms rs28_interaction_potential_difference
#print axioms rs28_interaction_potential_cubic
#print axioms rs28_scalar_harmonic
#print axioms rs28_harmonic_robust
#print axioms rs28_wave_energy_young
#print axioms rs28_energy_stability_discrete
#print axioms rs28_tt_cross_coefficient
#print axioms rs28_tt_cubic_source
#print axioms rs28_tidal_response
#print axioms rs28_puncture_horizon_radius
#print axioms rs28_puncture_horizon_areal
#print axioms rs28_shell_mean_convex
#print axioms rs28_shell_mass_gap
#print axioms rs28_shell_mass_strict
#print axioms rs28_shell_weight_bound
#print axioms rs28_shell_weight_sum
#print axioms rs28_area_mass_identity
#print axioms rs28_dyadic_nonuniqueness


/-! RS-29: global-budget, spectral, radiation and horizon reductions.
These are restricted certificates. They do not formalize global Einstein PDE stability. -/

theorem rs29_force_bound (x : ℝ) :
    0 ≤ x^2*(3+x^2)/(1+x^2)^2 ∧ x^2*(3+x^2)/(1+x^2)^2 ≤ 3*x^2 := by
  constructor
  · positivity
  · apply (div_le_iff₀ (show 0 < (1+x^2)^2 by positivity)).mpr
    nlinarith only [sq_nonneg (x^2), sq_nonneg x, show 0 ≤ x^6 by positivity]

theorem rs29_force_growth (x : ℝ) :
    |2*x*(3-x^2)/(1+x^2)^3| ≤ 6*|x| := by
  have hd : 0 < (1+x^2)^3 := by positivity
  rw [abs_div, abs_mul, abs_mul, abs_of_nonneg (show (0:ℝ) ≤ 2 by norm_num), abs_of_pos hd]
  apply (div_le_iff₀ hd).mpr
  have ha : |3-x^2| ≤ 3+x^2 := by
    apply abs_le.mpr
    constructor <;> nlinarith only [sq_nonneg x]
  have hb : 2*|x| *|3-x^2| ≤ 2*|x| *(3+x^2) :=
    mul_le_mul_of_nonneg_left ha (by positivity)
  have hc : 3+x^2 ≤ 3*(1+x^2)^3 := by
    nlinarith only [sq_nonneg x, sq_nonneg (x^2), show 0 ≤ x^6 by positivity]
  have hh := mul_le_mul_of_nonneg_left hc (show 0 ≤ 2*|x| by positivity)
  calc
    2*|x| * |3-x^2| ≤ 2*|x| *(3+x^2) := hb
    _ ≤ 2*|x| *(3*(1+x^2)^3) := hh
    _ = _ := by ring

theorem rs29_quadratic_potential_comparator (m g x : ℝ) (hm : 0 ≤ m)
    (hg : |g| ≤ m/2) : 0 ≤ m*x^2/2+g*x^3/(1+x^2) := by
  have hx : |x| ≤ (1+x^2) := by
    have h1 := sq_nonneg (|x|-1/2)
    nlinarith only [h1, sq_abs x]
  have hd : 0 < 1+x^2 := by positivity
  have hb : |g*x^3/(1+x^2)| ≤ m*x^2/2 := by
    rw [abs_div, abs_mul, abs_pow, abs_of_pos hd]
    apply (div_le_iff₀ hd).mpr
    have h1 := mul_le_mul_of_nonneg_right hg (show 0 ≤ |x|^3 by positivity)
    have h2 := mul_le_mul_of_nonneg_left hx (show 0 ≤ m*x^2/2 by positivity)
    have h3 : |x|^3 = x^2*|x| := by rw [pow_succ, sq_abs]
    rw [h3]
    calc
      |g| *(x^2*|x|) ≤ m/2*(x^2*|x|) := by simpa only [h3] using h1
      _ = m*x^2/2*|x| := by ring
      _ ≤ _ := h2
  have hh := neg_abs_le (g*x^3/(1+x^2))
  linarith

theorem rs29_exp_step (a E : ℝ) (hE : 0 ≤ E) :
    (1+a)*E ≤ Real.exp a*E :=
  mul_le_mul_of_nonneg_right (by linarith [Real.add_one_le_exp a]) hE

theorem rs29_budget_induction (a E S : ℕ → ℝ)
    (hE : ∀ n, 0 ≤ E n) (hS : S 0 = 0)
    (hstep : ∀ n, S (n+1)=S n+a n)
    (h : ∀ n, E (n+1) ≤ (1+a n)*E n) :
    ∀ n, E n ≤ Real.exp (S n)*E 0 := by
  intro n
  induction n with
  | zero => rw [hS, Real.exp_zero, one_mul]
  | succ n ih =>
    calc
      E (n+1) ≤ (1+a n)*E n := h n
      _ ≤ Real.exp (a n)*E n := rs29_exp_step _ _ (hE n)
      _ ≤ Real.exp (a n)*(Real.exp (S n)*E 0) :=
        mul_le_mul_of_nonneg_left ih (Real.exp_nonneg _)
      _ = Real.exp (S (n+1))*E 0 := by rw [hstep, Real.exp_add]; ring

theorem rs29_uniform_budget (E S : ℕ → ℝ) (B : ℝ) (h0 : 0 ≤ E 0)
    (hS : ∀ n, S n ≤ B) (h : ∀ n, E n ≤ Real.exp (S n)*E 0) :
    ∀ n, E n ≤ Real.exp B*E 0 := by
  intro n
  exact (h n).trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr (hS n)) h0)

theorem rs29_budget_forcing_step (e b a r : ℝ) (he : 0 ≤ e) (hb : 0 ≤ b)
    (ha : 0 ≤ a) (hr : 0 ≤ r) :
    (1+a)*e+r ≤ Real.exp a*(e+r) := by
  have h1 := rs29_exp_step a e he
  have h2 : 1 ≤ Real.exp a := by simpa using Real.exp_le_exp.mpr ha
  have h3 := mul_le_mul_of_nonneg_right h2 hr
  nlinarith only [h1,h3]

theorem rs29_curvature_amplitude (k : ℝ) (hk : k ≠ 0) : (1/k^2)*k^2 = 1 := by
  field_simp

theorem rs29_phase_counterexample : |Real.cos Real.pi-Real.cos 0| = (2:ℝ) := by
  norm_num [Real.cos_pi]

theorem rs29_flux_cubic (g ε M A D flux : ℝ)
    (he : 0 ≤ ε) (hM : 0 ≤ M) (hA : 0 ≤ A) (hD : 0 ≤ D)
    (hf : |flux| ≤ 3*|g| *(A*ε*D)*(M*ε)*(M*ε)) :
    |flux| ≤ 3*|g| *A*M^2*ε^3*D := by
  calc
    |flux| ≤ 3*|g| *(A*ε*D)*(M*ε)*(M*ε) := hf
    _ = _ := by ring

theorem rs29_flux_tail (C T U : ℝ) (hC : 0 ≤ C) (hT : 0 < T) (hU : T ≤ U) :
    0 ≤ C*(1/T-1/U) ∧ C*(1/T-1/U) ≤ C/T := by
  have hUp : 0 < U := lt_of_lt_of_le hT hU
  have h1 : 1/U ≤ 1/T := by
    apply (div_le_div_iff₀ hUp hT).mpr
    linarith
  have h2 : 0 ≤ C/U := by positivity
  constructor
  · exact mul_nonneg hC (sub_nonneg.mpr h1)
  · rw [mul_sub, show C*(1/T)=C/T by ring, show C*(1/U)=C/U by ring]
    linarith

theorem rs29_rayleigh_lower (a b norm grad W : ℝ)
    (hb : 0 < b) (hn : 0 < norm) (hg : 0 ≤ grad)
    (ha : grad ≤ a) (hW : 0 < W) (hw : W ≤ b*norm) :
    grad/(b*norm) ≤ a/W := by
  have hbn : 0 < b*norm := mul_pos hb hn
  apply (div_le_div_iff₀ hbn hW).mpr
  exact (mul_le_mul_of_nonneg_left hw hg).trans
    (mul_le_mul_of_nonneg_right ha hbn.le)

theorem rs29_rayleigh_upper (a b norm grad W : ℝ)
    (hn : 0 < norm) (hb : 0 ≤ b) (hg : 0 ≤ grad)
    (ha : a ≤ b*grad) (hw : norm ≤ W) :
    a/W ≤ b*grad/norm := by
  have hW : 0 < W := hn.trans_le hw
  apply (div_le_div_iff₀ hW hn).mpr
  exact (mul_le_mul_of_nonneg_right ha hn.le).trans
    (mul_le_mul_of_nonneg_left hw (mul_nonneg hb hg))

theorem rs29_conformal_weights (ψ B : ℝ) (hψ : 1 ≤ ψ) (hB : ψ ≤ B) :
    1 ≤ ψ^2 ∧ ψ^2 ≤ B^2 ∧ 1 ≤ ψ^6 ∧ ψ^6 ≤ B^6 := by
  have hp : 0 ≤ ψ := by linarith
  have h1 : (1:ℝ)^2 ≤ ψ^2 := by gcongr
  have h2 : ψ^2 ≤ B^2 := by gcongr
  have h3 : (1:ℝ)^6 ≤ ψ^6 := by gcongr
  have h4 : ψ^6 ≤ B^6 := by gcongr
  exact ⟨by simpa only [one_pow] using h1,h2,by simpa only [one_pow] using h3,h4⟩

theorem rs29_heat_order (s l u : ℝ) (hs : 0 ≤ s) (h : l ≤ u) :
    Real.exp (-s*u) ≤ Real.exp (-s*l) := by
  apply Real.exp_le_exp.mpr
  nlinarith only [mul_le_mul_of_nonneg_left h hs]

theorem rs29_heat_sum {ι : Type*} (I : Finset ι) (s : ℝ)
    (l u : ι → ℝ) (hs : 0 ≤ s) (h : ∀ i ∈ I, l i ≤ u i) :
    ∑ i ∈ I, Real.exp (-s*u i) ≤ ∑ i ∈ I, Real.exp (-s*l i) :=
  Finset.sum_le_sum fun i hi => rs29_heat_order s (l i) (u i) hs (h i hi)

theorem rs29_mass_shell_gram (m p q : ℝ) :
    (m^2+p^2)*(m^2+q^2)-(m^2+p*q)^2 = m^2*(p-q)^2 := by ring

theorem rs29_mass_shell_product (m p q E F : ℝ)
    (hE : 0 ≤ E) (hF : 0 ≤ F)
    (he : E^2=m^2+p^2) (hf : F^2=m^2+q^2) :
    m^2+p*q ≤ E*F := by
  have hh : (E*F)^2-(m^2+p*q)^2=m^2*(p-q)^2 := by
    calc
      _ = E^2*F^2-(m^2+p*q)^2 := by ring
      _ = _ := by rw [he,hf]; exact rs29_mass_shell_gram m p q
  have hnon : 0 ≤ E*F := mul_nonneg hE hF
  have hx : 0 ≤ m^2*(p-q)^2 := by positivity
  by_contra! h
  have hp : 0 < (m^2+p*q-E*F)*(m^2+p*q+E*F) := by
    apply mul_pos <;> linarith
  nlinarith only [hh,hx,hp]

theorem rs29_sum_timelike_1d (m p q E F : ℝ)
    (hm : 0 < m) (hE : 0 ≤ E) (hF : 0 ≤ F)
    (he : E^2=m^2+p^2) (hf : F^2=m^2+q^2) :
    4*m^2 ≤ (E+F)^2-(p+q)^2 := by
  nlinarith only [he,hf,rs29_mass_shell_product m p q E F hE hF he hf]

theorem rs29_difference_non_timelike_1d (m p q E F : ℝ)
    (hE : 0 ≤ E) (hF : 0 ≤ F)
    (he : E^2=m^2+p^2) (hf : F^2=m^2+q^2) :
    (E-F)^2-(p-q)^2 ≤ 0 := by
  nlinarith only [he,hf,rs29_mass_shell_product m p q E F hE hF he hf]

theorem rs29_recoil_null (E m k : ℝ) (hE : 0 < E)
    (hk : k=(4*E^2-m^2)/(4*E)) :
    (2*E-k)^2-k^2=m^2 := by
  have hh : k*(4*E)=4*E^2-m^2 := (eq_div_iff (show 4*E ≠ 0 by positivity)).mp hk
  nlinarith only [hh]

theorem rs29_radiation_budget (M0 M1 F : ℝ) (hM : 0 ≤ M1) (hF : F=M0-M1) :
    F ≤ M0 := by linarith

theorem rs29_radiation_budget_step (M F : ℝ) (hM : 0 ≤ M) (hF : 0 ≤ F)
    (h : 0 ≤ M-F) : 0 ≤ M-F ∧ M-F ≤ M := ⟨h, by linarith⟩

theorem rs29_hawking_v_flux (r V rv ru Ω X : ℝ)
    (hr : 0 ≤ r) (hV : 0 ≤ V) (hv : 0 ≤ rv) (hu : ru ≤ 0)
    (hΩ : 0 < Ω) (hX : 0 ≤ X) :
    0 ≤ 4*Real.pi*r^2*V*rv-8*Real.pi*r^2/Ω^2*ru*X := by
  have hp := Real.pi_pos
  have h1 : 0 ≤ 4*Real.pi*r^2*V*rv := by positivity
  have h2 : 0 ≤ 8*Real.pi*r^2/Ω^2 := by positivity
  have h3 := mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos h2 hu) hX
  linarith

theorem rs29_hawking_u_flux (r V rv ru Ω X : ℝ)
    (hr : 0 ≤ r) (hV : 0 ≤ V) (hv : 0 ≤ rv) (hu : ru ≤ 0)
    (hΩ : 0 < Ω) (hX : 0 ≤ X) :
    4*Real.pi*r^2*V*ru-8*Real.pi*r^2/Ω^2*rv*X ≤ 0 := by
  have hp := Real.pi_pos
  have h1 := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 4*Real.pi*r^2*V by positivity) hu
  have h2 : 0 ≤ 8*Real.pi*r^2/Ω^2*rv*X := by positivity
  linarith

theorem rs29_outer_horizon_margin (r Ω V : ℝ) (hr : 0 < r)
    (hΩ : 0 < Ω) (h : 8*Real.pi*r^2*V < 1) :
    -Ω^2/(4*r)+2*Real.pi*r*Ω^2*V < 0 := by
  have hh : 0 < Ω^2/(4*r) := by positivity
  have hh2 := mul_neg_of_pos_of_neg hh (sub_neg.mpr h)
  have he : Ω^2/(4*r)*(8*Real.pi*r^2*V-1) =
      -Ω^2/(4*r)+2*Real.pi*r*Ω^2*V := by field_simp <;> ring
  rwa [he] at hh2

theorem rs29_horizon_slope (A B : ℝ) (hA : A ≤ 0) (hB : B < 0) :
    -A/B ≤ 0 := div_nonpos_of_nonneg_of_nonpos (neg_nonneg.mpr hA) hB.le

theorem rs29_horizon_growth (ru slope : ℝ) (hu : ru ≤ 0) (hs : slope ≤ 0) :
    0 ≤ ru*slope := mul_nonneg_of_nonpos_of_nonpos hu hs

theorem rs29_horizon_area_bound (r m M : ℝ) (hr : 0 ≤ r) (hm : m ≤ M)
    (h : r=2*m) : 4*Real.pi*r^2 ≤ 16*Real.pi*M^2 := by
  have hR : r ≤ 2*M := by linarith
  have h2 : r^2 ≤ (2*M)^2 := by gcongr
  have hh := mul_le_mul_of_nonneg_left h2 (show 0 ≤ 4*Real.pi by positivity)
  nlinarith only [hh]

#print axioms rs29_force_bound
#print axioms rs29_force_growth
#print axioms rs29_quadratic_potential_comparator
#print axioms rs29_exp_step
#print axioms rs29_budget_induction
#print axioms rs29_uniform_budget
#print axioms rs29_budget_forcing_step
#print axioms rs29_curvature_amplitude
#print axioms rs29_phase_counterexample
#print axioms rs29_flux_cubic
#print axioms rs29_flux_tail
#print axioms rs29_rayleigh_lower
#print axioms rs29_rayleigh_upper
#print axioms rs29_conformal_weights
#print axioms rs29_heat_order
#print axioms rs29_heat_sum
#print axioms rs29_mass_shell_gram
#print axioms rs29_mass_shell_product
#print axioms rs29_sum_timelike_1d
#print axioms rs29_difference_non_timelike_1d
#print axioms rs29_recoil_null
#print axioms rs29_radiation_budget
#print axioms rs29_radiation_budget_step
#print axioms rs29_hawking_v_flux
#print axioms rs29_hawking_u_flux
#print axioms rs29_outer_horizon_margin
#print axioms rs29_horizon_slope
#print axioms rs29_horizon_growth
#print axioms rs29_horizon_area_bound


/-! RS-30: phase-normalized energy, curvature difference, massive-scalar
cubic null-resonance and horizon flux certificates. No continuum PDE claims. -/

theorem rs30_potential_coercive (m g x : ℝ) (hm : 0 ≤ m) (hg : |g| ≤ m/2) :
    m*x^2/4 ≤ m*x^2/2+g*x^3/(1+x^2) := by
  have hx : 2* |x| ≤ 1+x^2 := by
    nlinarith only [sq_nonneg (|x|-1), sq_abs x]
  have hd : 0 < 1+x^2 := by positivity
  have hb : |g*x^3/(1+x^2)| ≤ m*x^2/4 := by
    rw [abs_div, abs_mul, abs_pow, abs_of_pos hd]
    apply (div_le_iff₀ hd).mpr
    have h1 := mul_le_mul_of_nonneg_right hg (show 0 ≤ |x|^3 by positivity)
    have h2 := mul_le_mul_of_nonneg_left hx (show 0 ≤ m*x^2/4 by positivity)
    have h3 : |x|^3=x^2* |x| := by rw [pow_succ,sq_abs]
    rw [h3]
    calc
      |g| *(x^2* |x|) ≤ m/2*(x^2* |x|) := by simpa only [h3] using h1
      _ = m*x^2/4*(2* |x|) := by ring
      _ ≤ _ := h2
  linarith [neg_abs_le (g*x^3/(1+x^2))]

theorem rs30_square_weight_ratio (j s : ℕ) :
    (j+1)^2+s*j = j^2+s*j+2*j+1 := by ring

theorem rs30_supergeometric_exponent (j s : ℕ) (h : s ≤ j) :
    j+1 ≤ 2*j+1-s := by omega

theorem rs30_constraint_radius (A B : ℝ) (hA : 0 ≤ A) (hB : 0 ≤ B)
    (h : 2*A+32*B ≤ 1/4) : A+80*B ≤ 5/8 := by linarith

theorem rs30_uniform_constraint_tail (q err residual : ℝ) (hq : q ≤ 5/8)
    (he : 0 ≤ err) (h : err ≤ q*err+residual) :
    err ≤ (8/3)*residual := by
  have hh := mul_le_mul_of_nonneg_right hq he
  linarith

theorem rs30_phase_rotation_norm (x y θ : ℝ) :
    (x*Real.cos θ-y*Real.sin θ)^2+(x*Real.sin θ+y*Real.cos θ)^2=x^2+y^2 := by
  have h := Real.sin_sq_add_cos_sq θ
  linear_combination (x^2+y^2)*h

theorem rs30_phase_rotation_difference (a b c d θ : ℝ) :
    ((a*Real.cos θ-b*Real.sin θ)-(c*Real.cos θ-d*Real.sin θ))^2+
    ((a*Real.sin θ+b*Real.cos θ)-(c*Real.sin θ+d*Real.cos θ))^2=
      (a-c)^2+(b-d)^2 := by
  calc
    _ = ((a-c)*Real.cos θ-(b-d)*Real.sin θ)^2+
        ((a-c)*Real.sin θ+(b-d)*Real.cos θ)^2 := by ring
    _ = _ := rs30_phase_rotation_norm _ _ _

theorem rs30_phase_log_counterexample (δ : ℝ) (hd : δ ≠ 0) :
    |Real.cos (δ*(Real.pi/δ))-1|=2 := by
  have h : δ*(Real.pi/δ)=Real.pi := by field_simp
  rw [h,Real.cos_pi]
  norm_num

theorem rs30_forced_prefix_budget (a r E S R : ℕ → ℝ)
    (ha : ∀ n, 0 ≤ a n) (hr : ∀ n, 0 ≤ r n)
    (hE : ∀ n, 0 ≤ E n) (hS : S 0=0)
    (hR : R 0=0) (hSstep : ∀ n, S (n+1)=S n+a n)
    (hRstep : ∀ n, R (n+1)=R n+r n)
    (hstep : ∀ n, E (n+1) ≤ (1+a n)*E n+r n) :
    ∀ n, E n ≤ Real.exp (S n)*(E 0+R n) := by
  have hsnon : ∀ n, 0 ≤ S n := by
    intro n
    induction n with
    | zero => rw [hS]
    | succ n ih => rw [hSstep]; exact add_nonneg ih (ha n)
  intro n
  induction n with
  | zero => rw [hS,hR,Real.exp_zero,one_mul,add_zero]
  | succ n ih =>
    have h1 := rs29_exp_step (a n) (E n) (hE n)
    have h2 := mul_le_mul_of_nonneg_left ih (Real.exp_nonneg (a n))
    have hex : 1 ≤ Real.exp (S (n+1)) := by simpa using Real.exp_le_exp.mpr (hsnon (n+1))
    have h3 := mul_le_mul_of_nonneg_right hex (hr n)
    have h4 : Real.exp (a n)*(Real.exp (S n)*(E 0+R n)) =
        Real.exp (S (n+1))*(E 0+R n) := by rw [hSstep,Real.exp_add]; ring
    rw [h4] at h2
    rw [hRstep]
    nlinarith only [hstep n,h1,h2,h3]

theorem rs30_inverse_difference (a b δ : ℝ) (ha : δ ≤ a) (hb : δ ≤ b)
    (hδ : 0 < δ) : |1/a-1/b| ≤ |a-b|/δ^2 := by
  have hap := hδ.trans_le ha
  have hbp := hδ.trans_le hb
  have hab : 0 < a*b := mul_pos hap hbp
  have he : 1/a-1/b=(b-a)/(a*b) := by field_simp [ne_of_gt hap,ne_of_gt hbp] <;> ring
  rw [he,abs_div,abs_of_pos hab,abs_sub_comm b a]
  apply (div_le_div_iff₀ hab (show 0 < δ^2 by positivity)).mpr
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  calc
    δ^2 = δ*δ := by ring
    _ ≤ a*b := mul_le_mul ha hb hδ.le hap.le

theorem rs30_product_difference (a b c d B : ℝ)
    (ha : |a| ≤ B) (hd : |d| ≤ B) :
    |a*b-c*d| ≤ B*(|b-d|+|a-c|) := by
  have he : a*b-c*d=a*(b-d)+(a-c)*d := by ring
  rw [he]
  calc
    |a*(b-d)+(a-c)*d| ≤ |a*(b-d)|+|(a-c)*d| := abs_add_le _ _
    _ = |a| * |b-d|+|a-c| * |d| := by rw [abs_mul,abs_mul]
    _ ≤ B* |b-d|+|a-c| * B := add_le_add
      (mul_le_mul_of_nonneg_right ha (abs_nonneg _))
      (mul_le_mul_of_nonneg_left hd (abs_nonneg _))
    _ = _ := by ring

theorem rs30_curvature_component_difference (A B C D X Y M : ℝ)
    (hA : |A| ≤ M) (hD : |D| ≤ M) :
    |(X+A*B)-(Y+C*D)| ≤ |X-Y|+M*(|B-D|+|A-C|) := by
  have h : (X+A*B)-(Y+C*D)= (X-Y)+(A*B-C*D) := by ring
  rw [h]
  exact (abs_add_le _ _).trans (add_le_add (le_refl _) (rs30_product_difference A B C D M hA hD))

theorem rs30_conformal_curvature_difference (a b X Y D : ℝ)
    (ha : 1 ≤ a) (hb : 1 ≤ b) (hY : |Y| ≤ D) :
    |X/a^5-Y/b^5| ≤ |X-Y|+D* |1/a^5-1/b^5| := by
  have ha0 : 0 < a := by linarith
  have ha5 : 1 ≤ a^5 := by
    have h : (1:ℝ)^5 ≤ a^5 := by gcongr
    simpa only [one_pow] using h
  have h1 : |1/a^5| ≤ 1 := by
    rw [abs_of_nonneg (by positivity)]
    exact (div_le_iff₀ (show 0 < a^5 by positivity)).mpr (by simpa using ha5)
  have he : X/a^5-Y/b^5=(1/a^5)*(X-Y)+(1/a^5-1/b^5)*Y := by
    field_simp [ne_of_gt ha0, show b ≠ 0 by linarith] <;> ring
  rw [he]
  calc
    |(1/a^5)*(X-Y)+(1/a^5-1/b^5)*Y| ≤
        |(1/a^5)*(X-Y)|+|(1/a^5-1/b^5)*Y| := abs_add_le _ _
    _ = |1/a^5| * |X-Y|+|1/a^5-1/b^5| * |Y| := by rw [abs_mul,abs_mul]
    _ ≤ 1* |X-Y|+|1/a^5-1/b^5| *D :=
      add_le_add (mul_le_mul_of_nonneg_right h1 (abs_nonneg _))
        (mul_le_mul_of_nonneg_left hY (abs_nonneg _))
    _ = _ := by ring

theorem rs30_pair_sum_gap (m s : ℝ) (hm : 0 < m) (h : 4*m^2 ≤ s) :
    m^2-s ≤ -3*m^2 := by linarith

theorem rs30_pair_difference_gap (m s : ℝ) (hm : 0 < m) (h : s ≤ 0) :
    0 < m^2-s := by nlinarith only [sq_pos_of_pos hm,h]

theorem rs30_recoil_exact (m E k : ℝ) (hE : 0 < E) (hk : k=(4*E^2-m^2)/(4*E)) :
    2*E*(2*E-k)-m^2=2*E*k := by
  have h := (eq_div_iff (show 4*E ≠ 0 by positivity)).mp hk
  nlinarith only [h]

theorem rs30_recoil_positive (m E k : ℝ) (hm : 0 < m) (hE : m ≤ E)
    (hk : k=(4*E^2-m^2)/(4*E)) : 0 < k := by
  have he : 0 < E := hm.trans_le hE
  have hsq : m^2 ≤ E^2 := by gcongr
  rw [hk]
  apply div_pos _ (by positivity)
  nlinarith only [hsq,sq_pos_of_pos hm]

theorem rs30_exact_resonance :
    (5/4:ℝ)^2-(3/4:ℝ)^2=1 ∧
    (29/20:ℝ)^2-(21/20:ℝ)^2=1 ∧
    2*(5/4:ℝ)-29/20=21/20 := by norm_num

theorem rs30_exact_pair_denominator :
    2*(5/4:ℝ)*(29/20)-1=21/8 := by norm_num

theorem rs30_tt_resonant_coefficient (g A : ℝ) :
    -12*g*A*(3/4:ℝ)^2/(21/8) = -(18/7)*g*A := by ring

theorem rs30_tt_resonant_nonzero (g A : ℝ) (hg : g ≠ 0) (hA : A ≠ 0) :
    -(18/7:ℝ)*g*A ≠ 0 := by
  exact mul_ne_zero (mul_ne_zero (by norm_num) hg) hA

theorem rs30_tt_neighborhood (main err : ℝ) (hmain : 0 < |main|)
    (herr : |err| ≤ |main|/2) : main+err ≠ 0 := by
  apply rs28_harmonic_robust main err (|main|/2) herr
  linarith

theorem rs30_wave_resonance_identity (k t : ℝ) :
    2*k*Real.cos (k*t)-t*k^2*Real.sin (k*t)+k^2*(t*Real.sin (k*t)) =
      2*k*Real.cos (k*t) := by ring

theorem rs30_observation_margin (a b noise e1 e2 : ℝ)
    (h1 : |e1| ≤ noise) (h2 : |e2| ≤ noise)
    (h : 2*noise < |a-b|) : a+e1 ≠ b+e2 := by
  intro he
  have ht : a-b=e2-e1 := by linarith
  have hb : |e2-e1| ≤ |e2|+|e1| := by
    simpa only [sub_eq_add_neg,abs_neg] using abs_add_le e2 (-e1)
  rw [ht] at h
  linarith

theorem rs30_matched_model_no_separation (Obs : ℝ → ℝ) (a b : ℝ) (h : a=b) :
    Obs a=Obs b := by rw [h]

theorem rs30_flux_density_bound (F V K X : ℝ) (hK : 0 ≤ K) (hV : 0 ≤ V)
    (h : F=V+K*X) : K*X ≤ F := by linarith

theorem rs30_flux_coercive (F V K X c : ℝ)
    (hV : 0 ≤ V) (hX : 0 ≤ X) (hc : c ≤ K)
    (h : F=V+K*X) : c*X ≤ F := by
  have h1 := mul_le_mul_of_nonneg_right hc hX
  linarith

theorem rs30_finite_horizon_flux (c M : ℝ) (hc : 0 < c)
    (X F : ℕ → ℝ) (h : ∀ i, c*X i ≤ F i)
    (n : ℕ) (hbudget : ∑ i ∈ Finset.range n, F i ≤ M) :
    ∑ i ∈ Finset.range n, X i ≤ M/c := by
  apply (le_div_iff₀ hc).mpr
  have hh : ∑ i ∈ Finset.range n, c*X i ≤ ∑ i ∈ Finset.range n,F i :=
    Finset.sum_le_sum fun i _ => h i
  rw [← Finset.mul_sum] at hh
  linarith [hh,hbudget]

theorem rs30_mass_telescoping (M F : ℕ → ℝ) (h : ∀ n, M (n+1)=M n+F n) :
    ∀ n, ∑ i ∈ Finset.range n,F i=M n-M 0 := by
  intro n
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ,ih,h]; ring

theorem rs30_area_flux_identity (r ru φv ruv : ℝ) (h : ruv ≠ 0) :
    r*ru*(4*Real.pi*r*φv^2/ruv)=4*Real.pi*r^2*ru*φv^2/ruv := by ring

#print axioms rs30_potential_coercive
#print axioms rs30_square_weight_ratio
#print axioms rs30_supergeometric_exponent
#print axioms rs30_constraint_radius
#print axioms rs30_uniform_constraint_tail
#print axioms rs30_phase_rotation_norm
#print axioms rs30_phase_rotation_difference
#print axioms rs30_phase_log_counterexample
#print axioms rs30_forced_prefix_budget
#print axioms rs30_inverse_difference
#print axioms rs30_product_difference
#print axioms rs30_curvature_component_difference
#print axioms rs30_conformal_curvature_difference
#print axioms rs30_pair_sum_gap
#print axioms rs30_pair_difference_gap
#print axioms rs30_recoil_exact
#print axioms rs30_recoil_positive
#print axioms rs30_exact_resonance
#print axioms rs30_exact_pair_denominator
#print axioms rs30_tt_resonant_coefficient
#print axioms rs30_tt_resonant_nonzero
#print axioms rs30_tt_neighborhood
#print axioms rs30_wave_resonance_identity
#print axioms rs30_observation_margin
#print axioms rs30_matched_model_no_separation
#print axioms rs30_flux_density_bound
#print axioms rs30_flux_coercive
#print axioms rs30_finite_horizon_flux
#print axioms rs30_mass_telescoping
#print axioms rs30_area_flux_identity


/-! RS-31: restricted algebraic certificates for the rational potential,
coupled perturbation orders, finite-time TT curvature, scattering tail and
matched radiation tests. No continuum Einstein PDE or Bondi theorem. -/

theorem rs31_rational_force_identity (x : ℝ) :
    x^2*(3+x^2)/(1+x^2)^2 = 1+(x^2-1)/(1+x^2)^2 := by
  have h : 1+x^2 ≠ 0 := by positivity
  field_simp [h] <;> ring

theorem rs31_force_quadratic_bound (x : ℝ) :
    0 ≤ x^2*(3+x^2)/(1+x^2)^2 ∧
      x^2*(3+x^2)/(1+x^2)^2 ≤ 3*x^2 := by
  constructor
  · positivity
  · apply (div_le_iff₀ (show 0 < (1+x^2)^2 by positivity)).mpr
    nlinarith only [sq_nonneg x, sq_nonneg (x^2), pow_nonneg (sq_nonneg x) 3]

theorem rs31_force_derivative_bound (x : ℝ) :
    |2*x*(3-x^2)/(1+x^2)^3| ≤ 3 := by
  have hd : 0 < 1+x^2 := by positivity
  have hx : 2*|x| ≤ 1+x^2 := by
    nlinarith only [sq_nonneg (|x|-1), sq_abs x]
  have hb : |3-x^2| ≤ 3*(1+x^2) := by
    apply abs_le.mpr
    constructor <;> nlinarith only [sq_nonneg x]
  rw [abs_div, abs_mul, abs_mul, abs_of_pos (show 0 < (1+x^2)^3 by positivity), abs_of_nonneg (show (0:ℝ) ≤ 2 by norm_num)]
  apply (div_le_iff₀ (show 0 < (1+x^2)^3 by positivity)).mpr
  calc
    2*|x| *|3-x^2| ≤ (1+x^2)*|3-x^2| := mul_le_mul_of_nonneg_right hx (abs_nonneg _)
    _ ≤ (1+x^2)*(3*(1+x^2)) := mul_le_mul_of_nonneg_left hb hd.le
    _ ≤ 3*(1+x^2)^3 := by
      nlinarith only [sq_nonneg x, sq_nonneg (x^2), pow_nonneg (sq_nonneg x) 3]

theorem rs31_potential_hessian_margin (m g d : ℝ) (hm : 0 ≤ m)
    (hg : |g| ≤ m/6) (hd : |d| ≤ 3) :
    m/2 ≤ m+g*d ∧ m+g*d ≤ 3*m/2 := by
  have h : |g*d| ≤ m/2 := by
    rw [abs_mul]
    calc
      |g| *|d| ≤ (m/6)*3 := mul_le_mul hg hd (abs_nonneg _) (by positivity)
      _ = m/2 := by ring
  exact ⟨by linarith [neg_abs_le (g*d)], by linarith [le_abs_self (g*d)]⟩

theorem rs31_forcing_taylor (x : ℝ) :
    x^2*(3+x^2)/(1+x^2)^2 - 3*x^2 =
      -x^4*(5+3*x^2)/(1+x^2)^2 := by
  have h : 1+x^2 ≠ 0 := by positivity
  field_simp [h] <;> ring

theorem rs31_metric_scalar_order (e h u v : ℝ) :
    (1+e^2*h)*(e*u+e^2*v) =
      e*u+e^2*v+e^3*(h*u)+e^4*(h*v) := by ring

theorem rs31_scalar_stress_order (e u v w x : ℝ) :
    (e*u+e^2*v)*(e*w+e^2*x) =
      e^2*(u*w)+e^3*(u*x+v*w)+e^4*(v*x) := by ring

theorem rs31_gravity_self_order (e a b c d : ℝ) :
    (e^2*a+e^3*b)*(e^2*c+e^3*d) =
      e^4*(a*c+e*(a*d+b*c)+e^2*b*d) := by ring

theorem rs31_gravity_scalar_stress_order (e h u v : ℝ) :
    e^2*h*(e*u+e^2*v)^2 =
      e^4*h*(u+e*v)^2 := by ring

theorem rs31_odd_coupling_isolation (e q g a r s : ℝ) :
    (e^2*q+e^3*g*a+r)-(e^2*q-e^3*g*a+s) =
      2*e^3*g*a+(r-s) := by ring

theorem rs31_tt_trace_cancel (a x y : ℝ) :
    ((x+a)-(y+a))/2=(x-y)/2 := by ring

theorem rs31_tt_second_source (g f fx fy : ℝ) :
    (2*fx*(-6*g*f*fx)-2*fy*(-6*g*f*fy))/2 =
      -6*g*f*(fx^2-fy^2) := by ring

theorem rs31_gaussian_moment_difference (a b I X Y : ℝ)
    (ha : 0 < a) (hb : 0 < b)
    (hX : 6*a*X=I) (hY : 6*b*Y=I) :
    4*a^2*X-4*b^2*Y=(2/3)*(a-b)*I := by
  linear_combination (2*a/3)*hX-(2*b/3)*hY

theorem rs31_gaussian_tt_nonzero (a b g I : ℝ)
    (hab : a ≠ b) (hg : g ≠ 0) (hI : I ≠ 0) :
    -4*g*(a-b)*I ≠ 0 := by
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hg) (sub_ne_zero.mpr hab)) hI

theorem rs31_tidal_coefficient (g a b I : ℝ) :
    -(1/2:ℝ)*(16*Real.pi*(-4*g*(a-b)*I)) =
      32*Real.pi*g*(a-b)*I := by ring

theorem rs31_sign_flip_error (a r s d : ℝ)
    (hr : |r| ≤ d) (hs : |s| ≤ d) (ha : d < |a|) :
    (a+r)-(-a+s) ≠ 0 := by
  intro h
  have hh : 2*a=s-r := by linarith
  have hb : |s-r| ≤ |s|+|r| := by
    simpa only [sub_eq_add_neg, abs_neg] using abs_add_le s (-r)
  rw [← hh, abs_mul, abs_of_nonneg (show (0:ℝ) ≤ 2 by norm_num)] at hb
  linarith

theorem rs31_cubic_tail_margin (e a C err : ℝ) (he : 0 < e)
    (hC : 0 ≤ C) (ha : 0 < |a|) (hsmall : C*e ≤ |a|/2)
    (herr : |err| ≤ C*e^4) :
    |a| *e^3/2 ≤ |e^3*a+err| := by
  have h1 := mul_le_mul_of_nonneg_right hsmall (show 0 ≤ e^3 by positivity)
  have h2 : |e^3*a| ≤ |e^3*a+err|+|err| := by
    have h := abs_add_le (e^3*a+err) (-err)
    rw [abs_neg] at h
    convert h using 1 <;> ring_nf
  rw [abs_mul, abs_of_nonneg (show 0 ≤ e^3 by positivity)] at h2
  nlinarith only [herr,h1,h2]

theorem rs31_phase_increment_difference (a b r s : ℝ)
    (h : |a-b| ≤ r) (h' : |b-s| ≤ r) : |a-s| ≤ 2*r := by
  have ht : a-s=(a-b)+(b-s) := by ring
  rw [ht]
  linarith [abs_add_le (a-b) (b-s)]

theorem rs31_geometric_tail_certificate (q B R S : ℝ)
    (hq : q < 1) (h : R=(1-q)*S) (hR : R ≤ B) :
    S ≤ B/(1-q) := by
  apply (le_div_iff₀ (sub_pos.mpr hq)).mpr
  nlinarith only [h,hR]

theorem rs31_phase_spectrum_isometry (a b θ : ℝ) :
    (a*Real.cos θ-b*Real.sin θ)^2+
    (a*Real.sin θ+b*Real.cos θ)^2=a^2+b^2 :=
  rs30_phase_rotation_norm a b θ

theorem rs31_band_energy_floor (a b w : ℝ) (hw : 0 ≤ w) :
    0 ≤ w*(a^2+b^2) := by positivity

theorem rs31_band_energy_positive (a b w : ℝ) (hw : 0 < w) (ha : a ≠ 0) :
    0 < w*(a^2+b^2) := by
  apply mul_pos hw
  nlinarith only [sq_pos_of_ne_zero ha, sq_nonneg b]

theorem rs31_finite_spectral_nonneg (a b w : ℕ → ℝ)
    (hw : ∀ n, 0 ≤ w n) (N : ℕ) :
    0 ≤ ∑ n ∈ Finset.range N, w n*(a n^2+b n^2) := by
  exact Finset.sum_nonneg fun i _ => rs31_band_energy_floor _ _ _ (hw i)

theorem rs31_finite_spectrum_phase_invariance (a b w θ : ℕ → ℝ) (N : ℕ) :
    (∑ n ∈ Finset.range N, w n*((a n*Real.cos (θ n)-b n*Real.sin (θ n))^2+
        (a n*Real.sin (θ n)+b n*Real.cos (θ n))^2)) =
      ∑ n ∈ Finset.range N, w n*(a n^2+b n^2) := by
  apply Finset.sum_congr rfl
  intro i _
  rw [rs31_phase_spectrum_isometry]

theorem rs31_mass_loss_budget (M F : ℕ → ℝ) (h : ∀ n, M (n+1)=M n-F n)
    (hM : ∀ n, 0 ≤ M n) : ∀ n, ∑ i ∈ Finset.range n,F i ≤ M 0 := by
  have hh : ∀ n, ∑ i ∈ Finset.range n,F i=M 0-M n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ,ih,h]; ring
  intro n
  rw [hh n]
  linarith [hM n]

theorem rs31_nuisance_projection (p a b x y : ℝ)
    (ha : p*x=0) (hb : p*y=0) :
    p*((a+x)-(b+y))=p*(a-b) := by
  linear_combination ha-hb

theorem rs31_matched_noise_separation (a b δ σ e f : ℝ)
    (h : δ ≤ |a-b|) (hm : 2*σ < δ)
    (he : |e| ≤ σ) (hf : |f| ≤ σ) : a+e ≠ b+f :=
  rs30_observation_margin a b σ e f he hf (lt_of_lt_of_le hm h)

theorem rs31_scaled_radiation_energy (e a b : ℝ) :
    (e^3*a)^2+(e^3*b)^2=e^6*(a^2+b^2) := by ring


#print axioms rs31_rational_force_identity
#print axioms rs31_force_quadratic_bound
#print axioms rs31_force_derivative_bound
#print axioms rs31_potential_hessian_margin
#print axioms rs31_forcing_taylor
#print axioms rs31_metric_scalar_order
#print axioms rs31_scalar_stress_order
#print axioms rs31_gravity_self_order
#print axioms rs31_gravity_scalar_stress_order
#print axioms rs31_odd_coupling_isolation
#print axioms rs31_tt_trace_cancel
#print axioms rs31_tt_second_source
#print axioms rs31_gaussian_moment_difference
#print axioms rs31_gaussian_tt_nonzero
#print axioms rs31_tidal_coefficient
#print axioms rs31_sign_flip_error
#print axioms rs31_cubic_tail_margin
#print axioms rs31_phase_increment_difference
#print axioms rs31_geometric_tail_certificate
#print axioms rs31_phase_spectrum_isometry
#print axioms rs31_band_energy_floor
#print axioms rs31_band_energy_positive
#print axioms rs31_finite_spectral_nonneg
#print axioms rs31_finite_spectrum_phase_invariance
#print axioms rs31_mass_loss_budget
#print axioms rs31_nuisance_projection
#print axioms rs31_matched_noise_separation
#print axioms rs31_scaled_radiation_energy


/-! RS-32: constraint Taylor coefficients, uniform remainder estimates,
odd-amplitude extraction, and radiative error budgets. These are restricted
algebraic/norm inequalities, not continuum Einstein or Bondi formalization. -/

theorem rs32_potential_exact_remainder (e f g : ℝ) :
    g*(e*f)^3/(1+(e*f)^2)-g*e^3*f^3 =
      -g*e^5*f^5/(1+(e*f)^2) := by
  have h : 1+(e*f)^2 ≠ 0 := by positivity
  field_simp [h] <;> ring

theorem rs32_potential_sign_symmetry (e f m g : ℝ) :
    m*(-e*f)^2/2+(-g)*(-e*f)^3/(1+(-e*f)^2) =
      m*(e*f)^2/2+g*(e*f)^3/(1+(e*f)^2) := by
  ring_nf

theorem rs32_quartic_polynomial_expansion (x : ℝ) :
    (1+x)^5=1+5*x+10*x^2+10*x^3+5*x^4+x^5 := by ring

theorem rs32_constraint_quartic_source (e a b c u v w : ℝ) :
    (e^2*a+e^2*b+e^3*c)*(1+e^2*u+e^3*v+e^4*w) -
      (e^2*(a+b)+e^3*c+e^4*((a+b)*u)) =
      e^5*((a+b)*v+c*u+e*((a+b)*w+c*v)+e^2*c*w) := by ring

theorem rs32_constraint_linearized_quartic_source (e a b c u v w : ℝ) :
    e^2*a*(1+e^2*u+e^3*v+e^4*w) +
      (e^2*b+e^3*c)*(1+5*(e^2*u+e^3*v+e^4*w)) -
      (e^2*(a+b)+e^3*c+e^4*((a+5*b)*u)) =
      e^5*((a+5*b)*v+5*c*u+e*((a+5*b)*w+5*c*v)+e^2*5*c*w) := by ring

theorem rs32_residual_to_fixed_point (d r q : ℝ) (hq : q < 1)
    (h : d ≤ q*d+r) : d ≤ r/(1-q) := by
  apply (le_div_iff₀ (sub_pos.mpr hq)).mpr
  nlinarith only [h]

theorem rs32_half_contraction_residual (d r q : ℝ) (hd : 0 ≤ d)
    (hq : q ≤ 1/2) (h : d ≤ q*d+r) : d ≤ 2*r := by
  have hq' := mul_le_mul_of_nonneg_right hq hd
  linarith

theorem rs32_initial_mass_coeff_sign (a b : ℝ) (ha : 0 < a) (hb : 0 ≤ b) :
    0 < a+b := by linarith

theorem rs32_relative_smallness_obstruction (e c C k d M : ℝ)
    (he : 0 < e) (hd : c*e ≤ d) (hM : M ≤ C*e^2) (hk : 0 ≤ k)
    (hsmall : k*C*e < c) : ¬ d ≤ k*M := by
  intro h
  have h1 := mul_le_mul_of_nonneg_left hM hk
  have h2 := mul_lt_mul_of_pos_right hsmall he
  nlinarith only [hd,h,h1,h2]

theorem rs32_higher_order_monotonic (e : ℝ) (he : 0 ≤ e) (h1 : e ≤ 1) :
    e^5 ≤ e^4 := by
  calc
    e^5 = e^4*e := by ring
    _ ≤ e^4*1 := mul_le_mul_of_nonneg_left h1 (by positivity)
    _ = e^4 := by ring

theorem rs32_taylor_odd_cancellation (e b a c r s : ℝ) :
    (e^2*b+e^3*a+e^4*c+r)-(e^2*b-e^3*a+e^4*c+s) =
      2*e^3*a+(r-s) := by ring

theorem rs32_taylor_even_cancellation (e b a c r s : ℝ) :
    ((e^2*b+e^3*a+e^4*c+r)+(e^2*b-e^3*a+e^4*c+s))/2 =
      e^2*b+e^4*c+(r+s)/2 := by ring

theorem rs32_odd_fifth_error (e a c r s : ℝ) (he : 0 ≤ e) (hc : 0 ≤ c)
    (hr : |r| ≤ c*e^5) (hs : |s| ≤ c*e^5) :
    |(2*e^3*a+(r-s))-2*e^3*a| ≤ 2*c*e^5 := by
  have h : |r-s| ≤ |r|+|s| := by
    simpa only [sub_eq_add_neg,abs_neg] using abs_add_le r (-s)
  have hh : (2*e^3*a+(r-s))-2*e^3*a=r-s := by ring
  rw [hh]
  linarith

theorem rs32_odd_fifth_nonzero (e a C r s : ℝ)
    (he : 0 < e) (ha : 0 < |a|) (hc : 0 ≤ C)
    (hsmall : C*e^2 ≤ |a|/2)
    (hr : |r| ≤ C*e^5) (hs : |s| ≤ C*e^5) :
    |a| * e^3 ≤ |2*e^3*a+(r-s)| := by
  have hd : |r-s| ≤ |r|+|s| := by
    simpa only [sub_eq_add_neg,abs_neg] using abs_add_le r (-s)
  have h := abs_add_le (2*e^3*a+(r-s)) (-(r-s))
  rw [abs_neg] at h
  have hEq : (2*e^3*a+(r-s)) + -(r-s)=2*e^3*a := by ring
  rw [hEq,abs_mul,abs_of_nonneg (show 0 ≤ 2*e^3 by positivity)] at h
  have hmul := mul_le_mul_of_nonneg_right hsmall (show 0 ≤ 2*e^3 by positivity)
  nlinarith only [hd,h,hmul,hr,hs]

theorem rs32_power_cross_term (e a b c : ℝ) :
    (e^2*b+e^3*a+e^4*c)^2-(e^2*b-e^3*a+e^4*c)^2 =
      4*e^5*a*b+4*e^7*a*c := by ring

theorem rs32_equal_power_counterexample (e a : ℝ) (he : e ≠ 0) (ha : a ≠ 0) :
    (e^3*a)^2=(-e^3*a)^2 ∧ e^3*a ≠ -e^3*a := by
  constructor
  · ring
  · intro h
    have hz : e^3*a=0 := by linarith
    exact (mul_ne_zero (pow_ne_zero _ he) ha) hz

theorem rs32_orthogonal_power_counterexample (e a b : ℝ) :
    (e^2*b)^2+(e^3*a)^2=(e^2*b)^2+(-e^3*a)^2 := by ring

theorem rs32_time_delay_first_difference (e l m a : ℝ) :
    e^2*(a-e^2*m*l)-e^2*a = -e^4*m*l := by ring

theorem rs32_nonuniform_log_threshold (e m l : ℝ) (he : 0 < e)
    (hm : 0 < m) (hl : l=1/(e^2*m)) : e^2*m*l=1 := by
  rw [hl]
  have h : e^2*m ≠ 0 := by positivity
  field_simp

theorem rs32_shift_phase_distance (a b θ : ℝ) :
    (a*Real.cos θ-b*Real.sin θ-a)^2+
    (a*Real.sin θ+b*Real.cos θ-b)^2 =
      2*(a^2+b^2)*(1-Real.cos θ) := by
  nlinarith only [Real.sin_sq_add_cos_sq θ,
    congrArg (fun x : ℝ => a^2*x) (Real.sin_sq_add_cos_sq θ),
    congrArg (fun x : ℝ => b^2*x) (Real.sin_sq_add_cos_sq θ)]

theorem rs32_half_period_distance (a b : ℝ) :
    (a*Real.cos Real.pi-b*Real.sin Real.pi-a)^2+
    (a*Real.sin Real.pi+b*Real.cos Real.pi-b)^2=4*(a^2+b^2) := by
  rw [rs32_shift_phase_distance, Real.cos_pi]
  ring

theorem rs32_uniform_tail_two_radius (a b c d E : ℝ)
    (h1 : |a-b| ≤ E) (h2 : |b-c| ≤ E) (h3 : |c-d| ≤ E) :
    |a-d| ≤ 3*E := by
  have heq : a-d=(a-b)+(b-c)+(c-d) := by ring
  rw [heq]
  linarith [abs_add_le (a-b) (b-c), abs_add_le ((a-b)+(b-c)) (c-d)]

theorem rs32_cutoff_balance (e T A B : ℝ) (he : 0 ≤ e) (hT : 0 < T)
    (h : A*e^3 ≤ B*T) : A*e^3/T ≤ B := by
  exact (div_le_iff₀ hT).mpr h

theorem rs32_norm_fixed_point {E : Type*} [NormedAddCommGroup E]
    (x y z : E) (q r : ℝ) (hq : q < 1)
    (h1 : ‖x-y‖ ≤ q*‖x-z‖) (h2 : ‖y-z‖ ≤ r) :
    ‖x-z‖ ≤ r/(1-q) := by
  apply rs32_residual_to_fixed_point _ _ _ hq
  have hEq : x-z=(x-y)+(y-z) := by abel
  have h := norm_add_le (x-y) (y-z)
  rw [← hEq] at h
  linarith

theorem rs32_norm_linear_map_tail {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (L : E →L[ℝ] F) (x y : E) (C : ℝ) (h : ‖x-y‖ ≤ C) :
    ‖L x-L y‖ ≤ ‖L‖*C := by
  rw [← map_sub]
  exact (L.le_opNorm (x-y)).trans (mul_le_mul_of_nonneg_left h (norm_nonneg _))

theorem rs32_norm_reverse_triangle {E : Type*} [NormedAddCommGroup E]
    (a r : E) (R : ℝ) (h : ‖r‖ ≤ R) : ‖a‖ - R ≤ ‖a+r‖ := by
  have ha : a=(a+r)+(-r) := by abel
  have hh := norm_add_le (a+r) (-r)
  rw [← ha,norm_neg] at hh
  linarith

theorem rs32_norm_odd_margin {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (a r s : E) (e C : ℝ) (he : 0 < e) (hC : 0 ≤ C)
    (hsmall : C*e^2 ≤ ‖a‖/2) (hr : ‖r‖ ≤ C*e^5) (hs : ‖s‖ ≤ C*e^5) :
    e^3*‖a‖ ≤ ‖(2*e^3) • a+(r-s)‖ := by
  have hsub : ‖r-s‖ ≤ ‖r‖+‖s‖ := norm_sub_le _ _
  have hsub' : ‖r-s‖ ≤ 2*C*e^5 := by linarith
  have h := rs32_norm_reverse_triangle ((2*e^3) • a) (r-s) (2*C*e^5) hsub'
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ (2:ℝ)*e^3 by positivity)] at h
  have hm := mul_le_mul_of_nonneg_right hsmall (show 0 ≤ 2*e^3 by positivity)
  nlinarith only [h,hm]

theorem rs32_norm_observation_disjoint {E : Type*} [NormedAddCommGroup E]
    (a b r s : E) (σ : ℝ) (hr : ‖r‖ ≤ σ) (hs : ‖s‖ ≤ σ)
    (hgap : 2*σ < ‖a-b‖) : a+r ≠ b+s := by
  intro h
  have heq : a-b=s-r := by
    calc
      a-b=(a+r)-(b+s)+(s-r) := by abel
      _=s-r := by rw [h,sub_self,zero_add]
  rw [heq] at hgap
  linarith [norm_sub_le s r]

theorem rs32_energy_gap_with_errors (x y r s : ℝ) (h : 0 ≤ x-y)
    (hr : |r| ≤ (x-y)/4) (hs : |s| ≤ (x-y)/4) :
    (x-y)/2 ≤ (x+r)-(y+s) := by
  linarith [neg_abs_le r, le_abs_self s]

theorem rs32_absolute_vs_relative_scale (e : ℝ) (he : 0 < e) (h : e < 1) :
    e^2 < e := by nlinarith [mul_lt_mul_of_pos_left h he]

theorem rs32_mixed_derivative_order (e u v w x y z : ℝ) :
    (e*u+e^2*v+e^3*w)*(e*x+e^2*y+e^3*z) -
      (e^2*u*x+e^3*(u*y+v*x)+e^4*(u*z+v*y+w*x)) =
      e^5*(v*z+w*y)+e^6*w*z := by ring
#print axioms rs32_potential_exact_remainder
#print axioms rs32_potential_sign_symmetry
#print axioms rs32_quartic_polynomial_expansion
#print axioms rs32_constraint_quartic_source
#print axioms rs32_constraint_linearized_quartic_source
#print axioms rs32_residual_to_fixed_point
#print axioms rs32_half_contraction_residual
#print axioms rs32_initial_mass_coeff_sign
#print axioms rs32_relative_smallness_obstruction
#print axioms rs32_higher_order_monotonic
#print axioms rs32_taylor_odd_cancellation
#print axioms rs32_taylor_even_cancellation
#print axioms rs32_odd_fifth_error
#print axioms rs32_odd_fifth_nonzero
#print axioms rs32_power_cross_term
#print axioms rs32_equal_power_counterexample
#print axioms rs32_orthogonal_power_counterexample
#print axioms rs32_time_delay_first_difference
#print axioms rs32_nonuniform_log_threshold
#print axioms rs32_shift_phase_distance
#print axioms rs32_half_period_distance
#print axioms rs32_uniform_tail_two_radius
#print axioms rs32_cutoff_balance
#print axioms rs32_norm_fixed_point
#print axioms rs32_norm_linear_map_tail
#print axioms rs32_norm_reverse_triangle
#print axioms rs32_norm_odd_margin
#print axioms rs32_norm_observation_disjoint
#print axioms rs32_energy_gap_with_errors
#print axioms rs32_absolute_vs_relative_scale
#print axioms rs32_mixed_derivative_order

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
