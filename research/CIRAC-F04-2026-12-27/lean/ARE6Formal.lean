import Std
namespace ARE6

def S (n : Nat) : Nat := if n % 2 = 0 then n/2 else (3*n+1)/2

def iter (k n : Nat) : Nat :=
  match k with
  | 0 => n
  | k+1 => iter k (S n)

def same (k x y : Nat) : Prop :=
  ∀ j, j < k → iter j x % 2 = iter j y % 2

def oddCount (k n : Nat) : Nat :=
  match k with
  | 0 => 0
  | k+1 => n % 2 + oddCount k (S n)

theorem step_even (n : Nat) (h : n%2=0) : 2*S n=n := by
  simp [S,h]; omega

theorem step_odd (n : Nat) (h : n%2=1) : 2*S n=3*n+1 := by
  have h' : n%2 ≠ 0 := by omega
  simp [S,h']; omega

theorem step_growth (n : Nat) : 2*(S n+1) ≤ 3*(n+1) := by
  by_cases h : n%2=0
  · have he := step_even n h
    omega
  · have he := step_odd n (by omega)
    omega

theorem iter_add (i j n : Nat) : iter (i+j) n = iter j (iter i n) := by
  induction i generalizing n with
  | zero => simp [iter]
  | succ i ih =>
    rw [Nat.succ_add,iter,iter,ih]

theorem iter_growth (k n : Nat) : 2^k*(iter k n+1) ≤ 3^k*(n+1) := by
  induction k generalizing n with
  | zero => simp [iter]
  | succ k ih =>
    rw [Nat.pow_succ,Nat.pow_succ,iter]
    have h := Nat.mul_le_mul_left 2 (ih (S n))
    have h' := Nat.mul_le_mul_left (3^k) (step_growth n)
    calc
      2^k*2*(iter k (S n)+1) = 2*(2^k*(iter k (S n)+1)) := by ac_rfl
      _ ≤ 2*(3^k*(S n+1)) := h
      _ = 3^k*(2*(S n+1)) := by ac_rfl
      _ ≤ 3^k*(3*(n+1)) := h'
      _ = 3^k*3*(n+1) := by ac_rfl

theorem same_step_order {x y : Nat} (hxy : x≤y) (h : x%2=y%2) : S x≤S y := by
  by_cases hx : x%2=0
  · have hy : y%2=0 := by omega
    have h1 := step_even x hx
    have h2 := step_even y hy
    omega
  · have hy : y%2=1 := by omega
    have h1 := step_odd x (by omega)
    have h2 := step_odd y hy
    omega

theorem same_head {k x y : Nat} (h : same (k+1) x y) : x%2=y%2 :=
  h 0 (by omega)

theorem same_tail {k x y : Nat} (h : same (k+1) x y) : same k (S x) (S y) := by
  intro j hj
  exact h (j+1) (by omega)

theorem same_affine_difference {k x y : Nat} (hxy : x≤y) (h : same k x y) :
    iter k x≤iter k y ∧
    2^k*(iter k y-iter k x)=3^(oddCount k x)*(y-x) := by
  induction k generalizing x y with
  | zero => simp [iter,oddCount,hxy]
  | succ k ih =>
    have hp := same_head h
    have ht := ih (same_step_order hxy hp) (same_tail h)
    refine ⟨ht.1, ?_⟩
    have hs : 2*(S y-S x)=3^(x%2)*(y-x) := by
      by_cases hx : x%2=0
      · have h1 := step_even x hx
        have h2 := step_even y (by omega)
        rw [Nat.mul_sub_left_distrib,h1,h2,hx]
        simp
      · have hx1 : x%2=1 := by omega
        have h1 := step_odd x hx1
        have h2 := step_odd y (by omega)
        rw [Nat.mul_sub_left_distrib,h1,h2,hx1]
        simp only [Nat.pow_one]
        omega
    simp only [iter, oddCount, Nat.pow_succ, Nat.pow_add]
    calc
      2^k*2*(iter k (S y)-iter k (S x)) =
          2*(2^k*(iter k (S y)-iter k (S x))) := by ac_rfl
      _ = 2*(3^(oddCount k (S x))*(S y-S x)) := by rw [ht.2]
      _ = 3^(oddCount k (S x))*(2*(S y-S x)) := by ac_rfl
      _ = 3^(oddCount k (S x))*(3^(x%2)*(y-x)) := by rw [hs]
      _ = 3^(x%2)*3^(oddCount k (S x))*(y-x) := by ac_rfl

theorem gcd_cancel {a b c : Nat} (h : Nat.gcd a b=1) (hd : a ∣ b*c) : a ∣ c := by
  have hh : a ∣ Nat.gcd a b*c := Nat.dvd_gcd_mul_iff_dvd_mul.mpr hd
  simpa [h] using hh

theorem same_prefix_dvd {k x y : Nat} (hxy : x≤y) (h : same k x y) :
    2^k ∣ y-x := by
  have h' := (same_affine_difference hxy h).2
  have hc : Nat.gcd (2^k) (3^(oddCount k x))=1 :=
    Nat.gcd_pow_left_of_gcd_eq_one (Nat.gcd_pow_right_of_gcd_eq_one (by decide : Nat.gcd 2 3=1))
  exact gcd_cancel hc ⟨iter k y-iter k x,h'.symm⟩

theorem same_suffix_dvd {k x y : Nat} (hxy : x≤y) (h : same k x y) :
    3^(oddCount k x) ∣ iter k y-iter k x := by
  have h' := (same_affine_difference hxy h).2
  have hc : Nat.gcd (3^(oddCount k x)) (2^k)=1 :=
    Nat.gcd_pow_left_of_gcd_eq_one (Nat.gcd_pow_right_of_gcd_eq_one (by decide : Nat.gcd 3 2=1))
  exact gcd_cancel hc ⟨y-x,h'⟩

theorem prefix_unique {k x y : Nat} (hx : x<2^k) (hy : y<2^k) (h : same k x y) : x=y := by
  by_cases hxy : x≤y
  · by_cases he : y=x
    · exact he.symm
    · have hd := same_prefix_dvd hxy h
      have hl := Nat.le_of_dvd (by omega : 0<y-x) hd
      omega
  · have hs : same k y x := fun j hj => (h j hj).symm
    have hd := same_prefix_dvd (by omega) hs
    have hl := Nat.le_of_dvd (by omega : 0<x-y) hd
    omega

#print axioms step_even
#print axioms step_odd
#print axioms step_growth
#print axioms iter_add
#print axioms iter_growth
#print axioms same_step_order
#print axioms same_head
#print axioms same_tail
#print axioms same_affine_difference
#print axioms gcd_cancel
#print axioms same_prefix_dvd
#print axioms same_suffix_dvd
#print axioms prefix_unique

/-- A finite-domain pigeonhole theorem, no finset or Mathlib dependency. -/
theorem finite_collision (K : Nat) (f : Nat → Nat)
    (hb : ∀ i, i≤K → f i<K) : ∃ i j, i<j ∧ j≤K ∧ f i=f j := by
  induction K generalizing f with
  | zero => have h := hb 0 (by omega); omega
  | succ K ih =>
    classical
    by_cases he : ∃ i, i≤K ∧ f i=f (K+1)
    · obtain ⟨i,hi,hfi⟩ := he
      exact ⟨i,K+1,by omega,by omega,hfi⟩
    · let g := fun i => if f i < f (K+1) then f i else f i-1
      have hn : ∀ i, i≤K → f i ≠ f (K+1) := by
        intro i hi heq
        exact he ⟨i,hi,heq⟩
      have hg : ∀ i, i≤K → g i<K := by
        intro i hi
        have h1 := hb i (by omega)
        have h2 := hb (K+1) (by omega)
        have h3 := hn i hi
        dsimp [g]
        split <;> omega
      obtain ⟨i,j,hij,hj,hgij⟩ := ih g hg
      refine ⟨i,j,hij,by omega,?_⟩
      have h1 := hn i (by omega)
      have h2 := hn j hj
      dsimp [g] at hgij
      split at hgij <;> split at hgij <;> omega

theorem growth_threshold {n L J j : Nat}
    (h : 3^J*(n+1)<2^(L+J)) (hj : j≤J) : iter j n<2^L := by
  let d := J-j
  have he : J=j+d := by dsimp [d]; omega
  have h23 : 2^d≤3^d := Nat.pow_le_pow_left (by decide) d
  have hg := iter_growth j n
  have hscaled := Nat.mul_le_mul_right (2^d) hg
  have hcmp : (3^j*(n+1))*2^d≤3^J*(n+1) := by
    rw [he,Nat.pow_add]
    calc
      3^j*(n+1)*2^d = (3^j*(n+1))*2^d := rfl
      _ ≤ (3^j*(n+1))*3^d := Nat.mul_le_mul_left _ h23
      _ = 3^j*3^d*(n+1) := by ac_rfl
  have hscale : 2^J*(iter j n+1) = 2^j*(iter j n+1)*2^d := by
    rw [he,Nat.pow_add]; ac_rfl
  have hlt : 2^J*(iter j n+1)<2^(L+J) := by rw [hscale]; omega
  rw [Nat.pow_add] at hlt
  have hh : (iter j n+1)*2^J < 2^L*2^J := by
    simpa only [Nat.mul_comm] using hlt
  have hh' := Nat.lt_of_mul_lt_mul_right hh
  omega

/-- Exact finite AR-E6B threshold: low factor count forces an orbit repeat. -/
theorem factor_collision (n L K : Nat) (label : Nat → Nat)
    (hb : ∀ i, i≤K → iter i n<2^L)
    (hl : ∀ i, i≤K → label i<K)
    (hs : ∀ i j, i≤K → j≤K → label i=label j → same L (iter i n) (iter j n)) :
    ∃ i j, i<j ∧ j≤K ∧ iter i n=iter j n := by
  obtain ⟨i,j,hij,hj,he⟩ := finite_collision K label hl
  exact ⟨i,j,hij,hj,prefix_unique (hb i (by omega)) (hb j hj) (hs i j (by omega) hj he)⟩

theorem power_ge_succ (k : Nat) : k+1≤2^k := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

theorem grouped_growth (k : Nat) : 2^k*3^(3*k)≤4^(3*k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [Nat.mul_succ, Nat.pow_add, Nat.pow_add, Nat.pow_succ]
    have h : 2*3^3≤(4:Nat)^3 := by decide
    calc
      2^k*2*(3^(3*k)*3^3) = (2^k*3^(3*k))*(2*3^3) := by ac_rfl
      _ ≤ 4^(3*k)*4^3 := Nat.mul_le_mul ih h
      _ = 4^(3*k+3) := (Nat.pow_add ..).symm

/-- Explicit constructive threshold avoiding real logarithms. L = 6(n+1). -/
theorem mechanical_growth_cutoff (n : Nat) :
    3^(6*(n+1)+1)*(n+1) < 2^(6*(n+1)+(6*(n+1)+1)) := by
  let k := 2*(n+1)
  let L := 3*k
  have hL : L=6*(n+1) := by dsimp [L,k]; omega
  have hk := power_ge_succ k
  have h0 : 3*(n+1)<2*2^k := by have hkk : k=2*(n+1) := rfl; omega
  have hp : 0<3^L := Nat.pow_pos (by decide)
  have h1 := Nat.mul_lt_mul_of_pos_left h0 hp
  have h2 : 2^k*3^L≤4^L := grouped_growth k
  have h3 := Nat.mul_le_mul_left 2 h2
  have he : 2^(L+(L+1))=2*4^L := by
    calc
      2^(L+(L+1)) = 2^(L+L+1) := by congr 1
      _ = 2^(L+L)*2 := by rw [Nat.pow_succ]
      _ = (2^L*2^L)*2 := by rw [Nat.pow_add]
      _ = 2*4^L := by rw [← Nat.mul_pow]; change 4^L*2=2*4^L; ac_rfl
  rw [← hL,he,Nat.pow_succ]
  calc
    3^L*3*(n+1) = 3^L*(3*(n+1)) := by ac_rfl
    _ < 3^L*(2*2^k) := h1
    _ = 2*(2^k*3^L) := by ac_rfl
    _ ≤ 2*4^L := h3

/-- A low-factor-complexity tail can never be injective. This is the exact
finite-label premise that lower/upper mechanical words satisfy. -/
theorem low_complexity_repeat (n : Nat)
    (hc : ∀ L, ∃ label : Nat → Nat,
       (∀ i, label i<L+1) ∧
       ∀ i j, label i=label j → same L (iter i n) (iter j n)) :
    ∃ i j, i<j ∧ iter i n=iter j n := by
  let L := 6*(n+1)
  obtain ⟨label,hb,hs⟩ := hc L
  have hg : ∀ i, i≤L+1 → iter i n<2^L := by
    intro i hi
    exact growth_threshold (mechanical_growth_cutoff n) hi
  obtain ⟨i,j,hij,_,he⟩ := factor_collision n L (L+1) label hg
    (fun i _ => hb i) (fun i j _ _ he => hs i j he)
  exact ⟨i,j,hij,he⟩

theorem repeat_propagates {n i j : Nat} (h : iter i n=iter j n) :
    ∀ t, iter (i+t) n=iter (j+t) n := by
  intro t
  rw [iter_add,iter_add,h]

/-- A periodic parity sequence determines an exactly periodic trajectory.
No hypothesis of integer-cycle entry is smuggled into the premise. -/
theorem parity_periodic_orbit (n q : Nat)
    (hp : ∀ j, iter j n%2=iter (q+j) n%2) : iter q n=n := by
  let L := n+iter q n+1
  have hn : n<2^L := by have h := power_ge_succ L; have hL : L=n+iter q n+1 := rfl; omega
  have hq : iter q n<2^L := by have h := power_ge_succ L; have hL : L=n+iter q n+1 := rfl; omega
  have hs : same L n (iter q n) := by
    intro j _
    rw [← iter_add]
    exact hp j
  exact (prefix_unique hn hq hs).symm

#print axioms finite_collision
#print axioms growth_threshold
#print axioms factor_collision
#print axioms power_ge_succ
#print axioms grouped_growth
#print axioms mechanical_growth_cutoff
#print axioms low_complexity_repeat
#print axioms repeat_propagates
#print axioms parity_periodic_orbit


/-- Rational lower mechanical word, with phase numerator r. -/
def lowerPrefix (p q r j : Nat) := (p*j+r)/q
def lowerBit (p q r j : Nat) := lowerPrefix p q r (j+1) - lowerPrefix p q r j

theorem rational_prefix_shift (p q r j : Nat) (hq : 0<q) :
    lowerPrefix p q r (j+q) = lowerPrefix p q r j + p := by
  unfold lowerPrefix
  rw [Nat.mul_add]
  have he : p*j+p*q+r = (p*j+r)+q*p := by ac_rfl
  rw [he, Nat.add_mul_div_left _ _ hq]

theorem rational_bit_period (p q r j : Nat) (hq : 0<q) :
    lowerBit p q r (q+j) = lowerBit p q r j := by
  unfold lowerBit
  have h1 : q+j+1=(j+1)+q := by omega
  have h2 : q+j=j+q := by omega
  rw [h1,h2,rational_prefix_shift _ _ _ _ hq,rational_prefix_shift _ _ _ _ hq]
  omega

theorem rational_tail_periodic_orbit (n p q r : Nat) (hq : 0<q)
    (hp : ∀ j, iter j n%2=lowerBit p q r j) : iter q n=n := by
  apply parity_periodic_orbit
  intro j
  rw [hp j,hp (q+j),rational_bit_period _ _ _ _ hq]

/-- Number of true threshold coordinates. -/
def hits (u : Nat → Bool) : Nat → Nat
  | 0 => 0
  | L+1 => hits u L + if u L then 1 else 0

theorem hits_bound (u : Nat → Bool) (L : Nat) : hits u L≤L := by
  induction L with
  | zero => exact Nat.le_refl 0
  | succ L ih =>
    simp only [hits]
    split <;> omega

theorem hits_le (u v : Nat → Bool) (L : Nat)
    (h : ∀ j, j<L → u j=true → v j=true) : hits u L ≤ hits v L := by
  induction L with
  | zero => exact Nat.le_refl 0
  | succ L ih =>
    have hh := ih (fun j hj => h j (by omega))
    have hj := h L (by omega)
    simp only [hits]
    cases hu : u L <;> cases hv : v L <;> simp_all <;> omega

theorem hits_equal (u v : Nat → Bool) (L : Nat)
    (h : ∀ j, j<L → u j=true → v j=true) (he : hits u L=hits v L) :
    ∀ j, j<L → u j=v j := by
  induction L with
  | zero => intro j hj; omega
  | succ L ih =>
    have hsub : ∀ j, j<L → u j=true → v j=true := fun j hj => h j (by omega)
    have hh := hits_le u v L hsub
    have hlast := h L (by omega)
    have hp : hits u L=hits v L ∧ u L=v L := by
      simp only [hits] at he
      cases hu : u L <;> cases hv : v L <;> simp_all <;> omega
    intro j hj
    by_cases hj' : j=L
    · simpa [hj'] using hp.2
    · exact ih hsub hp.1 j (by omega)

/-- Nested threshold vectors have at most L+1 distinguishable labels.
The decoding hypothesis is the finite floor-difference identity. -/
theorem threshold_label (n L : Nat) (phase : Nat → Nat → Bool)
    (hnest : ∀ i j, (∀ k, k<L → phase i k=true → phase j k=true) ∨
                    (∀ k, k<L → phase j k=true → phase i k=true))
    (hdecode : ∀ i j, (∀ k, k<L → phase i k=phase j k) →
                  same L (iter i n) (iter j n)) :
    ∃ label : Nat → Nat, (∀ i, label i<L+1) ∧
      ∀ i j, label i=label j → same L (iter i n) (iter j n) := by
  refine ⟨fun i => hits (phase i) L, ?_, ?_⟩
  · intro i
    have h := hits_bound (phase i) L
    exact Nat.lt_succ_of_le h
  · intro i j he
    apply hdecode i j
    cases hnest i j with
    | inl h => exact hits_equal (phase i) (phase j) L h he
    | inr h =>
      intro k hk
      exact (hits_equal (phase j) (phase i) L h he.symm k hk).symm

theorem threshold_complexity_repeat (n : Nat)
    (h : ∀ L, ∃ phase : Nat → Nat → Bool,
      (∀ i j, (∀ k, k<L → phase i k=true → phase j k=true) ∨
               (∀ k, k<L → phase j k=true → phase i k=true)) ∧
      (∀ i j, (∀ k, k<L → phase i k=phase j k) →
                    same L (iter i n) (iter j n))) :
    ∃ i j, i<j ∧ iter i n=iter j n := by
  apply low_complexity_repeat n
  intro L
  obtain ⟨phase,hn,hd⟩ := h L
  exact threshold_label n L phase hn hd

#print axioms rational_prefix_shift
#print axioms rational_bit_period
#print axioms rational_tail_periodic_orbit
#print axioms hits_bound
#print axioms hits_le
#print axioms hits_equal
#print axioms threshold_label
#print axioms threshold_complexity_repeat
end ARE6
