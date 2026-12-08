import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Basic

namespace VerifiedFastPIR.SIMDSlotRotationInnerProduct

/-- A one-hot SIMD query is `1` on the target column. -/
theorem onehot_query_at_target
    {R : Type*} [CommSemiring R] {K : ℕ}
    (c_star : Fin K) :
    (if c_star = c_star then (1 : R) else 0) = 1 := by
  simp

/-- A one-hot SIMD query is `0` off the target column. -/
theorem onehot_query_off_target
    {R : Type*} [CommSemiring R] {K : ℕ}
    {c_star c : Fin K} (h : c ≠ c_star) :
    (if c = c_star then (1 : R) else 0) = 0 := by
  simp [h]

/-- Slotwise masking keeps the target record and zeroes every other slot. -/
theorem simd_mask_selects_target_slot
    {R : Type*} [CommSemiring R] {K : ℕ}
    (db : Fin K → R) (c_star c : Fin K) :
    db c * (if c = c_star then (1 : R) else 0) = if c = c_star then db c else 0 := by
  split_ifs
  · simp
  · simp

/-- One-hot BFV SIMD masking followed by a slot-rotation sum extracts the target record. -/
theorem simd_onehot_mask_plus_slot_sum_extracts_exact_record
    {R : Type*} [CommSemiring R] {K : ℕ}
    (db : Fin K → R) (c_star : Fin K) :
    let q : Fin K → R := fun c => if c = c_star then 1 else 0
    let masked : Fin K → R := fun c => db c * q c
    Finset.univ.sum masked = db c_star := by
  intro q masked
  unfold masked q
  simp [mul_ite, mul_one, mul_zero, Finset.sum_ite_eq']

end VerifiedFastPIR.SIMDSlotRotationInnerProduct
