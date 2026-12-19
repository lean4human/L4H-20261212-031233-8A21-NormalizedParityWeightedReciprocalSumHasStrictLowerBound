import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have hx : (3 : ℝ) ≤ 39 / 10 := by norm_num
  have hf : Nat.floor (39 / 10 : ℝ) = 3 := by
    apply (Nat.floor_eq_iff (by positivity : 0 ≤ (39 / 10 : ℝ))).mpr
    norm_num
  have hi : Finset.Icc (1 : ℕ) 3 = {1, 2, 3} := by decide
  have hp1 : (1 : ℕ).primeFactorsList.length = 0 := by rw [Nat.primeFactorsList_one]; rfl
  have hp2 : (2 : ℕ).primeFactorsList.length = 1 := by rw [Nat.primeFactorsList_prime (by norm_num : Nat.Prime 2)]; rfl
  have hp3 : (3 : ℕ).primeFactorsList.length = 1 := by rw [Nat.primeFactorsList_prime (by norm_num : Nat.Prime 3)]; rfl
  have hs : (Finset.sum (Finset.Icc (1 : ℕ) (Nat.floor (39 / 10 : ℝ)))
          (fun n => (-1 : ℝ) ^ (n + n.primeFactorsList.length) / (n : ℝ))) = -7 / 6 := by
    rw [hf, hi]
    simp only [Finset.sum_insert (by decide : 1 ∉ ({2,3} : Finset ℕ)),
      Finset.sum_insert (by decide : 2 ∉ ({3} : Finset ℕ)), Finset.sum_singleton,
      hp1, hp2, hp3]
    norm_num
  specialize h (39 / 10) hx
  rw [hs] at h
  have hsq := Real.sq_sqrt (by norm_num : 0 ≤ (39 / 10 : ℝ))
  have hnonneg := Real.sqrt_nonneg (39 / 10 : ℝ)
  nlinarith [sq_nonneg (Real.sqrt (39 / 10 : ℝ) - 69/35)]
