import Std

namespace FDASpectral

/-- A binary weighted transfer operator; zero coefficients represent missing edges. -/
def step {ι : Type} (a b : ι → Nat) (f g : ι → ι)
    (v : ι → Nat) (i : ι) : Nat :=
  a i * v (f i) + b i * v (g i)

theorem step_mono {ι : Type} (a b : ι → Nat) (f g : ι → ι)
    (v w : ι → Nat) (h : ∀ i, v i ≤ w i) (i : ι) :
    step a b f g v i ≤ step a b f g w i := by
  unfold step
  exact Nat.add_le_add (Nat.mul_le_mul_left _ (h _)) (Nat.mul_le_mul_left _ (h _))

theorem step_scale {ι : Type} (a b : ι → Nat) (f g : ι → ι)
    (v : ι → Nat) (c : Nat) (i : ι) :
    step a b f g (fun j => c * v j) i = c * step a b f g v i := by
  simp only [step, Nat.mul_add]
  ac_rfl

def paths {ι : Type} (a b : ι → Nat) (f g : ι → ι)
    (v : ι → Nat) : Nat → ι → Nat
  | 0 => v
  | k+1 => step a b f g (paths a b f g v k)

/-- Exact induction of a rational super-vector inequality over arbitrary horizons. -/
theorem rational_path_bound {ι : Type} (a b : ι → Nat) (f g : ι → ι)
    (v : ι → Nat) (d r : Nat)
    (h : ∀ i, d * step a b f g v i ≤ r * v i) (k : Nat) (i : ι) :
    d^k * paths a b f g v k i ≤ r^k * v i := by
  induction k generalizing i with
  | zero => simp [paths]
  | succ k ih =>
    have hstep : d^k * step a b f g (paths a b f g v k) i ≤
        r^k * step a b f g v i := by
      simpa only [step_scale] using
        (step_mono a b f g (fun j => d^k * paths a b f g v k j)
          (fun j => r^k * v j) ih i)
    rw [paths, Nat.pow_succ, Nat.pow_succ]
    calc
      d^k * d * step a b f g (paths a b f g v k) i =
          d * (d^k * step a b f g (paths a b f g v k) i) := by ac_rfl
      _ ≤ d * (r^k * step a b f g v i) := Nat.mul_le_mul_left _ hstep
      _ = r^k * (d * step a b f g v i) := by ac_rfl
      _ ≤ r^k * (r * v i) := Nat.mul_le_mul_left _ (h i)
      _ = r^k * r * v i := by ac_rfl

/-- Reverse inequality for a nonnegative sub-vector. -/
theorem rational_path_lower {ι : Type} (a b : ι → Nat) (f g : ι → ι)
    (v : ι → Nat) (d r : Nat)
    (h : ∀ i, r * v i ≤ d * step a b f g v i) (k : Nat) (i : ι) :
    r^k * v i ≤ d^k * paths a b f g v k i := by
  induction k generalizing i with
  | zero => simp [paths]
  | succ k ih =>
    have hstep : r^k * step a b f g v i ≤
        d^k * step a b f g (paths a b f g v k) i := by
      simpa only [step_scale] using
        (step_mono a b f g (fun j => r^k * v j)
          (fun j => d^k * paths a b f g v k j) ih i)
    rw [paths, Nat.pow_succ, Nat.pow_succ]
    calc
      r^k * r * v i = r^k * (r*v i) := by ac_rfl
      _ ≤ r^k * (d * step a b f g v i) := Nat.mul_le_mul_left _ (h i)
      _ = d * (r^k * step a b f g v i) := by ac_rfl
      _ ≤ d * (d^k * step a b f g (paths a b f g v k) i) := Nat.mul_le_mul_left _ hstep
      _ = d^k * d * step a b f g (paths a b f g v k) i := by ac_rfl

/-- Count clean and spoiled windows, even when the window length exceeds the prefix. -/
theorem mismatch_budget (N L m clean bad : Nat)
    (hN : N ≤ L + clean + bad) (hc : clean ≤ L) (hb : bad ≤ m*L) :
    N ≤ (m+2)*L := by
  rw [Nat.add_mul]
  omega

/-- If two distinct values have a congruence witness their span is at least the modulus. -/
theorem congruence_span (x y modulus k : Nat)
    (hk : 1 ≤ k) (h : y = x + modulus*k) :
    x+modulus ≤ y := by
  have hh := Nat.mul_le_mul_left modulus hk
  rw [Nat.mul_one] at hh
  omega

/-- The odd-run correction is bounded by the start plus one. -/
theorem odd_run_correction (x y r : Nat)
    (h : 2^r * (y+1) = 3^r * (x+1)) :
    2^r * y ≤ 3^r * (x+1) := by
  calc
    2^r * y ≤ 2^r * (y+1) := Nat.mul_le_mul_left _ (by omega)
    _ = 3^r * (x+1) := h

#print axioms step_mono
#print axioms step_scale
#print axioms rational_path_bound
#print axioms rational_path_lower
#print axioms mismatch_budget
#print axioms congruence_span
#print axioms odd_run_correction
end FDASpectral
