module

public import Mathlib.Order.Monotone.Basic
public import Mathlib.Algebra.GCDMonoid.Nat

@[expose] public section

/-!
# Challenge Statement — Proof of Erdős Problem #892 (Part ii)

Erdős, Sárközy, and Szemerédi (1970, p. 42; see also Erdős 1980, p. 101; 1998;
Erdős Problem #892, Part ii) asked whether every strictly increasing sequence of positive integers
`b₀ < b₁ < ⋯` without nontrivial greatest-common-divisor relations `gcd(bᵢ, bⱼ) = bᵣ` (where
`bᵢ ∤ bⱼ` and `bⱼ ∤ bᵢ`, equivalently `i, j, r` pairwise distinct) admits a primitive sequence
`a₀ < a₁ < ⋯` (no term divides another) satisfying `aₙ ≪ bₙ` for all `n`.

We resolve this affirmatively with the explicit universal multiplicative constant `C = 16384`:
for every such sequence `b`, there exists a strictly increasing primitive sequence `a` with
`1 < aₙ` and `aₙ ≤ 16384 * bₙ` for all `n`.
-/

namespace Erdos892

/-- A sequence `a₀ < a₁ < ⋯` of positive integers is primitive if no term divides another. -/
def IsPrimitiveSeq (a : ℕ → ℕ) : Prop :=
  StrictMono a ∧ (∀ n, 0 < a n) ∧ ∀ i j, i ≠ j → ¬ a i ∣ a j

/-- There exist a primitive sequence `a` and a constant `c : ℕ` with `aₙ < c * bₙ` for all `n`. -/
def HasPrimitiveBelow (b : ℕ → ℕ) : Prop :=
  ∃ a, IsPrimitiveSeq a ∧ ∃ c : ℕ, ∀ n, a n < c * b n

/-- No nontrivial solution to `gcd(bᵢ, bⱼ) = bᵣ` (i.e. none with `bᵢ ∤ bⱼ` and `bⱼ ∤ bᵢ`,
following Erdős–Sárközy–Szemerédi 1970, p. 41). -/
def NoGcdSolution (b : ℕ → ℕ) : Prop :=
  ∀ i j r, ¬ b i ∣ b j → ¬ b j ∣ b i → Nat.gcd (b i) (b j) ≠ b r

/-- Synonym for `NoGcdSolution` used in the uniform-constant theorem. -/
def NoNontrivialGcd (b : ℕ → ℕ) : Prop :=
  ∀ i j k, ¬ b i ∣ b j → ¬ b j ∣ b i → Nat.gcd (b i) (b j) ≠ b k

/-- Affirmative resolution of Erdős Problem #892 (Part ii). -/
theorem erdos_892.parts.ii :
    ∀ b : ℕ → ℕ, StrictMono b → (∀ n, 0 < b n) → NoGcdSolution b → HasPrimitiveBelow b := by
  sorry

/-- Strengthened uniform resolution with universal constant `C = 16384` and `1 < aₙ`. -/
theorem erdos_892_part2_uniform :
    ∀ b : ℕ → ℕ, StrictMono b → (∀ n, 0 < b n) → NoNontrivialGcd b →
      ∃ a : ℕ → ℕ, StrictMono a ∧ (∀ n, 1 < a n) ∧ (∀ i j, i ≠ j → ¬ a i ∣ a j) ∧
        ∀ n, a n ≤ 16384 * b n := by
  sorry

/-- Equivalent pairwise-distinct-index (quasi-primitive) formulation with `aₙ ≤ 16384 * bₙ`. -/
theorem erdos_892_part2_quasi_primitive :
    ∀ b : ℕ → ℕ, StrictMono b → (∀ n, 0 < b n) →
      (∀ i j r, i ≠ j → i ≠ r → j ≠ r → Nat.gcd (b i) (b j) ≠ b r) →
      ∃ a : ℕ → ℕ, IsPrimitiveSeq a ∧ (∀ n, 1 < a n) ∧ ∀ n, a n ≤ 16384 * b n := by
  sorry

/-- Equivalence between `NoNontrivialGcd` and the pairwise-distinct-index formulation for strictly
increasing sequences. -/
theorem noNontrivialGcd_iff_pairwise_ne {b : ℕ → ℕ} (hb : StrictMono b) :
    NoNontrivialGcd b ↔ ∀ i j k, i ≠ j → i ≠ k → j ≠ k → Nat.gcd (b i) (b j) ≠ b k := by
  sorry

end Erdos892

end
