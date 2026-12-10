import Mathlib.RingTheory.MvPowerSeries.Inverse
import Mathlib.Data.Fintype.Powerset
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.SplitIfs

open scoped BigOperators
open MvPowerSeries

/-- The exponent vector of a squarefree monomial indexed by a vertex subset. -/
noncomputable def EvenHypergraphTarget.indicator {n : ℕ} (S : Finset (Fin n)) :
    Fin n →₀ ℕ :=
  Finsupp.onFinset S (fun v => if v ∈ S then 1 else 0) (by simp)

/-- The signed multivariate independence polynomial, viewed as a formal series. -/
noncomputable def EvenHypergraphTarget.signedIndependence {n : ℕ}
    (E : Finset (Finset (Fin n))) : MvPowerSeries (Fin n) ℚ := by
  letI := @Finset.decidableDforallFinset
  exact ∑ S ∈ Finset.univ.powerset.filter (fun S => ∀ e ∈ E, ¬e ⊆ S),
    monomial (EvenHypergraphTarget.indicator S) ((-1 : ℚ) ^ S.card)

/-- Simplicity as in Definition 2(1), with the edge cardinality and inclusion conditions. -/
def EvenHypergraphTarget.SourceSimple {n : ℕ} (E : Finset (Finset (Fin n))) : Prop :=
  (∀ e ∈ E, 2 ≤ e.card) ∧ (∀ e ∈ E, ∀ f ∈ E, e ⊆ f → e = f)

/-- Conjecture 1 and §8.1 of arXiv:2507.20847v1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → ∀ E : Finset (Finset (Fin n)), EvenHypergraphTarget.SourceSimple E →
    ((∀ m : Fin n →₀ ℕ, 0 ≤ coeff m (EvenHypergraphTarget.signedIndependence E)⁻¹) ↔
      ∀ e ∈ E, Even e.card)
