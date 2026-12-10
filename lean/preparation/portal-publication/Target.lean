import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.UnitaryGroup

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

abbrev ZuppardoQubitPair := Fin 2 × Fin 2
abbrev ZuppardoTwoQubitMatrix := Matrix ZuppardoQubitPair ZuppardoQubitPair ℂ

/-- The pure state density matrix associated with the amplitudes of a unit vector. -/
noncomputable def zuppardoPureDensity (ψ : ZuppardoQubitPair → ℂ) :
    ZuppardoTwoQubitMatrix :=
  vecMulVec ψ (star ψ)

/-- The post-measurement density matrix when the columns of U are the measurement basis. -/
noncomputable def zuppardoMeasured (U ρ : ZuppardoTwoQubitMatrix) :
    ZuppardoTwoQubitMatrix :=
  ∑ j, ((Uᴴ * ρ * U) j j) •
    vecMulVec (fun i => U i j) (star (fun i => U i j))

/-- Transposition on the second qubit. -/
def zuppardoPartialTranspose (ρ : ZuppardoTwoQubitMatrix) : ZuppardoTwoQubitMatrix :=
  fun p q => ρ (p.1, q.2) (q.1, p.2)

/-- The trace norm, given by the trace of the positive square root of Aᴴ A. -/
noncomputable def zuppardoTraceNorm {m n R : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    [RCLike R]
    (A : Matrix m n R) : ℝ :=
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- Negativity of a two-qubit density matrix. -/
noncomputable def zuppardoNegativity (ρ : ZuppardoTwoQubitMatrix) : ℝ :=
  (zuppardoTraceNorm (zuppardoPartialTranspose ρ) - 1) / 2

/-- Every unit input has the claimed global upper bound and a basis that attains it. -/
def wishpool_target_prop : Prop :=
  ∀ ψ : ZuppardoQubitPair → ℂ, (∑ i, Complex.normSq (ψ i)) = 1 →
    (∀ U ∈ unitaryGroup ZuppardoQubitPair ℂ,
      zuppardoNegativity (zuppardoMeasured U (zuppardoPureDensity ψ)) ≤
        zuppardoNegativity (zuppardoPureDensity ψ) / 2 + 1 / 4) ∧
    (∃ U ∈ unitaryGroup ZuppardoQubitPair ℂ,
      zuppardoNegativity (zuppardoMeasured U (zuppardoPureDensity ψ)) =
        zuppardoNegativity (zuppardoPureDensity ψ) / 2 + 1 / 4)
