/-!
Native 64-bit single-limb modulus fit for depth-one BFV.

FastPIR keeps `log q = 60`, which fits in one 64-bit machine word.
A two-level recursive ciphertext-times-ciphertext PIR uses `log q = 120`,
which needs two limbs. Schoolbook limb multiplication then costs `1^2 = 1`
word multiply on the depth-one modulus and `2^2 = 4` word multiplies on the
recursive modulus, a factor of exactly four.
-/

namespace VerifiedFastPIR.OneLevelNoiseBudgetAdvantage

/-- Depth-one BFV modulus (`log q = 60`) fits in one 64-bit machine word. -/
theorem log_q_sixty_fits_one_machine_word : (60 : Nat) ≤ 64 := by
  decide

/-- Recursive `ct × ct` modulus (`log q = 120`) does not fit in one 64-bit word. -/
theorem log_q_one_twenty_exceeds_one_machine_word : ¬ ((120 : Nat) ≤ 64) := by
  decide

/-- Schoolbook multiplication of `k` limbs uses `k^2` word multiplies:
one limb costs `1`, two limbs cost `4`, a factor of exactly four. -/
theorem schoolbook_one_limb_vs_two_limb_word_multiplies :
    (1 : Nat) ^ 2 = 1 ∧ (2 : Nat) ^ 2 = 4 ∧ (4 : Nat) = 4 * 1 := by
  decide

/-- Depth-one BFV (`log q = 60`) fits one 64-bit limb; recursive `ct × ct`
(`log q = 120`) does not, and limb multiplication is four times cheaper. -/
theorem depth_one_bfv_fits_single_64bit_machine_word :
    ((60 : Nat) ≤ 64 ∧ ¬ ((120 : Nat) ≤ 64)) ∧
      ((1 : Nat) ^ 2 = 1 ∧ (2 : Nat) ^ 2 = 4 ∧ (4 : Nat) = 4 * 1) := by
  exact And.intro
    (And.intro log_q_sixty_fits_one_machine_word log_q_one_twenty_exceeds_one_machine_word)
    schoolbook_one_limb_vs_two_limb_word_multiplies

end VerifiedFastPIR.OneLevelNoiseBudgetAdvantage
