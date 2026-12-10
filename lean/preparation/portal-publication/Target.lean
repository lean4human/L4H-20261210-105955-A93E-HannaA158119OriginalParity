import Mathlib

open PowerSeries
open scoped BigOperators

noncomputable def a158119Summand (n : ℕ) : PowerSeries ℤ :=
  C (n.factorial : ℤ) * X ^ n *
    ∏ k ∈ Finset.range n, invOfUnit (1 + C (2 * (k + 1) : ℤ) * X) 1

/-- The original infinite OGF, interpreted coefficientwise. -/
noncomputable def a158119F : PowerSeries ℤ :=
  mk fun d => ∑ᶠ n : ℕ, coeff d (a158119Summand n)

private theorem a158119SummandOrder (n : ℕ) : (X : PowerSeries ℤ) ^ n ∣ a158119Summand n := by
  refine ⟨C (n.factorial : ℤ) *
    ∏ k ∈ Finset.range n, invOfUnit (1 + C (2 * (k + 1) : ℤ) * X) 1, ?_⟩
  dsimp [a158119Summand]
  ring

private theorem a158119FCoeff (d : ℕ) :
    coeff d a158119F = ∑ n ∈ Finset.range (d + 1), coeff d (a158119Summand n) := by
  classical
  rw [a158119F, coeff_mk]
  apply finsum_eq_sum_of_support_subset
  intro n hn
  change coeff d (a158119Summand n) ≠ 0 at hn
  simp only [Finset.mem_coe, Finset.mem_range]
  by_contra h
  exact hn (X_pow_dvd_iff.mp (a158119SummandOrder n) d (by omega))

private theorem a158119FZero : constantCoeff a158119F = 1 := by
  rw [← coeff_zero_eq_constantCoeff, a158119FCoeff]
  simp [a158119Summand]

private theorem a158119LinearUnit : IsUnit (coeff 1 (X * a158119F)) := by
  simp [coeff_zero_eq_constantCoeff, a158119FZero]

noncomputable def a158119Q : PowerSeries ℤ := (X * a158119F).substInvOfIsUnit a158119LinearUnit

/-- Formal substitution gives the normalized quotient. -/
noncomputable def a158119B : PowerSeries ℤ := a158119F.subst a158119Q

noncomputable def a158119Term (m : ℕ) : ℕ := (coeff (2 * m) a158119B).natAbs

def wishpool_target_prop : Prop := ∀ m : ℕ, Odd (a158119Term m) ↔ m = 0 ∨ ∃ j : ℕ, m = 2 ^ j
