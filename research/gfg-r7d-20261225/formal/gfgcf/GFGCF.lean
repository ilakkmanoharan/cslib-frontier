import Std

namespace GFGCF

-- Euclid cancellation with core Nat.gcd; no Mathlib dependency.
theorem gcd_cancel_dvd {v u x : Nat} (hcop : Nat.gcd v u = 1)
    (h : v ∣ u * x) : v ∣ x := by
  have hh : v ∣ Nat.gcd v u * x := Nat.dvd_gcd_mul_iff_dvd_mul.mpr h
  simpa only [hcop, Nat.one_mul] using hh

theorem power_recurrence (u v : Nat) (H : Nat → Nat)
    (h : ∀ t, v * H (t+1) = u * H t) :
    ∀ k, v^k * H k = u^k * H 0 := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    calc
      v^(k+1) * H (k+1) = v^k * (v * H (k+1)) := by
        rw [Nat.pow_succ, Nat.mul_assoc]
      _ = v^k * (u * H k) := by rw [h k]
      _ = u * (v^k * H k) := by ac_rfl
      _ = u * (u^k * H 0) := by rw [ih]
      _ = u^(k+1) * H 0 := by rw [Nat.pow_succ]; ac_rfl

theorem power_ge_succ (v : Nat) (hv : 2 ≤ v) :
    ∀ k, k+1 ≤ v^k := by
  intro k
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ]
    have hh := Nat.mul_le_mul ih hv
    omega

theorem recurrence_rigidity_nat (u v : Nat) (H : Nat → Nat)
    (hv : 2 ≤ v) (hc : Nat.gcd v u = 1)
    (h : ∀ t, v * H (t+1) = u * H t) : H 0 = 0 := by
  apply Classical.byContradiction
  intro hn
  have hpos : 0 < H 0 := by omega
  let k := H 0 + 1
  have hp : v^k ∣ u^k * H 0 := ⟨H k, (power_recurrence u v H h k).symm⟩
  have hcp : Nat.gcd (v^k) (u^k) = 1 := Nat.pow_gcd_pow_of_gcd_eq_one hc
  have hd : v^k ∣ H 0 := gcd_cancel_dvd hcp hp
  have hle := Nat.le_of_dvd hpos hd
  have hge := power_ge_succ v hv k
  dsimp [k] at hle hge
  omega

-- GFG-07: repeat an integral affine block with a nontrivial reduced denominator.
theorem periodic_affine_rigidity (g u v : Nat) (B : Int) (X : Nat → Int)
    (hg : 0 < g) (hv : 2 ≤ v) (hc : Nat.gcd v u = 1)
    (h : ∀ t, ((g : Int)*(v : Int)) * X (t+1) =
             ((g : Int)*(u : Int)) * X t + B) : X 1 = X 0 := by
  let H := fun t : Nat => X (t+1) - X t
  have hr : ∀ t, (v : Int)*H (t+1) = (u : Int)*H t := by
    intro t
    have he : ((g : Int)*(v : Int)) * (X (t+1+1)-X (t+1)) =
        ((g : Int)*(u : Int)) * (X (t+1)-X t) := by
      rw [Int.mul_sub, Int.mul_sub, h (t+1), h t]
      omega
    apply Int.eq_of_mul_eq_mul_left (a := (g : Int)) (by omega)
    simpa only [H, ← Int.mul_assoc] using he
  have hn : ∀ t, v*(H (t+1)).natAbs = u*(H t).natAbs := by
    intro t
    simpa only [Int.natAbs_mul, Int.natAbs_ofNat] using congrArg Int.natAbs (hr t)
  have hz := recurrence_rigidity_nat u v (fun t => (H t).natAbs) hv hc hn
  have hh : H 0 = 0 := Int.natAbs_eq_zero.mp hz
  dsimp [H] at hh
  omega

theorem periodic_fixed_point_equation (A B D x : Int)
    (h : D*x = A*x+B) : (D-A)*x = B := by
  rw [Int.sub_mul]
  omega

-- A rank on equality residues prohibits an equality-only block of N+1 vertices.
theorem no_full_equality_block (R : Nat → Nat) (N : Nat)
    (hb : ∀ j, j ≤ N → R j < N)
    (hs : ∀ j, j < N → R j < R (j+1)) : False := by
  have hl : ∀ j, j ≤ N → j ≤ R j := by
    intro j
    induction j with
    | zero => omega
    | succ j ih =>
      intro hj
      have h1 := ih (by omega)
      have h2 := hs j (by omega)
      omega
  have h1 := hl N (Nat.le_refl N)
  have h2 := hb N (Nat.le_refl N)
  omega

theorem block_deficit_floor (F : Nat → Nat) (L k : Nat)
    (hm : ∀ a b, a ≤ b → F a ≤ F b)
    (hs : ∀ j, F ((j+1)*L) ≥ F (j*L)+1) :
    k/L ≤ F k := by
  have hh : ∀ j, j ≤ F (j*L) := by
    intro j
    induction j with
    | zero => omega
    | succ j ih =>
      have h1 := hs j
      omega
  exact Nat.le_trans (hh (k/L)) (hm _ _ (Nat.div_mul_le_self k L))

theorem reduced_denominator_divides_difference (g u v x y : Nat)
    (hg : 0 < g) (hc : Nat.gcd v u = 1)
    (h : (g*v)*y = (g*u)*x) : v ∣ x := by
  have he : v*y = u*x := Nat.eq_of_mul_eq_mul_left hg (by
    simpa only [Nat.mul_assoc] using h)
  exact gcd_cancel_dvd hc ⟨y, he.symm⟩

-- GFG-07B: the block-count lower bound plus factored denominator give
-- the quantitative divisibility of the difference of same-word seeds.
theorem uniform_separation (F : Nat → Nat) (L k p g u v x y : Nat)
    (hm : ∀ a b, a ≤ b → F a ≤ F b)
    (hs : ∀ j, F ((j+1)*L) ≥ F (j*L)+1)
    (hg : 0 < g) (hc : Nat.gcd v u = 1)
    (hpow : p^(F k) ∣ v)
    (he : (g*v)*y = (g*u)*x) : p^(k/L) ∣ x := by
  have hb := block_deficit_floor F L k hm hs
  have hsmall : p^(k/L) ∣ p^(F k) := by
    refine ⟨p^(F k-k/L), ?_⟩
    have hh : F k = k/L+(F k-k/L) := by omega
    calc
      p^(F k) = p^(k/L+(F k-k/L)) := congrArg (fun n => p^n) hh
      _ = p^(k/L)*p^(F k-k/L) := by rw [Nat.pow_add]
  exact Nat.dvd_trans (Nat.dvd_trans hsmall hpow)
    (reduced_denominator_divides_difference g u v x y hg hc he)

-- Direct prime-power cancellation from explicit factored coefficients.
theorem separation_from_factored_coefficients
    (p E S c a x y : Nat) (hp : 0 < p) (hES : S ≤ E)
    (hc : Nat.gcd p a = 1)
    (h : (p^E*c)*y = (p^S*a)*x) : p^(E-S) ∣ x := by
  have hex : E = S+(E-S) := by omega
  have hpow : p^E = p^S*p^(E-S) := by
    calc
      p^E = p^(S+(E-S)) := congrArg (fun n => p^n) hex
      _ = p^S*p^(E-S) := by rw [Nat.pow_add]
  have hh : p^S*(p^(E-S)*(c*y)) = p^S*(a*x) := by
    simpa only [hpow, Nat.mul_assoc] using h
  have he := Nat.eq_of_mul_eq_mul_left (Nat.pow_pos hp) hh
  exact gcd_cancel_dvd (Nat.gcd_pow_left_of_gcd_eq_one hc) ⟨c*y, he.symm⟩

-- GFG-10 logical reduction. This proves the equivalence, not its premise.
def orbit (T : Nat → Nat) (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => T (orbit T n k)

theorem orbit_add (T : Nat → Nat) (n i j : Nat) :
    orbit T n (i+j) = orbit T (orbit T n i) j := by
  induction j with
  | zero => simp [orbit]
  | succ j ih => simp [Nat.add_succ, orbit, ih]

def Survivor (T : Nat → Nat) (C : Nat → Prop) (L n : Nat) : Prop :=
  n > 0 ∧ ¬ C n ∧ ∀ j, 0 < j → j ≤ L → n ≤ orbit T n j ∧ ¬ C (orbit T n j)

theorem eventual_discharge_iff_no_infinite_survivor (T : Nat → Nat) (C : Nat → Prop) :
    (∀ n, 0 < n → ¬ C n → ∃ j, 0 < j ∧ (orbit T n j < n ∨ C (orbit T n j))) ↔
    (∀ n, ¬ ∀ L, Survivor T C L n) := by
  classical
  constructor
  · intro h n hall
    obtain ⟨j, hj, hd⟩ := h n (hall 0).1 (hall 0).2.1
    have hs := (hall j).2.2 j hj (Nat.le_refl j)
    rcases hd with hlt | hc
    · omega
    · exact hs.2 hc
  · intro h n hn hc
    apply Classical.byContradiction
    intro hnex
    apply h n
    intro L
    refine ⟨hn, hc, ?_⟩
    intro j hj _
    constructor
    · apply Classical.byContradiction
      intro hlt
      exact hnex ⟨j, hj, Or.inl (by omega)⟩
    · intro hit
      exact hnex ⟨j, hj, Or.inr hit⟩

theorem survivor_antitone (T : Nat → Nat) (C : Nat → Prop)
    {L K n : Nat} (hle : L ≤ K) (h : Survivor T C K n) :
    Survivor T C L n := by
  exact ⟨h.1, h.2.1, fun j hj hjL => h.2.2 j hj (Nat.le_trans hjL hle)⟩

-- Formal formulation of M_L -> infinity, avoiding a choice of infinity sentinel.
theorem finite_cutoff_iff_no_infinite_survivor (T : Nat → Nat) (C : Nat → Prop) :
    (∀ B, ∃ L, ∀ n, n ≤ B → ¬ Survivor T C L n) ↔
    (∀ n, ¬ ∀ L, Survivor T C L n) := by
  classical
  constructor
  · intro h n hall
    obtain ⟨L, hL⟩ := h n
    exact hL n (Nat.le_refl n) (hall L)
  · intro h B
    induction B with
    | zero =>
      refine ⟨0, ?_⟩
      intro n hn hs
      have hp := hs.1
      omega
    | succ B ih =>
      obtain ⟨L, hL⟩ := ih
      have hk : ∃ K, ¬ Survivor T C K (B+1) := by
        apply Classical.byContradiction
        intro hno
        apply h (B+1)
        intro K
        apply Classical.byContradiction
        intro hs
        exact hno ⟨K, hs⟩
      obtain ⟨K,hK⟩ := hk
      refine ⟨L+K, ?_⟩
      intro n hn hs
      by_cases hn' : n ≤ B
      · exact hL n hn' (survivor_antitone T C (by omega) hs)
      · have he : n = B+1 := by omega
        subst n
        exact hK (survivor_antitone T C (by omega) hs)

theorem finite_cutoff_iff_eventual_discharge (T : Nat → Nat) (C : Nat → Prop) :
    (∀ B, ∃ L, ∀ n, n ≤ B → ¬ Survivor T C L n) ↔
    (∀ n, 0 < n → ¬ C n → ∃ j, 0 < j ∧ (orbit T n j < n ∨ C (orbit T n j))) :=
  (finite_cutoff_iff_no_infinite_survivor T C).trans
    (eventual_discharge_iff_no_infinite_survivor T C).symm

theorem descent_implies_entry (T : Nat → Nat) (C : Nat → Prop)
    (hpos : ∀ n, 0 < n → 0 < T n)
    (hd : ∀ n, 0 < n → ¬ C n → ∃ j, 0 < j ∧ (orbit T n j < n ∨ C (orbit T n j))) :
    ∀ n, 0 < n → ∃ t, C (orbit T n t) := by
  have hOrbit : ∀ n, 0 < n → ∀ j, 0 < orbit T n j := by
    intro n hn j
    induction j with
    | zero => exact hn
    | succ j ih => exact hpos _ ih
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hc : C n
    · exact ⟨0, hc⟩
    · obtain ⟨j, _, h⟩ := hd n hn hc
      rcases h with small | hit
      · obtain ⟨l, hl⟩ := ih _ small (hOrbit n hn j)
        exact ⟨j+l, by rw [orbit_add]; exact hl⟩
      · exact ⟨j, hit⟩

#print axioms separation_from_factored_coefficients
#print axioms finite_cutoff_iff_eventual_discharge
#print axioms periodic_affine_rigidity
#print axioms uniform_separation
#print axioms no_full_equality_block
#print axioms eventual_discharge_iff_no_infinite_survivor
#print axioms descent_implies_entry

end GFGCF
