import Mathlib.Algebra.Divisibility.Units
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.PowerSeries.Basic

open scoped BigOperators Polynomial

/-- Motzkin path weights from (1.1), with all horizontal steps weighted by t. -/
noncomputable def ciglerColumnMoment : ℕ → ℕ → ℤ[X]
  | 0, k => if k = 0 then 1 else 0
  | n + 1, k =>
      (if k = 0 then 0 else ciglerColumnMoment n (k - 1)) +
        Polynomial.X * ciglerColumnMoment n k + ciglerColumnMoment n (k + 1)

/-- The determinant in (1.4), including the empty determinant. -/
noncomputable def ciglerColumnHankel (k m n : ℕ) : ℤ[X] :=
  (Matrix.of fun i j : Fin n => ciglerColumnMoment (m + i.val + j.val) k).det

/-- The Lucas polynomials of (1.16) in the coefficient variable t. -/
noncomputable def ciglerColumnLucas : ℕ → ℤ[X]
  | 0 => 2
  | 1 => Polynomial.X
  | r + 2 => Polynomial.X * ciglerColumnLucas (r + 1) - ciglerColumnLucas r

/-- The two cases in (1.28), with the sign written as in (1.26). -/
noncomputable def ciglerColumnFactor (k r : ℕ) : (ℤ[X])[X] :=
  let e : ℤ[X] := (-1) ^ (k + 1).choose 2
  if r = 0 then 1 - Polynomial.C e * Polynomial.X ^ (k + 1)
  else 1 - Polynomial.C (e * ciglerColumnLucas r) * Polynomial.X ^ (k + 1) +
    Polynomial.X ^ (2 * (k + 1))

/-- The denominator in (1.30), of x-degree (k + 1) * (m + 1 + (m + 1).choose 3). -/
noncomputable def ciglerColumnDenominator (k m : ℕ) : (ℤ[X])[X] :=
  ∏ j ∈ Finset.range (m / 2 + 1),
    ciglerColumnFactor k ((k + 1) * (m - 2 * j)) ^ (1 + j * (m - j))

/-- Denominator sharpness in the dossier's range k ≥ 0 and m ≥ 1.
The equality fixes the integral numerator and its coefficient of x^0 to one.
Relative primality asks that every common divisor be a unit. -/
def wishpool_target_prop : Prop :=
  ∀ k m : ℕ, 1 ≤ m → ∃ R : (ℤ[X])[X],
    (R : PowerSeries ℤ[X]) =
        (ciglerColumnDenominator k m : PowerSeries ℤ[X]) *
          PowerSeries.mk (ciglerColumnHankel k m) ∧
      R.natDegree = (m + 1).choose 3 + k * (m.choose 1 + m.choose 2 + m.choose 3) ∧
      IsRelPrime R (ciglerColumnDenominator k m)
