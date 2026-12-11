import Mathlib

def wishpool_target_prop : Prop :=
  ∀ s : ℕ, 0 < s → ∀ bound : ℕ,
    ∃ (n : ℕ) (hn : 0 < n) (X : Finset (Fin n → Real.Angle))
      (weight : (Fin n → Real.Angle) → ℝ),
      bound < n ∧
      X.card =
        Finset.sum (Finset.range (s + 1)) (fun j =>
          (Nat.choose (n - 1) j) ^ 2 * Nat.choose (n - 1 + (s - j)) (s - j)) ∧
      (∀ φ ∈ X, φ ⟨0, hn⟩ = 0 ∧ 0 ≤ weight φ) ∧
      ∀ a b : Fin (2 * s) → Fin n,
        let sameMultiplicities :=
          ∀ k : Fin n,
            (Finset.univ.filter (fun j => a j = k)).card =
              (Finset.univ.filter (fun j => b j = k)).card
        let moment :=
          Finset.sum X (fun φ =>
            (weight φ : ℂ) *
              (Real.Angle.toCircle
                (Finset.sum (Finset.univ : Finset (Fin (2 * s)))
                  (fun j => φ (a j) - φ (b j))) : ℂ))
        (sameMultiplicities → moment = 1) ∧ (¬ sameMultiplicities → moment = 0)
