module

public import Mathlib

@[expose] public section

/-! Statement of record (Palomar's Challenge): Soundararajan, *Moments of the Riemann
zeta-function* (arXiv:math/0612106), Corollary A, upper bound, with the Riemann
Hypothesis removed (it is a theorem of OAI's Lean proof of RH).

For every real `k > 0` and every `ε > 0`, there is `C` such that for all `T ≥ 2`,
`∫₀ᵀ |ζ(1/2 + it)|^(2k) dt ≤ C * T * (log T)^(k^2 + ε)`. -/
theorem soundararajan_zeta_moment_bound (k ε : ℝ) (hk : 0 < k) (hε : 0 < ε) :
    ∃ C : ℝ, ∀ T : ℝ, 2 ≤ T →
      ∫ t in (0 : ℝ)..T, ‖riemannZeta (1 / 2 + Complex.I * t)‖ ^ (2 * k)
        ≤ C * T * Real.log T ^ (k ^ 2 + ε) := by
  sorry
