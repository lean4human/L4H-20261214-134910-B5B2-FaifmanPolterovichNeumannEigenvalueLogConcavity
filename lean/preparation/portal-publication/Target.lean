import Mathlib

open MeasureTheory Set
open scoped BigOperators

private def neumannConvexBody {n : ℕ} (K : Set (Fin n → ℝ)) : Prop :=
  Convex ℝ K ∧ IsCompact K ∧ (interior K).Nonempty

/-- The action of the real power of `U diag(d) Uᵀ` in spectral coordinates. -/
private noncomputable def neumannMatrixPowerAction {n : ℕ} (U : Matrix (Fin n) (Fin n) ℝ)
    (d : Fin n → ℝ) (t : ℝ) (x : Fin n → ℝ) : Fin n → ℝ :=
  U.mulVec (fun i => Real.rpow (d i) t * (U.transpose.mulVec x) i)

private noncomputable def neumannCoordinateVector {n : ℕ} (i : Fin n) : Fin n → ℝ :=
  fun j => if j = i then 1 else 0

private noncomputable def neumannSquaredMass {n : ℕ} (Ω : Set (Fin n → ℝ))
    (u : (Fin n → ℝ) → ℝ) : ℝ :=
  ∫ x in Ω, (u x) ^ 2 ∂volume

private noncomputable def neumannDirichletEnergy {n : ℕ} (Ω : Set (Fin n → ℝ))
    (u : (Fin n → ℝ) → ℝ) : ℝ :=
  ∫ x in Ω, (∑ i : Fin n, (fderiv ℝ u x (neumannCoordinateVector i)) ^ 2) ∂volume

/-- The mean-zero Rayleigh infimum on a bounded convex domain.
Restrictions of globally C¹ functions give the same infimum as H¹ tests
by Sobolev extension, smooth approximation, and subtraction of the mean. -/
private noncomputable def firstNonzeroNeumannEigenvalue {n : ℕ} (Ω : Set (Fin n → ℝ)) : ℝ :=
  sInf {r : ℝ | ∃ u : (Fin n → ℝ) → ℝ,
    ContDiff ℝ 1 u ∧ (∫ x in Ω, u x ∂volume) = 0 ∧ 0 < neumannSquaredMass Ω u ∧
      r = neumannDirichletEnergy Ω u / neumannSquaredMass Ω u}

/-- Faifman–Polterovich, arXiv:2607.21539v2, Question 5.5. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n →
    ∀ (K : Set (Fin n → ℝ)), neumannConvexBody K →
      ∀ (U : Matrix (Fin n) (Fin n) ℝ) (d : Fin n → ℝ),
        U.transpose * U = 1 → (∀ i, 0 < d i) →
          ConcaveOn ℝ Set.univ (fun t : ℝ =>
            Real.log (firstNonzeroNeumannEigenvalue
              (interior (neumannMatrixPowerAction U d t '' K))))
