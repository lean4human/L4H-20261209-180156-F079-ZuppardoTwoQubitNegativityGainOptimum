-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum

theorem wishpool_solution : wishpool_target_prop := by
  have partialTranspose_eq (ρ : ZuppardoTwoQubitMatrix) :
      zuppardoPartialTranspose ρ =
        D5.S3.Quantum.Dynamics.KickedIsingNegativityRefutation.partialTranspose ρ := by
    apply Matrix.ext
    rintro ⟨i, j⟩ ⟨k, l⟩
    rfl
  have traceNorm_eq (A : ZuppardoTwoQubitMatrix) :
      zuppardoTraceNorm A = D5.S3.Quantum.Foundation.FiniteTraceDistance.traceNorm A := by
    rfl
  have negativity_eq (ρ : ZuppardoTwoQubitMatrix) :
      zuppardoNegativity ρ =
        D5.S3.QuantumBounds.NegativityReductionInclusionRefutation.negativity ρ := by
    simp only [zuppardoNegativity,
      D5.S3.QuantumBounds.NegativityReductionInclusionRefutation.negativity,
      partialTranspose_eq, traceNorm_eq] <;> ring
  have pureDensity_eq (ψ : ZuppardoQubitPair → ℂ) :
      zuppardoPureDensity ψ = D5.S3.Quantum.PureState.PureStateHandshake.rankOneDensity ψ := by
    rfl
  have measured_eq (U ρ : ZuppardoTwoQubitMatrix) :
      zuppardoMeasured U ρ =
        D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.measured U ρ := by
    rfl
  simpa only [wishpool_target_prop,
    D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.claim,
    pureDensity_eq, measured_eq, negativity_eq] using
    D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.result
