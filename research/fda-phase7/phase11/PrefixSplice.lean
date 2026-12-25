import Std

namespace FDAPrefixSplice

def next (n : Nat) : Nat := if n%2 = 0 then n/2 else (3*n+1)/2

def iter (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => iter (next n) k

def oddCount (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + oddCount (next n) k

def failureAt (n k : Nat) : Prop := 3^(oddCount n k) < 2^k

theorem iter_add (n t k : Nat) : iter n (t+k) = iter (iter n t) k := by
  induction t generalizing n with
  | zero => simp [iter]
  | succ t ih =>
    rw [show t+1+k=t+k+1 by omega]
    simp only [iter]
    exact ih (next n)

theorem oddCount_add (n t k : Nat) :
    oddCount n (t+k) = oddCount n t + oddCount (iter n t) k := by
  induction t generalizing n with
  | zero => simp [oddCount,iter]
  | succ t ih =>
    rw [show t+1+k=t+k+1 by omega]
    simp only [oddCount,iter]
    rw [ih]
    omega

/-- Cross-multiplied domination of prefixes transfers a strict suffix failure. -/
theorem rational_gain_transfer (A D P Q U V : Nat)
    (hd : 0 < D) (hdom : A*Q ≤ P*D) (hf : P*U < Q*V) :
    A*U < D*V := by
  have hh : (A*U)*Q < (D*V)*Q := by
    calc
      (A*U)*Q = (A*Q)*U := by ac_rfl
      _ ≤ (P*D)*U := Nat.mul_le_mul_right U hdom
      _ = (P*U)*D := by ac_rfl
      _ < (Q*V)*D := Nat.mul_lt_mul_of_pos_right hf hd
      _ = (D*V)*Q := by ac_rfl
  by_cases h : A*U < D*V
  · exact h
  · have hle : D*V ≤ A*U := by omega
    exact False.elim ((Nat.not_le_of_lt hh) (Nat.mul_le_mul_right Q hle))

/-- Fully orbit-level splice: matching endpoints and dominant replacement
    prefix imply a failure at the corresponding suffix horizon. -/
theorem splice_failure (n m t s k : Nat)
    (hjoin : iter n t = iter m s)
    (hdom : 3^(oddCount n t)*2^s ≤ 3^(oddCount m s)*2^t)
    (hm : failureAt m (s+k)) : failureAt n (t+k) := by
  unfold failureAt at hm ⊢
  rw [oddCount_add, Nat.pow_add, Nat.pow_add] at hm ⊢
  rw [hjoin]
  exact rational_gain_transfer _ _ _ _ _ _
    (Nat.pow_pos (by decide)) hdom hm

/-- If the replacement prefix survives, any finite replacement failure
    transfers at a finite suffix horizon. -/
theorem splice_eventual_failure (n m t s : Nat)
    (hjoin : iter n t = iter m s)
    (hdom : 3^(oddCount n t)*2^s ≤ 3^(oddCount m s)*2^t)
    (hpre : ∀ i, i ≤ s → ¬ failureAt m i)
    (hm : ∃ i, failureAt m i) : ∃ i, failureAt n i := by
  obtain ⟨i,hi⟩ := hm
  have hs : s ≤ i := by
    by_cases h : i ≤ s
    · exact False.elim (hpre i h hi)
    · omega
  have he : s+(i-s)=i := by omega
  refine ⟨t+(i-s),splice_failure n m t s (i-s) hjoin hdom ?_⟩
  rwa [he]

/-- A fixed positive residual gives a strict reduction. -/
theorem residual_strict (n m R : Nat) (hR : 0 < R)
    (h : m+R = n) : m<n := by omega

/-- An initial odd run is exact on the shifted integer n+1. -/
theorem odd_run (l q n : Nat) (hn : n+1 = 2^l*q) :
    iter n l+1 = 3^l*q ∧ oddCount n l=l := by
  induction l generalizing q n with
  | zero => simp [iter,oddCount] at hn ⊢
            exact hn
  | succ l ih =>
    have hbase : n+1=2*(2^l*q) := by
      rw [hn,Nat.pow_succ]
      ac_rfl
    have hw : n%2=1 := by omega
    have hv : next n+1=3*(2^l*q) := by
      simp only [next,hw,Nat.one_ne_zero,ite_false]
      omega
    have hv' : next n+1=2^l*(3*q) := by
      rw [hv]
      ac_rfl
    obtain ⟨he,ho⟩ := ih (3*q) (next n) hv'
    constructor
    · change iter (next n) l+1=3^(l+1)*q
      rw [he,Nat.pow_succ]
      ac_rfl
    · change n%2+oddCount (next n) l=l+1
      omega

/-- The 00 / 01 suffix synchronization on shifted endpoints. -/
theorem two_even_splice (x y : Nat) (hxy : x=3*y+2) (hx : x%4=0) :
    iter x 2=iter y 2 ∧ oddCount x 2=0 ∧ oddCount y 2=1 := by
  have hxe : x%2=0 := by omega
  have hye : y%2=0 := by omega
  have hx2 : (x/2)%2=0 := by omega
  have hy2 : (y/2)%2=1 := by omega
  have hxnext : next x=x/2 := by simp [next,hxe]
  have hynext : next y=y/2 := by simp [next,hye]
  have hxnext2 : next (x/2)=(x/2)/2 := by simp [next,hx2]
  have hynext2 : next (y/2)=(3*(y/2)+1)/2 := by simp [next,hy2]
  have hdiv : x/2=3*(y/2)+1 := by omega
  refine ⟨?_,?_,?_⟩
  · change next (next x)=next (next y)
    rw [hxnext,hynext,hxnext2,hynext2,hdiv]
  · change x%2+((next x)%2+0)=0
    rw [hxnext,hxe,hx2]
  · change y%2+((next y)%2+0)=1
    rw [hynext,hye,hy2]

/-- Parametric splice: initial odd run of a+2 steps, then two even steps,
    is replaced from m by a odds followed by even/odd. -/
theorem initial_run_splice (a q n m : Nat)
    (hn : n+1=2^(a+2)*q) (hm : m+1=2^a*(3*q))
    (he : (iter n (a+2))%4=0) :
    m<n ∧ iter n (a+4)=iter m (a+2) ∧
    oddCount n (a+4)=a+2 ∧ oddCount m (a+2)=a+1 := by
  obtain ⟨hx,hox⟩ := odd_run (a+2) q n hn
  obtain ⟨hy,hoy⟩ := odd_run a (3*q) m hm
  have hn' : n+1=4*(2^a*q) := by
    rw [hn,Nat.pow_add, show (2:Nat)^2=4 by decide]
    ac_rfl
  have hm' : m+1=3*(2^a*q) := by
    rw [hm]
    ac_rfl
  have hpow : 3^(a+2)*q=3*(3^a*(3*q)) := by
    rw [show a+2=(a+1)+1 by omega,Nat.pow_succ,Nat.pow_succ]
    ac_rfl
  have hxy : iter n (a+2)=3*iter m a+2 := by omega
  obtain ⟨hj,hj1,hj2⟩ := two_even_splice _ _ hxy he
  refine ⟨by omega,?_,?_,?_⟩
  · rw [show a+4=(a+2)+2 by omega,iter_add n (a+2) 2,iter_add m a 2]
    exact hj
  · rw [show a+4=(a+2)+2 by omega,oddCount_add,hox,hj1]
  · rw [oddCount_add,hoy,hj2]

/-- The replacement gain is at least the original gain (in fact 4/3 as large). -/
theorem family_gain_dominates (a : Nat) :
    3^(a+2)*2^(a+2) ≤ 3^(a+1)*2^(a+4) := by
  have hl : 3^(a+2)*2^(a+2) = (3^a*2^a)*36 := by
    rw [Nat.pow_add,Nat.pow_add,show (3:Nat)^2=9 by decide,
      show (2:Nat)^2=4 by decide]
    calc
      (3^a*9)*(2^a*4) = (3^a*2^a)*(9*4) := by ac_rfl
      _ = (3^a*2^a)*36 := by rfl
  have hr : 3^(a+1)*2^(a+4) = (3^a*2^a)*48 := by
    rw [Nat.pow_succ,Nat.pow_add,show (2:Nat)^4=16 by decide]
    calc
      (3^a*3)*(2^a*16) = (3^a*2^a)*(3*16) := by ac_rfl
      _ = (3^a*2^a)*48 := by rfl
  rw [hl,hr]
  exact Nat.mul_le_mul_left _ (by decide)

/-- Actual family failure transfer, conditional on the replacement's
    finite coefficient failure and the strict replacement prefix. -/
theorem initial_run_eventual_failure (a q n m : Nat)
    (hn : n+1=2^(a+2)*q) (hm : m+1=2^a*(3*q))
    (he : (iter n (a+2))%4=0)
    (hpre : ∀ i, i ≤ a+2 → ¬ failureAt m i)
    (hfinite : ∃ i, failureAt m i) :
    ∃ i, failureAt n i := by
  obtain ⟨_,hjoin,ho1,ho2⟩ := initial_run_splice a q n m hn hm he
  apply splice_eventual_failure n m (a+4) (a+2) hjoin _ hpre hfinite
  rw [ho1,ho2]
  exact family_gain_dominates a

/-- The explicit 64q+15 -> 48q+11 splice is an arithmetic identity. -/
theorem fixed_class_smaller (q : Nat) : 48*q+11 < 64*q+15 := by omega

/-- Finite kernel regression checks, not the general CRT search. -/
theorem concrete_splice :
    iter 15 6=iter 11 4 ∧ oddCount 15 6=4 ∧ oddCount 11 4=3 ∧
    failureAt 11 5 ∧ failureAt 15 7 := by
  unfold failureAt
  decide

theorem divisible_three_splice :
    iter 273 1=iter 191 10 ∧ oddCount 273 1=1 ∧ oddCount 191 10=7 ∧
    191<273 := by decide

/-- The half-size replacement has the same odd count and one fewer step. -/
theorem half_run_splice (a q n m : Nat)
    (hn : n+1=2^(a+1)*q) (hm : m+1=2^a*q)
    (he : (iter n (a+1))%4=0) :
    m<n ∧ iter n (a+3)=iter m (a+2) ∧
    oddCount n (a+3)=a+1 ∧ oddCount m (a+2)=a+1 := by
  obtain ⟨hx,hox⟩ := odd_run (a+1) q n hn
  obtain ⟨hy,hoy⟩ := odd_run a q m hm
  have hn' : n+1=2*(2^a*q) := by
    rw [hn,Nat.pow_succ]
    ac_rfl
  have hpow : 3^(a+1)*q=3*(3^a*q) := by
    rw [Nat.pow_succ]
    ac_rfl
  have hxy : iter n (a+1)=3*iter m a+2 := by omega
  obtain ⟨hj,hj1,hj2⟩ := two_even_splice _ _ hxy he
  refine ⟨by omega,?_,?_,?_⟩
  · rw [show a+3=(a+1)+2 by omega,iter_add n (a+1) 2,iter_add m a 2]
    exact hj
  · rw [show a+3=(a+1)+2 by omega,oddCount_add,hox,hj1]
  · rw [oddCount_add,hoy,hj2]

theorem half_run_gain (a : Nat) :
    3^(a+1)*2^(a+2) ≤ 3^(a+1)*2^(a+3) := by
  have hh : 2^(a+3)=2^(a+2)*2 := by
    rw [show a+3=(a+2)+1 by omega,Nat.pow_succ]
  rw [hh, ← Nat.mul_assoc]
  omega

theorem half_run_eventual_failure (a q n m : Nat)
    (hn : n+1=2^(a+1)*q) (hm : m+1=2^a*q)
    (he : (iter n (a+1))%4=0)
    (hpre : ∀ i, i ≤ a+2 → ¬ failureAt m i)
    (hfinite : ∃ i, failureAt m i) :
    ∃ i, failureAt n i := by
  obtain ⟨_,hjoin,ho1,ho2⟩ := half_run_splice a q n m hn hm he
  apply splice_eventual_failure n m (a+3) (a+2) hjoin _ hpre hfinite
  rw [ho1,ho2]
  exact half_run_gain a

#print axioms half_run_splice
#print axioms half_run_gain
#print axioms half_run_eventual_failure
#print axioms iter_add
#print axioms oddCount_add
#print axioms rational_gain_transfer
#print axioms splice_failure
#print axioms splice_eventual_failure
#print axioms residual_strict
#print axioms odd_run
#print axioms two_even_splice
#print axioms initial_run_splice
#print axioms family_gain_dominates
#print axioms initial_run_eventual_failure
#print axioms fixed_class_smaller
#print axioms concrete_splice
#print axioms divisible_three_splice
end FDAPrefixSplice
