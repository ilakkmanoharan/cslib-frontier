import Std

namespace FDALiftWeight

def liftedEndpoint (A x b : Nat) : Nat :=
  if x % 2 = b then x else x + A

/-- Lifting a canonical endpoint by its odd numerator selects either parity,
    while keeping the pre-step endpoint in [1,2A]. -/
theorem canonical_lift_interval (A x b : Nat)
    (ha : A%2=1) (hx : 0<x) (hxa : x≤A) (hb : b≤1) :
    0 < liftedEndpoint A x b ∧ liftedEndpoint A x b ≤ 2*A ∧
    liftedEndpoint A x b % 2=b := by
  unfold liftedEndpoint
  split <;> omega

theorem canonical_even_bound (A y : Nat)
    (hy : 0<y) (hya : y≤2*A) (he : y%2=0) :
    0<y/2 ∧ y/2≤A := by omega

theorem canonical_odd_bound (A y : Nat)
    (hy : 0<y) (hya : y≤2*A) (ho : y%2=1) :
    0<(3*y+1)/2 ∧ (3*y+1)/2≤3*A := by omega

/-- Both actual parity choices preserve the endpoint interval invariant. -/
theorem canonical_step_bound (A x b : Nat)
    (ha : A%2=1) (hx : 0<x) (hxa : x≤A) (hb : b≤1) :
    let y := liftedEndpoint A x b
    if b=0 then 0<y/2 ∧ y/2≤A
    else 0<(3*y+1)/2 ∧ (3*y+1)/2≤3*A := by
  obtain ⟨hl,hu,hp⟩ := canonical_lift_interval A x b ha hx hxa hb
  dsimp
  split
  · apply canonical_even_bound A _ hl hu
    omega
  · apply canonical_odd_bound A _ hl hu
    omega

/-- Congruent positive canonical endpoints for the same odd count coincide. -/
theorem canonical_residue_unique (A x y : Nat)
    (hx : 0<x) (hy : 0<y) (hxa : x≤A) (hya : y≤A)
    (he : x%A=y%A) : x=y := by
  by_cases hxl : x<A
  · by_cases hyl : y<A
    · rwa [Nat.mod_eq_of_lt hxl,Nat.mod_eq_of_lt hyl] at he
    · have hyA : y=A := by omega
      rw [hyA,Nat.mod_self,Nat.mod_eq_of_lt hxl] at he
      omega
  · have hxA : x=A := by omega
    by_cases hyl : y<A
    · rw [hxA,Nat.mod_self,Nat.mod_eq_of_lt hyl] at he
      omega
    · omega

theorem canonical_quotient (B x y : Nat)
    (hx : 0<x) (hy : 0<y)
    (h : (x-1)%B = y-1) :
    x=y+B*((x-1)/B) := by
  have ht := Nat.mod_add_div (x-1) B
  rw [h] at ht
  omega

/-- Exact endpoint alignment for a full dyadic cylinder, assuming A=B*c. -/
theorem cylinder_join (A B x y c d q : Nat)
    (hA : A=B*c) (hxy : x=y+B*d) :
    x+A*q=y+B*(d+c*q) := by
  calc
    x+A*q=(y+B*d)+(B*c)*q := by rw [hxy,hA]
    _=y+B*(d+c*q) := by rw [Nat.mul_add,Nat.mul_assoc,Nat.add_assoc]

/-- A list of exponents is an additive binary-power representation.
    Repetitions are allowed; carrying can only reduce its number of terms. -/
def value : List Nat → Nat
  | [] => 0
  | a::as => 2^a+value as

def shift (k : Nat) : List Nat → List Nat
  | [] => []
  | a::as => (k+a)::shift k as

def product : List Nat → List Nat → List Nat
  | [], _ => []
  | a::as, bs => shift a bs ++ product as bs

theorem value_append (xs ys : List Nat) :
    value (xs++ys)=value xs+value ys := by
  induction xs with
  | nil => simp [value]
  | cons a xs ih => simp [value,ih,Nat.add_assoc]

theorem value_shift (k : Nat) (xs : List Nat) :
    value (shift k xs)=2^k*value xs := by
  induction xs with
  | nil => simp [shift,value]
  | cons a xs ih =>
    simp only [shift,value,ih]
    rw [Nat.pow_add,Nat.mul_add]

theorem length_shift (k : Nat) (xs : List Nat) :
    (shift k xs).length=xs.length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [shift,ih]

theorem value_product (xs ys : List Nat) :
    value (product xs ys)=value xs*value ys := by
  induction xs with
  | nil => simp [product,value]
  | cons a xs ih =>
    simp only [product,value_append,value_shift,ih,value]
    rw [Nat.add_mul]

theorem length_product (xs ys : List Nat) :
    (product xs ys).length=xs.length*ys.length := by
  induction xs with
  | nil => simp [product]
  | cons a xs ih =>
    simp only [product,List.length_append,length_shift,ih,List.length_cons]
    rw [Nat.add_mul,Nat.one_mul]
    omega

/-- The mixed-odd-count splice has an explicit binary-power witness for the
    replacement seed's shifted integer, at the asserted term budget. -/
theorem replacement_weight_witness (r d c q : List Nat) (s K : Nat)
    (hb : r.length+d.length+c.length*q.length<K) :
    ∃ z : List Nat,
      value z=value r+2^s*(value d+value c*value q) ∧ z.length<K := by
  refine ⟨r++shift s (d++product c q),?_,?_⟩
  · rw [value_append,value_shift,value_append,value_product]
  · rw [List.length_append,length_shift,List.length_append,length_product]
    omega

/-- Exact instance with a smaller odd count: 3039+4096q joins
    2279+3072q at 4696+6561q, using 12 and 10 steps respectively. -/
theorem mixed_example_alignment (q : Nat) :
    4870+6561*q = 496+2187*(2+3*q) := by omega

def step (n : Nat) : Nat := if n%2=0 then n/2 else (3*n+1)/2

def iterate (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => iterate (step n) k

theorem mixed_example_orbits :
    iterate 3039 12=4870 ∧ iterate 2279 10=4870 ∧
    iterate 231 10=496 := by decide

def oddCount (n : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => n%2 + oddCount (step n) k

theorem step_shift (x d : Nat) :
    step (x+2*d)=step x+(if x%2=0 then d else 3*d) := by
  by_cases h : x%2=0
  · have hp : (x+2*d)%2=0 := by omega
    simp only [step,h,hp,ite_true]
    omega
  · have hp : (x+2*d)%2≠0 := by omega
    simp only [step,h,hp,ite_false]
    omega

/-- Exact arbitrary-horizon shift: low k bits determine the k-step odd count,
    and discarded high bits shift the endpoint by the odd numerator. -/
theorem prefix_shift (k x q : Nat) :
    iterate (x+2^k*q) k=iterate x k+3^(oddCount x k)*q ∧
    oddCount (x+2^k*q) k=oddCount x k := by
  induction k generalizing x q with
  | zero => simp [iterate,oddCount]
  | succ k ih =>
    let c := if x%2=0 then 1 else 3
    have hpow : 2^(k+1)*q=2*(2^k*q) := by
      rw [Nat.pow_succ]
      ac_rfl
    have hp : (x+2^(k+1)*q)%2=x%2 := by rw [hpow]; omega
    have hs : step (x+2^(k+1)*q)=step x+2^k*(c*q) := by
      rw [hpow,step_shift]
      by_cases h : x%2=0
      · simp [h,c]
      · simp only [h,c,ite_false]
        ac_rfl
    have hc : 3^(x%2)=c := by
      by_cases h : x%2=0
      · simp [h,c]
      · have hx : x%2=1 := by omega
        simp [hx,c]
    obtain ⟨he,ho⟩ := ih (step x) (c*q)
    simp only [iterate,oddCount,hs,hp]
    rw [he,ho]
    constructor
    · rw [Nat.pow_add,hc]
      ac_rfl
    · rfl

/-- If a competing prefix's gain is at least the endpoint/start ratio,
    its positive additive correction forces a strictly smaller seed. -/
theorem endpoint_gain_smaller (A D C x n m : Nat)
    (hC : 0<C) (he : D*x=A*m+C) (hg : D*x≤A*n) :
    m<n := by
  by_cases h : m<n
  · exact h
  · have hnm : n≤m := by omega
    have hm := Nat.mul_le_mul_left A hnm
    omega

/-- For the all-odd inverse seed m=P*q-1, P=2^d with d≥1, the
    low and high blocks of m-1 separate exactly. -/
theorem inverse_weight_split (P q m : Nat)
    (hP : 2≤P) (hq : 0<q) (hm : m+1=P*q) :
    m-1=P*(q-1)+(P-2) := by
  have hq' : q=q-1+1 := by omega
  have ht : P*q=P*(q-1)+P := by
    calc
      P*q=P*(q-1+1) := congrArg (fun z => P*z) hq'
      _=P*(q-1)+P := by rw [Nat.mul_add,Nat.mul_one]
  omega

#print axioms step_shift
#print axioms prefix_shift
#print axioms endpoint_gain_smaller
#print axioms inverse_weight_split
#print axioms mixed_example_orbits
#print axioms canonical_lift_interval
#print axioms canonical_even_bound
#print axioms canonical_odd_bound
#print axioms canonical_step_bound
#print axioms canonical_residue_unique
#print axioms canonical_quotient
#print axioms cylinder_join
#print axioms value_append
#print axioms value_shift
#print axioms length_shift
#print axioms value_product
#print axioms length_product
#print axioms replacement_weight_witness
#print axioms mixed_example_alignment
end FDALiftWeight
