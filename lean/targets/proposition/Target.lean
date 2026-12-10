import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

open Finset Filter
open scoped BigOperators ENNReal Topology

def hoffmannStep {n : ℕ} [NeZero n] (ha : Bool) (x : Fin n → Bool) (i : Fin n) : Fin n → Bool :=
  fun j =>
    if (x (i - 1) != x i) ||
        ((x (i + 1) != x (i + 2)) && (!ha || (x i == x (i + 1)))) then
      if j = i ∨ j = i + 1 then !x j else x j
    else x j

private def hoffmannLive {n : ℕ} [NeZero n] (x : Fin n → Bool) : ℚ :=
  if ∀ i, x i = x 0 then 0 else 1

private def hoffmannAdvance {n : ℕ} [NeZero n] (ha : Bool) (f : (Fin n → Bool) → ℚ)
    (x : Fin n → Bool) : ℚ :=
  (∑ i : Fin n, f (hoffmannStep ha x i)) / n

private def hoffmannEvolve {n : ℕ} [NeZero n] (ha : Bool) (f : (Fin n → Bool) → ℚ) :
    ℕ → (Fin n → Bool) → ℚ
  | 0 => f
  | t + 1 => hoffmannAdvance ha (hoffmannEvolve ha f t)

def hoffmannSurvival {n : ℕ} [NeZero n] (ha : Bool) (t : ℕ) (x : Fin n → Bool) : ℚ :=
  hoffmannEvolve ha hoffmannLive t x

noncomputable def hoffmannClassificationTime (n : ℕ) [NeZero n] (ha : Bool) : ℝ≥0∞ :=
  ∑' t : ℕ, ENNReal.ofReal ((∑ x : Fin n → Bool, (hoffmannSurvival ha t x : ℝ)) / (2 : ℝ)^n)

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) [NeZero n], Odd n → hoffmannClassificationTime n false = hoffmannClassificationTime n true
