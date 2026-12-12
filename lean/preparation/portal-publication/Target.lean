import Mathlib

def wishpool_target_prop : Prop :=
  let abundancy : ℕ → ℚ := fun m =>
    (↑(Finset.sum (Nat.divisors m) (fun d => d)) : ℚ) / (m : ℚ)
  let k : ℕ → ℚ := fun j => abundancy (2 ^ j + 1)
  ∀ p : ℕ, Nat.Prime p → Odd p →
    ∀ B : ℕ, ∃ j : ℕ,
      B ≤ j ∧ 0 < j ∧ p ∣ j ∧
        (∀ i : ℕ, 0 < i → i < j → k i < k j)
