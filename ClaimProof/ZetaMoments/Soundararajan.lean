module

/-
Copyright 2026 Touko Ursin.
Released under the Apache License, Version 2.0; see the file LICENSE.
-/
public import ClaimProof.ZetaMoments.PFb.Main
public import ClaimProof.ZetaMoments.DDa.Main
public import ClaimProof.ZetaMoments.OSb.Main
public import ClaimProof.ZetaMoments.EFa.Main
public import ClaimProof.ZetaMoments.LZa.Main
public import ClaimProof.ZetaMoments.DPa.Main
public import ClaimProof.ZetaMoments.MUb.Main
public import ClaimProof.ZetaMoments.PI.Main
public import ClaimProof.ZetaMoments.SP.Main
public import ClaimProof.ZetaMoments.LDc.Main
public import ClaimProof.ZetaMoments.MDb.Main
public import ClaimProof.ZetaMoments.MB.Main

@[expose] public section

/-!
# Soundararajan's upper bound for the moments of the Riemann zeta function

K. Soundararajan, *Moments of the Riemann zeta function*, Ann. of Math. 170 (2009), arXiv:math/0612106.

This file composes the milestone theorems (each proved in its own directory) into:
* the unconditional ingredients (partial fractions of ζ'/ζ, the smoothed explicit formula, moments of
  Dirichlet polynomials over primes, Mertens-type bounds);
* under RH: the Proposition (upper bound for log |ζ(1/2+it)| by a short Dirichlet polynomial), the
  large-deviation bound, and the moment bound with exponent k² + ε.

Theorems named ..._of_RH take RiemannHypothesis as an explicit hypothesis and use no axiom beyond
Lean's three standard ones. The versions without hypothesis use the single axiom
riemannHypothesis of Upstream.lean.
-/

namespace ZetaMoments

open Complex

/-! ## Unconditional ingredients -/

theorem partialFractions : PartialFractions := PFb.partialFractions
theorem logDerivDeriv : LogDerivDeriv := DDa.logDerivDeriv partialFractions
theorem oneSidedBound : OneSidedBound := OSb.oneSidedBound partialFractions
/-- Soundararajan's Lemma 1 (smoothed explicit formula), unconditional. -/
theorem explicitFormula : ExplicitFormula := EFa.explicitFormula partialFractions logDerivDeriv
/-- Soundararajan's Lemma 3, unconditional. -/
theorem dirichletPolyMoment : DirichletPolyMoment := DPa.dirichletPolyMoment
theorem mertensUpper : MertensUpper := MUb.mertensUpper
theorem primeRecipInterval : PrimeRecipInterval := PI.primeRecipInterval
theorem soundPolySplit : SoundPolySplit := SP.soundPolySplit

/-! ## Under RH -/

/-- Soundararajan's Proposition, assuming RH. -/
theorem logZetaUpperBound_of_RH (hRH : RiemannHypothesis) : LogZetaUpperBound :=
  LZa.logZetaUpperBound hRH logDerivDeriv oneSidedBound explicitFormula

/-- Large deviations of log |ζ(1/2+it)|, assuming RH. -/
theorem largeDeviation_of_RH (hRH : RiemannHypothesis) : LargeDeviation :=
  LDc.largeDeviation (logZetaUpperBound_of_RH hRH) dirichletPolyMoment mertensUpper
    primeRecipInterval soundPolySplit

theorem momentDyadic_of_RH (hRH : RiemannHypothesis) : MomentDyadic :=
  MDb.momentDyadic (largeDeviation_of_RH hRH)

theorem momentBound_of_RH (hRH : RiemannHypothesis) : MomentBound :=
  MB.momentBound (momentDyadic_of_RH hRH)

/-- **Soundararajan's moment bound, assuming RH as a hypothesis.** -/
theorem soundararajan_moment_bound_of_RH (hRH : RiemannHypothesis) (k ε : ℝ) (hk : 0 < k)
    (hε : 0 < ε) :
    ∃ C : ℝ, ∀ T : ℝ, 2 ≤ T →
      ∫ t in (0 : ℝ)..T, ‖riemannZeta (1 / 2 + I * t)‖ ^ (2 * k)
        ≤ C * T * Real.log T ^ (k ^ 2 + ε) :=
  momentBound_of_RH hRH k ε hk hε

end ZetaMoments
