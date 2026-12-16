import Mathlib

open scoped Classical

noncomputable def E654NoFourConcyclic (points : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ (center : EuclideanSpace ℝ (Fin 2)) (radius : ℝ),
    (points.filter fun point => dist point center = radius).card ≤ 3

noncomputable def E654PinnedDistanceCount
    (points : Finset (EuclideanSpace ℝ (Fin 2))) (point : EuclideanSpace ℝ (Fin 2)) : ℕ :=
  ((points.erase point).image fun other => dist point other).card

noncomputable def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ,
    ∀ n : ℕ, N ≤ n →
      ∀ points : Finset (EuclideanSpace ℝ (Fin 2)), points.card = n →
        E654NoFourConcyclic points →
        ∃ point ∈ points, (1 - ε) * (n : ℝ) < (E654PinnedDistanceCount points point : ℝ)
