import Mathlib.Dynamics.PeriodicPts.Defs

open scoped Function

/- The definitions follow the Apache-2.0 TrureTuring module
   D5.S1.Dynamics.Recurrence.VasilyevForceDivergenceRefutation. -/

/-- The positive integers represented as a subset of the natural numbers. -/
def VasilyevForceDivergence.P : Set ℕ := {x | 0 < x}

/-- The up step is the ceiling of three halves of the input. -/
def VasilyevForceDivergence.U (x : ℕ) : ℕ := (3 * x + 1) / 2

/-- The down step is the ceiling of half the input. -/
def VasilyevForceDivergence.D (x : ℕ) : ℕ := (x + 1) / 2

/-- The map goes up at a member of `S` and goes down elsewhere. -/
noncomputable def VasilyevForceDivergence.T (S : Set ℕ) (x : ℕ) : ℕ := by
  classical
  exact if x ∈ S then VasilyevForceDivergence.U x else VasilyevForceDivergence.D x

/-- Every superset within the positive integers gives at least one divergent orbit. -/
def VasilyevForceDivergence.ForceDivergent (A : Set ℕ) : Prop :=
  ∀ S : Set ℕ, S ⊆ VasilyevForceDivergence.P → A ⊆ S →
    ∃ x : ℕ, x ∈ VasilyevForceDivergence.P ∧
      ¬ ∃ t : ℕ, (VasilyevForceDivergence.T S)^[t] x ∈
        Function.periodicPts (VasilyevForceDivergence.T S)

/-- The set contains a whole up orbit from a positive vertex, including time zero. -/
def VasilyevForceDivergence.ContainsTail (A : Set ℕ) : Prop :=
  ∃ y : ℕ, y ∈ VasilyevForceDivergence.P ∧
    ∀ k : ℕ, VasilyevForceDivergence.U^[k] y ∈ A

/-- The proposition asked in Question 7.7. -/
def wishpool_target_prop : Prop :=
  ∀ A : Set ℕ, A ⊆ VasilyevForceDivergence.P →
    VasilyevForceDivergence.ForceDivergent A → VasilyevForceDivergence.ContainsTail A
