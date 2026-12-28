import CIRACF04
namespace CIRAC08D
open ARE6 CIRACF04

/-- Explicit canonical representative, extended by a single binary digit. -/
def rep (b : Nat → Nat) : Nat → Nat
  | 0 => 0
  | k+1 =>
    let r := rep b k
    if iter k r % 2 = b k then r else r+2^k

def liftBit (b : Nat → Nat) (k : Nat) : Nat :=
  if iter k (rep b k)%2=b k then 0 else 1

theorem lift_binary (b : Nat → Nat) (k : Nat) : liftBit b k ≤ 1 := by
  unfold liftBit; split <;> omega

theorem rep_step (b : Nat → Nat) (k : Nat) :
    rep b (k+1)=rep b k+2^k*liftBit b k := by
  simp only [rep,liftBit]
  split <;> simp

theorem rep_correct (b : Nat → Nat) (hb : ∀ j, b j≤1) (k : Nat) :
    rep b k<2^k ∧ (∀ j, j<k → iter j (rep b k)%2=b j) := by
  induction k with
  | zero => exact ⟨by simp [rep],by omega⟩
  | succ k ih =>
    obtain ⟨hr,hw⟩ := ih
    by_cases he : iter k (rep b k)%2=b k
    · simp only [rep,if_pos he]
      constructor
      · rw [Nat.pow_succ]; omega
      · intro j hj
        by_cases h : j=k
        · simpa [h] using he
        · exact hw j (by omega)
    · simp only [rep,if_neg he]
      constructor
      · rw [Nat.pow_succ]; omega
      · intro j hj
        have hs := shift_prefix k (rep b k) 1
        rw [Nat.mul_one] at hs
        by_cases h : j=k
        · subst j
          rw [hs.2,Nat.mul_one,Nat.add_mod,three_pow_odd]
          have hk := hb k
          omega
        · rw [← hs.1 j (by omega)]
          exact hw j (by omega)

theorem rep_le_succ (b : Nat → Nat) (k : Nat) :
    rep b k≤rep b (k+1) := by rw [rep_step]; omega

theorem rep_unique (b : Nat → Nat) (hb : ∀ j, b j≤1) {k n : Nat}
    (hn : n<2^k) (hw : ∀ j, j<k → iter j n%2=b j) : rep b k=n := by
  have h := rep_correct b hb k
  exact prefix_unique h.1 hn (fun j hj => (h.2 j hj).trans (hw j hj).symm)

theorem actual_rep_mod (n k : Nat) :
    rep (fun j => iter j n%2) k = n%2^k := by
  have hh := shift_prefix k (n%2^k) (n/2^k)
  have he : n%2^k+2^k*(n/2^k)=n := Nat.mod_add_div n (2^k)
  rw [he] at hh
  exact rep_unique _ (fun j => by omega) (Nat.mod_lt _ (Nat.pow_pos (by decide))) hh.1

theorem actual_rep_stable (n k : Nat) (h : n<2^k) :
    rep (fun j => iter j n%2) k=n := by
  rw [actual_rep_mod,Nat.mod_eq_of_lt h]

theorem actual_lifts_zero (n k : Nat) (h : n<2^k) :
    liftBit (fun j => iter j n%2) k=0 := by
  unfold liftBit
  rw [actual_rep_stable n k h]
  simp

theorem lift_one_large (b : Nat → Nat) (k : Nat)
    (h : liftBit b k=1) : 2^k≤rep b (k+1) := by
  rw [rep_step,h,Nat.mul_one]; omega

/-- Arbitrarily late bits equal to 1 if and only if the canonical representatives
    are unbounded. This is an exact formulation, not a universal escape proof. -/
theorem unbounded_iff_late_lifts (b : Nat → Nat) :
    (∀ B, ∃ k, B<rep b k) ↔ (∀ K, ∃ k, K≤k ∧ liftBit b k=1) := by
  constructor
  · intro hu K
    apply Classical.byContradiction
    intro hn
    have hz : ∀ k, K≤k → liftBit b k=0 := by
      intro k hk
      have hb := lift_binary b k
      apply Classical.byContradiction
      intro h
      have he : liftBit b k=1 := by omega
      exact hn ⟨k,hk,he⟩
    have hstable : ∀ j, rep b (K+j)=rep b K := by
      intro j
      induction j with
      | zero => simp
      | succ j ih =>
        rw [Nat.add_succ,rep_step,hz (K+j) (by omega),Nat.mul_zero,Nat.add_zero,ih]
    have hmono : ∀ i j, i≤j → rep b i≤rep b j := by
      intro i j
      induction j with
      | zero =>
        intro h
        have he : i=0 := by omega
        rw [he]; exact Nat.le_refl _
      | succ j ih =>
        intro h
        by_cases he : i=j+1
        · simp [he]
        · have h1 := ih (by omega)
          exact Nat.le_trans h1 (rep_le_succ b j)
    obtain ⟨j,hj⟩ := hu (rep b K)
    by_cases h : j≤K
    · have hm := hmono j K h; omega
    · have he : j=K+(j-K) := by omega
      rw [he,hstable] at hj
      omega
  · intro h B
    obtain ⟨k,hk,hl⟩ := h (B+1)
    have hbig := power_ge_succ k
    have hr := lift_one_large b k hl
    exact ⟨k+1,by omega⟩

/-- Exact endpoint update: binary lift determines the adjusted pre-step endpoint. -/
theorem endpoint_update (b : Nat → Nat) (k : Nat) :
    iter (k+1) (rep b (k+1)) =
      S (iter k (rep b k)+3^(oddCount k (rep b k))*liftBit b k) := by
  rw [rep_step]
  have hs := (shift_prefix k (rep b k) (liftBit b k)).2
  have he := iter_add k 1 (rep b k+2^k*liftBit b k)
  rw [he,hs]
  rfl

/-- A positive actual seed cannot have infinitely many one-lifts. -/
theorem actual_not_escape (n : Nat) :
    ¬ (∀ K, ∃ k, K≤k ∧ liftBit (fun j => iter j n%2) k=1) := by
  intro h
  obtain ⟨k,hk,he⟩ := h n
  have hbig := power_ge_succ k
  have hz := actual_lifts_zero n k (by omega)
  omega

/-- Positive seeds stay positive. -/
theorem S_positive {n : Nat} (h : 0<n) : 0<S n := by
  by_cases he : n%2=0
  · have hh := step_even n he
    omega
  · have hh := step_odd n (by omega)
    omega

theorem iter_positive {n : Nat} (hn : 0<n) (k : Nat) : 0<iter k n := by
  induction k generalizing n with
  | zero => exact hn
  | succ k ih => exact ih (S_positive hn)

/-- A repeat-free prefix of N+1 positive states has a record at least N+1. -/
theorem record_lower {n N : Nat} (hn : 0<n)
    (hinj : ∀ i j, i<j → j≤N → iter i n≠iter j n) :
    ∃ j, j≤N ∧ N+1≤iter j n := by
  apply Classical.byContradiction
  intro h
  have hb : ∀ j, j≤N → iter j n-1<N := by
    intro j hj
    have hp := iter_positive hn j
    have hlt : iter j n<N+1 := by
      apply Nat.lt_of_not_ge
      intro he
      exact h ⟨j,hj,he⟩
    omega
  obtain ⟨i,j,hij,hj,he⟩ := finite_collision N (fun j => iter j n-1) hb
  have hi := iter_positive hn i
  have hjp := iter_positive hn j
  exact hinj i j hij hj (by omega)

/-- An integer square-moment budget implies a repeat by time C.
    This is a discrete sublinear-growth exclusion, no real logarithms. -/
theorem square_budget_repeat {n C : Nat} (hn : 0<n)
    (hb : ∀ j, j≤C → iter j n^2≤C*(j+1)) :
    ∃ i j, i<j ∧ j≤C ∧ iter i n=iter j n := by
  apply Classical.byContradiction
  intro h
  have hinj : ∀ i j, i<j → j≤C → iter i n≠iter j n := by
    intro i j hij hj he
    exact h ⟨i,j,hij,hj,he⟩
  obtain ⟨j,hj,hr⟩ := record_lower hn hinj
  have h1 : (C+1)^2≤iter j n^2 := Nat.pow_le_pow_left hr 2
  have h2 := hb j hj
  have h3 : C*(j+1)≤C*(C+1) := Nat.mul_le_mul_left C (by omega)
  have h4 : C*(C+1)<(C+1)^2 := by
    rw [Nat.pow_two]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (by omega)
  omega

/-- From a unit affine cycle denominator, the period and odd count are forced. -/
theorem unit_cycle_denominator {p o : Nat}
    (hp : 0<o) (ho : o<p) (h : 2^p=3^o+1) : p=2 ∧ o=1 := by
  have h3 : ∀ k : Nat, 3^k%8=1 ∨ 3^k%8=3 := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      rw [Nat.pow_succ,Nat.mul_mod]
      rcases ih with h1|h1 <;> rw [h1] <;> decide
  have h2 : ∀ k : Nat, 2^(k+3)%8=0 := by
    intro k
    rw [Nat.pow_add,Nat.mul_mod]
    simp
  have hsmall : p<3 := by
    apply Nat.lt_of_not_ge
    intro he
    have hp' : p=(p-3)+3 := by omega
    have hmod := congrArg (fun x : Nat => x%8) h
    change 2^p%8=(3^o+1)%8 at hmod
    have ha : 2^p%8=0 := by rw [hp']; exact h2 _
    rw [ha,Nat.add_mod] at hmod
    rcases h3 o with h1|h1 <;> rw [h1] at hmod <;> omega
  omega

/-- Divisibility of a cycle denominator by a mixed 2-3 power is sufficient
    to force the known period; the derivation of the swap is separate. -/
theorem swap_cycle_denominator {p o d a b : Nat}
    (hp : 0<o) (ho : o<p) (h : d+3^o=2^p)
    (hd : d ∣ 2^a*3^b) : p=2 ∧ o=1 := by
  have hp' : 0<p := by omega
  have h2even : 2^p%2=0 := by
    have he : p=(p-1)+1 := by omega
    rw [he,Nat.pow_succ,Nat.mul_mod]
    simp
  have h3odd := three_pow_odd o
  have hmod2 : (d+3^o)%2=2^p%2 := congrArg (fun x : Nat => x%2) h
  rw [Nat.add_mod,h3odd,h2even] at hmod2
  have hodd : d%2=1 := by omega
  have h3div : 3^o%3=0 := by
    have he : o=(o-1)+1 := by omega
    rw [he,Nat.pow_succ,Nat.mul_mod]; simp
  have h2mod3 : ∀ k : Nat, 2^k%3=1 ∨ 2^k%3=2 := by
    intro k
    induction k with
    | zero => decide
    | succ k ih =>
      rw [Nat.pow_succ,Nat.mul_mod]
      rcases ih with he|he <;> rw [he] <;> decide
  have hmod3 : (d+3^o)%3=2^p%3 := congrArg (fun x : Nat => x%3) h
  rw [Nat.add_mod,h3div] at hmod3
  have hnot3 : d%3=1 ∨ d%3=2 := by
    rcases h2mod3 p with he|he <;> rw [he] at hmod3 <;> omega
  have hg2 : Nat.gcd d 2=1 := by
    rw [Nat.gcd_comm,Nat.gcd_rec,hodd]
    decide
  have hg3 : Nat.gcd d 3=1 := by
    rw [Nat.gcd_comm,Nat.gcd_rec]
    rcases hnot3 with he|he <;> rw [he] <;> decide
  have hg2p : Nat.gcd d (2^a)=1 := Nat.gcd_pow_right_of_gcd_eq_one hg2
  have hg3p : Nat.gcd d (3^b)=1 := Nat.gcd_pow_right_of_gcd_eq_one hg3
  have hdp : d ∣ 3^b := gcd_cancel hg2p hd
  have hd1 : d=1 := by
    have hgg := Nat.gcd_eq_left hdp
    omega
  apply unit_cycle_denominator hp ho
  omega

def parityWord : Nat → Nat → List Nat
  | 0, _ => []
  | k+1, n => (n%2)::parityWord k (S n)

def numerator : List Nat → Nat
  | [] => 0
  | e::tail => 3^tail.sum*e+2*numerator tail

theorem parityWord_sum (k n : Nat) :
    (parityWord k n).sum=oddCount k n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp [parityWord,oddCount,ih]

theorem parityWord_length (k n : Nat) : (parityWord k n).length=k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp [parityWord,ih]

theorem exact_numerator (k n : Nat) :
    2^k*iter k n=3^(oddCount k n)*n+numerator (parityWord k n) := by
  induction k generalizing n with
  | zero => simp [iter,oddCount,parityWord,numerator]
  | succ k ih =>
    have hs : 2*S n=3^(n%2)*n+n%2 := by
      by_cases he : n%2=0
      · rw [he,Nat.pow_zero,Nat.one_mul,Nat.add_zero]; exact step_even n he
      · have hh : n%2=1 := by omega
        rw [hh,Nat.pow_one]; exact step_odd n hh
    simp only [iter,oddCount,parityWord,numerator,Nat.pow_succ,parityWord_sum,Nat.pow_add]
    calc
      2^k*2*iter k (S n) = 2*(2^k*iter k (S n)) := by ac_rfl
      _ = 2*(3^(oddCount k (S n))*S n+numerator (parityWord k (S n))) := by rw [ih]
      _ = 3^(oddCount k (S n))*(2*S n)+2*numerator (parityWord k (S n)) := by
        rw [Nat.mul_add]; congr 1; ac_rfl
      _ = 3^(n%2)*3^(oddCount k (S n))*n+
           (3^(oddCount k (S n))*(n%2)+2*numerator (parityWord k (S n))) := by
        rw [hs,Nat.mul_add]; ac_rfl

theorem sum_swap (pre suf : List Nat) :
    (pre++0::1::suf).sum=(pre++1::0::suf).sum := by
  induction pre with
  | nil => simp
  | cons x pre ih => simp [ih]

theorem numerator_swap (pre suf : List Nat) :
    numerator (pre++0::1::suf)=numerator (pre++1::0::suf)+2^pre.length*3^suf.sum := by
  induction pre with
  | nil =>
    simp [numerator,Nat.pow_succ,Nat.add_mul,Nat.mul_add,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc]
    omega
  | cons x pre ih =>
    have hs := sum_swap pre suf
    simp only [List.cons_append,numerator,List.length_cons,Nat.pow_succ]
    rw [hs,ih,Nat.mul_add]
    have he : 2*(2^pre.length*3^suf.sum)=2^pre.length*2*3^suf.sum := by ac_rfl
    rw [he]; omega

/-- Complete kernel-checked closure for a pair of realized period words
    that differ by one adjacent swap. No cyclic balance premise is hidden here. -/
theorem realized_adjacent_cycle {p o x y : Nat} (pre suf : List Nat)
    (hp : 0<o) (ho : o<p) (hden : 3^o<2^p)
    (hox : oddCount p x=o) (hoy : oddCount p y=o)
    (hx : iter p x=x) (hy : iter p y=y)
    (hwx : parityWord p x=pre++0::1::suf)
    (hwy : parityWord p y=pre++1::0::suf) :
    p=2 ∧ o=1 := by
  let d := 2^p-3^o
  have hd : d+3^o=2^p := by dsimp [d]; omega
  have h1 := exact_numerator p x
  have h2 := exact_numerator p y
  rw [hx,hox,hwx] at h1
  rw [hy,hoy,hwy] at h2
  have hdx : d*x=numerator (pre++0::1::suf) := by
    dsimp [d]
    rw [Nat.sub_mul,h1]
    omega
  have hdy : d*y=numerator (pre++1::0::suf) := by
    dsimp [d]
    rw [Nat.sub_mul,h2]
    omega
  have hswap := numerator_swap pre suf
  rw [← hdx,← hdy] at hswap
  have hdiv : d ∣ 2^pre.length*3^suf.sum := by
    have hsub : 2^pre.length*3^suf.sum=d*x-d*y := by omega
    rw [hsub]
    exact Nat.dvd_sub ⟨x,rfl⟩ ⟨y,rfl⟩
  exact swap_cycle_denominator hp ho hd hdiv

theorem odd_even_slope (a b d : Nat) : 2^(d+1)*3^a≠3^b := by
  intro he
  have hm : (2^(d+1)*3^a)%2=3^b%2 := congrArg (fun n : Nat => n%2) he
  rw [Nat.mul_mod,three_pow_odd,three_pow_odd,Nat.pow_succ,Nat.mul_mod] at hm
  omega

theorem affine_slopes_distinct {k i j a b : Nat} (hij : i<j) (hj : j≤k) :
    3^a*2^(k-i)≠3^b*2^(k-j) := by
  intro he
  have hk : k-i=(j-i)+(k-j) := by omega
  rw [hk,Nat.pow_add,← Nat.mul_assoc] at he
  have hc := Nat.mul_right_cancel (Nat.pow_pos (a:=2) (by decide) : 0<2^(k-j)) he
  have he' : j-i=(j-i-1)+1 := by omega
  rw [he',Nat.mul_comm] at hc
  exact odd_even_slope a b (j-i-1) hc

theorem affine_collision_unique {c d a b t u : Nat} (hab : a≠b) (htu : t<u)
    (ht : c+a*t=d+b*t) (hu : c+a*u=d+b*u) : False := by
  have hd : a*(u-t)=b*(u-t) := by
    rw [Nat.mul_sub_left_distrib,Nat.mul_sub_left_distrib]
    omega
  exact hab (Nat.mul_right_cancel (by omega : 0<u-t) hd)

theorem shifted_endpoint (k i r t : Nat) (hi : i≤k) :
    iter i (r+2^k*t)=iter i r+(3^(oddCount i r)*2^(k-i))*t := by
  have he : k=i+(k-i) := by omega
  have hs : r+2^k*t=r+2^i*(2^(k-i)*t) := by
    have hp : 2^k=2^i*2^(k-i) := by rw [← Nat.pow_add,← he]
    rw [hp]; ac_rfl
  rw [hs,(shift_prefix i r (2^(k-i)*t)).2]
  ac_rfl

/-- Each pair of finite prefix states collides at most once along a cylinder. -/
theorem pair_collision_unique (k i j r t u : Nat) (hij : i<j) (hj : j≤k) (htu : t<u)
    (ht : iter i (r+2^k*t)=iter j (r+2^k*t))
    (hu : iter i (r+2^k*u)=iter j (r+2^k*u)) : False := by
  rw [shifted_endpoint k i r t (by omega),shifted_endpoint k j r t hj] at ht
  rw [shifted_endpoint k i r u (by omega),shifted_endpoint k j r u hj] at hu
  exact affine_collision_unique (affine_slopes_distinct hij hj) htu ht hu

theorem numerator_positive (w : List Nat) (h : 0<w.sum) : 0<numerator w := by
  induction w with
  | nil => simp at h
  | cons e tail ih =>
    simp only [List.sum_cons] at h
    simp only [numerator]
    by_cases he : 0<e
    · have hp : 0<(3:Nat)^tail.sum := Nat.pow_pos (by decide)
      have ha := Nat.mul_pos hp he
      omega
    · have ht : 0<tail.sum := by omega
      have hp := ih ht
      omega

theorem cycle_den_positive {x p o : Nat} (ho : 0<o) (hx : iter p x=x)
    (hc : oddCount p x=o) : 3^o<2^p := by
  have hs : 0<(parityWord p x).sum := by rw [parityWord_sum,hc]; exact ho
  have hn := numerator_positive _ hs
  have he := exact_numerator p x
  rw [hx,hc] at he
  have hlt : 3^o*x<2^p*x := by omega
  exact Nat.lt_of_mul_lt_mul_right hlt

theorem realized_adjacent_cycle_unconditional_den {p o x y : Nat} (pre suf : List Nat)
    (hp : 0<o) (ho : o<p)
    (hox : oddCount p x=o) (hoy : oddCount p y=o)
    (hx : iter p x=x) (hy : iter p y=y)
    (hwx : parityWord p x=pre++0::1::suf)
    (hwy : parityWord p y=pre++1::0::suf) : p=2 ∧ o=1 :=
  realized_adjacent_cycle pre suf hp ho (cycle_den_positive hp hx hox) hox hoy hx hy hwx hwy

#print axioms lift_binary
#print axioms rep_step
#print axioms rep_correct
#print axioms rep_le_succ
#print axioms rep_unique
#print axioms actual_rep_mod
#print axioms actual_rep_stable
#print axioms actual_lifts_zero
#print axioms lift_one_large
#print axioms unbounded_iff_late_lifts
#print axioms endpoint_update
#print axioms actual_not_escape
#print axioms S_positive
#print axioms iter_positive
#print axioms record_lower
#print axioms square_budget_repeat
#print axioms unit_cycle_denominator
#print axioms swap_cycle_denominator
#print axioms parityWord_sum
#print axioms parityWord_length
#print axioms exact_numerator
#print axioms sum_swap
#print axioms numerator_swap
#print axioms realized_adjacent_cycle
#print axioms odd_even_slope
#print axioms affine_slopes_distinct
#print axioms affine_collision_unique
#print axioms shifted_endpoint
#print axioms pair_collision_unique
#print axioms numerator_positive
#print axioms cycle_den_positive
#print axioms realized_adjacent_cycle_unconditional_den
end CIRAC08D
