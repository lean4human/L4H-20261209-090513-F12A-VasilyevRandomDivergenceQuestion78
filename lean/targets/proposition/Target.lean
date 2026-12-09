import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.Probability.Distributions.Bernoulli
import Mathlib.Probability.Independence.InfinitePi

open Filter MeasureTheory ProbabilityTheory
open scoped Function unitInterval

/-- The vertices of the up-down graph are the positive integers. -/
abbrev VasilyevQuestion78.Positive := {x : ℕ // 0 < x}

/-- Each positive integer receives a single independent Bernoulli label. -/
noncomputable def VasilyevQuestion78.siteLaw (p : I) :
    Measure (VasilyevQuestion78.Positive → Bool) :=
  Measure.infinitePi (fun _ : VasilyevQuestion78.Positive => bernoulliMeasure true false p)

/-- The set of sites whose label selects the up step. -/
def VasilyevQuestion78.upSites (s : VasilyevQuestion78.Positive → Bool) : Set ℕ :=
  {x | ∃ hx : 0 < x, s ⟨x, hx⟩ = true}

/-- Vasilyev's two ceiling steps in natural-number division. -/
noncomputable def VasilyevQuestion78.upDownMap (s : VasilyevQuestion78.Positive → Bool)
    (x : VasilyevQuestion78.Positive) : VasilyevQuestion78.Positive := by
  classical
  refine ⟨if x.val ∈ VasilyevQuestion78.upSites s then (3 * x.val + 1) / 2
    else (x.val + 1) / 2, ?_⟩
  have hx : 0 < x.val := x.property
  split <;> omega

/-- Vasilyev, arXiv:2611.20344v2, Question 7.8, with the range of Proposition 3.9(b). -/
def wishpool_target_prop : Prop :=
  ∀ (p : I), 0 < (p : ℝ) → (p : ℝ) < 1 → Real.log 2 / Real.log 3 < (p : ℝ) →
    VasilyevQuestion78.siteLaw p {s | ∃ x : VasilyevQuestion78.Positive,
      Tendsto (fun n => ((VasilyevQuestion78.upDownMap s)^[n] x).val) atTop atTop} = 1
