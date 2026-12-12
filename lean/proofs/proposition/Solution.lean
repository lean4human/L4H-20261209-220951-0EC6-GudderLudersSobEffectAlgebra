-- trureturing-ref: be8eb694f6dca314c6079d297ed6aa45725b698a
import Target
import D5.S3.Quantum.Measurement.LudersSubObservableClosure
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Topology.Algebra.Module.FiniteDimension

open scoped BigOperators ComplexOrder InnerProductSpace
open D5.S3.Quantum.Measurement.LudersSubObservableClosure

private abbrev LudersSpace (d : ℕ) := EuclideanSpace ℂ (Fin d)

private noncomputable def matrixOperator (d : ℕ) :
    Matrix (Fin d) (Fin d) ℂ ≃ₐ[ℂ] (LudersSpace d →L[ℂ] LudersSpace d) :=
  (Matrix.toLinAlgEquiv (EuclideanSpace.basisFun (Fin d) ℂ).toBasis).trans
    (Module.End.toContinuousLinearMap (𝕜 := ℂ) (LudersSpace d))

private theorem operator_positive_iff {H : Type} [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] (T : H →L[ℂ] H) :
    GudderLuders.IsPositive T ↔ T.IsPositive := by
  constructor
  · intro h
    apply (ContinuousLinearMap.isPositive_iff_complex T).mpr
    intro v
    have hright : 0 ≤ (⟪v, T v⟫_ℂ).re ∧ 0 = (⟪v, T v⟫_ℂ).im :=
      Complex.nonneg_iff.mp (h v)
    have hre : (⟪T v, v⟫_ℂ).re = (⟪v, T v⟫_ℂ).re :=
      inner_re_symm (𝕜 := ℂ) (T v) v
    have him : (⟪T v, v⟫_ℂ).im = -(⟪v, T v⟫_ℂ).im :=
      inner_im_symm (𝕜 := ℂ) (T v) v
    have himZero : (⟪T v, v⟫_ℂ).im = 0 := by
      rw [him, ← hright.2, neg_zero]
    change ((⟪T v, v⟫_ℂ).re : ℂ) = ⟪T v, v⟫_ℂ ∧ 0 ≤ (⟪T v, v⟫_ℂ).re
    constructor
    · exact Complex.ext (Complex.ofReal_re _) ((Complex.ofReal_im _).trans himZero.symm)
    · rw [hre]
      exact hright.1
  · intro h v
    exact h.inner_nonneg_right v

private theorem matrixOperator_positive_iff {d : ℕ} (M : Matrix (Fin d) (Fin d) ℂ) :
    GudderLuders.IsPositive (matrixOperator d M) ↔ M.PosSemidef := by
  rw [operator_positive_iff, ← ContinuousLinearMap.isPositive_toLinearMap_iff]
  let basis := (EuclideanSpace.basisFun (Fin d) ℂ).toBasis
  change (Matrix.toLin basis basis M).IsPositive ↔ M.PosSemidef
  simpa only [Matrix.toEuclideanLin_eq_toLin_orthonormal] using
    (Matrix.isPositive_toEuclideanLin_iff (A := M))

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Measurement.LudersSubObservableClosure.result
  intro d n K hK hcomplete
  let e := matrixOperator d
  let f : (Fin n → Matrix (Fin d) (Fin d) ℂ) ≃ₗ[ℂ]
      (Fin n → (LudersSpace d →L[ℂ] LudersSpace d)) :=
    LinearEquiv.piCongrRight fun _ => e.toLinearEquiv
  have positive (M : Matrix (Fin d) (Fin d) ℂ) :
      GudderLuders.IsPositive (e M) ↔ M.PosSemidef := matrixOperator_positive_iff M
  have normalized :
      (∑ x, (e (K x)).comp (e (K x))) = ContinuousLinearMap.id ℂ (LudersSpace d) := by
    change (∑ x, e (K x) * e (K x)) = 1
    simpa only [map_sum, map_mul, map_one] using congrArg (fun M => e M) hcomplete
  have subobservable (A : Fin n → Matrix (Fin d) (Fin d) ℂ) :
      GudderLuders.IsSubObservable (f A) ↔ IsSubObservable A := by
    change ((∀ x, GudderLuders.IsPositive (e (A x))) ∧
      GudderLuders.IsPositive (1 - ∑ x, e (A x))) ↔
      ((∀ x, (A x).PosSemidef) ∧ (1 - ∑ x, A x).PosSemidef)
    rw [show (1 - ∑ x, e (A x)) = e (1 - ∑ x, A x) by
      simp only [map_sub, map_one, map_sum]]
    simp only [positive]
  have inImage (A : Fin n → Matrix (Fin d) (Fin d) ℂ) :
      f A ∈ GudderLuders.ludersImage (fun x => e (K x)) ↔ A ∈ ludersImage K := by
    change (∃ a, (GudderLuders.IsPositive a ∧ GudderLuders.IsPositive (1 - a)) ∧
      f A = fun x => e (K x) * (a * e (K x))) ↔ _
    constructor
    · rintro ⟨a, ha, hA⟩
      obtain ⟨a, rfl⟩ := e.surjective a
      have hcomplement : (1 - a).PosSemidef := (positive (1 - a)).mp (by
        simpa only [map_sub, map_one] using ha.2)
      refine ⟨a, ⟨(positive a).mp ha.1, hcomplement⟩, ?_⟩
      funext x
      apply e.injective
      have hx := congrFun hA x
      change e (A x) = e (K x) * (e a * e (K x)) at hx
      simpa only [map_mul, mul_assoc] using hx
    · rintro ⟨a, ha, rfl⟩
      refine ⟨e a, ⟨(positive a).mpr ha.1, ?_⟩, ?_⟩
      · simpa only [map_sub, map_one] using (positive (1 - a)).mpr ha.2
      · funext x
        change e (K x * a * K x) = e (K x) * (e a * e (K x))
        simp only [map_mul, mul_assoc]
  -- Restrict the Hilbert-space assertion to the Euclidean spaces in the matrix claim.
  obtain ⟨hall, Z, hZ, ⟨hZsub, hZsum⟩, hcomplement, hclosure⟩ :=
    h (LudersSpace d) n (fun x => e (K x))
      (fun x => (positive (K x)).mpr (hK x)) normalized
  obtain ⟨Z, rfl⟩ := f.surjective Z
  refine ⟨?_, Z, (inImage Z).mp hZ, ⟨(subobservable Z).mp hZsub, ?_⟩, ?_, ?_⟩
  · intro A hA
    exact (subobservable A).mp (hall (f A) ((inImage A).mpr hA))
  · apply e.injective
    change (∑ x, e (Z x)) = 1 at hZsum
    simpa only [map_sum, map_one] using hZsum
  · intro A hA
    apply (inImage (Z - A)).mp
    rw [map_sub]
    exact hcomplement (f A) ((inImage A).mpr hA)
  · intro A hA B hB hAB
    have hsum := (subobservable (A + B)).mpr hAB
    rw [map_add] at hsum
    apply (inImage (A + B)).mp
    rw [map_add]
    exact hclosure (f A) ((inImage A).mpr hA) (f B) ((inImage B).mpr hB) hsum
