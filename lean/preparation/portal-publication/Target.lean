import Mathlib

open scoped BigOperators Kronecker ComplexOrder MatrixOrder
open Matrix

noncomputable def TsallisWeightedContractivity.purity {α : Type}
    [Fintype α] [DecidableEq α] (q : ℝ) (σ : Matrix α α ℂ) : ℝ :=
  (cfc (fun t : ℝ => t ^ q) σ).trace.re

noncomputable def TsallisWeightedContractivity.entropy {α : Type}
    [Fintype α] [DecidableEq α] (q : ℝ) (σ : Matrix α α ℂ) : ℝ :=
  (TsallisWeightedContractivity.purity q σ - 1) / (1 - q)

noncomputable def TsallisWeightedContractivity.rankOneProjector {α : Type}
    [Fintype α] (v : α → ℂ) : Matrix α α ℂ :=
  vecMulVec v (star v)

noncomputable def TsallisWeightedContractivity.unreadState {α κ : Type}
    [Fintype α] [Fintype κ] (P : κ → Matrix α α ℂ) (ρ : Matrix α α ℂ) : Matrix α α ℂ :=
  ∑ k, P k * ρ * P k

noncomputable def TsallisWeightedContractivity.measureA {α β : Type}
    [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (u : Matrix.unitaryGroup α ℂ) (ρ : Matrix (α × β) (α × β) ℂ) :
    Matrix (α × β) (α × β) ℂ :=
  TsallisWeightedContractivity.unreadState
    (fun i =>
      TsallisWeightedContractivity.rankOneProjector (fun a => u a i) ⊗ₖ (1 : Matrix β β ℂ)) ρ

noncomputable def TsallisWeightedContractivity.measureB {α β : Type}
    [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
    (v : Matrix.unitaryGroup β ℂ) (ρ : Matrix (α × β) (α × β) ℂ) :
    Matrix (α × β) (α × β) ℂ :=
  TsallisWeightedContractivity.unreadState
    (fun j =>
      (1 : Matrix α α ℂ) ⊗ₖ TsallisWeightedContractivity.rankOneProjector (fun b => v b j)) ρ

noncomputable def TsallisWeightedContractivity.disturbance {α : Type}
    [Fintype α] [DecidableEq α] (q : ℝ) (measured original : Matrix α α ℂ) : ℝ :=
  (TsallisWeightedContractivity.entropy q measured -
    TsallisWeightedContractivity.entropy q original) /
    TsallisWeightedContractivity.purity q original

noncomputable def TsallisWeightedContractivity.weight {α : Type}
    [Fintype α] [DecidableEq α] (q : ℝ) (measured original : Matrix α α ℂ) : ℝ :=
  TsallisWeightedContractivity.purity q measured / TsallisWeightedContractivity.purity q original

def wishpool_target_prop : Prop :=
  ∀ q : ℝ, 1 < q → q < 2 →
    ∀ (α β : Type) [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]
      (ρ : Matrix (α × β) (α × β) ℂ),
      ρ.PosSemidef → ρ.trace = 1 →
      ∀ (u : Matrix.unitaryGroup α ℂ) (v : Matrix.unitaryGroup β ℂ),
        let ρA := TsallisWeightedContractivity.measureA u ρ
        let ρB := TsallisWeightedContractivity.measureB v ρ
        let ρAfterBA := TsallisWeightedContractivity.measureA u ρB
        let ρAfterAB := TsallisWeightedContractivity.measureB v ρA
        (TsallisWeightedContractivity.weight q ρB ρ *
          TsallisWeightedContractivity.disturbance q ρAfterBA ρB ≤
          TsallisWeightedContractivity.disturbance q ρA ρ) ∧
        (TsallisWeightedContractivity.weight q ρA ρ *
          TsallisWeightedContractivity.disturbance q ρAfterAB ρA ≤
          TsallisWeightedContractivity.disturbance q ρB ρ)
