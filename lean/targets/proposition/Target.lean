import Mathlib

/- Definitions adapted from TrureTuring revision 127a4c4469f9961df7d842b65d95551a569210a7.
   The probability and coefficient conditions follow Gayrard's Conjecture 1.4. -/
open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal Topology

noncomputable def GayrardMixedMemoryTarget.alpha (K : ℕ) : ℝ :=
  ((2 : ℝ) ^ (K - 1))⁻¹ * (Nat.choose (K - 1) ((K - 1) / 2) : ℝ)

def GayrardMixedMemoryTarget.allowable {n : ℕ} (c : Composition n) : Prop :=
  c.blocks ≠ [] ∧ (∀ a ∈ c.blocks.dropLast, 2 ≤ a ∧ Even a) ∧
    Odd (c.blocks.getLastD 0)

noncomputable def GayrardMixedMemoryTarget.gamma {n : ℕ} (c : Composition n) (k : Fin c.length) : ℝ :=
  ((c.blocks.take (k.val + 1)).map GayrardMixedMemoryTarget.alpha).prod

def GayrardMixedMemoryTarget.hierarchySystem {n : ℕ} (F : ℝ → ℝ) (c : Composition n) : Prop :=
  ∀ k : Fin c.length, k.val + 1 < c.length →
    2 * deriv F (GayrardMixedMemoryTarget.gamma c k) >
      ∑ r : Fin c.length, if k < r then (c.blocksFun r : ℝ) * deriv F (GayrardMixedMemoryTarget.gamma c r) else 0

noncomputable def GayrardMixedMemoryTarget.blockVector {n : ℕ} (c : Composition n) (μ : ℕ) : ℝ :=
  if h : μ < n then GayrardMixedMemoryTarget.gamma c (c.index ⟨μ,h⟩) else 0

noncomputable def GayrardMixedMemoryTarget.coefficientSet (n : ℕ) (F : ℝ → ℝ) (M : ℕ) : Set (Fin M → ℝ) := by
  classical
  exact {m | ∃ c : Composition n, GayrardMixedMemoryTarget.allowable c ∧ GayrardMixedMemoryTarget.hierarchySystem F c ∧
    ∃ π : Equiv.Perm (Fin M), ∃ ε : Fin M → ℝ,
      (∀ μ, ε μ = -1 ∨ ε μ = 1) ∧
      ∀ μ, m μ = (ε μ) ^ (if ∀ x, deriv F (-x) = -deriv F x then 1 else 2) *
        GayrardMixedMemoryTarget.blockVector c (π μ).val}

noncomputable def GayrardMixedMemoryTarget.memorySpin {Ω : Type*} (F : ℝ → ℝ) (M : ℕ → ℕ) (m : ℕ → ℝ)
    (ξ : ℕ → ℕ → Ω → ℝ) (N i : ℕ) (ω : Ω) : ℝ :=
  Real.sign (∑ μ ∈ Finset.range (M N), ξ μ i ω * deriv F (m μ) *
    (if m μ ≠ 0 then 1 else 0))

def GayrardMixedMemoryTarget.mixedMemory {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (n : ℕ) (F : ℝ → ℝ) (M : ℕ → ℕ) (m : ℕ → ℝ) (ξ : ℕ → ℕ → Ω → ℝ) : Prop :=
  (∀ N i, i < N → ∀ᵐ ω ∂P,
    GayrardMixedMemoryTarget.memorySpin F M m ξ N i ω = -1 ∨ GayrardMixedMemoryTarget.memorySpin F M m ξ N i ω = 1) ∧
  ∃ V : Finset ℕ, V.card = n ∧
    (∀ N, V ⊆ Finset.range (M N) ∧
      ∀ μ ∈ Finset.range (M N), m μ ≠ 0 ↔ μ ∈ V) ∧
    (∀ μ ∈ V, ∀ᵐ ω ∂P,
      Tendsto (fun N : ℕ => (N : ℝ)⁻¹ * ∑ i ∈ Finset.range N,
        ξ μ i ω * GayrardMixedMemoryTarget.memorySpin F M m ξ N i ω) atTop (𝓝 (m μ))) ∧
    (∀ μ, (∃ N, μ < M N) → μ ∉ V → ∀ᵐ ω ∂P,
      Tendsto (fun N : ℕ => (N : ℝ)⁻¹ * ∑ i ∈ Finset.range N,
        ξ μ i ω * GayrardMixedMemoryTarget.memorySpin F M m ξ N i ω) atTop (𝓝 0))

def wishpool_target_prop : Prop :=
  ∀ (Ω : Type) [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    (ξ : ℕ → ℕ → Ω → ℝ),
    (∀ μ i, Measurable (ξ μ i)) →
    iIndepFun (fun p : ℕ × ℕ => ξ p.1 p.2) P →
    (∀ μ i, P {ω | ξ μ i ω = 1} = 1/2 ∧ P {ω | ξ μ i ω = -1} = 1/2) →
    ∀ (F : ℝ → ℝ), ContDiff ℝ ⊤ F → (∀ x, 0 < x → 0 < deriv F x) →
    ∀ (n : ℕ), Odd n → ∀ (M : ℕ → ℕ), Monotone M → (∀ N, n ≤ M N) →
    ∀ (m : ℕ → ℝ), (∀ μ, -1 ≤ m μ ∧ m μ ≤ 1) →
      (GayrardMixedMemoryTarget.mixedMemory P n F M m ξ ↔
        ∀ N, (fun μ : Fin (M N) => m μ.val) ∈ GayrardMixedMemoryTarget.coefficientSet n F (M N))
