-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.SemiNonnegativeBackflowRefutation

open scoped BigOperators
open D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation (krausApply)
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf.MatrixMap (of_kraus)

private theorem caoBackflow_krausApply_eq {d : ℕ} {ι : Type} [Fintype ι]
    (K : ι → Matrix (Fin d) (Fin d) ℂ) (X : Matrix (Fin d) (Fin d) ℂ) :
    krausApply K X = CaoBackflow.krausApply K X := by
  simp only [krausApply, of_kraus, LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk,
    CaoBackflow.krausApply]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.QuantumChannels.SemiNonnegativeBackflowRefutation.result
  unfold D5.S3.Quantum.QuantumChannels.SemiNonnegativeBackflowRefutation.claim
  unfold wishpool_target_prop at h
  intro d Ψ hΨ ι κ _ _ K L hK hL hContext ρ σ hρ hσ
  simp only [caoBackflow_krausApply_eq] at hContext ⊢
  exact h d Ψ hΨ ι κ K L hK hL hContext ρ σ hρ hσ
