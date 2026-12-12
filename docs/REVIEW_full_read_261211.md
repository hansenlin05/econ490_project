# Full-text review record: final manuscript

Date: 2026-12-11  
Manuscript: `paper/Minding_the_Gap_LaTeX.docx` and `paper/Minding_the_Gap_LaTeX.pdf`  
Authoritative source: `docs/main_261211.tex`

## Result

The 26-page manuscript was read in full. Every figure, table, equation, note, footnote, reference entry and appendix row was checked. Key pages were also inspected as rendered images.

The review found no remaining blocker. Numerical results, sample definition, model specification, citations and approved conclusions were not changed.

## Corrections made

| Location | Correction |
|---|---|
| Table 1 note | Removed a stray LaTeX escape before `%` |
| Table 1 note | Added the missing cross-reference to Table 9 |
| Table 9 and related text | Replaced `0--5` with `0–5` |
| Appendix | Removed a stray LaTeX escape from `GENDER_GAP` |
| Figure 6 note | Restored the coefficient variable, unit and mapping to Table 5 columns (1)-(6) |
| Thevenon reference | Corrected the opening single quotation mark |
| Figure 2 | Kept the image, caption and note on the same page |
| Body text | Replaced six spelled-out percentage uses with `%`; the official OECD dataset title `Percent of GDP` is unchanged |
| Table 1 note | Qualified the coefficient statement for rows that report an implied change or slope |
| Figure 6 note | Changed `axis starts at` to `axis is truncated at` |
| Section 4.6 | Replaced an overstrong `evidence` claim for the imprecise per-child estimate with `consistency check` |

## Pagination and visual checks

| Item | Result |
|---|---|
| PDF pages | 26 |
| Figure 1 | Image, caption and note on one page |
| Figure 2 | Image, caption and note together on page 3 |
| Figure 3 | All five required panels are present and legible |
| Figure 4 | Histogram and note on one page |
| Figure 5 | Adjusted scatterplot, caption and note on one page |
| Figure 6 | Coefficient plot, caption and note on one page |
| Table 1 | Caption, body and note on one page |
| Table 5 | Repeated header on the continuation page is correct |
| Table 9 | Caption, body and note on one page |
| Appendix Table A1 | Caption, body and note on one page |
| Blank pages, orphaned captions, clipping, overlap | None found |

## Requirement coverage

The pre-delivery audit contains 54 checks. All 54 pass.

The five-panel requirement is a hard gate. Figure 3 plots `GENDER_GAP` against each of `ECEC_SPENDING`, `FATHER_LEAVE`, `MOTHER_LEAVE`, `GDP_PER_CAPITA` and `LEAVE_SPENDING`. The image itself was checked, not only the caption text.

All six figures and all nine tables have notes. The audit also covers line spacing, font size, Canadian spelling, section structure, the 2019 descriptive table, heteroskedasticity and serial-correlation diagnostics, year and panel fixed-effect tests, the quadratic term, one properly specified regression, the winsorized repeat, the theoretical subset table and the overlapping histograms.

## DOCX validation

| Check | Result |
|---|---|
| ZIP integrity | Pass |
| Package parts | 30, unchanged |
| Embedded media | 6 files, all MD5 hashes unchanged |
| Text nodes | 1042, with only the intended replacements |
| `pPr` child order | 0 violations |
| `rPr` child order | 0 violations |
| `trPr` child order | 0 violations |
| `tblPr` child order | 0 violations |
| `tcPr` child order | 0 violations |
| Style references | 903 references, 0 missing styles |
| Word open and PDF export | Pass |

## Residual scan

| Scan | DOCX | PDF |
|---|---:|---:|
| Credential tokens | 0 | 0 |
| Tool or generation provenance | 0 | 0 |
| Synthetic or simulated-data wording | 0 | 0 |
| Placeholder markers | 0 | 0 |
| LaTeX command residue | 0 | 0 |
| Em dash used as a phrase connector | 0 | 0 |
| Old spelled-out percentage style in body text | 0 | 0 |

## Final hashes

| File | MD5 |
|---|---|
| `docs/main_261211.tex` | `43b530e5754ced7069185a5325c2dbb0` |
| `paper/Minding_the_Gap_LaTeX.docx` | `b3eb7abdb7e58bcd7e1d6b4ae7ae3b28` |
| `paper/Minding_the_Gap_LaTeX.pdf` | `e3bac7695a321047443fc243f5fb37b9` |
