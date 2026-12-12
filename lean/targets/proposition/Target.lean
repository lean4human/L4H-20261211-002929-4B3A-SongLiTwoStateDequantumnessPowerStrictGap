import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder in
def wishpool_target_prop : Prop :=
  let QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ
  let ensemble := fun (p : ℝ) (ρ σ : QubitMatrix) =>
    let weights := ![p, 1 - p]
    let states := ![ρ, σ]
    (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i) = 1 ∧
      ∀ i, Matrix.PosSemidef (states i) ∧ Matrix.trace (states i) = 1
  let quantumness := fun (p : ℝ) (ρ σ : QubitMatrix) =>
    let weights := ![p, 1 - p]
    let states := ![ρ, σ];
    -(∑ i : Fin 2, ∑ j : Fin 2,
      (weights i * weights j) *
        (Matrix.trace ((states i * states j - states j * states i) ^ 2)).re)
  let maxQuantumness : ℝ :=
    sSup {x | ∃ p ρ σ, ensemble p ρ σ ∧ x = quantumness p ρ σ}
  let dequantumnessPower := fun (channel : QubitMatrix →ₗ[ℂ] QubitMatrix) =>
    sSup {x | ∃ p ρ σ, ensemble p ρ σ ∧
      x = quantumness p ρ σ - quantumness p (channel ρ) (channel σ)}
  let restrictedPower := fun (channel : QubitMatrix →ₗ[ℂ] QubitMatrix) =>
    sSup {x | ∃ p ρ σ, ensemble p ρ σ ∧ quantumness p ρ σ = maxQuantumness ∧
      x = quantumness p ρ σ - quantumness p (channel ρ) (channel σ)}
  let completelyPositive := fun (channel : QubitMatrix →ₗ[ℂ] QubitMatrix) =>
    ∀ (n : ℕ) (X : Matrix (Fin 2 × Fin n) (Fin 2 × Fin n) ℂ), X.PosSemidef →
      Matrix.PosSemidef (fun i j : Fin 2 × Fin n =>
        ∑ a : Fin 2, ∑ b : Fin 2, ∑ c : Fin n, ∑ d : Fin n,
          channel (Matrix.single a b 1) i.1 j.1 *
            Matrix.single c d (1 : ℂ) i.2 j.2 * X (a, c) (b, d))
  ¬ (∀ channel : QubitMatrix →ₗ[ℂ] QubitMatrix,
    (completelyPositive channel ∧ (∀ X, Matrix.trace (channel X) = Matrix.trace X)) →
      dequantumnessPower channel = restrictedPower channel)
