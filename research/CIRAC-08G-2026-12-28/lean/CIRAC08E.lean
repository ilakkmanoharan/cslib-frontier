import CIRAC08D
namespace CIRAC08E
open ARE6 CIRAC08D

/-- After an odd step, no multiple of three is visited again. -/
theorem odd_step_not_three {n : Nat} (h : n % 2 = 1) : S n % 3 ≠ 0 := by
  have hs := step_odd n h
  omega

theorem preserve_not_three {n : Nat} (h : n % 3 ≠ 0) : S n % 3 ≠ 0 := by
  by_cases he : n % 2 = 0
  · have hs := step_even n he
    omega
  · exact odd_step_not_three (by omega)

theorem iter_not_three {n : Nat} (h : n % 3 ≠ 0) (k : Nat) : iter k n % 3 ≠ 0 := by
  induction k generalizing n with
  | zero => exact h
  | succ k ih => exact ih (preserve_not_three h)

/-- A path of r+1 shortcut steps with all strictly intermediate states even. -/
def EvenTail (x r z : Nat) : Prop :=
  iter (r+1) x = z ∧ ∀ j, 0 < j → j ≤ r → iter j x % 2 = 0

theorem tail_one (n : Nat) : EvenTail n 0 (S n) := by
  constructor
  · rfl
  · intro j hj hj'; omega

theorem grow_odd_step {n : Nat} (h : n % 2 = 1) :
    S (4*n+1) = 4*S n := by
  have hx := step_odd (4*n+1) (by omega)
  have hn := step_odd n h
  omega

theorem grow_second {n : Nat} (h : n % 2 = 1) :
    iter 2 (4*n+1) = 2*S n := by
  change S (S (4*n+1)) = _
  rw [grow_odd_step h]
  have hs := step_even (4*S n) (by omega)
  omega

theorem grow_third {n : Nat} (h : n % 2 = 1) :
    iter 3 (4*n+1) = S n := by
  change iter 1 (S (S (4*n+1))) = S n
  change S (iter 2 (4*n+1)) = _
  rw [grow_second h]
  have hs := step_even (2*S n) (by omega)
  omega

theorem grow_iter {n k : Nat} (h : n % 2 = 1) (hk : 1 ≤ k) :
    iter (k+2) (4*n+1) = iter k n := by
  have he : k+2=3+(k-1) := by omega
  have hs : k=1+(k-1) := by omega
  rw [he,iter_add,grow_third h]
  have ht : iter k n=iter (k-1) (S n) := by
    calc
      iter k n = iter (1+(k-1)) n := congrArg (fun a => iter a n) hs
      _ = _ := by rw [iter_add]; rfl
  exact ht.symm

theorem tail_grow {n r z : Nat} (h : n % 2 = 1) (ht : EvenTail n r z) :
    EvenTail (4*n+1) (r+2) z := by
  rcases ht with ⟨he,ha⟩
  constructor
  · have heq : r+2+1=r+1+2 := by omega
    rw [heq,grow_iter h (by omega),he]
  · intro j hj hjr
    by_cases h1 : j=1
    · subst j
      change S (4*n+1)%2=0
      rw [grow_odd_step h]; omega
    by_cases h2 : j=2
    · subst j
      rw [grow_second h]; omega
    have heq : j=j-2+2 := by omega
    rw [heq,grow_iter h (by omega)]
    exact ha (j-2) (by omega) (by omega)

/-- The 27 residues per modulus 96 that contain minimal allowed lane members. -/
def Lane (x : Nat) : Prop :=
  (x%2=1 ∧ x%3≠0 ∧ x%8≠5) ∨
  (x%96=13 ∨ x%96=37 ∨ x%96=61)

theorem lane_direct {x : Nat} (ho : x%2=1) (h3 : x%3≠0) (h8 : x%8≠5) : Lane x :=
  Or.inl ⟨ho,h3,h8⟩

theorem lane_after_three {z : Nat} (ho : z%2=1) (h3 : z%3=0) (h8 : z%8≠5) :
    Lane (4*z+1) := by
  right
  omega

/-- Each allowed odd state reaches the same post-odd endpoint as a smaller
    allowed representative in the 27-lane periodic set. -/
theorem lane_projection (x : Nat) (ho : x%2=1) (h3 : x%3≠0) :
    ∃ u r, 0<u ∧ u≤x ∧ Lane u ∧ EvenTail x r (S u) := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases h8 : x%8=5
    · let z := (x-1)/4
      have hx : x=4*z+1 := by dsimp [z]; omega
      have hz : z%2=1 := by omega
      have hzx : z<x := by omega
      by_cases hz3 : z%3=0
      · by_cases hz8 : z%8=5
        · let y := (z-1)/4
          have hzy : z=4*y+1 := by dsimp [y]; omega
          have hy : y%2=1 := by omega
          have hy3 : y%3≠0 := by omega
          obtain ⟨u,r,hu,huy,hl,ht⟩ := ih y (by omega) hy hy3
          have hzTail := tail_grow hy ht
          rw [← hzy] at hzTail
          have hxTail := tail_grow hz hzTail
          rw [← hx] at hxTail
          exact ⟨u,r+2+2,hu,by omega,hl,hxTail⟩
        · exact ⟨x,0,by omega,by omega,hx ▸ lane_after_three hz hz3 hz8,tail_one x⟩
      · obtain ⟨u,r,hu,huz,hl,ht⟩ := ih z hzx hz hz3
        have hxTail := tail_grow hz ht
        rw [← hx] at hxTail
        exact ⟨u,r+2,hu,by omega,hl,hxTail⟩
    · exact ⟨x,0,by omega,by omega,lane_direct ho h3 h8,tail_one x⟩

/-- Two distinct odd visits along an injective orbit cannot use a common
    endpoint if both paths have exclusively even intermediate visits. -/
theorem separate_odd_tails (n i j r s z : Nat)
    (hinj : ∀ a b, iter a n = iter b n → a=b)
    (hij : i<j) (hj : iter j n%2=1)
    (hiTail : EvenTail (iter i n) r z) (hjTail : EvenTail (iter j n) s z) : False := by
  have h1 : iter (i+(r+1)) n=z := by rw [iter_add,hiTail.1]
  have h2 : iter (j+(s+1)) n=z := by rw [iter_add,hjTail.1]
  have he := hinj _ _ (h1.trans h2.symm)
  have hdiff : j-i≤r := by omega
  have hpos : 0<j-i := by omega
  have heven := hiTail.2 (j-i) hpos hdiff
  have hstep : iter (j-i) (iter i n)=iter j n := by
    rw [←iter_add]; congr 1; omega
  rw [hstep,hj] at heven
  omega

theorem distinct_projected_representatives (n i j r s u : Nat)
    (hinj : ∀ a b, iter a n = iter b n → a=b)
    (hij : i<j) (hj : iter j n%2=1)
    (hiTail : EvenTail (iter i n) r (S u)) (hjTail : EvenTail (iter j n) s (S u)) : False :=
  separate_odd_tails n i j r s (S u) hinj hij hj hiTail hjTail

def laneResidues : List Nat := [1,7,11,13,17,19,23,25,31,35,37,41,43,47,49,55,59,61,65,67,71,73,79,83,89,91,95]

theorem laneResidues_length : laneResidues.length=27 := by decide

theorem lane_periodic (n : Nat) : Lane n ↔ Lane (n%96) := by
  unfold Lane
  omega

theorem laneResidues_exact : ∀ r : Fin 96, Lane r.val ↔ r.val ∈ laneResidues := by
  unfold Lane laneResidues
  decide

theorem lane_list (n : Nat) : Lane n ↔ n%96 ∈ laneResidues := by
  rw [lane_periodic]
  exact laneResidues_exact ⟨n%96,Nat.mod_lt _ (by decide)⟩

#print axioms odd_step_not_three
#print axioms preserve_not_three
#print axioms iter_not_three
#print axioms tail_one
#print axioms grow_odd_step
#print axioms grow_second
#print axioms grow_third
#print axioms grow_iter
#print axioms tail_grow
#print axioms lane_direct
#print axioms lane_after_three
#print axioms lane_projection
#print axioms separate_odd_tails
#print axioms distinct_projected_representatives
#print axioms laneResidues_length
#print axioms lane_periodic
#print axioms laneResidues_exact
#print axioms lane_list
end CIRAC08E
