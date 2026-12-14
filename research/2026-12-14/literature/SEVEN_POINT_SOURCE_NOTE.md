# Seven-point source discrepancy: exact deduction

This is a correction to overly simple historical-status wording, not a new
extension project. The restricted regular-core corollary is independent of it.
Do not claim discovery of a new general Erdős132 case on this basis.

## Primary statements inspected

Erdős–Fishburn, *Maximum planar sets that determine k distances*, Discrete
Math160(1996),115–125, Thm1 p116: g(2)=5, g(3)=7, and the seven-point
three-distance sets are exactly a regular heptagon or a regular hexagon with
its center, up to similarity. The definition of g on p115 is for arbitrary
planar point sets. The proof for k=3 starts on p118 and ends on p119 with
exactly these two possibilities. It is not restricted to convex sets and is
not merely a conjectural assertion. Codex visually inspected these pages in
the scanned primary PDF during the closing pass.
[Institutional scan](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf).

Clemen–Dumitrescu–Liu, arXiv2505.04283v5 (3 February2026), p2, says Erdős and
Fishburn proved n=5,6 and describes n>=7 as still open. The exact v5 was
inspected, not inferred from its abstract.
[Primary v5](https://arxiv.org/pdf/2505.04283v5).

## Deduction using EF1996

Let S be an arbitrary seven-point planar set and M its number of distinct
positive distances. There are21 unordered pairs. If at most one distance
occurred at most7 times, every other distance would occur at least8 times.
For M>=4 this requires at least3*8+1=25 pairs, a contradiction. For M<=2,
g(2)=5 (and the one-distance maximum3) rules out seven points. Hence any
possible counterexample has exactly three distances.

Theorem1 leaves only:

* The regular heptagon: the three chord lengths each occur7 times.
* The regular hexagon with its center: the side/radius length occurs12 times,
  the sqrt(3)-scaled side length6 times, and the diameter3 times.

Both sets have at least two distance lengths occurring at most7 times. The
hexagon counts include the six center-to-vertex pairs and sum to21; there is
no omitted distance. One of two distinct rare lengths must be below the
diameter. This deduction does not depend on our main theorem or on any
computer calculation.

## Disposition for the fixed draft and a future introduction

The mathematical seven-point deduction in v3 is supported by the exact older
theorem and its hypotheses. Its historical description as a “known small
case” should be made more precise before external circulation: n=6 is an
explicit prior multiplicity result; n=7 follows immediately from the published
classification, but we have not identified a publication explicitly recording
that multiplicity deduction. The later open-status sentence appears inconsistent
with it. An expert may clarify the history; no new acquisition is needed to
verify the deduction itself. Do not turn this into a priority claim or an
external correction campaign. Keep v3 fixed and send this note with any future
authorized review package.
