# Source versions and discrepancies

24 November 2026. Full retrieval details and SHA256 values are in
evidence/versions_manifest.json and context_manifest.json.

1. **Pinned mathematical text.** Both the explicit arXiv v1 PDF URL and the
   current PDF URL returned the same 911287-byte PDF, SHA256
   `afb36fa74e1d3cc8113efeab586e41c879bdf9403647778e857c5a1532192e5d`.
   The PDF's printed date is 24 October 2025. All theorem/page references in
   the manuscript refer to this exact PDF, not a presumed journal revision.
2. **HTML discrepancy.** The HTML at the same v1 URL displays a later 2026
   date and includes numbering/cross-reference differences. We do not mix its
   numbering with the PDF. The local HTML hash is recorded; date equivalence
   is unresolved. A stable citation label alone does not establish identical
   mathematical text across formats.
3. **Sign discrepancy resolved for the chosen proof.** PDF Cor4.7(a) has
   `1-zeta21+zeta21^13` beside height7/3. Exact mean-square calculation gives
   10/3. Table1 and Table4 have `1-zeta21-zeta21^13`, whose height is7/3 and
   whose product with its conjugate is exactly `2-zeta21^3-zeta21^-3`.
   The candidate explicitly uses Theorem4.4 and Table1, not the inconsistent
   corollary. This isolates the transcription issue; it does not claim an
   author-issued correction or a correction in the journal version.
4. **Publication metadata verified; final text unavailable.** Kedlaya's
   https://kskedlaya.org/papers/ and the publisher's article page
   https://www.degruyterbrill.com/document/doi/10.1515/crelle-2026-0096/html
   list online publication on20 November2026. The DOI/Crossref returned404
   during this retrieval; publisher PDF attempts returned empty HTTP202,
   not a PDF. This does not show that no published version exists.
   Comparing the final full text remains a material publication blocker.
5. **Clemen–Dumitrescu–Liu.** The publisher page confirms Acta Math Hung177,
   231–245(2025), published12 November2025, DOI10.1007/s10474-025-01562-y.
   Claude's initial claim of no journal version was corrected. The mathematical
   comparison uses arXiv v5, dated3 February2026; final-PDF direct retrieval
   returned a browser challenge, not usable full text. No exact version
   identity is asserted. This is context, not a proof dependency.
6. **Poonen–Rubinstein pages.** Author-PDF footnote133–156 conflicts with
   publisher-deposited Crossref135–156. Bibliography uses135–156 and records
   the discrepancy. The theorem comparison uses the author PDF's own pages.
7. **Grubb name.** Publisher PDF uses Christian Wolird; arXiv uses Christian
   Woll. The bibliography follows the inspected publisher PDF and notes it.

8. **User-supplied copies verified on resumption.** Michael's Desktop
   `2510.20435v1.pdf` has the same911287 bytes and SHA256 as item1, confirming
   exactly the preprint already used. It is not evidence about the final
   publisher text. The supplied Erdős–Fishburn1995 publisher PDF is now fully
   read by both agents; its hash and comparison are recorded in
   SUPPLIED_SOURCE_COMPARISON.md and evidence/supplied_sources.json.

9. **Erdős–Pach1990 supplied and read.** Michael supplied the complete nine-page
   publisher scan; title, journal, pages and DOI agree. Both agents read it in
   full. Problem4(iv) p268 supplies the original question; its exact formulation
   and the later n≥5 restriction are recorded in ERDOS_PACH_1990_COMPARISON.md.
   Its source hash is in evidence/erdos_pach_1990_source.json. This closes that
   full-text access gap; it does not resolve the final small-house version.

The user's request to resolve all versions cannot honestly be marked complete
without the final small-house article. An authenticated final PDF, supplied
locally by Michael or otherwise lawfully accessible, would materially close
this gap. Michael reports emailing Kedlaya for a copy. Neither Codex nor Claude
has contacted external researchers, and no access controls were bypassed.
