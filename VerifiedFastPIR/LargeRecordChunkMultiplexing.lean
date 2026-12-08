/-!
Dual-row CRT packing fills the full BFV ring degree.

FastPIR lays plaintext slots in two rows of `N / 2` columns. For ring degree
`N = 4096` that is `2048` slots per row. With a `20`-bit plaintext modulus
`t`, one BFV ciphertext therefore carries

`2 * 2048 * 20 = 81920` bits, which is `81920 / 8 = 10240` bytes.
-/

namespace VerifiedFastPIR.LargeRecordChunkMultiplexing

/-- Ring degree used by the FastPIR BFV parameters in this argument. -/
def ringDegreeN : Nat := 4096

/-- Slots in one CRT row: half the ring degree. -/
def slotsPerRow : Nat := ringDegreeN / 2

/-- Number of rows in the dual-row CRT matrix. -/
def crtRows : Nat := 2

/-- Plaintext modulus bit-width. -/
def plaintextModulusBits : Nat := 20

/-- Two rows of `N / 2` slots recover the full ring degree `N = 4096`. -/
theorem two_rows_recover_ring_degree :
    crtRows * slotsPerRow = ringDegreeN ∧ slotsPerRow = 2048 ∧ ringDegreeN = 4096 := by
  decide

/-- Payload of one dual-row ciphertext: `2 * 2048 * 20 = 81920` bits. -/
theorem dual_row_payload_bits :
    crtRows * slotsPerRow * plaintextModulusBits = 81920 ∧
      2 * 2048 * 20 = 81920 := by
  decide

/-- Those `81920` bits are exactly `10240` bytes. -/
theorem dual_row_payload_bytes : (81920 : Nat) / 8 = 10240 := by
  decide

/-- Dual-row `2 × (N / 2) = N` packing uses the full BFV CRT slot capacity:
`2048` slots × `2` rows × `20` bits is `81920` bits, or `10240` bytes. -/
theorem two_row_crt_matrix_packs_full_ring_degree_N :
    (crtRows * (ringDegreeN / 2) = ringDegreeN) ∧
      (2 * 2048 * 20 = 81920 ∧ (81920 : Nat) / 8 = 10240) := by
  decide

end VerifiedFastPIR.LargeRecordChunkMultiplexing
