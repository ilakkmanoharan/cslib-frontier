import CIRAC08F
namespace CIRAC08G
open ARE6 CIRAC08F

def odds (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => odds n k + if iter k n % 2 = 0 then 0 else 1

theorem odds_le (n k : Nat) : odds n k ≤ k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih => simp only [odds]; split <;> omega

theorem amp32 (n k : Nat) : amp 32 n k = 32^(k-odds n k)*97^(odds n k) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have hb := odds_le n k
    rw [amp,ih,odds,factor]
    by_cases h : iter k n % 2 = 0
    · simp only [if_pos h,Nat.add_zero]
      have he : k+1-odds n k = (k-odds n k)+1 := by omega
      rw [he,Nat.pow_succ]; ac_rfl
    · simp only [if_neg h]
      have he : k+1-(odds n k+1) = k-odds n k := by omega
      rw [he,Nat.pow_succ]; change _ * 97 = _; ac_rfl

/-- Integer-only odd-frequency barrier for an endpoint nondecrease. -/
theorem arithmetic_barrier (k o : Nat) (ho : o ≤ 8*k)
    (h : 64^(8*k) ≤ 32^(8*k-o)*97^o) : 5*k ≤ o := by
  apply Nat.le_of_not_gt
  intro hn
  have hl : o < 5*k := by omega
  let d := 5*k-o
  have hd : d ≠ 0 := by simp [d]; omega
  have he : 8*k-o = 3*k+d := by dsimp [d]; omega
  have hf : 5*k = o+d := by dsimp [d]; omega
  have hs : 32^d < 97^d := Nat.pow_lt_pow_left (by decide) hd
  have hp : 32^(8*k-o)*97^o < 32^(3*k)*97^(5*k) := by
    rw [he,hf,Nat.pow_add,Nat.pow_add]
    calc
      32^(3*k)*32^d*97^o = (32^(3*k)*97^o)*32^d := by ac_rfl
      _ < (32^(3*k)*97^o)*97^d := Nat.mul_lt_mul_of_pos_left hs
        (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide)))
      _ = 32^(3*k)*(97^o*97^d) := by ac_rfl
  have hb : 32^(3*k)*97^(5*k) ≤ 64^(8*k) := by
    rw [Nat.pow_mul,Nat.pow_mul,←Nat.mul_pow,Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) k
  omega

theorem orbit_odd_barrier (n k : Nat) (hn : 32≤n)
    (hf : ∀ i, i<8*k → 32≤iter i n) (hh : n≤iter (8*k) n) :
    5*k ≤ odds n (8*k) := by
  have h := actual_hit 32 n (8*k) 1 (by omega) hf (by simpa using hh)
  rw [amp32] at h
  exact arithmetic_barrier k _ (odds_le n _) (by simpa using h)

def zeros : List Bool → Nat
  | [] => 0
  | b::w => zeros w + if b then 0 else 1

def ones : List Bool → Nat
  | [] => 0
  | b::w => ones w + if b then 1 else 0

theorem counts_length (w : List Bool) : zeros w + ones w = w.length := by
  induction w with
  | nil => rfl
  | cons b w ih => cases b <;> simp [zeros,ones] <;> omega

def mass (a b : Nat) : List Bool → Nat
  | [] => 1
  | v::w => (if v then b else a)*mass a b w

theorem mass_powers (a b : Nat) (w : List Bool) : mass a b w = a^(zeros w)*b^(ones w) := by
  induction w with
  | nil => rfl
  | cons v w ih =>
    cases v <;> simp [mass,zeros,ones,ih,Nat.pow_succ] <;> ac_rfl

def total (f : List Bool → Nat) : List (List Bool) → Nat
  | [] => 0
  | w::ws => f w + total f ws

theorem total_append (f : List Bool → Nat) (x y : List (List Bool)) :
    total f (x++y)=total f x+total f y := by
  induction x with
  | nil => simp [total]
  | cons w ws ih => simp [total,ih,Nat.add_assoc]

theorem total_prefix (a b : Nat) (v : Bool) (ws : List (List Bool)) :
    total (mass a b) (ws.map (fun w => v::w))=(if v then b else a)*total (mass a b) ws := by
  induction ws with
  | nil => simp [total]
  | cons w ws ih => simp [total,mass,ih,Nat.mul_add]

theorem total_words (a b L : Nat) : total (mass a b) (words L)=(a+b)^L := by
  induction L with
  | zero => simp [words,total,mass]
  | succ L ih =>
    rw [words,total_append,total_prefix,total_prefix,ih,Nat.pow_succ]
    simp only [Bool.false_eq_true,if_false,if_true]
    rw [Nat.mul_add]; ac_rfl

theorem count_mass (f : List Bool → Nat) (p : List Bool → Bool) (c : Nat)
    (ws : List (List Bool)) (h : ∀ w, w∈ws → p w=true → c≤f w) :
    c*ws.countP p ≤ total f ws := by
  induction ws with
  | nil => simp [total]
  | cons w ws ih =>
    have ht := ih (fun v hv hp => h v (by simp [hv]) hp)
    rw [List.countP_cons,total,Nat.mul_add]
    by_cases hp : p w=true
    · rw [if_pos hp,Nat.mul_one]
      have hw := h w (by simp) hp
      omega
    · rw [if_neg hp,Nat.mul_zero,Nat.add_zero]
      omega

theorem words_member_length (L : Nat) (w : List Bool) (h : w∈words L) : w.length=L := by
  induction L generalizing w with
  | zero => simp [words] at h; subst w; rfl
  | succ L ih =>
    simp only [words,List.mem_append,List.mem_map] at h
    rcases h with ⟨v,hv,rfl⟩ | ⟨v,hv,rfl⟩ <;> simp [ih v hv]

theorem accepted_mass (k : Nat) (w : List Bool) (hl : w.length=8*k)
    (ho : 5*k≤ones w) : 84375^k ≤ mass 3 5 w := by
  let d := ones w-5*k
  have hc := counts_length w
  have he : 3*k=zeros w+d := by dsimp [d]; omega
  have hf : ones w=5*k+d := by dsimp [d]; omega
  rw [mass_powers]
  have hbase : 84375^k=3^(3*k)*5^(5*k) := by
    rw [Nat.pow_mul,Nat.pow_mul,←Nat.mul_pow]
  rw [hbase,he,hf,Nat.pow_add,Nat.pow_add]
  calc
    (3^(zeros w)*3^d)*5^(5*k) = (3^(zeros w)*5^(5*k))*3^d := by ac_rfl
    _ ≤ (3^(zeros w)*5^(5*k))*5^d :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (by decide) d)
    _ = 3^(zeros w)*(5^(5*k)*5^d) := by ac_rfl

def acceptedCount (k : Nat) := (words (8*k)).countP (fun w => decide (5*k≤ones w))

theorem finite_census (k : Nat) : 84375^k*acceptedCount k ≤ 8^(8*k) := by
  unfold acceptedCount
  rw [←total_words 3 5 (8*k)]
  apply count_mass
  intro w hw hp
  exact accepted_mass k w (words_member_length _ _ hw) (of_decide_eq_true hp)

/-- Last exit predecessor lies in the upper part of its dyadic shell. -/
theorem last_exit_geometry (B x : Nat) (_hB : 2≤B) (hx : x<B) (hc : B≤S x) :
    x%2=1 ∧ 2*B≤3*x+1 ∧ B≤2*x := by
  by_cases he : x%2=0
  · have hs := step_even x he; omega
  · have ho : x%2=1 := by omega
    have hs := step_odd x ho
    omega

/-- Reverse chronological parity trace (ones count is order independent). -/
def trace (n : Nat) : Nat → List Bool
  | 0 => []
  | k+1 => (decide (iter k n % 2 ≠ 0)) :: trace n k

theorem trace_mem (n k : Nat) : trace n k ∈ words k := by
  induction k with
  | zero => simp [trace,words]
  | succ k ih =>
    rw [trace,words,List.mem_append,List.mem_map,List.mem_map]
    cases h : decide (iter k n % 2 ≠ 0)
    · exact Or.inl ⟨trace n k,ih,rfl⟩
    · exact Or.inr ⟨trace n k,ih,rfl⟩

theorem trace_ones (n k : Nat) : ones (trace n k)=odds n k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [trace,ones,odds,ih]
    by_cases h : iter k n % 2 = 0 <;> simp [h]

theorem orbit_trace_accepted (n k : Nat) (hn : 32≤n)
    (hf : ∀ i, i<8*k → 32≤iter i n) (hh : n≤iter (8*k) n) :
    trace n (8*k) ∈ words (8*k) ∧ 5*k≤ones (trace n (8*k)) := by
  exact ⟨trace_mem _ _,by rw [trace_ones]; exact orbit_odd_barrier n k hn hf hh⟩

theorem shell_scaled_bound (m k C : Nat) (hk : 8*k≤m)
    (hc : C≤2^(m-8*k)*acceptedCount k) :
    84375^k*C≤2^m*65536^k := by
  have h := finite_census k
  calc
    84375^k*C ≤ 84375^k*(2^(m-8*k)*acceptedCount k) := Nat.mul_le_mul_left _ hc
    _ = 2^(m-8*k)*(84375^k*acceptedCount k) := by ac_rfl
    _ ≤ 2^(m-8*k)*8^(8*k) := Nat.mul_le_mul_left _ h
    _ = 2^m*65536^k := by
      have he : m = (m-8*k)+8*k := by omega
      have he' : 2^m=2^(m-8*k)*2^(8*k) := by rw [←Nat.pow_add,←he]
      rw [he',Nat.mul_assoc,Nat.pow_mul 8 8 k,Nat.pow_mul 2 8 k,←Nat.mul_pow]

#print axioms trace_mem
#print axioms trace_ones
#print axioms orbit_trace_accepted
#print axioms shell_scaled_bound
#print axioms odds_le
#print axioms amp32
#print axioms arithmetic_barrier
#print axioms orbit_odd_barrier
#print axioms counts_length
#print axioms mass_powers
#print axioms total_append
#print axioms total_prefix
#print axioms total_words
#print axioms count_mass
#print axioms words_member_length
#print axioms accepted_mass
#print axioms finite_census
#print axioms last_exit_geometry
end CIRAC08G
