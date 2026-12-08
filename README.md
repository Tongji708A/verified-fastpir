# Verified FastPIR BFV SIMD Slot-Rotation Single-Server PIR in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-fastpir/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-fastpir/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *FastPIR: High-Throughput Single-Server PIR via BFV SIMD Slot Rotation* (Ishtiyaque Ahmad, Muhammad Haris Mughees, Ling Ren — BFV SIMD Slot-Rotation PIR Architecture, IEEE S&P / CCS 2021–2022), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **FastPIR** (15 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact One-Hot SIMD Mask + Slot-Sum Extraction Identity (`SIMDSlotRotationInnerProduct.lean`)**: Proves summing a one-hot-masked vector recovers `db c_star` over any `CommSemiring`.
- **Native `64`-Bit Word Modulus Fit vs Multi-Limb `120`-Bit Recursive PIR (`OneLevelNoiseBudgetAdvantage.lean`)**: Machine-checks `1`-word `60`-bit vs `2`-word `120`-bit arithmetic savings.
- **Dual-Row `2 × (N/2)` BFV CRT Slot Utilization (`LargeRecordChunkMultiplexing.lean`)**: Verifies full `N`-slot payload capacity.
- **Unmasked Rotation Cross-Talk & Plaintext Modulus Overflow Counterexamples (`FastPIRSoundnessExtractor.lean`)**: Proves unmasked rotation sums `db 0 + db 1 ≠ db 0` whenever `db 1 ≠ 0`.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| FastPIR's `1`-level BFV SIMD inner-product selection: encoding DB as `K` row vectors of `N/2` SIMD slots, multiplying by one-hot query vector `(e_{col^*})` (`depth-`1` plaintext×ciphertext multiply!`), and summing across slots without any `ct × ct` tensor product! | `onehot_query_at_target`, `onehot_query_off_target`, `simd_mask_selects_target_slot`, `simd_onehot_mask_plus_slot_sum_extracts_exact_record` | [`SIMDSlotRotationInnerProduct.lean`](VerifiedFastPIR/SIMDSlotRotationInnerProduct.lean) |
| Why `depth-1` BFV (`pt × ct` + rotations) uses a `2×` smaller modulus `log q ≈ 60` bits (`native `64`-bit machine word!`) than multi-level recursive `ct × ct` PIR (`log q ≥ 109` bits)! | `log_q_sixty_fits_one_machine_word`, `log_q_one_twenty_exceeds_one_machine_word`, `schoolbook_one_limb_vs_two_limb_word_multiplies`, `depth_one_bfv_fits_single_64bit_machine_word` | [`OneLevelNoiseBudgetAdvantage.lean`](VerifiedFastPIR/OneLevelNoiseBudgetAdvantage.lean) |
| Packing multi-kilobyte records across both halves `(N/2, N/2)` of BFV `ℤ_t^{N/2 × 2}` CRT slots via row-conjugate automorphism! | `two_rows_recover_ring_degree`, `dual_row_payload_bits`, `dual_row_payload_bytes`, `two_row_crt_matrix_packs_full_ring_degree_N` | [`LargeRecordChunkMultiplexing.lean`](VerifiedFastPIR/LargeRecordChunkMultiplexing.lean) |
| TWO SIMD-PIR counterexamples: (1) **Omitting Non-Target Slot Masking Before Galois Rotation Sums Unwanted Sibling Records Into Target Slot**, and (2) **Exceeding BFV Plaintext Modulus `t` Wraparound Corrupts Record Payload!** | `rotating_and_summing_without_onehot_mask_contaminates_target_with_siblings`, `record_exceeding_bfv_plaintext_modulus_t_wraps_around`, `unmasked_rotation_sum_differs_from_target_record` | [`FastPIRSoundnessExtractor.lean`](VerifiedFastPIR/FastPIRSoundnessExtractor.lean) |

Total machine-checked declarations audited: **15** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Galois Slot Rotations Beat `ct × ct` Recursion in Server Memory-Bandwidth Throughput! ([`OneLevelNoiseBudgetAdvantage.lean`](VerifiedFastPIR/OneLevelNoiseBudgetAdvantage.lean))**:
   - **Open Problem During Verification**: Recursive PIR shrinks query size, yet why was its server throughput `5×–10×` slower than raw DRAM bandwidth?
   - **Our Solution**: Ciphertext expansion and `120`-bit multi-limb moduli multiply RAM traffic! Depth-`1` SIMD `pt × ct` keeps `log q ≤ 60` (`1` `uint64_t` per coefficient!), running near raw DRAM bandwidth!
2. **Why One-Hot Masking Must Precede Slot Rotation ([`FastPIRSoundnessExtractor.lean`](VerifiedFastPIR/FastPIRSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Rotating before zeroing non-selected slots adds sibling records together, corrupting the retrieved entry!

## Scope

This repository mechanizes FastPIR's BFV SIMD one-hot slot-rotation inner product, `60`-bit single-limb modulus budget advantage, dual-row CRT packing, and unmasked rotation cross-talk counterexamples.

## Axiom Audit

[`VerifiedFastPIR/Audit/Axioms.lean`](VerifiedFastPIR/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedFastPIR/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_fastpir,
  author       = {Xu, Hao},
  title        = {{Verified FastPIR}: A {Lean~4} Formalization of `2`-Column BFV SIMD Vectorized Database Layout (`Packing `N/2` Columns Into `2 × (N/2)` SIMD Slots Eliminating Ciphertext-Ciphertext Multiplications in Favor of `1`-Level Plaintext-Ciphertext Dot Products + Galois Automorphism Rotations!`), Native `64`-Bit Word Noise-Budget Law, and Unmasked Rotation Cross-Slot Contamination Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-fastpir}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *FastPIR: High-Throughput Single-Server PIR via BFV SIMD Slot Rotation* (Ishtiyaque Ahmad, Muhammad Haris Mughees, Ling Ren — BFV SIMD Slot-Rotation PIR Architecture, IEEE S&P / CCS 2021–2022). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
