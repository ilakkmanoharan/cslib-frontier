import CIRAC08E
namespace CIRAC08F
open ARE6

/-- Number of length-L binary words hitting h before or at the horizon;
p/d is the current unnormalized multiplicative envelope. -/
def hitCount (a b q h : Nat) : Nat → Nat → Nat → Nat
  | 0, p, d => if h*d ≤ p then 1 else 0
  | L+1, p, d => if h*d ≤ p then 2^(L+1)
      else hitCount a b q h L (p*a) (d*q) + hitCount a b q h L (p*b) (d*q)

/-- A finite maximal inequality using only natural arithmetic. -/
theorem hitCount_bound (a b q h L p d : Nat) (hab : 2*q ≤ a+b) :
    h*d*q^L*hitCount a b q h L p d ≤ p*(a+b)^L := by
  induction L generalizing p d with
  | zero =>
    simp only [hitCount,Nat.pow_zero,Nat.mul_one]
    split
    · simpa using ‹h*d ≤ p›
    · simp
  | succ L ih =>
    simp only [hitCount]
    split
    · have hp : q^(L+1)*2^(L+1) ≤ (a+b)^(L+1) := by
        rw [← Nat.mul_pow]; exact Nat.pow_le_pow_left (by simpa [Nat.mul_comm] using hab) _
      calc
        h*d*q^(L+1)*2^(L+1) = (h*d)*(q^(L+1)*2^(L+1)) := by ac_rfl
        _ ≤ p*(a+b)^(L+1) := Nat.mul_le_mul ‹h*d ≤ p› hp
    · have h0 := ih (p*a) (d*q)
      have h1 := ih (p*b) (d*q)
      calc
        h*d*q^(L+1)*(hitCount a b q h L (p*a) (d*q)+hitCount a b q h L (p*b) (d*q)) =
          h*(d*q)*q^L*hitCount a b q h L (p*a) (d*q) +
          h*(d*q)*q^L*hitCount a b q h L (p*b) (d*q) := by rw [Nat.mul_add,Nat.pow_succ]; ac_rfl
        _ ≤ p*a*(a+b)^L + p*b*(a+b)^L := Nat.add_le_add h0 h1
        _ = p*(a+b)^(L+1) := by rw [Nat.pow_succ,Nat.mul_add]; rw [Nat.mul_assoc p a, Nat.mul_assoc p b, ←Nat.mul_add]; ac_rfl

/-- The finite cylinder census bound specialised to the shortcut map. -/
theorem collatz_count_bound (M h L : Nat) :
    h*(2*M)^L*hitCount M (3*M+1) (2*M) h L 1 1 ≤ (4*M+1)^L := by
  have hb : 2*(2*M) ≤ M+(3*M+1) := by omega
  have hc := hitCount_bound M (3*M+1) (2*M) h L 1 1 hb
  have he : M+(3*M+1)=4*M+1 := by omega
  simpa [he] using hc

/-- Actual one-step growth controlled by the word factor at a floor M. -/
def factor (M x : Nat) := if x%2=0 then M else 3*M+1

theorem step_envelope (M x : Nat) (hx : M≤x) :
    (2*M)*S x ≤ x*factor M x := by
  by_cases h : x%2=0
  · have he := step_even x h
    simp only [factor,if_pos h]
    calc
      2*M*S x = M*(2*S x) := by ac_rfl
      _ = x*M := by rw [he,Nat.mul_comm]
      _ ≤ _ := Nat.le_refl _
  · have ho := step_odd x (by omega)
    simp only [factor,if_neg h]
    calc
      2*M*S x = M*(2*S x) := by ac_rfl
      _ = M*(3*x+1) := by rw [ho]
      _ = 3*M*x+M := by rw [Nat.mul_add,Nat.mul_one]; ac_rfl
      _ ≤ 3*M*x+x := Nat.add_le_add_left hx _
      _ = x*(3*M+1) := by rw [Nat.mul_add,Nat.mul_one]; ac_rfl

/-- Product of the unnormalized factors over the initial k steps. -/
def amp (M n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => amp M n k * factor M (iter k n)

theorem orbit_envelope (M n k : Nat) (hf : ∀ i, i<k → M≤iter i n) :
    (2*M)^k*iter k n ≤ n*amp M n k := by
  induction k with
  | zero => simp [iter,amp]
  | succ k ih =>
    have h0 := ih (fun i hi => hf i (by omega))
    have h1 := step_envelope M (iter k n) (hf k (by omega))
    have he : iter (k+1) n=S (iter k n) := by rw [iter_add]; rfl
    rw [he,Nat.pow_succ,amp]
    calc
      (2*M)^k*(2*M)*S (iter k n) = (2*M)^k*((2*M)*S (iter k n)) := by ac_rfl
      _ ≤ (2*M)^k*(iter k n*factor M (iter k n)) := Nat.mul_le_mul_left _ h1
      _ = ((2*M)^k*iter k n)*factor M (iter k n) := by ac_rfl
      _ ≤ (n*amp M n k)*factor M (iter k n) := Nat.mul_le_mul_right _ h0
      _ = n*(amp M n k*factor M (iter k n)) := by ac_rfl

theorem actual_hit (M n k h : Nat) (hn : 0<n) (hf : ∀ i, i<k → M≤iter i n)
    (hh : h*n≤iter k n) : h*(2*M)^k≤amp M n k := by
  have h0 := Nat.mul_le_mul_left ((2*M)^k) hh
  have ht := Nat.le_trans h0 (orbit_envelope M n k hf)
  apply Nat.le_of_mul_le_mul_left _ hn
  calc
    n*(h*(2*M)^k) = (2*M)^k*(h*n) := by ac_rfl
    _ ≤ n*amp M n k := ht

/-- A first threshold crossing cannot overshoot the next dyadic level. -/
theorem crossing_bound (B x : Nat) (hx : x<B) : 2*S x+2 ≤ 3*B := by
  by_cases h : x%2=0
  · have hs := step_even x h; omega
  · have hs := step_odd x (by omega); omega

theorem crossing_lt_double (B x : Nat) (hx : x<B) : S x<2*B := by
  have h := crossing_bound B x hx; omega

/-- Enumerate all words, and test their initial multiplicative threshold. -/
def words : Nat → List (List Bool)
  | 0 => [[]]
  | k+1 => (words k).map (fun w => false::w) ++ (words k).map (fun w => true::w)

def wordHit (a b q h : Nat) : Nat → Nat → List Bool → Bool
  | p,d,[] => decide (h*d≤p)
  | p,d,v::w => if h*d≤p then true else wordHit a b q h (p*(if v then b else a)) (d*q) w

theorem words_length (k : Nat) : (words k).length=2^k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [words,List.length_append,List.length_map,ih,Nat.pow_succ]; omega

theorem wordHit_initial (a b q h p d : Nat) (hh : h*d≤p) (w : List Bool) :
    wordHit a b q h p d w=true := by
  cases w <;> simp [wordHit,hh]

theorem count_words (a b q h L p d : Nat) :
    (words L).countP (wordHit a b q h p d)=hitCount a b q h L p d := by
  induction L generalizing p d with
  | zero => by_cases hh : h*d≤p <;> simp [words,wordHit,hitCount,hh]
  | succ L ih =>
    by_cases hh : h*d≤p
    · rw [hitCount,if_pos hh,←words_length]
      apply List.countP_eq_length.mpr
      intro w hw
      exact wordHit_initial a b q h p d hh w
    · rw [hitCount,if_neg hh,words,List.countP_append,List.countP_map,List.countP_map]
      change (words L).countP (fun w => wordHit a b q h p d (false::w)) +
          (words L).countP (fun w => wordHit a b q h p d (true::w)) = _
      simp only [wordHit,if_neg hh,Bool.false_eq_true,if_false,if_true]
      rw [ih,ih]

#print axioms words_length
#print axioms wordHit_initial
#print axioms count_words
#print axioms hitCount_bound
#print axioms collatz_count_bound
#print axioms step_envelope
#print axioms orbit_envelope
#print axioms actual_hit
#print axioms crossing_bound
#print axioms crossing_lt_double
end CIRAC08F
