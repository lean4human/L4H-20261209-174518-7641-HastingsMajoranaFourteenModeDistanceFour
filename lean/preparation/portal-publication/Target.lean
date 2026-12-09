import Mathlib

open Matrix

/-- Hastings, arXiv:1703.00612v1, Section II.B, p. 5. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, n ≤ 14 → ∀ C : Submodule (ZMod 2) (Fin n → ZMod 2),
    (∀ x ∈ C, ∀ y ∈ C, x ⬝ᵥ y = 0) →
    (fun _ => 1) ∈ C →
    2 * Module.finrank (ZMod 2) C < n →
    ∃ v : Fin n → ZMod 2, (∀ x ∈ C, x ⬝ᵥ v = 0) ∧ v ∉ C ∧ hammingNorm v < 4
