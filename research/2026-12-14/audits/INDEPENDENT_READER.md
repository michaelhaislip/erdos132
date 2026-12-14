> Historical rc1 audit, retained unchanged below. Its creator/license approval status predates the approved preparation directions; see RELEASE_STATUS.md for current status.

# Blind external-reader simulation — 14 December 2026

## Boundary and actual actions

I approached these two release directories without reading the original research, Board, internal discussions, previous audit reports, or project directives. Research evidence was limited to the two supplied release packages. I read their orientation, results, limitations, citation and verification documentation; inspected machine-readable claim metadata, contribution/license statements, manuscript LaTeX and selected verification implementation. I did not independently retrieve references, inspect the rendered PDFs, execute Lean, rebuild PDFs, prove every manuscript step, or establish historical priority. This is an independent AI reader simulation, not human peer review.

I copied both directories to `blind_review/scratch/` and executed their copied `verify.py` files with host CPython 3.13.15, MSC v.1944 AMD64, Windows (`win32`), assertions enabled. Each wrapper checked manifest hashes and ran its programs in further disposable scratch space. Both returned exit 0, PASS and empty stderr. Full fresh captured outputs are `odd-polygon-axis-run.json`, `quadratic-binary-ca-run.json`, and `execution-summary.json` alongside this report. Original package files were not edited.

An attempted `python -m venv --without-pip` environment could be created, but PowerShell invocation of its `Scripts/python.exe` failed before verification with `Access to the path '\\.\pipe\LOCAL\dotnet_…' is denied`. PowerShell's subsequently printed `$LASTEXITCODE=0` was stale and does not mean those attempts succeeded. Host-interpreter execution subsequently passed. Thus these are fresh-copy host runs, not successful isolated-venv runs. There was no installation or network access, second OS, independent machine, or clean external toolchain bootstrap. Captured files were produced by a second host run after initial successful outputs were observed; no package change intervened.


## Odd-polygon-axis

### Problem and precise claimed contribution

For a regular odd polygon, determine which old chord lengths a nonvertex point on a symmetry axis can see, then bound new distances from additional points. The manuscript's arithmetic theorem classifies when `C_x²+4−4C_z` is a square in the real cyclotomic field: exactly `z=x^±1`, or `3|m` with `z=x^±2`, or the order-3/order-7 exception. The claimed specialization uses an external small-house cyclotomic-integer classification, a power-map reduction, a short-relation conductor argument and finite exact norm obstructions.

For odd `m>=5`, a nonvertex axis point matches at most two distinct nonzero old lengths. Two occur precisely for `3|m` and signed coordinate `r=−(y+y⁻¹)` with orders 1 and 3 excluded; there are `(m−3)/2` such coordinates per axis. Every noncentral nonvertex point creates at least `(m−3)/2` new lengths if `3|m`, otherwise `(m−1)/2`; these bounds are attained. The center creates one. A counting corollary gives two lengths of multiplicity at most `n=m+t` for a regular odd core plus `t` distinct nonvertices in the stated sufficient ranges (`t<=m−5` or `m−3`).

This does not solve unrestricted Erdos 132, classify even polygons, establish an optimal addition range, supply a simpler parametrization/count of all one-match minimizers, or newly discover the inherited order-21 class. Claimed novelty remains a candidate specialization, not independently established priority.

### Reproduction and proof assessment

All four supplied Python programs passed: exact split identities, odd-pair identities/norms, small-house finite norm/sign checks and candidate-table agreement. The initial run took about 0.47 seconds inside the wrapper. These are meaningful exact finite checks, not numerical sampling. They do not check the entire external classification or prove completeness of the conductor reduction.

The manuscript makes the key all-order bridge explicit: a minimal four-term relation over `E_h` bounds phases/orders by `H=lcm(3,h)`, followed by descent. It also explicitly supplies the unramifiedness argument needed to preserve an odd valuation under field extension. Those are substantive conventional proof dependencies, not consequences of a PASS receipt. I found no concrete mathematical counterexample or execution failure in this bounded reading. I did not independently certify those number-field arguments or the source classification.

Eight Lean interfaces are described, with cyclotomic instances, conductor lemma and main theorems explicitly excluded. I did not run them. A concrete packaging defect is that `proofs/formal/README.md` points to `evidence/lean_downloads.json` and `evidence/lean_check.txt`, which are absent from this package's listed files. These historical-evidence links cannot be followed by an external reader. The pinned toolchain and mathlib instructions allow a future online reconstruction, but are not an included offline toolchain or fresh compilation receipt. A historical claim that compilation happened is not fresh reproduction here.

### Reuse, missing information and release verdict

Potential reuse: exact regression fixtures for cyclotomic arithmetic; examples for geometry/distance-multiplicity investigations; partial algebra/valuation interfaces for future formalization. Any downstream theorem must retain the oddness, noncentral/nonvertex, distinct-length versus incidence, and restricted-core assumptions. The package makes those boundaries reasonably discoverable.

Before public release: resolve operative licensing/rights and accountable creator metadata; replace or remove the dangling historical Lean-evidence references; specify an actual public archive/version identifier and error-report route if offered. Comparison with the cited final classification source remains pending. Third-party source absence is appropriate for rights, but means this offline package cannot independently validate that dependency. None of these facts licenses a claim of external mathematical validation.

Verdict: a usable private mathematical review candidate with reproducible bounded arithmetic. **Not ready as a public openly reusable release in its present state**, because the package explicitly grants no license and leaves creator/release decisions unresolved. The missing Lean receipts are an additional concrete documentation correction, not grounds to reject the conventional theorem itself.

Provisional citation: *Old chord lengths seen from an axis of an odd regular polygon*. Independently unreviewed research draft, source revision 2026-11-24, release candidate rc1 (14 December 2026). Prepared using substantive Codex and Claude research assistance. No DOI or assigned human author claimed.



## Packaging response

The report records the initial blind exercise. Missing Lean references were repaired with included download records and an actual fresh compiler receipt. License/creator/public URL decisions remain explicit approval gates. This response does not turn the exercise into human peer review or final release approval.
