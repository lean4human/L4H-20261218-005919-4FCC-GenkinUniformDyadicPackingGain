import Mathlib

def genkinUniformInLattice {n : ℕ} (x : Fin n → ℤ) : Prop :=
  Finset.sum Finset.univ x = 0

def genkinUniformInDyadicDifference {n : ℕ} (x : Fin n → ℤ) : Prop :=
  ∃ (j : ℕ) (z : Fin n → ℤ),
    (genkinUniformInLattice z ∧ ((∀ i, -1 ≤ z i) ∨ (∀ i, z i ≤ 1))) ∧
      x = (2 : ℤ) ^ j • z

def genkinUniformFeasible {n : ℕ} (P : Set (Fin n → ℤ)) : Prop :=
  (∀ x ∈ P, genkinUniformInLattice x) ∧
    (∀ x ∈ P, ∀ y ∈ P, genkinUniformInDyadicDifference (x - y))

def wishpool_target_prop : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ n : ℕ, 1 ≤ n →
    ∃ P : Set (Fin n → ℤ),
      genkinUniformFeasible P ∧ (1 + ε) * (2 : ℝ) ^ (n - 1) ≤ (P.ncard : ℝ)
