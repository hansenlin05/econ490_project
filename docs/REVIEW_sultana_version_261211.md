# Review of Sultana's branch version (Dec 11, 2026)

Audited: Sultana's Google-Docs branch of the manuscript (cleaned preview, 27 pp, md5 03b9b3c4) and her LaTeX mirror `main.tex` (585 lines), against the authoritative levels chain (`0_master_levels_261129.log`), the authoritative 2019 descriptive CSV, the estimation panel, and the course requirement sheets (`pdf_extract/instructions.md`, `checklist.md`). Method: full-text extraction, claim-by-claim recomputation, Crossref/web verification of citations, item-by-item course-requirement mapping.

## Verdict

**No full redo needed.** Statistical content is excellent: 30+ numeric claims match the log to the digit (including 5-decimal agreement), the 2019 descriptive table matches the authoritative CSV cell for cell, and every diagnostic/robustness number reproduces. Five items must be fixed before merge; the rest are advisory.

## Must-fix (5)

1. **Empty placeholders in Table 1 Panel C** (income split): four `[__] (SE [__]) [__]` cells; the body paragraph also keeps `[__] (SE [__])` plus an editorial instruction `[One sentence comparing the two estimates after the levels chain is rerun.]`. Placeholders/instructions must not survive into a submission.
2. **Income-split method mismatch**: the text says countries are split at the **median** of average GDP per capita, but 10 countries / gap 24.1 / spending 0.62 only reproduce under a **mean** split (median split gives 11 / 24.6 / 0.61). Fix the method or the numbers.
3. **Baker, Gruber, and Milligan (2008) resurrected** in the docx branch (3 hits) after the team decision to remove it; `main.tex` correctly dropped it. Use main.tex as the content baseline.
4. **Figure 2 (country-slope bar chart) had no code source** in the log. Code added to `5_figures_levels_261129.do` -> `stata_country_slopes_levels_261211.png` (chain rerun).
5. **Course requirement missing from the authoritative paper**: instructions ask for "a graph that illustrates the relationship between all dependent and explanatory variables". The five-panel relationships figure was generated (`stata_relationships_levels_261211.png`), one panel per explanatory variable (ECEC spending, father leave, mother leave, GDP per capita, leave spending).

## Advisory (6)

1. ~~Lit Review ~1909 words over the 1200-1500 limit; Conclusion ~1404 over 500-700. Compress before merge.~~ Resolved under the confirmed course rule: tables and figure captions do not count toward prose length, and the instructor allows small overruns. On the prose-only count (below), the literature review is 1,573 (73 over) and the conclusion 765 (65 over), with all other sections inside range. No compression needed.
2. Table/figure numbering 9 tables / 6 figures (her branch) vs 7/3 (course version) - renumber on first-appearance order at merge.
3. **The three user-designated versions are not all consistent**: main.tex and the 27-page `Minding_the_Gap_Manuscript.docx (1).pdf` match on every content marker (no Baker, 4/3/4 new citations, appendix, 10 placeholders, editing note, Figure 3 five-panel, figures 1-6). The 28-page `Minding_the_Gap_Manuscript.pdf` is an older export (no new citations, no appendix, 6 placeholders, no editing note, no Figure 3, figures 1-3 with duplicate numbering). The cleaned docx is another generation behind (no new citations or appendix, Baker kept). Use main.tex as the sole content baseline.
4. JEL Codes + Keywords are journal-submission elements absent from the course template; removed from the cleaned docx, still present in main.tex - team decision needed.
5. Abstract ~230 words; section structure 3.1-3.5 / 4.1-4.6 complete; diagnostics (Wald, Wooldridge, joint year/trend F-tests) all present; the 2019 descriptive table honest about N=20 for leave spending.
6. Table 9 one-SD scaling (-2.09 / -0.87) internally consistent; estimation-sample stats (mean 0.538, SD 0.264; per-child 3.896, SD 2.291) reproduce from the panel.

## Numbers verified (all pass)

Main -7.925 (2.709); no-trends +1.032 (2.800, p=0.713); winsorized -8.026 (2.753); leave-one-country-out -9.376 to -6.402 (all p<0.05, weakest NL z=1.98); excl. 2020-21 -8.132 (2.342) N=312; sample-end-2019 -8.119; placebo -7.485 (2.510) N=330, next-year -2.078 (p=0.409); mothers +5.314* (2.622, p=0.043); fathers -1.877 (1.717, p=0.274); EU -7.650** (2.871) N=309; other OECD -1.702 (2.958) N=38; per-child -0.379 (0.300, p=0.206); quadratic -21.737 (6.572) / +12.628 (4.885, p=0.010), turning point 0.86%; adjusted-scatter slope -9.663 (2.659); build-up band -9.118 to -7.869; Wald chi2 6741 (23 df); Wooldridge F(1,21)=7.42 (p=0.013); year effects F(22,276)=1.64 (p=0.038); trends F(21,276)=6.79. Table 3 matches the authoritative CSV to three decimals (29.404/15.022/0.589/0.223/5.076/7.758/56.070/54.267/28.979/17.798/0.373/0.302; N=20). Estimation sample recomputed: mean 0.538, SD 0.264, p25 0.367, p75 0.665, median 0.498, six zero-spending obs; IQR effect 2.4 pp. Figure 2 claims verified: 19 of 22 narrowing, Luxembourg -1.56 pp/yr, widening only Italy/Colombia/Lithuania. Three effect-size statements use three different scalings (0.1pp GDP -> 0.8pp; IQR -> 2.4pp; 0.5pp GDP -> ~4pp); each is internally correct but do not mix them at merge.

## Citations verified

New citations are real and accurately used: Fitzpatrick (2012, JHR 47(3): 583-612, DOI 10.3368/jhr.47.3.583); Haeck, Lefebvre, Merrigan (2015, Labour Economics 36: 137-157, DOI 10.1016/j.labeco.2015.05.002); Martinez A. & Perticara (2017, JDE 126: 127-137, DOI 10.1016/j.jdeveco.2017.01.001, page cite p.127 correct). Remaining 19 entries are previously verified literature; page cites (Morrissey p.1, Akgunduz p.118, Olivetti p.219/228, FVA p.8/14/15/16/18/20, DKS p.803, Patnaik p.1009, AKY p.172) match the archived PDFs. Five data sources plus the 2022 Council Recommendation are properly recorded.

## Missing literature retrieval

The existing `fetch_open_access.py` was extended with the new DOIs and run. Haeck et al. (2015) was retrieved as an open CIRPÉE working-paper version and Callaway and Sant'Anna (2021) via arXiv. Follow-up web searches located official working-paper PDFs for Martínez and Perticará (2017, J-PAL) and Asai et al. (2015, Hitotsubashi DP611). The scripted EZproxy route is blocked by Duo 2FA and was not retried. Update 05:52 MST: the user supplied both remaining papers as official journal versions through UBC Library - Goodman-Bacon (2021), Journal of Econometrics 225:254-277, and Fitzpatrick (2012), Journal of Human Resources 47(3):583-612 (31-page JSTOR copy). All 22 reference PDFs are now complete and archived in the workspace, OneDrive `literature/`, and GitHub `literature/` (commit `3cde626`). Archived in both the workspace `04_文献素材/` folder and OneDrive `literature/`:

- `Haeck_Lefebvre_Merrigan_2015_Quebec_Preschool_LabEcon.pdf`
- `Martinez_Perticara_2017_Childcare_Effects_Maternal_Employment_Chile_JDE.pdf`
- `Asai_Kambayashi_Yamaguchi_2015_Childcare_Availability_Household_Structure_JJIE.pdf`
- `Callaway_SantAnna_2021_DID_Multiple_Time_Periods_JoE.pdf`

All are working-paper versions; journal page citations (Haeck p.137; Martínez p.127; Asai p.172) were verified against Crossref journal records, and the cited claims were checked against the working papers.

## Deliverables

- Five-panel relationships figure: `poster/levels_261129/stata_relationships_levels_261211.png` (course requirement)
- Country-slope bar chart: `stata_country_slopes_levels_261211.png` (Figure 2 code)
- Cleaned preview docx: `paper/Minding_the_Gap_sultana_cleaned_preview_261211.docx`
- LaTeX baseline: `main.tex` (this folder)
- 22 reference PDFs: `literature/` (commit `3cde626`), complete set including the journal versions of Goodman-Bacon (2021, JoE) and Fitzpatrick (2012, JHR) supplied by the user.
- Figure filename aliases added under `figures/` so all six `\includegraphics` paths in `main.tex` resolve; originals retained.

## Addendum (05:40-05:50 MST): main.tex close read

### Survival of our edits

- "is associated with a gap about 0.8 percentage points smaller": survived semantically (three occurrences), exact wording partly rewritten. An added IQR conversion of 2.4pp equals -7.925 x 0.298 = -2.362, consistent with panel recomputation.
- "The window ends in 2021": sentence removed, but figure caption still says 2001-2021.
- Section 4.2 collinearity sentence: weakened to "2023 dropped for collinearity" without explaining that year indicators and country trends are jointly redundant. Recommend restoring the reason clause.
- "predicts", Baker, Cogan, "to be completed": all absent.

Paragraph comparison (351 canonical docx paragraphs vs 595 cleaned): 108 identical (30.8%), 47 changed blocks. Sentence-level (>=8 words): 30/210 canonical sentences (14.3%) survive in main.tex; 249/279 main.tex sentences (89.2%) are newly written or rewritten. This is a full rewrite, not a local edit. All headline numbers and our three substantive fixes remain.

### Word counts recomputed from LaTeX source

Rule confirmed with the instructor: tables and figure captions do not count toward prose length, and small overruns are allowed. Prose-only counts (excluding table/figure/longtable environments and footnotes):

| Section | Prose words | Course range | Over | Verdict |
|---|---|---|---|---|
| Introduction | 575 | 500-750 | 0 | pass |
| Literature Review | 1,573 | 1,200-1,500 | 73 | small overrun allowed |
| Data | 707 | 500-750 | 0 | pass |
| Empirical Results and Discussion | 1,005 | 1,000-1,250 | 0 | pass |
| Conclusion | 765 | 500-700 | 65 | small overrun allowed |

Length passes with no compression needed. The earlier broad count (1,961 / 791, including tables and captions) is superseded. The earlier note that Introduction had "no hard limit" was wrong: the checklist specifies 500-750, and the prose count of 575 is within range.

### Remaining substantive issues beyond length

Must fix:
1. **Eight yellow-box placeholders**, escaped as `[\_\_]` in LaTeX: six cells in Table 1 Panel C, two coefficients/SE pairs in Section 4.4, plus the editorial instruction `[One sentence comparing the two estimates after the levels chain is rerun.]`. The source header itself flags them as pending.
2. **Income-split method mismatch unresolved**: text and table note say median of average GDP per capita, but 10/13 countries, 24.1/37.9pp and 0.62/0.46% reproduce only under a mean split (median split: 11/12 countries, 24.6/38.1pp, 0.61/0.47%). Either change "median" to "mean" or recompute.
3. The old 4pp IQR claim has been corrected to 2.4pp in main.tex; do not reintroduce the 4pp wording from the docx branch.

Recommended:
4. JEL Codes and Keywords remain in main.tex (lines 58-59); removed in the cleaned docx. Team decision needed.
5. Restore the Section 4.2 collinearity explanation.
6. Source lines 5-6 call the five-panel figure a preview; the real export now exists under that exact name, so the note can be deleted.
7. HLM / KLS / FVA acronyms are introduced with full names first, acceptable under AER style.

### LaTeX versus Word

**Recommend LaTeX as the content source of record; use Word only as a final formatting export.** Rationale: placeholders and numbers are greppable in source; Git gives line-level diffs and removes the multi-endpoint sync conflicts that produced two duplicate manuscripts, metadata rewrites and placeholder resurrection; Sultana already writes LaTeX, so switching cost is sunk. Final PDF goes to Canvas; docx is retained only as an archive. Highest benefit path: merge from main.tex only, apply all fixes there, then export.

### LaTeX-to-Word conversion copy (05:55 MST)

The user supplied `Minding_the_Gap_LaTeX.docx` (md5 `d864d18b`, 133 paragraphs, 10 tables, 6 embedded images). It has been written in place to OneDrive `paper/Minding_the_Gap_LaTeX.docx` as the going-forward Word editing file.

All six figures are embedded, not missing: Figures 1, 5 and 6 are byte-identical to the authoritative PNGs; Figures 2, 3 and 4 are Google Docs re-encodings (similar dimensions, different bytes). Figure 3 was visually confirmed as our five-panel relationships chart. Conversion residue: 47 literal `\surd` commands (checkbox marks), 105 literal dollar signs (math delimiters), 3 `&amp;` entities, 2 zero-width spaces, and plain-text figure captions without "Figure N:" labels. Eight placeholders remain, matching main.tex.

### Why figure paths were missing, and why earlier reviews missed it

Root cause: five of the six `\includegraphics` paths in main.tex use names Sultana invented (`stata_country_paths.png`, `stata_country_slopes.png`, `stata_hist_spending_levels_261129.png`, `stata_adjusted_scatter_levels_261129.png`, `stata_buildup_graph_levels_261129.png`) and assume everything sits in `figures/`. Our Stata chain exports to `poster/levels_261129/` with date-stamped names (`country_paths_261129.png`, `stata_country_slopes_levels_261211.png`, etc.). Earlier reviews checked prose, statistics, citations and course requirements, treating main.tex as a text document rather than a compilable project: no `pdflatex` run and no resolution of `\includegraphics` targets. PDF previews were produced from Word/Google Docs with images embedded, masking the broken source paths. Five alias files have been added under `figures/` in the GitHub mirror; originals retained.

### Scope of her rewrite versus residue

- Full rewrite: only 14.3% of canonical sentences survive verbatim; 89.2% of her sentences are new/rewritten; 30.8% paragraph-level identity.
- Preserved: all headline coefficients, SEs, p-values, diagnostics, robustness checks, 2019 descriptive table, appendix country table, and our three fixes.
- Residue in docx branch: Baker (2 places), old 4pp claim, JEL/Keywords.
- Residue in main.tex: eight placeholders, one editorial instruction, median/mean mismatch, weakened collinearity explanation.
- Added value: four-part literature review, comparison table, Quebec/US/Japan evidence, staggered-DiD future research, appendix country table, five-panel figure requirement, correct 2.4pp IQR conversion.
