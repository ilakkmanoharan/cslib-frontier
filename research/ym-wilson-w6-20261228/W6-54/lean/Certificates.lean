import Lean
namespace W654
theorem high_energy_budget (L n E : Nat) (h : L*n ≤ E) (hE : E < L) : n = 0 := by
  by_cases hn : n = 0
  · exact hn
  · have hn' : 1 ≤ n := by omega
    have hh := Nat.mul_le_mul (Nat.le_refl L) hn'
    simp at hh
    omega
theorem low_mass_budget (total high low cap : Nat) (h : total = high + low)
    (hc : high ≤ cap) : total ≤ cap + low := by omega
theorem probe_remainder (c low high : Nat) (h : c ≤ low+high) (hh : 2*high ≤ c) :
    c ≤ 2*low := by omega
#print axioms high_energy_budget
#print axioms low_mass_budget
#print axioms probe_remainder
end W654
