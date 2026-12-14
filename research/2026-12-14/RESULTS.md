# Results and evidence

The paper LaTeX is authoritative. Stable IDs are release-scoped identifiers, not registered persistent identifiers.

## OP-ARITH — Theorem 1.1

Assumptions: m odd; x,z in mu_m; z!=1; F_m=Q(zeta_m+zeta_m^-1). C_x=x+x^-1.

Statement: C_x^2+4-4C_z is square in F_m iff z=x^±1, or (3|m and z=x^±2), or (ord(x)=3 and ord(z)=7). Alternatives may overlap.

Evidence: conventional proof with external classification and exact arithmetic. Dependencies: OP-EXTERNAL, OP-CONDUCTOR, OP-NORMS.

## OP-GEOM — Theorem 1.2

Assumptions: m>=5 odd; old lengths are distinct nonzero polygon chords; vertices on unit circle.

Statement: On an axis r!=1 matches at most two old lengths. Exactly two iff 3|m and r=-(y+y^-1), y in mu_m of order neither1 nor3; there are (m-3)/2 such points per axis when 3|m and none otherwise. Every noncentral nonvertex point in the plane creates at least L_m=(m-3)/2 if3|m, otherwise(m-1)/2; bounds attained; center creates one.

Evidence: conventional proof. Dependencies: OP-ARITH.

## OP-CORE — Corollary 1.3

Assumptions: Regular odd m-gon m>=5 plus t distinct nonvertices; 1<=t<=m-5 if3|m, otherwise1<=t<=m-3.

Statement: At least two distinct lengths occur on at most n=m+t unordered pairs. This range is sufficient, not asserted optimal.

Evidence: conventional counting deduction. Dependencies: OP-GEOM.

## OP-EXTERNAL — Section 2

Assumptions: Pinned arXiv2510.20435v1, Thm4.4/Table1, Thm1.1 parameter families, Lemma2.3/Prop2.7: cyclotomic algebraic integer; squared house<5.01; M<13/4. Application proves squared house<4 and M<=3.

Statement: External exhaustive small-cyclotomic classification used as established prior mathematics. Final Crelle source not compared.

Evidence: external published/preprint dependency. Dependencies: none beyond stated standard definitions.

## OP-CONDUCTOR — Relative relation lemma

Assumptions: Odd cyclotomic ambient fields; minimal four-term relation with coefficients in E_h.

Statement: For the application H=lcm(3,h), the minimal relation confines x to mu_H and phase eta to mu_(2H), hence r and sqrt(A) to E_H. Not formalized.

Evidence: conventional proof. Dependencies: none beyond stated standard definitions.

## OP-NORMS — Exact norm table

Assumptions: Conductor reduction proved; odd valuations outside H persist only using unramifiedness.

Statement: Fourteen exact norms, identities and finite divisor lists corroborate the reduced proof.

Evidence: exact computation. Dependencies: OP-CONDUCTOR.

## OP-LEAN — proofs/formal/Critical.lean

Assumptions: Explicit algebraic and valuation hypotheses, as specified in the source.

Statement: Eight general interfaces recompiled on14 December2026 with pinned Lean4.24/mathlib. Cyclotomic instantiations, conductor lemma and main theorems are not formalized. Existing dependency cache reused.

Evidence: partial formal verification. Dependencies: none beyond stated standard definitions.

