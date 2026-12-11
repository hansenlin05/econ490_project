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

1. Lit Review ~1909 words vs 1200-1500 limit; Conclusion ~1404 vs 500-700. Compress before merge.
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

The existing `fetch_open_access.py` was extended with the new DOIs and run. Haeck et al. (2015) was retrieved as an open CIRPÉE working-paper version and Callaway and Sant'Anna (2021) via arXiv. Follow-up web searches located official working-paper PDFs for Martínez and Perticará (2017, J-PAL) and Asai et al. (2015, Hitotsubashi DP611). Fitzpatrick (2012) remains subscription-only and the NBER link for Goodman-Bacon (2021) returns HTML rather than a PDF; both need a manual UBC Library download. The scripted EZproxy route is blocked by Duo 2FA and was not retried. Archived in both the workspace `04_文献素材/` folder and OneDrive `literature/`:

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
