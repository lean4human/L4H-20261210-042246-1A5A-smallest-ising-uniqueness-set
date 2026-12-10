import Mathlib

open scoped BigOperators

/-- Interpret the two cube coordinates as real signs. -/
def IsingUniquenessTarget.sgn (b : Bool) : ℝ := if b then 1 else -1

/-- The Walsh function indexed by the coordinate set L. -/
def IsingUniquenessTarget.walsh {k : ℕ} (L : Finset (Fin k)) (x : Fin k → Bool) : ℝ :=
  ∏ j ∈ L, IsingUniquenessTarget.sgn (x j)

/-- The real span of Walsh functions of degree at most q. -/
def IsingUniquenessTarget.walshSpace (k q : ℕ) : Submodule ℝ ((Fin k → Bool) → ℝ) :=
  Submodule.span ℝ {f | ∃ L : Finset (Fin k), L.card ≤ q ∧ f = IsingUniquenessTarget.walsh L}

/-- A uniqueness set detects every nonzero nonnegative function in the span. -/
def IsingUniquenessTarget.IsSetOfUniqueness (k q : ℕ) (U : Finset (Fin k → Bool)) : Prop :=
  ∀ φ ∈ IsingUniquenessTarget.walshSpace k q, (∀ x, 0 ≤ φ x) →
    (∀ x ∈ U, φ x = 0) → φ = 0

/-- The least size of a uniqueness set for the nonnegative cone. -/
noncomputable def IsingUniquenessTarget.minUniqueness (k q : ℕ) : ℕ :=
  sInf {n | ∃ U : Finset (Fin k → Bool), U.card = n ∧
    IsingUniquenessTarget.IsSetOfUniqueness k q U}

/-- Conjecture 3.7 with its dimension ranges and the two-dimensional value. -/
def wishpool_target_prop : Prop :=
  (∀ k : ℕ, ∀ U : Finset (Fin k → Bool),
    IsingUniquenessTarget.IsSetOfUniqueness k 2 U → k + 1 ≤ U.card) ∧
  (∀ k : ℕ, 3 ≤ k → IsingUniquenessTarget.minUniqueness k 2 = k + 1) ∧
  IsingUniquenessTarget.minUniqueness 2 2 = 4
