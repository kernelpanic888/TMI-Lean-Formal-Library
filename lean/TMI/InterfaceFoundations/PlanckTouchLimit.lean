import Std

/-!
# Planck Touch as a two-sided limit

The computable examples use rational values in units of a chosen positive
scale. Their admissibility as physical trajectories is a separate hypothesis.
-/

namespace TMI.InterfaceFoundations.PlanckTouchLimit

/-- Reciprocal tolerances suffice for convergence of a rational gap sequence. -/
def Approaches (gap : Nat → Rat) (target : Rat) : Prop :=
  ∀ k : Nat, 0 < k → ∃ N : Nat, ∀ n : Nat, N ≤ n →
    target - 1 / (k : Rat) < gap n ∧ gap n < target + 1 / (k : Rat)

/-- Step zero corresponds to n = 2 in the reader's graph. -/
def denominator (step : Nat) : Nat := step + 2

def gapAbove (step : Nat) : Rat := 1 + 1 / (denominator step : Rat)

def gapBelow (step : Nat) : Rat := 1 - 1 / (denominator step : Rat)

def deviation (step : Nat) : Rat := 1 / (denominator step : Rat)

/-- CODATA 2022 central value in metres, represented as an exact decimal input. -/
def codata2022Metres : Rat := 1616255 / (10 ^ 41 : Rat)

def toMetres (scale normalizedGap : Rat) : Rat := scale * normalizedGap

/-- For tolerance 1/k, every step at or after k has denominator greater than k. -/
theorem denominator_exceeds_tolerance_index {k step : Nat} (h : k ≤ step) :
    k < denominator step := by
  unfold denominator
  omega

example : gapAbove 0 = 3 / 2 := by native_decide
example : gapBelow 0 = 1 / 2 := by native_decide
example : deviation 18 = 1 / 20 := by native_decide
example : toMetres codata2022Metres (gapBelow 18) =
    30708845 / (2 * 10 ^ 42 : Rat) := by native_decide

end TMI.InterfaceFoundations.PlanckTouchLimit
