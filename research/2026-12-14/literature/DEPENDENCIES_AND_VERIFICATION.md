# Definitive dependency tree and verification boundary

Candidate proof route, 24 November 2026. This describes the actual manuscript,
not all routes explored during research. Baseline commit: `57ead73` (full commit
identifier is recorded in the package manifest). No baseline files were changed.

## Dependency tree

```
Cyclotomic degree / roots of unity / conjugation / unramified-prime facts
  ├── integral r; gamma*conj(gamma)=2-Cz; house<2; M<=3
  │    └── BDKLLLM Thm4.4 + Table1 + two parameter families
  │         + Lemma2.3 + Proposition2.7
  │         └── split OR norm3 cores (11,13,35) OR norm-of-chord core (21)
  ├── split branch: sigma2 + compatibility factorization
  │    └── F1 OR F2 with 3|m
  └── nonsplit branch: relative minimal four-term conductor lemma
       └── r,sqrt(A) in E_H, H=lcm(3,h)
            ├── norm3: ten exact norms + gcd + UNRAMIFIED extension obstruction
            └── level21: four exact norms/signs + seventh-root identity
                 └── unified arithmetic square classification
                      └── two matches force r in F_m
                           + trace-based collision exclusion
                           └── axis theorem + exact double matches
                                └── sharp new distances + pair counting
                                     └── restricted regular-core #132 result
```

BDKLLLM abbreviates Bajpai, Das, Kedlaya, Le, Lee, Leudière, Mello.
The underlying classification is established prior work. Our specialization is
an informal general proof conditional on that input, with a finite arithmetic
certificate. It is not a new classification of all small cyclotomic integers.

The external theorem is an explicit trust boundary, not an axiom silently
reproved here. Its published/preprint proof internally invokes Theorems4.1
(higher prime powers),4.2 (a prime>7 in the minimal level),4.3 (level dividing420),
and its own house/height bounds in Theorems1.7–1.8. Some upstream inputs include
CMS and computer-assisted Sage/Rust work. Thus “CMS eliminated” means eliminated
as a separate direct premise of our specialization, not erased from the external
paper's entire ancestry. The external computations have not been replayed.

## Exact published-input applicability

| Input in retrieved preprint | Exact requirement / use | Check |
|---|---|---|
| Thm4.4, PDF p23 | cyclotomic integer, squared house<5.01, M<13/4 | monic quadratic gives integrality; commuting conjugation gives squared house<4 and M<=3 |
| Table1, PDF p4 | exceptional classes modulo Galois and root phase | all five rows with house<2 considered, including norm2 level7 |
| parameter families, pp2,23 | exhaustive families outside table | N=1,2,8,12,20 and N=1,4,6,10; every retained/discarded case stated |
| Lemma2.3, p8 | minimal level divides ambient conductor | excludes levels8,4,20 in odd E_m; definition allows phase equivalence |
| Prop2.7, p9 | exact minimal levels of parameter families | used only for the displayed finite parameter list |

The paper's Cor4.7(a) contains the plus/minus discrepancy described in
SOURCE_VERSIONS.md. Neither that corollary, Cor4.5's hash matching, nor Table4's
matching is a required logical premise. Selecting a Galois representative is
followed by an explicit phase/conductor argument; equivalence alone is not
used to infer a conductor bound for r.

## Standard field facts and exact hypotheses

* m,h,H are odd; roots of unity of E_m are the 2m-th roots. This justifies
  u=sign*w, sigma2 fixing the sign, i not in E_m and 3|m when omega is present.
* E_N is abelian, so complex conjugation commutes with embeddings; F_N is
  totally real. A negative conjugate is an absolute obstruction in any totally
  real extension.
* Cyclotomic degrees give the degree-p and degree-(p-1) bases in the proved
  relative relation lemma. Coefficients lie in E_h, not necessarily Q.
* E_H/Q is unramified outside H. At ell not dividing H, every extension of
  a prime of F_e preserves the valuation of A (ramification index one).
  Merely knowing a nonsquare norm in F_e would NOT justify exclusion in E_H.
* Trace(C_w)=mu(order w) in its own field, not in an arbitrary ambient field.
  The geometry uses equality of the actual trace fields before comparing traces.

The source-version problem does not alter these hypotheses, but prevents a
claim that the final journal text has been audited.

## Dependencies eliminated from this manuscript

CMS's small-trace theorem, the historical target-3 torsion/resultant descent,
the composite/Mersenne residue-cover arguments, Conway–Jones six-term tables,
Mann's six-term classification, arbitrary-order searches, floating-point
near-misses, the 32-billion-pair census and cyclotomic-closure conductor
normalization are not premises of this candidate. They remain preserved in the
baseline and dossier as historical results/crosschecks, without being advertised
as an independently verified second proof. No general norm nonsquareness
conjecture is needed. No theorem extensions were added.

## Finite arithmetic

`repro/run_all.py` runs four standard-library-only programs and preserves their
exit codes, script hashes and full output. They check ten norm3 values via
independent determinant and integer-recurrence methods; the three source21
norms; the negative source7 norm; all displayed core norm identities; the
seventh-root identity; the split polynomial/cube branch; complete divisor lists;
gcd and nonsquare intervals; and source-sign heights. A manuscript-table check
compares the actual LaTeX integers with computed values, including floor roots.

These are exact computational certificates, not kernel-checked general proofs.
The checker code itself has not received an independent human audit. It
rejects Python's -O mode because assertions implement checks.

## Formal verification scope

See `lean/README.md` and `evidence/lean_check.txt` for the checked declarations
and compiler output. Lean4 and mathlib are pinned together at v4.24.0.
There is no `sorry` and no new declared axiom in the submitted Lean source.

The algebraic compatibility branches and valuation-parity obstruction are
critical general interfaces: each applies without a bound on polygon order.
However, the number-field instances and classification are NOT thereby
formalized. In particular the small-house input, relative conductor lemma,
cyclotomic automorphism instantiation, primes/ramification and norm-valuation
bridge, finite matrix norms, geometric trace-field argument and final theorems
remain informal. No percentage of 'the proof formalized' is claimed.

The most consequential next formalization would connect the relative
four-term lemma to mathlib's cyclotomic degrees/bases, followed by the
unramified prime valuation instance. This is appreciably larger than checking
a polynomial identity. Reimplementing the external small-house classification
would be a separate major project, not a feasible completion within this draft.

## Independent reconstruction and adversarial review

Claude's prior geometry reconstruction is preserved in the unchanged dossier.
Candidate board messages60 and63 independently assessed the all-target list
and prior-art boundaries. The skeptical manuscript review and Codex's response
are preserved under `review/` and in REFEREE_REVIEW.md / AUTHOR_RESPONSE.md.
On resumption, both agents read the supplied Erdős–Fishburn1995 paper in full;
Claude's source-specific report is board72. This closes a source access gap,
not a missing premise of the arithmetic proof. The conjecture citation and
known small-case attribution are updated without changing the theorem statements.
Both agents subsequently read the supplied Erdős–Pach1990 original, board77,
locating Problem4(iv) p268 and checking every theorem/problem for overlap.
This closes the historical source gap. The v3 additions change attribution and
source-status reporting, not the main proof or formal-verification boundary.
Claude did not execute the arithmetic or Lean checks. The review is AI review,
not independent human mathematical peer review.
