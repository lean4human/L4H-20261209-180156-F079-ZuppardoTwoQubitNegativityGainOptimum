-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.claim,
    zuppardoPureDensity, D5.S3.Quantum.PureState.PureStateHandshake.rankOneDensity,
    zuppardoMeasured, D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.measured,
    zuppardoNegativity, D5.S3.QuantumBounds.NegativityReductionInclusionRefutation.negativity,
    zuppardoTraceNorm, D5.S3.Quantum.Foundation.FiniteTraceDistance.traceNorm,
    zuppardoPartialTranspose,
    D5.S3.Quantum.Dynamics.KickedIsingNegativityRefutation.partialTranspose,
    D5.S3.Quantum.Entanglement.AbsolutePPT.Bipartite.partialTranspose] using
    D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum.result
