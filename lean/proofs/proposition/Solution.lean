-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum

open D5.S3.Quantum.Entanglement.NonselectiveNegativityGainOptimum (claim measured result)
open D5.S3.Quantum.PureState.PureStateHandshake (rankOneDensity)
open D5.S3.QuantumBounds.NegativityReductionInclusionRefutation (negativity)
open D5.S3.Quantum.Dynamics.KickedIsingNegativityRefutation (partialTranspose)
open D5.S3.Quantum.Foundation.FiniteTraceDistance (traceNorm)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, zuppardoPureDensity, rankOneDensity,
    zuppardoMeasured, measured, zuppardoNegativity, negativity, zuppardoTraceNorm, traceNorm,
    zuppardoPartialTranspose, partialTranspose,
    D5.S3.Quantum.Entanglement.AbsolutePPT.Bipartite.partialTranspose] using result
