import Std

namespace FDALexRank

/-- Abstract well-founded rank induction in the lexicographic pair (weight n,n). -/
theorem lex_rank_induction (weight : Nat → Nat) (P : Nat → Prop)
    (hs : ∀ n, (∀ m, weight m < weight n ∨
      (weight m=weight n ∧ m<n) → P m) → P n) : ∀ n, P n := by
  have hall : ∀ k n, weight n=k → P n := by
    intro k
    refine Nat.strongRecOn k ?_
    intro k ih n
    refine Nat.strongRecOn n ?_
    intro n jh hn
    apply hs n
    intro m hm
    rcases hm with hlt | ⟨heq,hlt⟩
    · exact ih (weight m) (by omega) m rfl
    · exact jh m hlt (heq.trans hn)
  intro n
  exact hall (weight n) n rfl

/-- Exact popcount of the low k bits, with no library popcount dependency. -/
def bits (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + bits (n/2) k

theorem bits_zero (k : Nat) : bits 0 k=0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [bits,ih]

/-- Concatenation of disjoint binary blocks gives exactly additive weight. -/
theorem bits_concat (k n q w : Nat) (hn : n<2^k) :
    bits (n+2^k*q) (k+w)=bits n k+bits q w := by
  induction k generalizing n q with
  | zero =>
    have hz : n=0 := by simp at hn; omega
    subst n
    simp [bits]
  | succ k ih =>
    have hp : 2^(k+1)*q=2*(2^k*q) := by
      rw [Nat.pow_succ]
      ac_rfl
    have hd : (n+2^(k+1)*q)/2=n/2+2^k*q := by rw [hp]; omega
    have hm : (n+2^(k+1)*q)%2=n%2 := by rw [hp]; omega
    have hn' : n/2<2^k := by rw [Nat.pow_succ] at hn; omega
    rw [show k+1+w=(k+w)+1 by omega]
    simp only [bits,hd,hm]
    rw [ih (n/2) q hn']
    omega

theorem bits_pad (k n w : Nat) (hn : n<2^k) :
    bits n (k+w)=bits n k := by
  simpa [bits_zero] using bits_concat k n 0 w hn

/-- Repeat a p-bit block A exactly k times. -/
def repeatBlock (p A : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => A+2^p*repeatBlock p A k

theorem repeat_weight (p A k : Nat) (hA : A<2^p) :
    bits (repeatBlock p A k) (p*k)=k*bits A p := by
  induction k with
  | zero => simp [repeatBlock,bits]
  | succ k ih =>
    rw [show p*(k+1)=p+p*k by rw [Nat.mul_succ]; omega]
    simp only [repeatBlock]
    rw [bits_concat p A (repeatBlock p A k) (p*k) hA,ih,Nat.succ_mul]
    omega

/-- If M*A+1=2^p, the repeated block is the exact geometric quotient. -/
theorem repeat_quotient (M p A k : Nat) (hA : M*A+1=2^p) :
    M*repeatBlock p A k+1=2^(p*k) := by
  induction k with
  | zero => simp [repeatBlock]
  | succ k ih =>
    calc
      M*repeatBlock p A (k+1)+1 = (M*A+1)+2^p*(M*repeatBlock p A k) := by
        simp only [repeatBlock,Nat.mul_add]
        ac_rfl
      _ = 2^p*(M*repeatBlock p A k+1) := by rw [hA,Nat.mul_add,Nat.mul_one]; omega
      _ = 2^p*2^(p*k) := by rw [ih]
      _ = 2^(p*(k+1)) := by rw [← Nat.pow_add,Nat.mul_succ]; congr 1; omega

/-- Nonzero block weight in its allotted width. -/
theorem bits_positive (k n : Nat) (hn : 0<n) (hbound : n<2^k) :
    0<bits n k := by
  induction k generalizing n with
  | zero => simp at hbound; omega
  | succ k ih =>
    by_cases hp : n%2=0
    · have hd : 0<n/2 := by omega
      have hb : n/2<2^k := by rw [Nat.pow_succ] at hbound; omega
      simpa [bits,hp] using ih (n/2) hd hb
    · have ho : n%2=1 := by omega
      simp only [bits,ho]
      omega

/-- Repetition forces at least one set bit per repeated nonzero block. -/
theorem repeat_weight_lower (p A k : Nat) (hA : A<2^p) (hpos : 0<A) :
    k≤bits (repeatBlock p A k) (p*k) := by
  rw [repeat_weight p A k hA]
  have hh : 1≤bits A p := bits_positive p A hpos hA
  simpa using Nat.mul_le_mul_left k hh

/-- A numerator with a remainder between 1 and M-1 cannot cross a
    leading-block boundary under a signed perturbation of magnitude < P.
    Encode the signed perturbation by E,F each < P. -/
theorem forced_high_block (M P k r q E F : Nat)
    (hM : 0<M) (hP : 0<P) (hr : 1≤r) (hrM : r<M)
    (hE : E<P) (hF : F<P)
    (h : M*q+E=P*(M*k+r)+F) : P*k≤q ∧ q<P*(k+1) := by
  have hl : P≤P*r := by simpa using Nat.mul_le_mul_left P hr
  have hu := Nat.mul_le_mul_left P (show r+1≤M by omega)
  rw [Nat.mul_add,Nat.mul_one] at hu
  have he : M*q+E=M*(P*k)+P*r+F := by
    rw [h,Nat.mul_add]
    ac_rfl
  have hm : M*(P*(k+1))=M*(P*k)+P*M := by
    rw [Nat.mul_succ,Nat.mul_add]
    ac_rfl
  have hq1 : M*(P*k)≤M*q := by omega
  have hq2 : M*q<M*(P*(k+1)) := by rw [hm]; omega
  constructor
  · by_cases hx : P*k≤q
    · exact hx
    · have ht := Nat.mul_lt_mul_of_pos_left (show q<P*k by omega) hM
      omega
  · by_cases hx : q<P*(k+1)
    · exact hx
    · have ht := Nat.mul_le_mul_left M (show P*(k+1)≤q by omega)
      omega

/-- The full-width leading block is uniquely identified by this interval. -/
theorem block_unique (P q k z e : Nat) (hP : 0<P) (he : e<P)
    (hq : q=P*z+e) (hl : P*k≤q) (hu : q<P*(k+1)) : z=k := by
  by_cases hz : z<k
  · have hm := Nat.mul_le_mul_left P (show z+1≤k by omega)
    rw [Nat.mul_succ] at hm
    omega
  · by_cases hk : k<z
    · have hm := Nat.mul_le_mul_left P (show k+1≤z by omega)
      omega
    · omega

/-- Alternate child's admissibility is determined by the current slack
    and the single threshold increment, before taking the parent step. -/
theorem alternate_slack (o th d w : Nat) (ho : th≤o) (hw : w≤1) :
    (th+d≤o+(1-w)) ↔ (d+w≤o-th+1) := by omega

theorem terminal_alternate (o th d w : Nat) (ho : th≤o)
    (hd : d≤1) (hw : w≤1) (hf : o+w<th+d) :
    w=0 ∧ th+d≤o+(1-w) := by omega

theorem repeated_third_block (k : Nat) :
    bits (repeatBlock 2 1 k) (2*k)=k := by
  simpa [bits] using repeat_weight 2 1 k (by decide)

/-- Infinite same-weight, strictly smaller-magnitude family at lift weight 11.
    The parameters are the two seeds minus one. The widths include all bits. -/
theorem rank_tie_family (L : Nat) :
    bits (56730+2^(22+L)) ((22+L)+1)=11 ∧
    bits (31910+2^(18+L)*9) ((18+L)+4)=11 ∧
    31910+2^(18+L)*9 < 56730+2^(22+L) := by
  have h22 : 56730<2^(22+L) := by
    have hp : 1≤2^L := Nat.pow_pos (by decide)
    rw [Nat.pow_add]
    have hh := Nat.mul_le_mul_left (2^22) hp
    omega
  have h18 : 31910<2^(18+L) := by
    have hp : 1≤2^L := Nat.pow_pos (by decide)
    rw [Nat.pow_add]
    have hh := Nat.mul_le_mul_left (2^18) hp
    omega
  have ht : 2^(22+L)=16*2^(18+L) := by
    rw [show 22+L=4+(18+L) by omega,Nat.pow_add]
  refine ⟨?_,?_,?_⟩
  · have he := bits_concat (22+L) 56730 1 1 h22
    rw [Nat.mul_one,bits_pad 22 56730 L (by decide)] at he
    simpa [bits] using he
  · rw [bits_concat (18+L) 31910 9 4 h18,
      bits_pad 18 31910 L (by decide)]
    decide
  · rw [ht]
    omega

theorem rank_tie_endpoint_alignment (q : Nat) :
    80777+729*(8192*q)=80777+81*(73728*q) := by omega

#print axioms rank_tie_family
#print axioms rank_tie_endpoint_alignment
#print axioms lex_rank_induction
#print axioms bits_zero
#print axioms bits_concat
#print axioms bits_pad
#print axioms repeat_weight
#print axioms repeat_quotient
#print axioms bits_positive
#print axioms repeat_weight_lower
#print axioms forced_high_block
#print axioms block_unique
#print axioms alternate_slack
#print axioms terminal_alternate
#print axioms repeated_third_block
end FDALexRank
