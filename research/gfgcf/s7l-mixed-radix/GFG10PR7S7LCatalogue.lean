import Std

namespace GFG.S7L.Catalogue

-- Pure finite arithmetic tests. These are premise checks, not a proof
-- that the symbolic recurrence or a catalogue map converges.
def primeCheck (p : Nat) : Bool :=
  decide (2 ≤ p) && (List.range p).all (fun k => decide (k < 2) || p % k != 0)

def modulusCheck (m p e : Nat) : Bool :=
  primeCheck p && decide (0 < e) && m % (p^e) == 0 && m % (p^(e+1)) != 0

-- Distinct branch numerators suffice for a unit map's positive deficit.
def unitCheck (m p e : Nat) (a : List Nat) : Bool :=
  modulusCheck m p e && a.all (fun x => x % p != 0)

-- Every admissible edge must have at least one positive prime deficit;
-- no numerator may have valuation larger than e.
def graphCheck (m p e : Nat) (a b : List Nat) : Bool :=
  modulusCheck m p e && a.length == m && b.length == m &&
  a.all (fun x => x % (p^(e+1)) != 0) &&
  (List.range m).all (fun r =>
    (List.range m).all (fun s =>
      let g := Nat.gcd (a[r]!) m
      s % g != (b[r]!) % g ||
      (a[r]!) % (p^e) != 0 || (a[s]!) % (p^e) != 0))

set_option maxRecDepth 4000
set_option maxHeartbeats 2000000

theorem map_00 : graphCheck 2 2 1 [1, 6] [0, 4] = true := by decide
#print axioms map_00
theorem map_01 : unitCheck 3 3 1 [1, 4] = true := by decide
#print axioms map_01
theorem map_02 : unitCheck 3 3 1 [1, 4] = true := by decide
#print axioms map_02
theorem map_03 : unitCheck 4 2 2 [1, 5, 7] = true := by decide
#print axioms map_03
theorem map_04 : unitCheck 4 2 2 [1, 5] = true := by decide
#print axioms map_04
theorem map_05 : unitCheck 5 5 1 [1, 7, 8, 9] = true := by decide
#print axioms map_05
theorem map_06 : unitCheck 7 7 1 [1, 2, 5, 8, 11] = true := by decide
#print axioms map_06
theorem map_07 : unitCheck 8 2 3 [1, 3, 5, 9, 11] = true := by decide
#print axioms map_07
theorem map_08 : unitCheck 9 3 2 [1, 2, 7, 10, 11, 16, 17] = true := by decide
#print axioms map_08
theorem map_09 : graphCheck 6 3 1 [1, 4, 7, 2, 3, 7] [0, 16, 5, 8, 3, 10] = true := by decide
#print axioms map_09
theorem map_10 : unitCheck 7 7 1 [1, 2, 5, 10, 13] = true := by decide
#print axioms map_10
theorem map_11 : graphCheck 20 5 1 [1, 9, 31, 13, 32, 39, 6, 13, 7, 23, 1, 6, 16, 7, 39, 15, 3, 8, 7, 15] [0, 18, 14, 8, 26, 33, 54, 53, 43, 10, 52, 13, 6, 58, 8, 46, 48, 37, 25, 21] = true := by decide
#print axioms map_11
theorem map_12 : graphCheck 3 3 1 [1, 4, 3] [0, 6, 3] = true := by decide
#print axioms map_12
theorem map_13 : graphCheck 4 2 2 [1, 5, 4, 4] [0, 3, 4, 4] = true := by decide
#print axioms map_13
theorem map_14 : unitCheck 5 5 1 [1, 3, 9] = true := by decide
#print axioms map_14
theorem map_15 : graphCheck 6 3 1 [1, 4, 2, 11, 1, 6] [0, 8, 9, 4, 6, 1] = true := by decide
#print axioms map_15
theorem map_16 : graphCheck 8 2 3 [1, 2, 1, 8, 1, 4, 3, 15] [0, 4, 15, 2, 3, 10, 2, 3] = true := by decide
#print axioms map_16
theorem map_17 : graphCheck 10 5 1 [1, 13, 10, 8, 4, 1, 6, 4, 8, 1] [0, 17, 16, 1, 20, 9, 17, 12, 11, 14] = true := by decide
#print axioms map_17
theorem map_18 : graphCheck 12 3 1 [1, 1, 8, 12, 17, 5, 4, 3, 10, 5, 1, 5] [0, 9, 1, 1, 8, 16, 3, 5, 17, 8, 3, 1] = true := by decide
#print axioms map_18
theorem map_19 : graphCheck 20 5 1 [1, 8, 14, 10, 23, 1, 9, 3, 13, 6, 1, 12, 20, 15, 9, 13, 5, 5, 6, 17] [0, 16, 33, 11, 36, 14, 7, 39, 26, 14, 17, 32, 4, 9, 31, 38, 35, 14, 23, 15] = true := by decide
#print axioms map_19
theorem map_20 : graphCheck 11 11 1 [1, 11, 5, 12, 7, 1, 2, 3, 9, 4, 11] [0, 22, 17, 15, 17, 3, 7, 20, 1, 14, 8] = true := by decide
#print axioms map_20
theorem map_21 : unitCheck 13 13 1 [1, 2, 5, 6, 7, 8, 16] = true := by decide
#print axioms map_21
theorem map_22 : graphCheck 15 5 1 [1, 4, 5, 5, 14, 3, 11, 29, 5, 12, 3, 3, 11, 6, 7] [0, 11, 11, 25, 2, 19, 12, 19, 9, 1, 12, 17, 13, 7, 26] = true := by decide
#print axioms map_22
theorem map_23 : graphCheck 16 2 4 [1, 5, 6, 2, 10, 5, 3, 23, 3, 7, 3, 16, 1, 2, 13, 10] [0, 19, 10, 18, 21, 3, 21, 6, 4, 29, 16, 1, 28, 1, 5, 7] = true := by decide
#print axioms map_23
theorem map_24 : unitCheck 5 5 1 [1, 2, 3, 4, 7] = true := by decide
#print axioms map_24
theorem map_25 : unitCheck 9 3 2 [1, 2, 4, 5, 7, 8, 11] = true := by decide
#print axioms map_25
theorem map_26 : unitCheck 3 3 1 [1, 4] = true := by decide
#print axioms map_26
theorem map_27 : unitCheck 17 17 1 [1, 2, 3, 4, 5, 7, 8, 12, 14, 15, 21] = true := by decide
#print axioms map_27
theorem map_28 : unitCheck 19 19 1 [1, 2, 3, 4, 5, 8, 9, 13, 16, 22] = true := by decide
#print axioms map_28
theorem map_29 : unitCheck 23 23 1 [1, 2, 4, 7, 8, 10, 12, 14, 15, 18, 21, 26] = true := by decide
#print axioms map_29
theorem map_30 : graphCheck 8 2 3 [1, 9, 8, 8, 8, 8, 8, 8] [0, 3, 8, 8, 8, 8, 8, 8] = true := by decide
#print axioms map_30
theorem map_31 : unitCheck 9 3 2 [1, 10] = true := by decide
#print axioms map_31
theorem map_32 : unitCheck 3 3 1 [1, 4] = true := by decide
#print axioms map_32
theorem map_33 : unitCheck 4 2 2 [1, 5] = true := by decide
#print axioms map_33
theorem map_34 : unitCheck 9 3 2 [1, 10] = true := by decide
#print axioms map_34
theorem map_35 : unitCheck 27 3 3 [1, 28] = true := by decide
#print axioms map_35
theorem map_36 : unitCheck 81 3 4 [1, 82] = true := by decide
#print axioms map_36
theorem map_37 : unitCheck 243 3 5 [1, 244] = true := by decide
#print axioms map_37
theorem map_38 : unitCheck 729 3 6 [1, 730] = true := by decide
#print axioms map_38
theorem map_39 : unitCheck 2187 3 7 [1, 2188] = true := by decide
#print axioms map_39
theorem map_40 : unitCheck 6561 3 8 [1, 6562] = true := by decide
#print axioms map_40
theorem map_41 : unitCheck 19683 3 9 [1, 19684] = true := by decide
#print axioms map_41
theorem map_42 : unitCheck 59049 3 10 [1, 59050] = true := by decide
#print axioms map_42
theorem map_43 : unitCheck 4 2 2 [1, 5] = true := by decide
#print axioms map_43
theorem map_44 : unitCheck 8 2 3 [1, 9] = true := by decide
#print axioms map_44
theorem map_45 : unitCheck 16 2 4 [1, 17] = true := by decide
#print axioms map_45
theorem map_46 : unitCheck 32 2 5 [1, 33] = true := by decide
#print axioms map_46
theorem map_47 : unitCheck 64 2 6 [1, 65] = true := by decide
#print axioms map_47
theorem map_48 : unitCheck 128 2 7 [1, 129] = true := by decide
#print axioms map_48
theorem map_49 : unitCheck 256 2 8 [1, 257] = true := by decide
#print axioms map_49
theorem map_50 : unitCheck 512 2 9 [1, 513] = true := by decide
#print axioms map_50
theorem map_51 : unitCheck 1024 2 10 [1, 1025] = true := by decide
#print axioms map_51
theorem map_52 : unitCheck 6 2 1 [1, 7] = true := by decide
#print axioms map_52
theorem map_53 : unitCheck 9 3 2 [1, 10, 19] = true := by decide
#print axioms map_53
theorem map_54 : unitCheck 13 13 1 [1, 14] = true := by decide
#print axioms map_54
theorem map_55 : unitCheck 16 2 4 [1, 17] = true := by decide
#print axioms map_55
theorem map_56 : unitCheck 5 5 1 [3, 9] = true := by decide
#print axioms map_56
theorem map_57 : unitCheck 7 7 1 [1, 8, 15] = true := by decide
#print axioms map_57
theorem map_58 : unitCheck 8 2 3 [1, 9, 17] = true := by decide
#print axioms map_58
theorem map_59 : unitCheck 16 2 4 [1, 17, 33] = true := by decide
#print axioms map_59
theorem shortcut : unitCheck 2 2 1 [1, 3] = true := by decide
#print axioms shortcut

end GFG.S7L.Catalogue
