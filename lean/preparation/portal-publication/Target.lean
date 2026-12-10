import Mathlib

/-- The indices of the summands in the canonical Zeckendorf representation. -/
def a370630Support (m : ℕ) : Finset ℕ := (Nat.zeckendorf m).toFinset

/-- The expansions share exactly one Fibonacci summand. -/
def a370630Adjacent (x y : ℕ) : Prop :=
  (a370630Support x ∩ a370630Support y).card = 1

/-- An eligible successor is positive, absent from the full prefix, and adjacent. -/
def a370630Eligible (a : ℕ → ℕ) (n m : ℕ) : Prop :=
  0 < m ∧ (∀ k, 1 ≤ k → k ≤ n → a k ≠ m) ∧ a370630Adjacent (a n) m

/-- The one-based greedy sequence is total and visits each positive integer exactly once. -/
def a370630IsGreedyPermutation (a : ℕ → ℕ) : Prop :=
  a 1 = 1 ∧
  (∀ n, 1 ≤ n → 0 < a n) ∧
  (∀ n, 1 ≤ n → a370630Eligible a n (a (n + 1)) ∧
    ∀ m, a370630Eligible a n m → a (n + 1) ≤ m) ∧
  (∀ i j, 1 ≤ i → 1 ≤ j → a i = a j → i = j) ∧
  ∀ m, 1 ≤ m → ∃ n, 1 ≤ n ∧ a n = m

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, a370630IsGreedyPermutation a
