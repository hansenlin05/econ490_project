# Course requirements — explicit and implicit

Last updated 14 November 2026. Every statement below points to a filename in the
team's course folder, a URL, or a log in this repository. Nothing here relies on
an unavailable private collection.

## 0. The two documents people keep confusing

| Document | Applies to | What it contains |
|---|---|---|
| `Econometric Files for Final Paper.pdf` | 18 Nov 2026 drop, team, 10% of the course grade | Ten required items, 100-point rubric, allowed file types, 35-page log limit (instructor confirmed on 16 Nov 2026), Canvas comments instruction |
| `Final Paper Checklist_ ECON_V 490 003 2026W1 Seminar in Applied Economics.pdf` | 11 Dec 2026 final paper, team, 30% | 50-point paper rubric plus four mandatory Stata Files gates |

An earlier note asserted there was only one checklist and therefore no separate
18 Nov requirements. That conclusion is retired. The Course Outline's phrase
"according to the posted checklist" refers to the Canvas assignment page, i.e.
the first PDF.

## 1. Deadlines and weight (source: `ECON 490 Course Outline.pdf`, p.14)

- 18 Nov 2026 — Econometric Files, one set of do / log / data / image files per
  team, 10%.
- 2 Dec and 7 Dec 2026 — poster sessions, 10%.
- 11 Dec 2026 — final paper and Stata files, 30%.
- Unannounced "TMR" quizzes, 3 x 5%.

`Econometric Files for Final Paper.pdf` still says "before March 23rd at
midnight" in its body while its header reads "Due No Due Date". This is a stale
template from a previous term. Use 18 Nov 2026.

## 2. Explicit rules for the 18 Nov drop

From `Econometric Files for Final Paper.pdf`, pages 1-4.

**Header:** "File Types log, csv, png, do, docx, and jpeg". `.xlsx` and `.dta`
are **not** accepted. Export the summary table as `.csv` and/or `.docx`; upload
data as `.csv`; keep `.dta` for local reproduction only.

**Log:** "well organized, fully annotated and no longer than 25 pages" (15 pts). The instructor confirmed on 16 November 2026 that 35 pages is accepted and, on 18 November, that a single combined log is preferred.
The master opens `econ490_all_261109.log` (about 1286 lines) and all four
numbered do-files write into it; intermediate regressions run under `quietly`
to keep it within the limit. Final rendered page count must be checked in Word.

**Ten required items:**

1. Merge the collected data in the do-file, **with a citation for all data in
   the do-file**; fix country names and year mismatches; explain any unmatched
   variables in the Canvas comments.
2. A table of mean, sd, min, max and N for all variables for **one
   representative year**, including **only observations that have the main
   explanatory variable**; meaningful variable names.
3. Properly formatted, publication-quality graphs with titles and labelled axes.
4. All appropriate tests: heteroskedasticity, serial correlation, year and
   panel fixed effects.
5. Consider an interaction / non-linearity term, **only** if it improves fit and
   has an economic-theory explanation.
6. A single properly specified regression with all variables, correcting the
   issues found above.
7. Repeat that regression with all variables winsorized, and comment on whether
   it is preferred.
8. A formatted table of a series of regressions with **one variable added at a
   time**, main explanatory variable first, interaction second if used; export
   as a Word document; do not show time/panel FE estimates. The table must show
   coefficients, standard errors, significance stars, N, and **whether year or
   country FE were included ("yes" or "no")**. The assignment says explicitly:
   "Note that this file will need to be edited after it has been exported."
9. A table comparing **subsets of countries** with the all-countries
   regression: two subsets means three columns; the team chooses the subsets;
   export as Word.
10. A histogram of the main variable when the data are subdivided, with at
    least **two overlapping histograms on one chart**, uploaded as PNG.

**100-point rubric (pages 3-4):** Canvas comments on whether results support the
hypothesis 5; log file 15; all datasets properly cited in the annotations 4;
merge in do-file plus Canvas comment on unmatched observations 8; variable names
5; heteroskedasticity test 2; serial-correlation test 2; time/panel FE tests 3;
single properly specified regression (year + panel FE, convergence variable,
corrected heteroskedasticity and serial correlation) 10; complete regression
table built one variable at a time (15, must be generated in Stata, exported as
Word, use the winsorized version if preferred); subset table 10 (**"The choice
of subsets must be a reasonable one that is dedicated by the economic theory
that explains the hypothesis"**); overlapping histogram PNG 6; single-year
summary table as Excel or Word 3; winsorized repeat plus a comment on whether it
is preferred 5; multiple publication-quality PNG graphs 7.

**Canvas comments** must state whether the results support the hypothesis (5
pts) and explain unmatched merge observations (part of the 8 merge points).
A ready-to-paste draft is in `docs/SUBMISSION_STATUS.md`.

## 3. Explicit rules for 11 Dec (source: `Final Paper Checklist_ ... .pdf`
and `Final Paper Instructions`)

- Stata Files gates, marked "REQUIRED, NO PAPER GRADED IF INCOMPLETE": log and
  do-files uploaded before the deadline; log created by the do-file; do-file
  fully annotated; all work reported in the paper included in do and log.
- At least eight peer-reviewed economics journal articles; AER-style
  bibliography; each cited paper must state its data source; empirical results
  cited with page numbers.
- Results section: equations, coefficients, SEs, significance, N, fixed
  effects, and the diagnostic/winsorization notes. No raw Stata output pasted
  into the paper.

`docs/LITERATURE_SOURCES.md` lists the ten article PDFs by filename.

## 4. Implicit rules (derived from the course's own Stata handouts)

Source files: `18 - Stata Workflow Guide – COMET.pdf`, the COMET notebooks,
Stata Test do-files (Test One-Seven), quiz do-files, and the lecture note
`Preparing for Panel Data Analysis`. `StataCheatSheet_analysis_19.pdf` was
removed as an analysis source on 16 November 2026; on 10 December 2026 the
instructor scoped it back in for **table and figure presentation only**
(colours, sizes, scale, legend and axis formatting, display and export
options), so graph-level options in the do-files are compliant while every
analysis command still traces to the course sources.

- **Only demonstrated commands.** The do-files may use only analysis syntax
  literally shown in those sources. `reghdfe`, `csdid`, `eventdd`,
  `bacondecomp` and similar commands from general Stata practice are out of
  bounds. The local index is `docs/CODE_CONVENTIONS.md`, which records each
  permitted command, the presentation-layer amendment, and the poster/levels
  command notes.
- **Current estimator choice.** The user requested the Test7 form
  `xtpcse ..., het corr(ar1)` for all reported regressions. The active do-files
  contain no VCE options or separate robust comparison. The requirement to
  diagnose and address heteroskedasticity and serial correlation remains.
- **Workflow 18 structure** for the master and numbered do-files; `clear` in the
  master, never `clear all` in a sub-do-file; `capture noisily do` calls;
  §18.2.2 allows a separate do-file for tables.
- **Comment style**: one short `* ` line per block, describing only what the
  block does. No change logs, module numbers, dates, paper-writing hints or
  justifications of syntax. `display` is not a section marker or progress
  message; it appears only where a result must land in the log — R-squared
  values after `quietly` suppression and the loop summaries behind the
  leave-one-out and trend counts.
- **The log must be reproducible from the inputs the team submits.** Hence
  frozen snapshots in `data_raw/` rather than live API calls. The course note
  `START_HERE_Research_Context.txt` also asks that the do-file rebuild logs,
  tables, figures and reported results.
- **Edit exported Word tables afterwards.** The assignment says so explicitly;
  in particular the "Year FE yes / Country FE yes" rows are expected as rows,
  while Stata's `etable` can only put them in a note without commands that are
  outside the permitted vocabulary. This is a manual step for the person doing
  the paper tables.
- **The project root holds only delivery directories.** No changelogs, no
  handover documents, no notes with non-ASCII filenames.

## 5. Where each requirement is satisfied in this repository

| Requirement | Evidence file |
|---|---|
| Data citations in do-file | `1_build_data_261109.do`, `* Data sources` block |
| Merge + unmatched comments | `1_build_data_261109.do`, `log_files/econ490_all_261109.log` |
| Single-year summary table | `tables/descriptive_2019_oecd_childcare_261109.xlsx` and `.csv` (the CSV is the upload-safe fallback if Canvas rejects the Excel format) |
| Overlapping histograms | `figures/histogram_childcare_byregion_261109.png` |
| Other publication graphs | `figures/scatter_gap_childcare_261109.png` |
| Heteroskedasticity / serial correlation / FE tests | `log_files/econ490_all_261109.log` (`xttest3`, `xtserial`, `testparm i.year`, and the country-effects F test printed by `xtreg, fe`) |
| Single specification | `log_files/econ490_all_261109.log`, `tables/results_oecd_childcare_261109.docx` |
| Full winsorized repeat + quadratic check | `log_files/econ490_all_261109.log`, `tables/results_childcare_winsor_261109.docx` |
| Build-up table, one variable at a time, all columns on 347 observations | `tables/results_childcare_buildup_261109.docx`, `log_files/econ490_all_261109.log` |
| Subset table, three columns (309 + 38 = 347) | `tables/results_childcare_subsets_261109.docx`, `log_files/econ490_all_261109.log` |
| Fully annotated single log under 35 pages | `log_files/econ490_all_261109.log` (about 1286 lines; final page count to confirm in Word) |
