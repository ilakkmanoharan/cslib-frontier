import Std

namespace CIRAC

def OddStep (a n m : Nat) : Prop :=
  0 < a ∧ n % 2 = 1 ∧ m % 2 = 1 ∧ 2^a * m = 3*n+1

inductive Run : List Nat → Nat → Nat → Prop where
  | nil (n) : Run [] n n
  | cons {a l n m y} : OddStep a n m → Run l m y → Run (a::l) n y

def halvings : List Nat → Nat
  | [] => 0
  | a::l => a + halvings l

def numerator : List Nat → Nat
  | [] => 0
  | a::l => 3^l.length + 2^a * numerator l

/-- Exact affine identity for actual odd steps (CIRAC-05A). -/
theorem affine {l x y} (r : Run l x y) :
    2^(halvings l) * y = 3^l.length * x + numerator l := by
  induction r with
  | nil n => simp [halvings,numerator]
  | @cons a l n m y hs r ih =>
    simp only [halvings,numerator,List.length_cons,Nat.pow_add,Nat.pow_succ]
    calc
      2^a * 2^(halvings l) * y = 2^a * (2^(halvings l) * y) := Nat.mul_assoc .. 
      _ = 2^a * (3^l.length*m + numerator l) := by rw [ih]
      _ = 3^l.length * (2^a*m) + 2^a*numerator l := by rw [Nat.mul_add]; congr 1; ac_rfl
      _ = 3^l.length * (3*n+1) + 2^a*numerator l := by rw [hs.2.2.2]
      _ = 3^l.length*3*n + (3^l.length + 2^a*numerator l) := by
        rw [Nat.mul_add, Nat.mul_one, Nat.mul_assoc, Nat.add_assoc]

theorem numerator_pos (a : Nat) (l : List Nat) :
    0 < numerator (a::l) := by
  simp only [numerator]
  have h : 0 < (3:Nat)^l.length := Nat.pow_pos (by decide)
  omega

/-- Every nonempty positive cycle has positive denominator. -/
theorem cycle_denominator_pos {a l x} (r : Run (a::l) x x) :
    3^(a::l).length < 2^(halvings (a::l)) := by
  have h := affine r
  have hp := numerator_pos a l
  apply Nat.lt_of_not_ge
  intro hle
  have hm := Nat.mul_le_mul_right x hle
  omega

/-- Integer divisibility is necessary for any exact cycle. -/
theorem cycle_factor {a l x} (r : Run (a::l) x x) :
    (2^(halvings (a::l)) - 3^(a::l).length)*x = numerator (a::l) := by
  have h := affine r
  rw [Nat.sub_mul]
  omega

theorem cycle_divisibility {a l x} (r : Run (a::l) x x) :
    (2^(halvings (a::l)) - 3^(a::l).length) ∣ numerator (a::l) :=
  ⟨x, (cycle_factor r).symm⟩

/-- A single odd-step fixed point has n = 1. -/
theorem fixed_point {a n : Nat} (h : OddStep a n n) : n = 1 := by
  have he := h.2.2.2
  have hdiv : n ∣ 1 := by
    have hh : n ∣ 2^a*n := ⟨2^a, Nat.mul_comm ..⟩
    have h3 : n ∣ 3*n := ⟨3, Nat.mul_comm ..⟩
    rw [he] at hh
    have hdiff := Nat.dvd_sub hh h3
    have heq : 3*n+1-3*n=1 := by omega
    rw [heq] at hdiff
    exact hdiff
  exact Nat.dvd_one.mp hdiv

/-- Real-orbit obstruction: all-one valuations force a growing modulus.
    Exact statement on integer trajectories; no use of a real surrogate. -/
theorem all_one_modulus (n k : Nat) (x : Nat → Nat) (h0 : x 0=n)
    (h : ∀ j, j < k → 2*x (j+1)=3*x j+1) :
    2^k*(x k+1)=3^k*(n+1) := by
  induction k with
  | zero => simp [h0]
  | succ k ih =>
    have h' : ∀ j, j < k → 2*x (j+1)=3*x j+1 := fun j hj => h j (by omega)
    have hi := ih h'
    have hs : 2*(x (k+1)+1)=3*(x k+1) := by
      have ht := h k (by omega)
      omega
    rw [Nat.pow_succ, Nat.pow_succ, Nat.mul_assoc, hs]
    calc
      2^k * (3 * (x k + 1)) = 3 * (2^k * (x k + 1)) := by ac_rfl
      _ = 3 * (3^k * (n+1)) := by rw [hi]
      _ = 3^k * 3 * (n+1) := by ac_rfl

/-- An arbitrary deterministic iteration repeats forever after a repeat. -/
theorem repeat_propagates (f : Nat → Nat) (x : Nat → Nat)
    (h : ∀ j, x (j+1)=f (x j)) (i j : Nat) (he : x i=x j) :
    ∀ k, x (i+k)=x (j+k) := by
  intro k
  induction k with
  | zero => simpa using he
  | succ k ih =>
    rw [Nat.add_succ,Nat.add_succ,h,h,ih]

theorem three_pow_odd (q : Nat) : 3^q % 2 = 1 := by
  induction q with
  | zero => decide
  | succ q ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

/-- Arithmetic core of irrationality of log_2(3). -/
theorem powers_distinct (p q : Nat) (hp : 0 < p) : 2^p ≠ 3^q := by
  intro he
  have hmod := congrArg (fun n : Nat => n % 2) he
  change 2^p % 2 = 3^q % 2 at hmod
  rw [three_pow_odd] at hmod
  obtain ⟨k,hk⟩ : ∃ k, p=k+1 := ⟨p-1, by omega⟩
  rw [hk,Nat.pow_succ,Nat.mul_mod] at hmod
  simp at hmod

#print axioms three_pow_odd
#print axioms powers_distinct
#print axioms affine
#print axioms numerator_pos
#print axioms cycle_denominator_pos
#print axioms cycle_factor
#print axioms cycle_divisibility
#print axioms fixed_point
#print axioms all_one_modulus
#print axioms repeat_propagates
end CIRAC
