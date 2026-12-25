import Std

namespace GFG.S7LMAHIJ

/-- Exact common-denominator centered step. -/
theorem centered_step (m a c x y q u : Int)
    (h : m*y = a*x+c) :
    m*(q*y+u) = a*(q*x+u)+(q*c+(m-a)*u) := by
  calc
    m*(q*y+u) = q*(m*y)+m*u := by rw [Int.mul_add]; ac_rfl
    _ = q*(a*x+c)+m*u := by rw [h]
    _ = a*(q*x+u)+(q*c+(m-a)*u) := by
      simp only [Int.mul_add, Int.sub_mul]
      have he : q*(a*x) = a*(q*x) := by ac_rfl
      rw [he]
      omega

/-- Residue-dependent rational shift after clearing a common denominator. -/
theorem graph_centered_step (m a c x y q u v : Int)
    (h : m*y = a*x+c) :
    m*(q*y+v) = a*(q*x+u)+(q*c+m*v-a*u) := by
  calc
    m*(q*y+v) = q*(m*y)+m*v := by rw [Int.mul_add]; ac_rfl
    _ = q*(a*x+c)+m*v := by rw [h]
    _ = a*(q*x+u)+(q*c+m*v-a*u) := by
      simp only [Int.mul_add]
      have he : q*(a*x)=a*(q*x) := by ac_rfl
      rw [he]
      omega

/-- A homogeneous block with a reduced denominator has an exact divisibility witness.
    The Bezout identity is the explicit coprimality certificate. -/
theorem reduced_block_divisibility (A D x y u v : Int)
    (h : D*y=A*x) (bez : u*A+v*D=1) : D ∣ x := by
  refine ⟨u*y+v*x, ?_⟩
  calc
    x = (u*A+v*D)*x := by rw [bez, Int.one_mul]
    _ = u*(A*x)+v*(D*x) := by rw [Int.add_mul]; ac_rfl
    _ = u*(D*y)+v*(D*x) := by rw [← h]
    _ = D*(u*y+v*x) := by rw [Int.mul_add]; ac_rfl

/-- Any positive integer multiple dominates its divisor. -/
theorem divisor_le_positive (Q y : Nat) (hy : 0<y) (hd : Q ∣ y) :
    Q≤y := by
  obtain ⟨k,hk⟩ := hd
  have hkpos : 1≤k := by
    by_cases hz : k=0
    · simp [hz] at hk
      omega
    · omega
  calc
    Q = Q*1 := by simp
    _ ≤ Q*k := Nat.mul_le_mul_left Q hkpos
    _ = y := hk.symm

/-- A fixed positive centered integer cannot satisfy unbounded divisibility. -/
theorem unbounded_divisibility_excluded (y : Nat) (hy : 0<y)
    (h : ∀ B : Nat, ∃ Q : Nat, B<Q ∧ Q∣y) : False := by
  obtain ⟨Q,hlt,hd⟩ := h y
  have hle := divisor_le_positive Q y hy hd
  omega

/-- If every eventually homogeneous tail forces unbounded divisibility of
    its fixed positive centered state, defects occur arbitrarily late. -/
theorem recurring_defects (y : Nat → Nat) (defect : Nat → Prop)
    (hy : ∀ i, 0<y i)
    (h : ∀ i, (∀ j, i≤j → ¬ defect j) →
      ∀ B : Nat, ∃ Q : Nat, B<Q ∧ Q∣y i) :
    ∀ i, ∃ j, i≤j ∧ defect j := by
  classical
  intro i
  by_cases he : ∃ j, i≤j ∧ defect j
  · exact he
  · have ht : ∀ j, i≤j → ¬ defect j := by
      intro j hj hd
      exact he ⟨j,hj,hd⟩
    exact False.elim (unbounded_divisibility_excluded (y i) (hy i) (h i ht))

/-- Count strict rises in a natural-valued envelope. -/
def riseCount (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => riseCount f n + (if f n < f (n+1) then 1 else 0)

/-- One-sided increment bound implies a finite count bound after telescoping. -/
theorem envelope_rise_bound (f : Nat → Nat) (M : Nat)
    (h : ∀ i, f (i+1)≤f i+M) :
    ∀ n, f n≤f 0+M*riseCount f n := by
  intro n
  induction n with
  | zero => simp [riseCount]
  | succ n ih =>
    by_cases hr : f n < f (n+1)
    · have ht := h n
      simp only [riseCount, hr, if_true, Nat.mul_add, Nat.mul_one]
      omega
    · have ht : f (n+1)≤f n := by omega
      simp only [riseCount, hr, if_false, Nat.add_zero]
      omega

/-- Linear lower growth of a monotone envelope forces linearly many rises.
    This is the exact counting component of the real tilted-record theorem. -/
theorem positive_record_count (f : Nat → Nat) (M d C : Nat)
    (h : ∀ i, f (i+1)≤f i+M)
    (hl : ∀ n, d*n≤f n+C) :
    ∀ n, d*n≤f 0+C+M*riseCount f n := by
  intro n
  have h1 := hl n
  have h2 := envelope_rise_bound f M h n
  omega

/-- Tail sums under a per-step upper bound; reusable finite Cesaro budget. -/
theorem tail_sum_budget (S : Nat → Nat) (N C e : Nat)
    (h0 : S N≤C) (h : ∀ i, N≤i → S (i+1)≤S i+e) :
    ∀ k, S (N+k)≤C+e*k := by
  intro k
  induction k with
  | zero => simpa using h0
  | succ k ih =>
    have hh := h (N+k) (by omega)
    rw [Nat.mul_succ]
    have eq : N+(k+1)=(N+k)+1 := by omega
    rw [eq]
    omega

#print axioms centered_step
#print axioms graph_centered_step
#print axioms reduced_block_divisibility
#print axioms divisor_le_positive
#print axioms unbounded_divisibility_excluded
#print axioms recurring_defects
#print axioms envelope_rise_bound
#print axioms positive_record_count
#print axioms tail_sum_budget
end GFG.S7LMAHIJ
