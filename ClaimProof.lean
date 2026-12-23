module

public import Mathlib
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Main
public import ClaimProof.ZetaMoments.Soundararajan

@[expose] public section

/-! Proof of `soundararajan_zeta_moment_bound`: Soundararajan's conditional bound
(from `ClaimProof.ZetaMoments.Soundararajan.soundararajan_moment_bound_of_RH`)
applied to OAI's Lean proof of the Riemann hypothesis. -/
theorem soundararajan_zeta_moment_bound (k ε : ℝ) (hk : 0 < k) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ T : ℝ, 2 ≤ T →
      ∫ t in (0 : ℝ)..T, ‖riemannZeta (1 / 2 + Complex.I * t)‖ ^ (2 * k)
        ≤ C * T * Real.log T ^ (k ^ 2 + ε) :=
  ZetaMoments.soundararajan_moment_bound_of_RH
    OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis k ε hk hε
