import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Matrix.Order

open scoped BigOperators ComplexOrder InnerProductSpace

def GudderLuders.IsPositive {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (T : H →L[ℂ] H) : Prop :=
  ∀ v : H, 0 ≤ ⟪v, T v⟫_ℂ

def GudderLuders.IsSubObservable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {n : ℕ} (A : Fin n → (H →L[ℂ] H)) : Prop :=
  (∀ x, GudderLuders.IsPositive (A x)) ∧
    GudderLuders.IsPositive (ContinuousLinearMap.id ℂ H - ∑ x, A x)

def GudderLuders.IsSobEffectAlgebra {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {n : ℕ} (U : Set (Fin n → (H →L[ℂ] H))) : Prop :=
  (∀ A ∈ U, GudderLuders.IsSubObservable A) ∧
    ∃ Z ∈ U, (GudderLuders.IsSubObservable Z ∧ ∑ x, Z x = ContinuousLinearMap.id ℂ H) ∧
      (∀ A ∈ U, Z - A ∈ U) ∧
      ∀ A ∈ U, ∀ B ∈ U, GudderLuders.IsSubObservable (A + B) → A + B ∈ U

def GudderLuders.ludersImage {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {n : ℕ} (K : Fin n → (H →L[ℂ] H)) : Set (Fin n → (H →L[ℂ] H)) :=
  {A | ∃ a : H →L[ℂ] H,
    (GudderLuders.IsPositive a ∧ GudderLuders.IsPositive (ContinuousLinearMap.id ℂ H - a)) ∧
      A = fun x => (K x).comp (a.comp (K x))}

def wishpool_target_prop : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (n : ℕ) (K : Fin n → (H →L[ℂ] H)),
    (∀ x, GudderLuders.IsPositive (K x)) →
    (∑ x, (K x).comp (K x)) = ContinuousLinearMap.id ℂ H →
    GudderLuders.IsSobEffectAlgebra (GudderLuders.ludersImage K)
