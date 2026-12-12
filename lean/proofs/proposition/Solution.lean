-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.QuantumChannels.DequantumnessPowerStrictGap

open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf (MatrixMap)

open scoped BigOperators ComplexOrder MatrixOrder in
theorem wishpool_solution : wishpool_target_prop := by
  intro h
  refine D5.S3.QuantumChannels.DequantumnessPowerStrictGap.result ?_
  intro channel hChannel
  refine h channel ⟨?_, hChannel.2⟩
  intro n X hX
  let amplified := MatrixMap.kron channel (LinearMap.id : MatrixMap (Fin n) (Fin n) ℂ)
  have hPositive : (amplified X).PosSemidef := hChannel.1 n hX
  have hEntries : amplified X = (fun i j : Fin 2 × Fin n =>
      ∑ a : Fin 2, ∑ b : Fin 2, ∑ c : Fin n, ∑ d : Fin n,
        channel (Matrix.single a b 1) i.1 j.1 *
          Matrix.single c d (1 : ℂ) i.2 j.2 * X (a, c) (b, d)) := by
    apply Matrix.ext
    rintro ⟨i, k⟩ ⟨j, l⟩
    simpa only [amplified, LinearMap.id_apply] using
      (MatrixMap.kron_def channel (LinearMap.id : MatrixMap (Fin n) (Fin n) ℂ) X
        (b₁ := i) (b₂ := j) (d₁ := k) (d₂ := l))
  exact hEntries ▸ hPositive
