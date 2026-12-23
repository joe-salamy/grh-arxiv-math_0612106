# Soundararajan, *Moments of the Riemann zeta-function* (arXiv:math/0612106)

The paper proves, assuming the Riemann Hypothesis, the upper bound of Corollary A:
for every real `k > 0` and every `ε > 0`,
`∫₀ᵀ |ζ(1/2+it)|^(2k) dt ≤ C_{k,ε} T (log T)^(k^2+ε)` for all `T ≥ 2`
(and, independently, the classical lower bound `≫_k T (log T)^(k^2)` due to Ramachandra).
The statement in `Claim.lean` is this upper bound with the RH hypothesis removed.

The hypothesis is discharged by `OAI.NumberTheory.ExtendedRiemannHypothesis.riemannHypothesis`,
the Lean proof of the Riemann hypothesis (OpenAI's ERH proof ported to this Mathlib revision).
The formalization of Soundararajan's conditional argument is in `ClaimProof/ZetaMoments/`
(adapted from Touko Ursin's `ToukoUrsin/zeta-moments`, Apache-2.0; see its LICENSE/NOTICE),
whose `ZetaMoments.soundararajan_moment_bound_of_RH` takes `RiemannHypothesis` as an explicit
argument and uses only the standard Lean axioms.

## Provenance

The conditional argument is ported from https://github.com/ToukoUrsin/zeta-moments at commit 99c80b785807fef90d80ebc20e7f540f4fe40504. The files under ClaimProof/ZetaMoments/ (Soundararajan's conditional argument, Apache-2.0, Copyright 2026 Touko Ursin) and ClaimProof/PrimeNumberTheoremAnd/ are taken from this commit. The latter files were in turn copied there from AlexKontorovich/PrimeNumberTheoremAnd, commit 471f10c8164d59ed782680c5cd5d884e632e43c9 (Apache-2.0), according to the upstream NOTICE. Changes: module headers and import paths were adapted; the final section of Soundararajan.lean, whose theorems rely on the upstream axiom riemannHypothesis, was removed; the files for Harper's bound, Statement.lean and Upstream.lean (the axiom) were not taken. ClaimProof.lean, which applies soundararajan_moment_bound_of_RH to the Lean proof of the Riemann Hypothesis, is new. The upstream LICENSE and NOTICE are kept as ClaimProof/LICENSE-ZetaMoments and ClaimProof/NOTICE-ZetaMoments. Its licence and notices are in `ClaimProof/`.
