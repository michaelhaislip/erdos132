# Partial formal verification

Lean4.24.0; mathlib commit f897ebcf72cd16f89ab4577d0c826cd14afaafc7.
The lakefile pins this commit; lean-toolchain pins Lean. From this directory:

```
lake update
lake exe cache --repo=leanprover-community/mathlib4 get
lake env lean Critical.lean
```

These commands may require network access and prior Lean installation; the
ordinary python verification command is offline and does not run them.
evidence/lean_downloads.json records the historical official release/archive
URLs and hashes. evidence/lean_check.json and lean_check.txt summarize a fresh
14 December2026 compiler run using the existing cache. That is not a fresh
dependency bootstrap or different-OS reproduction.

The eight interfaces are powerMapFactorization, powerMapBranches,
oddExponentSquareOne, antisymmetricInjective, compatibilityBranches,
twoPowerEquationsBranches, squareHasEvenValuation and oddValuationObstructsSquare.
All compiled with ordinary Lean axioms and no observed warning/sorry. The last
valuation result assumes agreement of supplied valuations under an embedding;
the unramified cyclotomic instance is not constructed. Likewise the squaring
equations are hypotheses, not a constructed cyclotomic automorphism. The
relative conductor lemma, external classification and main theorems remain
informal/external. This is useful partial kernel verification, not whole-theorem
formalization or independent human review.
