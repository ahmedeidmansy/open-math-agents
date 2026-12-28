import Mathlib

/-!
# The Schur-van der Waerden number `SW(14)`: is it `379`?

Source: https://lefttosolve.com/p/schur-van-der-waerden-number-sw-14 (community proposal by
Kevin Buehler, with AI assistance; proposal text CC BY-SA 4.0)

For an integer `t ≥ 2`, let `SW(t)` be the least positive integer `N` such that every red/blue
colouring of `{1, …, N}` contains either
- red `x, y, z` with `x + y = z` (the case `x = y` is allowed), or
- a blue `t`-term arithmetic progression (common difference at least `1`).

Question. Is `SW(14) = 379`?

Conventions:
- The yes/no question is stated in the affirmative, as it is asked: `SW(14) = 379`. A disproof of
  `main` answers it in the negative.
- `t`, `N` and the points coloured are natural numbers; `{1, …, N}` is `Finset.Icc 1 N`, so `0` is
  never a point and every Schur triple has `x, y ≥ 1`.
- A red/blue colouring of `{1, …, N}` is given by its set `R ⊆ Finset.Icc 1 N` of red points; the
  blue points are `Finset.Icc 1 N \ R`. Every colouring arises from exactly one such `R`.
- A red Schur triple is `x, y, z ∈ R` with `x + y = z`. The variables `x` and `y` range
  independently, so `x = y` is allowed.
- A blue `t`-term arithmetic progression is `a, a + d, …, a + (t - 1) d`, that is the terms
  `a + i * d` for `i < t`, with common difference `d ≥ 1`, all of them in `Finset.Icc 1 N \ R`.
- `SW(t)` is the least positive `N` that forces the pattern. `SW(14) = 379` is therefore stated as
  its defining property: `379` forces the pattern, and no smaller positive `N` does. This is the
  question `Is SW(14) = 379?` and not a weaker or a stronger claim.
- The certified values `SW(2), …, SW(12)`, the bound `SW(13) ≥ 350` and the lower bounds the source
  quotes are known results and evidence, not part of the question, and are not stated here.

Credit: @ahmedeidmansy
-/

namespace OMA.S_schur_van_der_waerden_number_sw_14

/-- `R` contains a Schur triple: `x, y, z ∈ R` with `x + y = z`, where `x = y` is allowed. -/
def HasSchurTriple (R : Finset ℕ) : Prop :=
  ∃ x ∈ R, ∃ y ∈ R, ∃ z ∈ R, x + y = z

/-- `B` contains a `t`-term arithmetic progression `a, a + d, …, a + (t - 1) d` with common
difference `d ≥ 1`. -/
def HasAP (B : Finset ℕ) (t : ℕ) : Prop :=
  ∃ a d : ℕ, 1 ≤ d ∧ ∀ i < t, a + i * d ∈ B

/-- `N` forces the pattern for `t`: every red/blue colouring of `{1, …, N}`, given by its set `R`
of red points (the blue points being `Finset.Icc 1 N \ R`), has a red Schur triple or a blue
`t`-term arithmetic progression. `SW(t)` is the least positive `N` with this property. -/
def Forces (t N : ℕ) : Prop :=
  ∀ R : Finset ℕ, R ⊆ Finset.Icc 1 N → HasSchurTriple R ∨ HasAP (Finset.Icc 1 N \ R) t

/-- `SW(14) = 379`: `379` forces the pattern, and no smaller positive `N` does. By the definition of
`SW` this is the same claim as `SW 14 = 379`. -/
theorem main : Forces 14 379 ∧ ∀ N : ℕ, 0 < N → N < 379 → ¬ Forces 14 N := by sorry

end OMA.S_schur_van_der_waerden_number_sw_14
