import ARE6Formal
namespace CIRACF04
open ARE6

theorem three_pow_odd (q : Nat) : 3^q % 2 = 1 := by
  induction q with
  | zero => decide
  | succ q ih => rw [Nat.pow_succ,Nat.mul_mod,ih]

/-- Exact simultaneous translation of a finite cylinder and its endpoint. -/
theorem shift_prefix (k n t : Nat) :
    same k n (n+2^k*t) ∧
    iter k (n+2^k*t) = iter k n+3^(oddCount k n)*t := by
  induction k generalizing n t with
  | zero => simp [same,iter,oddCount]
  | succ k ih =>
    have he : n+2^(k+1)*t=n+2*(2^k*t) := by rw [Nat.pow_succ]; ac_rfl
    have hp : (n+2^(k+1)*t)%2=n%2 := by rw [he]; omega
    have hs : S (n+2^(k+1)*t)=S n+2^k*(3^(n%2)*t) := by
      by_cases h : n%2=0
      · have h1 := step_even n h
        have h2 := step_even (n+2^(k+1)*t) (by rwa [hp])
        rw [he] at h2 ⊢
        rw [h,Nat.pow_zero,Nat.one_mul]
        omega
      · have h' : n%2=1 := by omega
        have h1 := step_odd n h'
        have h2 := step_odd (n+2^(k+1)*t) (by rwa [hp])
        rw [he] at h2 ⊢
        rw [h',Nat.pow_one]
        have he2 : 2^k*(3*t)=3*(2^k*t) := by ac_rfl
        rw [he2]
        omega
    have ht := ih (S n) (3^(n%2)*t)
    constructor
    · intro j hj
      cases j with
      | zero => exact hp.symm
      | succ j =>
        simp only [iter]
        rw [hs]
        exact ht.1 j (by omega)
    · simp only [iter,oddCount]
      rw [hs,ht.2,Nat.pow_add]
      congr 1
      ac_rfl

/-- Every binary word admits an actual integer representative. -/
theorem realize_prefix (k : Nat) (b : Nat → Nat)
    (hb : ∀ j, j<k → b j≤1) :
    ∃ n, n<2^k ∧ (∀ j, j<k → iter j n%2=b j) := by
  induction k with
  | zero => exact ⟨0,by decide,by omega⟩
  | succ k ih =>
    obtain ⟨n,hn,hr⟩ := ih (fun j hj => hb j (by omega))
    by_cases he : iter k n%2=b k
    · refine ⟨n,?_,?_⟩
      · rw [Nat.pow_succ]; omega
      · intro j hj
        by_cases h : j=k
        · simpa [h] using he
        · exact hr j (by omega)
    · refine ⟨n+2^k,?_,?_⟩
      · rw [Nat.pow_succ]; omega
      · intro j hj
        have hh := shift_prefix k n 1
        rw [Nat.mul_one] at hh
        by_cases h : j=k
        · subst j
          rw [hh.2,Nat.mul_one,Nat.add_mod,three_pow_odd]
          have hk := hb k (by omega)
          omega
        · rw [← hh.1 j (by omega)]
          exact hr j (by omega)

/-- An integer interval of length at least the modulus meets every residue class. -/
theorem interval_residue (m r lo : Nat) (hm : 0<m) :
    ∃ n, lo≤n ∧ n<lo+m ∧ n%m=r%m := by
  let d := (r%m + m - lo%m)%m
  refine ⟨lo+d,by omega,?_,?_⟩
  · have hd : d<m := Nat.mod_lt _ hm
    omega
  · have hr := Nat.mod_lt r hm
    have hl := Nat.mod_lt lo hm
    have hsum : lo%m+(r%m+m-lo%m)=r%m+m := by omega
    dsimp [d]
    calc
      (lo + (r%m+m-lo%m)%m)%m = (lo%m + (r%m+m-lo%m)%m)%m := by
        rw [Nat.add_mod lo]; simp
      _ = (lo%m+(r%m+m-lo%m))%m := by
        rw [Nat.add_mod (lo%m)]; simp
      _ = r%m := by rw [hsum,Nat.add_mod]; simp

/-- Every finite parity word occurs at arbitrarily large positive starts. -/
theorem realize_unbounded (k lo : Nat) (b : Nat → Nat)
    (hb : ∀ j, j<k → b j≤1) :
    ∃ n, lo<n ∧ (∀ j, j<k → iter j n%2=b j) := by
  obtain ⟨r,_,hr⟩ := realize_prefix k b hb
  refine ⟨r+2^k*(lo+1),?_,?_⟩
  · have hp : 1≤(2:Nat)^k := Nat.pow_pos (by decide)
    have h := Nat.mul_le_mul_right (lo+1) hp
    omega
  · intro j hj
    rw [← (shift_prefix k r (lo+1)).1 j hj]
    exact hr j hj

/-- Every parity word is realized in *every* interval of length 2^k. -/
theorem realize_interval (k lo : Nat) (b : Nat → Nat)
    (hb : ∀ j, j<k → b j≤1) :
    ∃ n, lo≤n ∧ n<lo+2^k ∧ (∀ j, j<k → iter j n%2=b j) := by
  obtain ⟨r,hr,hw⟩ := realize_prefix k b hb
  obtain ⟨n,hn,hu,hm⟩ := interval_residue (2^k) r lo (Nat.pow_pos (by decide))
  rw [Nat.mod_eq_of_lt hr] at hm
  have hd := Nat.mod_add_div n (2^k)
  have he : n=r+2^k*(n/2^k) := by rw [hm] at hd; exact hd.symm
  refine ⟨n,hn,hu,?_⟩
  intro j hj
  rw [he,← (shift_prefix k r (n/2^k)).1 j hj]
  exact hw j hj

/-- Bounded representatives of arbitrarily long prefixes force one fixed seed.
No compactness assumption in the real topology is used. -/
theorem fixed_seed_iff_bounded (b : Nat → Nat) :
    (∃ n, ∀ j, iter j n%2=b j) ↔
    (∃ B, ∀ k, ∃ n, n≤B ∧ ∀ j, j<k → iter j n%2=b j) := by
  constructor
  · rintro ⟨n,hn⟩
    exact ⟨n,fun k => ⟨n,by omega,fun j _ => hn j⟩⟩
  · rintro ⟨B,hB⟩
    let K := B+1
    have hbig : B<2^K := by have h := power_ge_succ K; dsimp [K] at *; omega
    obtain ⟨n,hn,hw⟩ := hB K
    refine ⟨n,?_⟩
    intro j
    obtain ⟨m,hm,hwm⟩ := hB (K+j+1)
    have hs : same K n m := by
      intro t ht
      rw [hw t ht,hwm t (by omega)]
    have he := prefix_unique (by omega : n<2^K) (by omega : m<2^K) hs
    rw [he]
    exact hwm j (by omega)

/-- A deterministic integer sequence with no repeats eventually exceeds each bound,
    using the finite pigeonhole principle. -/
theorem injective_unbounded (x : Nat → Nat) (hi : ∀ i j, i<j → x i≠x j)
    (B : Nat) : ∃ N, ∀ j, N≤j → B<x j := by
  classical
  apply Classical.byContradiction
  intro h
  have hex : ∀ N, ∃ j, N≤j ∧ x j≤B := by
    intro N
    apply Classical.byContradiction
    intro hh
    apply h
    refine ⟨N, ?_⟩
    intro j hj
    apply Nat.lt_of_not_ge
    intro hj'
    exact hh ⟨j,hj,hj'⟩
  let next : Nat → Nat := fun N => Classical.choose (hex N)
  have hn : ∀ N, N≤next N ∧ x (next N)≤B := fun N => Classical.choose_spec (hex N)
  let f : Nat → Nat := Nat.rec (next 0) (fun _ a => next (a+1))
  have hf : ∀ i, f i<f (i+1) := by
    intro i
    change f i < next (f i+1)
    have h' := (hn (f i+1)).1
    omega
  have hmono : ∀ i j, i<j → f i<f j := by
    intro i j
    induction j with
    | zero => omega
    | succ j ih =>
      intro hij
      by_cases he : i=j
      · simpa [he] using hf j
      · have ha := ih (by omega)
        have hb := hf j
        omega
  have hbound : ∀ i, x (f i)<B+1 := by
    intro i
    cases i with
    | zero => exact Nat.lt_succ_of_le (hn 0).2
    | succ i => exact Nat.lt_succ_of_le (hn (f i+1)).2
  obtain ⟨i,j,hij,_,he⟩ := finite_collision (B+1) (fun i => x (f i)) (fun i _ => hbound i)
  exact hi _ _ (hmono i j hij) he

/-- Exact floor sandwich: bounded integer discrepancy encodes the prefix. -/
theorem phase_sandwich (p o r j A : Nat)
    (hlo : A*p≤o*j+r) (hhi : o*j+r<(A+1)*p) :
    lowerPrefix o p r j=A := Nat.div_eq_of_lt_le hlo hhi

/-- Increasing a rational phase numerator by one affects a prefix
    exactly at its final residue. -/
theorem phase_increment (p x : Nat) (hp : 0<p) :
    (x+1)/p=x/p+ (if x%p+1=p then 1 else 0) := by
  have h := Nat.mod_add_div x p
  have hr := Nat.mod_lt x hp
  have he : x+1=(x%p+1)+p*(x/p) := by omega
  calc
    (x+1)/p = (x%p+1)/p+x/p := by rw [he,Nat.add_mul_div_left _ _ hp]
    _ = x/p+(if x%p+1=p then 1 else 0) := by
      by_cases hj : x%p+1=p
      · rw [if_pos hj,hj,Nat.div_self hp]
        omega
      · rw [if_neg hj,Nat.div_eq_of_lt (by omega : x%p+1<p)]
        omega

/-- Non-jump positions have unchanged rational prefix. -/
theorem phase_no_jump (p o j : Nat) (hp : 0<p)
    (h : o*j%p+1≠p) : lowerPrefix o p 1 j=lowerPrefix o p 0 j := by
  simp only [lowerPrefix,Nat.add_zero]
  rw [phase_increment p (o*j) hp,if_neg h,Nat.add_zero]

/-- The unique jump position has prefix increment exactly one. -/
theorem phase_at_jump (p o j : Nat) (hp : 0<p)
    (h : o*j%p+1=p) : lowerPrefix o p 1 j=lowerPrefix o p 0 j+1 := by
  simp only [lowerPrefix,Nat.add_zero]
  rw [phase_increment p (o*j) hp,if_pos h]

/-- At a unique internal jump, phase-one and phase-zero binary words
    differ by an adjacent transposition. Bit bounds are explicit. -/
theorem adjacent_at_jump (p o j : Nat) (hp : 0<p)
    (h : o*(j+1)%p+1=p)
    (hprev : o*j%p+1≠p) (hnext : o*(j+2)%p+1≠p)
    (hb0 : lowerBit o p 0 j≤1) (hb1 : lowerBit o p 1 j≤1)
    (hn0 : lowerPrefix o p 0 j≤lowerPrefix o p 0 (j+1))
    (hn1 : lowerPrefix o p 1 (j+1)≤lowerPrefix o p 1 (j+2))
    (hb2 : lowerBit o p 0 (j+1)≤1) :
    lowerBit o p 0 j=0 ∧ lowerBit o p 0 (j+1)=1 ∧
    lowerBit o p 1 j=1 ∧ lowerBit o p 1 (j+1)=0 := by
  have ha := phase_no_jump p o j hp hprev
  have hb := phase_at_jump p o (j+1) hp h
  have hc := phase_no_jump p o (j+2) hp hnext
  unfold lowerBit at *
  have hidx : j+1+1=j+2 := by omega
  rw [hidx] at *
  omega

#print axioms three_pow_odd
#print axioms shift_prefix
#print axioms realize_prefix
#print axioms interval_residue
#print axioms realize_unbounded
#print axioms realize_interval
#print axioms fixed_seed_iff_bounded
#print axioms injective_unbounded
#print axioms phase_sandwich
#print axioms phase_increment
#print axioms phase_no_jump
#print axioms phase_at_jump
#print axioms adjacent_at_jump
end CIRACF04
