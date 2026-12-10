import Mathlib

open Finset

private def a186335Pairs (n : ℕ) : Finset (ℕ × ℕ) :=
  ((range (n + 1)).product (range (n + 1))).filter (fun p =>
    p.2 ≤ p.1 ∧ p.1 + p.2 ≤ n ∧ n - p.1 - p.2 ≤ p.1 - p.2)

private def a186335Term (n : ℕ) : ℤ :=
  ∑ p ∈ a186335Pairs n,
    ((p.1 - p.2).choose (n - p.1 - p.2) : ℤ) * (p.1.choose p.2 : ℤ) *
      ((2 * (n - p.1 - p.2)).choose (n - p.1 - p.2) : ℤ)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    (n : ℤ) * a186335Term n + (1 - 2 * (n : ℤ)) * a186335Term (n - 1) +
      5 * (1 - (n : ℤ)) * a186335Term (n - 2) +
      3 * (2 * (n : ℤ) - 3) * a186335Term (n - 3) +
      5 * ((n : ℤ) - 2) * a186335Term (n - 4) = 0
