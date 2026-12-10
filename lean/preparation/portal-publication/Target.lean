import Mathlib

open PowerSeries

/-- The defining series equation of OEIS A369083, with the denominator cleared. -/
def HannaA369083.IsGF (A : PowerSeries ℤ) : Prop :=
  constantCoeff A = 1 ∧
    4 * (A - 1) = X * (5 * A ^ 2 - (rescale (-1) A) ^ 2)

/-- Hanna's binomial parity conjecture for the series of OEIS A369083. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℤ, HannaA369083.IsGF A) ∧
    ∀ A : PowerSeries ℤ, HannaA369083.IsGF A →
      ∀ n : ℕ, coeff n A % 2 = (Nat.choose (4 * n + 3) n : ℤ) % 2
