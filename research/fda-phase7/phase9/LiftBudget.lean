import Std

namespace FDALiftBudget

/-- A prefix with no lifts leaves its positive representative unchanged. -/
theorem zero_run_constant (r b : Nat → Nat)
    (hr : ∀ j, r (j+1) = r j + 2^j * b j)
    (L H : Nat) (hz : ∀ k, k < H → b (L+k) = 0) :
    r (L+H) = r L := by
  induction H with
  | zero => simp
  | succ H ih =>
    have hb : b (L+H) = 0 := hz H (by omega)
    have hi := ih (fun k hk => hz k (by omega))
    rw [show L + (H+1) = (L+H)+1 by omega, hr, hb, Nat.mul_zero, Nat.add_zero, hi]

/-- If the representative at a bounded future horizon exceeds the current bound,
    a nonzero lift inside that finite interval is compulsory. -/
theorem bounded_representative_forces_lift (r b : Nat → Nat)
    (hr : ∀ j, r (j+1) = r j + 2^j * b j)
    (L H B : Nat) (hL : r L ≤ B) (hH : B < r (L+H)) :
    ∃ k, k < H ∧ b (L+k) ≠ 0 := by
  classical
  by_cases h : ∃ k, k < H ∧ b (L+k) ≠ 0
  · exact h
  · have hz : ∀ k, k < H → b (L+k) = 0 := by
      intro k hk
      by_cases hb : b (L+k) = 0
      · exact hb
      · exact False.elim (h ⟨k,hk,hb⟩)
    have he := zero_run_constant r b hr L H hz
    omega

/-- Abstract finite failure-window rule. A surviving future prefix cannot equal
    a representative known to fail at that horizon. This does not prove failure. -/
theorem failed_representative_forces_lift (r b : Nat → Nat)
    (hr : ∀ j, r (j+1) = r j + 2^j * b j)
    (survives : Nat → Nat → Prop) (L H : Nat)
    (hbad : ¬ survives (L+H) (r L))
    (hgood : survives (L+H) (r (L+H))) :
    ∃ k, k < H ∧ b (L+k) ≠ 0 := by
  classical
  by_cases h : ∃ k, k < H ∧ b (L+k) ≠ 0
  · exact h
  · have hz : ∀ k, k < H → b (L+k) = 0 := by
      intro k hk
      by_cases hb : b (L+k) = 0
      · exact hb
      · exact False.elim (h ⟨k,hk,hb⟩)
    have he := zero_run_constant r b hr L H hz
    rw [he] at hgood
    exact False.elim (hbad hgood)

def liftCount (b : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 => liftCount b k + b k

/-- Count of nonzero binary lifts is nondecreasing. -/
theorem count_monotone (b : Nat → Nat) (i j : Nat) (hij : i ≤ j) :
    liftCount b i ≤ liftCount b j := by
  induction j with
  | zero =>
    have he : i = 0 := by omega
    subst i
    exact Nat.le_refl _
  | succ j ih =>
    by_cases he : i = j+1
    · subst i
      exact Nat.le_refl _
    · have hh := ih (by omega)
      simp only [liftCount]
      omega

/-- A lift at one position raises every subsequent cumulative count. -/
theorem count_increases_after_nonzero (b : Nat → Nat) (k H : Nat)
    (hk : k < H) (hb : b k ≠ 0) :
    liftCount b k < liftCount b H := by
  have hh := count_monotone b (k+1) H (by omega)
  simp only [liftCount] at hh
  omega

/-- An abstract finite certificate with a bounded count proves a further lift.
    The finite arithmetic certificate itself must be established separately. -/
theorem finite_budget_certificate (b : Nat → Nat) (B H : Nat)
    (certificate : liftCount b H ≤ B → False) :
    B+1 ≤ liftCount b H := by
  by_cases h : B+1 ≤ liftCount b H
  · exact h
  · exact False.elim (certificate (by omega))

/-- Quantifier needed for the infinite arithmetic conjecture: an unbounded
    family of finite budget certificates, not just a single finite search. -/
theorem all_budgets_unbounded (b : Nat → Nat)
    (cert : ∀ B, ∃ H, B+1 ≤ liftCount b H) :
    ¬ ∃ B, ∀ H, liftCount b H ≤ B := by
  intro h
  obtain ⟨B,hB⟩ := h
  obtain ⟨H,hH⟩ := cert B
  have hb := hB H
  omega

def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1)/2

def oddCount (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n % 2 + oddCount (shortcut n) k

def survives (n : Nat) : Nat → Bool
  | 0 => true
  | k+1 => survives n k && decide (2^(k+1) < 3^(oddCount n (k+1)))

def bitCount (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n % 2 + bitCount (n/2) k

set_option maxRecDepth 10000 in
set_option maxHeartbeats 2000000 in
/-- Exhaustive seven-bit check in the Lean kernel: every surviving positive
    representative r at horizon 7 has at least three ones in r-1.
    Larger lift-depth certificates use external exact-integer replay instead. -/
theorem seven_bit_check :
    (List.range 128).all
      (fun k => !(survives (k+1) 7) || decide (3 ≤ bitCount k 7)) = true := by
  decide

#print axioms zero_run_constant
#print axioms bounded_representative_forces_lift
#print axioms failed_representative_forces_lift
#print axioms count_monotone
#print axioms count_increases_after_nonzero
#print axioms finite_budget_certificate
#print axioms all_budgets_unbounded
#print axioms seven_bit_check
end FDALiftBudget
