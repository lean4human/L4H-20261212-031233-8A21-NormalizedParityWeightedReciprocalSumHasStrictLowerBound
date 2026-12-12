import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, (3 : ℝ) ≤ x →
    (-23 : ℝ) / 10 <
      (Finset.sum (Finset.Icc (1 : ℕ) (Nat.floor x))
        (fun n => (-1 : ℝ) ^ (n + n.primeFactorsList.length) / (n : ℝ))) * Real.sqrt x
