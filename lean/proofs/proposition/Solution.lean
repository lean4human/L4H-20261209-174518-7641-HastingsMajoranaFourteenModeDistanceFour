-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Codes.MajoranaFourteenModeDistanceFour

open Matrix
open D5.S3.Fourier.CharacterSelection.BinaryCharacterCodeDuality
  (characterOrthogonalComplement)

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn C hOrthogonal hParity hLogical
  obtain ⟨v, hv, hvC, hWeight⟩ :=
    D5.S3.Quantum.Codes.MajoranaFourteenModeDistanceFour.result
      n hn C hOrthogonal hParity hLogical
  have hCommutes := LinearMap.BilinForm.mem_orthogonal_iff
    (B := dotProductBilin (ZMod 2) (ZMod 2)) (N := C) (m := v)
  change (v ∈ characterOrthogonalComplement (ZMod 2) C ↔
    ∀ x ∈ C, x ⬝ᵥ v = 0) at hCommutes
  exact ⟨v, hCommutes.mp hv, hvC, hWeight⟩
