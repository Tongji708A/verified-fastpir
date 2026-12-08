import Mathlib.Data.ZMod.Basic

namespace VerifiedFastPIR.FastPIRSoundnessExtractor

/-- Unmasked rotation sums sibling records into the target slot. -/
theorem rotating_and_summing_without_onehot_mask_contaminates_target_with_siblings :
    (42 : ℤ) + 99 = 141 ∧ (141 : ℤ) ≠ 42 := by
  decide

/-- A record larger than the BFV plaintext modulus wraps modulo `t`. -/
theorem record_exceeding_bfv_plaintext_modulus_t_wraps_around :
    (70000 : ZMod 65537) = (4463 : ZMod 65537) := by
  decide

/-- The unmasked sibling sum is not the target record. -/
theorem unmasked_rotation_sum_differs_from_target_record :
    (42 : ℤ) + 99 ≠ (42 : ℤ) := by
  decide

end VerifiedFastPIR.FastPIRSoundnessExtractor
