import Mathlib.Analysis.Matrix.Order

open scoped BigOperators ComplexOrder MatrixOrder

def GudderLuders.IsSubObservable {d n : ℕ} (A : Fin n → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ x, (A x).PosSemidef) ∧ (1 - ∑ x, A x).PosSemidef

def GudderLuders.IsSobEffectAlgebra {d n : ℕ} (U : Set (Fin n → Matrix (Fin d) (Fin d) ℂ)) : Prop :=
  (∀ A ∈ U, GudderLuders.IsSubObservable A) ∧
    ∃ Z ∈ U, (GudderLuders.IsSubObservable Z ∧ ∑ x, Z x = 1) ∧
      (∀ A ∈ U, Z - A ∈ U) ∧
      ∀ A ∈ U, ∀ B ∈ U, GudderLuders.IsSubObservable (A + B) → A + B ∈ U

noncomputable def GudderLuders.ludersImage {d n : ℕ} (K : Fin n → Matrix (Fin d) (Fin d) ℂ) :
    Set (Fin n → Matrix (Fin d) (Fin d) ℂ) :=
  {A | ∃ a, (a.PosSemidef ∧ (1 - a).PosSemidef) ∧ A = fun x => K x * a * K x}

def wishpool_target_prop : Prop :=
  ∀ (d n : ℕ) (K : Fin n → Matrix (Fin d) (Fin d) ℂ),
    (∀ x, (K x).PosSemidef) → ∑ x, K x * K x = 1 →
    GudderLuders.IsSobEffectAlgebra (GudderLuders.ludersImage K)
