import Lean
namespace YMW5.S54

theorem scaled_filter_energy (n x g scale : Nat)
    (hg : g ≤ scale) (hxg : n * x * g ≤ scale) :
    n * x * g * g ≤ scale * scale :=
  Nat.mul_le_mul hxg hg

theorem band_budget (total inside outside target tail : Nat)
    (h : total = inside + outside) (ht : target ≤ total)
    (ho : outside ≤ tail) : target - tail ≤ inside := by omega

def zeroTransferSum (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | _ + 1 => 1

theorem resampling_numerator (n : Nat) :
    zeroTransferSum (n+1) = 1 := by rfl

#print axioms scaled_filter_energy
#print axioms band_budget
#print axioms resampling_numerator
end YMW5.S54
