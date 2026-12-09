import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

def CaoBackflow.IsDensity {d : ℕ} (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

def CaoBackflow.IsHPTP {d : ℕ}
    (Ψ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ X, Ψ Xᴴ = (Ψ X)ᴴ) ∧ ∀ X, Matrix.trace (Ψ X) = Matrix.trace X

def CaoBackflow.IsSemiPositive {d : ℕ}
    (Ψ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∃ ρ, CaoBackflow.IsDensity ρ ∧ ρ.PosDef ∧ CaoBackflow.IsDensity (Ψ ρ) ∧ (Ψ ρ).PosDef

def CaoBackflow.IsSemiNonnegative {d : ℕ}
    (Ψ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∃ ρ, CaoBackflow.IsDensity ρ ∧ CaoBackflow.IsDensity (Ψ ρ)

def CaoBackflow.IsKrausChannel {d : ℕ} {ι : Type} [Fintype ι]
    (K : ι → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∑ i, (K i)ᴴ * K i = 1

noncomputable def CaoBackflow.krausApply {d : ℕ} {ι : Type} [Fintype ι]
    (K : ι → Matrix (Fin d) (Fin d) ℂ) (X : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  ∑ i, K i * X * (K i)ᴴ

noncomputable def CaoBackflow.traceDistance {d : ℕ} (ρ σ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  RCLike.re (CFC.sqrt ((ρ - σ)ᴴ * (ρ - σ))).trace / 2

/-- The no-information-backflow clause of the Outlook conjecture. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (Ψ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ),
    CaoBackflow.IsHPTP Ψ ∧ CaoBackflow.IsSemiNonnegative Ψ ∧ ¬ CaoBackflow.IsSemiPositive Ψ →
    ∀ (ι κ : Type) [Fintype ι] [Fintype κ]
      (K : ι → Matrix (Fin d) (Fin d) ℂ) (L : κ → Matrix (Fin d) (Fin d) ℂ),
      CaoBackflow.IsKrausChannel K → CaoBackflow.IsKrausChannel L →
      (∀ X, Ψ (CaoBackflow.krausApply K X) = CaoBackflow.krausApply L X) →
      ∀ ρ σ, CaoBackflow.IsDensity ρ → CaoBackflow.IsDensity σ →
        CaoBackflow.traceDistance (CaoBackflow.krausApply L ρ) (CaoBackflow.krausApply L σ) ≤
          CaoBackflow.traceDistance (CaoBackflow.krausApply K ρ) (CaoBackflow.krausApply K σ)
