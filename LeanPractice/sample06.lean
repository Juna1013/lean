-- 数学的帰納法：奇数の和
import Mathlib

example (n : Nat) :
    Finset.sum (Finset.range n) (fun k => 2 * k + 1) = n ^ 2 := by
  induction n with
  | zero =>
      simp
  | succ n ih =>
      rw [Finset.sum_range_succ, ih]
      ring
