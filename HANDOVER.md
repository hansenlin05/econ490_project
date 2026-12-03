# ECON 490 — Project Handover (authoritative English version)

Last updated: 19 November 2026 (local time, MST).
This is the single current handover. `README.md` carries the reading order and
the closed decisions; this file carries the detail; then use
`docs/HANDOVER_INDEX.md` for the document map.

Everything here is written for a teammate who has **only this repository**:
no access to the team's course folder, no chat history, and no special tooling.
Where a rule comes from a course document or a website, the filename or URL is
given so it can be checked independently.

---

## 1. What this repository is, and is not

This GitHub repository (`hansenlin05/econ490_project`) is the **public,
self-contained record** of the team's ECON 490 analysis. It holds the frozen
source data, the do-files, the combined run log, the tables and figures, and
the research and course documentation, so a reader with only this repository
can inspect and reproduce the work. It is **not** the course submission: the
18 Nov 2026 "Econometric Files" and the 11 Dec 2026 final paper are uploaded
from the team's OneDrive folder to Canvas.

Contributors: Hansen Lin and Neal Jin (Zewen Jin) wrote and reviewed the Stata
code and the research design; Sultana wrote the paper text and prepared the
formatted tables. The git history records each person's commits.

Changes are synced to OneDrive by default for the graded submission; this
public repository is updated when the team asks. Do not treat a GitHub commit
as evidence that anything was submitted to Canvas.

---

## 2. Research question and direction (frozen)

Question: does lagged **public spending on early childhood education and care**
reduce the gender employment gap (male minus female employment rate among
parents with a child under 6, percentage points)? Hypothesis H1 predicts a
negative coefficient on the spending variable.

One primary panel:

| Sample | Countries | Years | Panel rows | Estimation sample |
|---|---|---|---|---|
| Primary and only | 23 OECD countries | 2000-2024 | 477 | 347 (`childcare_sample`) |

Outcome source: ILOSTAT household series (employment rate by sex and household
composition, child under 6). Main explanatory variable: `lag_socx_ecec` —
prior-year public ECEC spending as a share of GDP, OECD SOCX series TP521.
Controls: `lag_fatherweeks10` (lagged father-specific paid leave, 10-week
units), `lag_motherweeks10` (lagged mother-side paid maternity, parental and
home care leave, 10-week units), `lag_lngdp` (economic development level), and `leave_gdp` (public maternity and parental leave
spending).

Specification: the initial `xtreg ..., fe` and diagnostic sequence follow
Test7. The reported main, comparison, subset, build-up and winsorized models
use `xtpcse ..., het corr(ar1)`. No `vce(...)` option or separate `robust`
comparison remains in the active do-files. Country and year effects and the
existing country-specific trends are retained. The quadratic term has
p = 0.5702 and is excluded.

**Conclusion to write up:** a significant negative conditional association
in the model with country-specific linear trends. Keeping both fixed effects
but removing the trends gives +0.092 (p = 0.5357). Report this dependence on
the specification and avoid a causal interpretation. The earlier father-leave
analysis remains retired.

---

## 3. Current state and progress (as of 17 Nov 2026)

The OneDrive submission package contains exactly nine delivery directories:
`do_files/` (5), `log_files/` (1 combined log), `tables/` (6), `figures/` (2),
`data_raw/` (6), `data_final/` (7), plus `literature/`, `paper/`, `slides/`
for the 11 Dec paper. Nothing else is allowed at the project root — no
changelogs, no handover files, no notes.

Chain: `do_files/0_master_261109.do` sets paths and calls, in order,
`1_build_data_261109.do`, `2_descriptive_261109.do`, `3_results_261109.do`,
`4_tables_261109.do`. `1_build_data` rebuilds the locked panel directly from
the frozen files in `data_raw/`, so a single master run reproduces everything
from raw inputs. The master opens one combined log, `econ490_all_261109.log`,
and all four numbered do-files write into it. The instructor's 18 Nov
instruction asked for one log containing every do-file's output, within 35
pages, and permitted `quietly` to keep it short (see `docs/COURSE_REQUIREMENTS.md`).

Latest verification (18 Nov 2026, full rerun from `data_raw`): no `r()` errors,
the combined log is about 1286 lines, and the key numbers below are exactly the
ones in it. Final pagination still needs checking in Word.

All 100-point rubric items on the code side are closed: four official data
citations in the do-file; a 2019 single-year summary table restricted to rows
with the main regressor, exported as `.csv` and `.xlsx`; a four-column
build-up table on one fixed estimation sample; a three-column subset table
(all countries / EU-target group / other OECD); two overlapping subset
histograms; a full 1/99 winsorized repeat of all six continuous model
variables; `testparm` tests for the year effects and the country effects; and
the required comments on unmatched merges, winsorization preference and
non-linearity.

**What is still open is human work, not code work** — see
`docs/SUBMISSION_STATUS.md`. In short: the actual Canvas upload, the Canvas
comments, checking the formatted Word tables after any rerun, the empty `literature/` and `paper/`
folders, and the 11 Dec paper itself.

### Repository additions after the 18 Nov package

The snapshot above describes the graded 18 Nov Econometric Files submission
package. This public repository has since gained a poster chain, a levels
chain and a second log: `do_files/poster/`, `do_files/levels/`, `poster/`, and
`log_files/econ490_levels_261129.log`. The 18 Nov log-gap submission numbers
above are unchanged. The 11 Dec paper then adopted the levels specification:
its reported numbers come from `log_files/econ490_levels_261129.log` and are
the headline in §4 below, with the full inventory in `poster/POSTER_HANDOFF.md`
§3 and the index in `docs/HANDOVER_INDEX.md` §6. The two chains are kept
separate; do not combine their coefficients in one table.

---

## 4. Headline numbers

**11 Dec paper and poster — levels specification (authority:
`log_files/econ490_levels_261129.log`).** All regressions use the
347-observation estimation sample; the subset columns use 309 (EU-target
group) and 38 (other OECD).

- **Primary PCSE AR(1) specification**: childcare −7.925 (SE 2.709,
  p = 0.003), R² = 0.9514. The outcome is the employment gap in percentage
  points and childcare spending enters in levels as a share of GDP, so a
  0.1-percentage-point-of-GDP spending rise maps to about a 0.8 percentage
  point smaller gap. Country FE, year FE, country trends and all controls
  are included; panel-specific heteroskedasticity and a common AR(1) process
  are used throughout.
- **All variables winsorized at 1/99**: −8.026 (SE 2.753).
- **Without country trends, keeping both fixed effects**: +1.032 (p = 0.713).
  The negative association depends on the trend specification.
- **Leave-one-country-out**: −9.376 to −6.402, all significant.
- **Subsets**: EU-target group −7.650 (SE 2.871), other OECD −1.702
  (SE 2.958, imprecise, descriptive only).
- **Mechanism**: mother-specific outcome 5.314 (p = 0.043), father-specific
  −1.877 (p = 0.274) — the narrowing runs mainly through mothers.
- **Checks**: next-year spending placebo −2.078 (p = 0.409); spending per
  child aged 0–5 in thousands of 2021 international dollars −0.379
  (p = 0.206), negative but imprecise. The per-child measure uses World Bank
  PPP GDP and UN WPP 2024 population, frozen in `data_raw/`.

**18 Nov Econometric Files record — earlier log-gap specification (authority:
`log_files/econ490_all_261109.log`).** Retained as the submitted 18 Nov
record; its numbers are not the 11 Dec paper's headline and must not be mixed
with the levels numbers above.

- **Primary log-gap PCSE AR(1)**: childcare −0.472 (SE 0.135, p = 0.0005).
  The mother-side leave control is not significant (+0.021, SE 0.033,
  p = 0.538), and the father-side control is also insignificant (+0.032,
  SE 0.028, p = 0.247). The outcome is ln(employment gap) and spending enters
  as ln(1 + x), with lagged log real GDP per capita as the only GDP control.
- **All six continuous variables winsorized at 1/99**: −0.479 (SE 0.133,
  p < 0.001). The observed-data model remained preferred.
- **Without country trends, keeping both fixed effects**: +0.092 (SE 0.148,
  p = 0.536). The level comparison in this log-gap chain was −7.496
  (SE 2.668, p = 0.005).
- **Subsets**: EU-target group −0.447 (SE 0.143, p = 0.002), other OECD
  −0.198 (SE 0.243, p = 0.416). The small group has only 38 observations and
  four countries, so its estimates remain descriptive.
- **Diagnostics**: year FE `testparm` p = 0.1342; the country-effects F test
  printed by `xtreg, fe` is F(22,276) = 56.83, p < 0.001; `xttest3`
  chi2(23) = 4213.28, p < 0.001; `xtserial` p = 0.0006. The PCSE quadratic
  term has p = 0.5702.

In that log-gap chain, spending uses ln(1+x). Its local elasticity is
beta*x/(1+x), approximately −0.17 at the sample mean of 0.538 percent of GDP.
Father leave uses ln(1+lagged weeks/10). The outcome and public leave spending
use ln(x). Lagged real GDP per capita is the only GDP control. It controls
development level, without imposing a Solow growth model on the employment gap.
GDP growth is excluded from data preparation, sample selection, regressions
and winsorization.

The main inference is the Test7 PCSE form with panel-specific heteroskedasticity
and common AR(1). This is not country-clustered inference. Its assumptions and
the dependence on country trends limit the interpretation.

---

## 5. Course rules that are explicitly written down

Primary documents (cite these by filename; do not paraphrase them from memory):

- `Econometric Files for Final Paper.pdf` — Canvas assignment export for the
  18 Nov drop. Contains the 100-point rubric, the ten required items, the
  allowed file types and the 25-page log limit (instructor raised it to 35 on
  16 Nov 2026).
- `Final Paper Checklist_ ECON_V 490 003 2026W1 Seminar in Applied Economics.pdf`
  — the 11 Dec paper checklist, 50 points, with four mandatory Stata Files
  gates ("NO PAPER GRADED IF INCOMPLETE").
- `ECON 490 Course Outline.pdf`, p.14 — deadlines and "One set of do, log,
  data, and image files will be uploaded per team to Canvas according to the
  posted checklist."
- `START_HERE_Research_Context.txt` — publication-quality figures/tables and
  the requirement that the do-file rebuilds logs, tables, figures and results.
- `Final Paper Instructions` — at least eight peer-reviewed economics journal
  articles and an AER-style bibliography.
- `18 - Stata Workflow Guide – COMET.pdf` — Workflow Guide 18, the master /
  numbered do-file structure.

The two `...Checklist...` and `Econometric Files...` PDFs are **different
documents with different scopes**. Also note that the Canvas PDF still says
"March 23rd" in its body while its header says "Due No Due Date"; that is a
leftover from an older term. The deadline is 18 Nov 2026 per the Course
Outline.

Full item-by-item breakdown, points and file-type rules:
`docs/COURSE_REQUIREMENTS.md`.

---

## 6. Course rules that are implicit (not written as one list, but binding)

These are conventions the team derived from the course's own Stata handouts and
lecture notes. They are easy to miss and have caused real rework.

1. **Command vocabulary is restricted.** Only syntax literally demonstrated in
   the COMET notebooks (including `18 - Stata Workflow Guide – COMET.pdf`), the
   Stata Test do-files (Test One-Seven) and the quiz do-files may appear in a
   do-file. `StataCheatSheet_analysis_19.pdf` was removed as a source on 16
   November 2026. Banned examples: `reghdfe`, `csdid`, `eventdd`,
   `bacondecomp`. The local index is `docs/CODE_CONVENTIONS.md` §7, which
   records the course module or question set in which each permitted command is
   demonstrated. Panel lags/leads use `L1.` / `F1.` after `encode` + `xtset` +
   `sort`.
2. **Workflow 18 structure.** Master starts with `/* Project info */`, then
   `clear`, directory settings, project settings, and ordered
   `capture noisily do` calls. `clear all` inside a sub-do-file would erase the
   globals defined by the master and break the chain. Star `*` comments are
   printed into the log, which is what "fully annotated log" needs.
3. **Comment style.** One short `* ` line per block, saying only what the block
   does. No change logs, dates, version notes, references to course module
   numbers, paper-writing advice, or justifications of command syntax.
   `display` is not a workflow requirement; it survives only where an `r()`
   count must be written into the log. The full restatement, with the permitted
   command list and the documented exceptions, is `docs/CODE_CONVENTIONS.md`.
4. **Reproducibility.** Inputs are frozen local snapshots in `data_raw/`. A
   proposed change that read five official endpoints at run time was rejected:
   live revisions would make the submitted log irreproducible, and two of the
   endpoints were unreliable on this machine. Official sites are used for
   citation provenance only.
5. **Precision over byte-identity.** When a change affects only float/double
   storage precision, prefer full command-whitelist compliance over identical
   CSV md5. This rule is what allowed the `string()` constructions to be
   replaced by literal numeric replaces with every coefficient unchanged.
6. **Root cleanliness.** The OneDrive project root holds only the nine delivery
   directories. Notes, changelogs and handover documents live in the local
   working folder, never in the submission root.
7. **Number authority.** Primary course PDFs > original logs and data >
   official web sources > any earlier conclusion from a conversation (verify
   each one). Never judge a file's version by filename or timestamp: compare
   bytes. Never treat a summary as primary evidence. Keep statistical
   denominators closed. Do not infer agreement from silence.

---

## 7. Pitfalls we already hit (do not repeat)

- **The leave workbook stores weeks as text**, sometimes with two slash-
  separated options. `real()` plus literal replaces handle it; the three
  year-corrections and four late-snapshot corrections are hardcoded literals
  taken from the next recorded year. Do not reintroduce `string()` formatting.
- **`testparm i.country_id` aborts after `xtreg, fe`** with "no such
  variables", because the fixed-effects estimator absorbs the country effects.
  Run it after the LSDV `regress` that includes `i.country_id`.
- **The "other OECD" subset column has 38 observations** and its coefficient
  (−0.198, p = 0.416) is not readable as a policy effect. It is kept because
  the rubric requires three columns and the split is theory-driven; the table
  note says so.
- **The SOCX lag is built on the full SOCX series before the merge**, in the
  same way as the GDP and leave lags. Building any lag after the merge lets
  outcome availability select the sample; that mistake is why an earlier
  direction's event-study numbers were retired.
- **The regression and table output is long enough to need `quietly`.** The
  build-up and winsorized work live in a fourth numbered do-file, and the
  instructor's 18 Nov instruction allows `quietly` on intermediate regressions
  to keep the single combined log under 35 pages.
- **Live endpoint reads are unreliable and would break reproducibility.** The
  ILOSTAT API endpoint returned HTTP 200 with 0 bytes for both `.csv` and
  `.csv.gz`, and the Eurostat SDMX 3.0 response did not finish in 20 s. The
  ILOSTAT bulk download does work — a 15 November re-download was
  byte-identical to the snapshot — so the reason to ship frozen snapshots is
  that a live revision would change the reported numbers, not that the sources
  cannot be fetched.
- **The input csv encoding matters.** The leave timeseries is pre-converted to
  latin-1 because Stata misreads the workbook's UTF-8 output; a UTF-8 version
  once broke the Türkiye rows and dropped 56 merged observations.
- **`inlist()` with 19 string arguments hangs Stata.** Split the country list
  into several `replace` lines.
- **A build-up table with different samples per column cannot be read as the
  effect of adding controls.** All five build-up columns use the same
  347-observation estimation sample.
- **Canvas file types exclude `.xlsx` and `.dta`.** The summary table is
  exported as both `.csv` and `.xlsx` (rubric wording says "Excel or Word
  document"; the CSV is the upload-safe fallback). Data are uploaded as
  `.csv`.

Full list with evidence: `docs/PITFALLS_AND_CORRECTIONS.md`.

---

## 8. Frozen research decisions

| Decision | Reason |
|---|---|
| OECD childcare panel is the primary and only analysis | Team decision of 16 November 2026, following the instructor's suggestion to focus on public childcare spending and the earlier proposal work on this panel |
| `lag_socx_ecec` built on the full SOCX series before any merge | Same principle as the GDP lag; a post-merge lag lets outcome availability select the sample |
| Father-specific leave weeks stay as a control (`lag_fatherweeks10`) | They are the strongest competing policy explanation for the same outcome |
| Mother-side paid leave weeks added as a control (`lag_motherweeks10`, 17 Nov) | Sultana's request, verified before adoption. On the same 347-observation sample the childcare coefficient moves from −0.4734 to −0.4721 and the mother control itself is insignificant, so the added control costs nothing and closes the omitted-variable question |
| 2019 is the representative year | Latest year with broad coverage for the single-year summary table (23 rows on the main regressor) |
| Subsets: EU childcare-targets group vs other OECD members | The EU's Barcelona targets and the 2022 Council Recommendation link ECEC provision to parental employment (https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022H1220(01)); no comparable supranational target exists for the other members |
| Keep the weak "other OECD" column | Rubric demands three columns and overlapping subset histograms; deleting it loses points. Disclosed as low-power |
| PCSE AR(1) is the reported estimator | The user requested the Test7 workflow and excluded VCE options and the extra robust comparison |
| Country-specific linear trends remain in the main model | Removing only the trends gives +0.092, p = 0.536, so the result is explicitly conditional on that choice |
| No quadratic term | The PCSE quadratic test gives p = 0.5702 |
| Unwinsorized specification preferred | The winsorized PCSE coefficient is −0.479, p < 0.001, close to the main −0.472, p = 0.0005 |
| Fourth numbered do-file for the tables | Keeps the added regressions organized; the single combined log stays well under the 35-page limit with `quietly` on intermediate runs |
| Build-up table on one fixed sample | All five columns use the same 347-observation sample so coefficient moves read as the effect of added controls |
| 2019 summary table as `.csv` + `.xlsx` | Rubric says "Excel or Word document"; Canvas file types do not list `.xlsx`, so the CSV is the upload-safe fallback |
| Every lag built on its own full annual series before any merge | One principle covers GDP, leave weeks, leave spending and ECEC spending |
| Access dates: SOCX 15 November 2026, the other four sources 14 November 2026 | Kept as written in the do-file citation block |
| OneDrive is the submission source; GitHub is the public reproducibility record | Standing instruction. Graded files go to Canvas from OneDrive; this repository is updated as a public record when the team asks |

Full rationale: `docs/RESEARCH_DECISIONS.md`. Citation strings and the official
"How to cite" rules: `docs/DATA_CITATIONS.md`.

---

## 9. Reproduce on a fresh machine

1. Install Stata 17 or newer (developed on StataNow/BE 19) and the user-written
   commands `xttest3`, `xtserial`, `coefplot`.
2. Copy the whole `econ490_project` folder, including `data_raw/` — the chain
   does not download anything.
3. Edit the single `capture noisily cd "<path>"` line in the master to your
   project folder. It is the course-demonstrated form of the directory block,
   and `capture noisily` shows the error instead of hiding it if the path is
   wrong. Every other path is a relative global.
4. From the project root run the master; it calls the four numbered do-files.
5. Compare `log_files/` with this repository. Any differing coefficient means
   the reproduction failed.

On a brand-new Stata session `clear` and `clear all` are equivalent for the
first master run; the real portability risks are the `cd` line, missing ado
packages, a Stata version below 17, and a missing `data_raw/`.

---

## 10. Evidence limits and open items

This handover is a secondary document. Re-verify against the course PDFs,
Canvas announcements and the logs after any course-page or code change. The
team's literature PDFs are listed by filename in `docs/LITERATURE_SOURCES.md`;
only those file names, not their full text, are available here.

Open items: Canvas upload and comments; final check of the formatted Word tables
(repeat post-export formatting after any Stata rerun); opening each log in Word
to confirm the rendered page count; empty `literature/` and `paper/` folders;
whether Canvas accepts the `.xlsx` summary table (CSV fallback exists);
whether to ask the TA about the three documented command extensions; 2 Dec and
7 Dec poster presentations (the poster file is built and indexed in `poster/`);
11 Dec final paper.

See `docs/SUBMISSION_STATUS.md` for the actionable checklist and the ready-to-
paste Canvas comments.
