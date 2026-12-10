import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum

open Polynomial
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let IsSourceTriangle (T : ℕ → ℕ → ℤ) : Prop :=
    (∀ n k, n < k → T n k = 0) ∧
    (∀ n, T n n = (n : ℤ) + 1) ∧
    (∀ n k, k < n → T n k = ∑ j ∈ Finset.Ico k n, T (n - 1) j * T j k)
  let IsSourcePolynomialTable (P : ℕ → ℤ → Polynomial ℤ) : Prop :=
    (∀ n, P n (n : ℤ) = X ^ n) ∧
    (∀ n, P n 0 = 1) ∧
    (∀ (n : ℕ) (k : ℤ), k < 0 ∨ (n : ℤ) < k → P n k = 0) ∧
    (∀ (n : ℕ) (k : ℤ), 0 < k → k < (n : ℤ) →
      P n k = P n (k - 1) + C (k + 1) * P (n - 1) k)
  (∃ T, IsSourceTriangle T) ∧
  (∃ P, IsSourcePolynomialTable P) ∧
  ∀ (T : ℕ → ℕ → ℤ) (P : ℕ → ℤ → Polynomial ℤ),
    IsSourceTriangle T → IsSourcePolynomialTable P → ∀ n : ℕ,
      (∑ k ∈ Finset.range (n + 1), C (T n k) * X ^ k) = P (n + 1) (n : ℤ)
