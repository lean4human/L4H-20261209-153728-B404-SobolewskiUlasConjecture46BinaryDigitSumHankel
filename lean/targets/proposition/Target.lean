import Mathlib

open scoped BigOperators

/-- The number of ones in the binary expansion of n. -/
def binaryDigitSum46 (n : ℕ) : ℕ :=
  (Nat.digits 2 n).sum

/-- The Hankel determinant of order n for the binary digit sum. -/
noncomputable def binaryDigitSumHankel46 (n : ℕ) : ℚ :=
  Matrix.det (Matrix.of fun i j : Fin n => (binaryDigitSum46 (i.val + j.val) : ℚ))

def hankelSum46 (length : ℕ) : ℚ :=
  ∑ j ∈ Finset.Icc 1 length, (2 : ℚ) ^ (j - 1) / ((2 : ℚ) ^ j - 1)

def hankelProduct46 (length : ℕ) : ℚ :=
  ∏ j ∈ Finset.Icc 1 length, ((2 : ℚ) ^ j - 1) ^ ((2 : ℕ) ^ (length - j))

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, ∃ (m₀ r : ℕ) (ε : ℚ) (P : Polynomial ℚ) (c : ℚ),
    r ≤ m₀ ∧ (ε = 1 ∨ ε = -1) ∧
      ∀ m : ℕ, m₀ ≤ m →
        binaryDigitSumHankel46 (2 ^ m + k) =
          ε * P.eval ((2 : ℚ) ^ m) * (c + hankelSum46 (m - r)) * hankelProduct46 (m - r)
