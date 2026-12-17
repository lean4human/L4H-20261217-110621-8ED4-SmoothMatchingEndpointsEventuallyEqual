import Mathlib

def isLogSmooth (n d : ℕ) : Prop :=
  ∀ p : ℕ, Nat.Prime p → p ∣ d → (p : ℝ) ≤ Real.log (n : ℝ)

def hasDistinctMultiples (n M : ℕ) (S : Set ℕ) : Prop :=
  n ≤ M ∧
    ∃ b : ℕ → ℕ,
      Set.InjOn b S ∧
        ∀ d ∈ S, n < b d ∧ b d ≤ M ∧ d ∣ b d

noncomputable def leastMatchingEndpoint (n : ℕ) (S : Set ℕ) : ℕ :=
  sInf {M : ℕ | hasDistinctMultiples n M S}

noncomputable def f (n : ℕ) : ℕ :=
  leastMatchingEndpoint n (Set.Icc 1 n)

noncomputable def f0 (n : ℕ) : ℕ :=
  leastMatchingEndpoint n (Set.Icc 1 n ∩ {d : ℕ | isLogSmooth n d})

/-- Section 6, printed page 160: equality for all sufficiently large n.
For either selected set, b(d) = (n + 1) * d gives a feasible endpoint
(n + 1) * n. The feasible natural endpoints have a least element.
The paper also asks a separate, weaker question about almost all n. -/
def wishpool_target_prop : Prop :=
  ∃ N : ℕ, ∀ n : ℕ, N ≤ n → f0 n = f n
