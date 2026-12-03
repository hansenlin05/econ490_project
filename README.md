# Public childcare spending and the gender employment gap

An ECON 490 applied-economics project. We study whether lagged public spending
on early childhood education and care is associated with a smaller
male-minus-female employment gap among parents of young children, using an
unbalanced panel of 23 OECD countries. This repository holds the full
reproducible pipeline: frozen source data, Stata do-files, the combined run log,
exported tables and figures, and the research and course documentation.

**Contributors.** Hansen Lin and Neal Jin (Zewen Jin) wrote and reviewed the
Stata code and the research design. Sultana wrote the paper text and prepared
the formatted tables. The git history records each person's commits.

**Relationship to the course submission.** The graded deliverables for the
18 Nov 2026 Econometric Files and the 11 Dec 2026 paper are uploaded to Canvas
from the team's OneDrive folder. This repository is the public, self-contained
record of the same work so that anyone can inspect and reproduce the analysis.
It is not itself the Canvas submission.

Everything below is written so that a reader who has **only this repository**
can work safely. Rules are justified by a filename or a web URL that anyone can
check. If a source is missing, ask the team — do not guess.

---

## 1. What to read

Start with this file, then `HANDOVER.md` for the full project state. Use the
rest by purpose — you rarely need all of them.

**Before touching code** (all required):

| File | What it gives you |
|---|---|
| `docs/RUBRIC_REDLINES.md` | Each grading clause as a must-do / must-not-do technical line, with the point map |
| `docs/RESEARCH_DECISIONS.md` | Why each sample, control, subset and specification was chosen; which decisions are closed |
| `docs/PITFALLS_AND_CORRECTIONS.md` | Mistakes already made and what replaced them — read before proposing a "fix" |
| `docs/CODE_CONVENTIONS.md` | Permitted commands, comment rules and documented exceptions — the gate any code change must pass |

**For the written paper and grading details:**

| File | What it gives you |
|---|---|
| `docs/COURSE_REQUIREMENTS.md` | Graded items, point values, allowed upload types and the 11 Dec gates |
| `docs/ECON490_PAPER_OUTLINE_EN_261112.md` | Paper section budget and the authoritative numbers to use |
| `docs/LITERATURE_SOURCES.md` | Article PDFs by filename and AER / Chicago format rules |
| `docs/DATA_CITATIONS.md` | Official citation formats and the citation strings used in the do-file |

**Record and navigation:**

- `docs/SUBMISSION_STATUS.md` — the 18 Nov submitted package and the ready-to-paste Canvas comments.
- `docs/HANDOVER_INDEX.md` — full document map and retired-direction notes.
- `CHANGELOG.md` — dated change record, kept for rollback.

**For the poster and the levels specification:**

| File | What it gives you |
|---|---|
| `poster/POSTER_HANDOFF.md` | Design system, content invariants, source of every number, and the edit/render/verify workflow — read before changing any poster file |
| `poster/README.md` | Poster folder inventory and regeneration order |

## 2. Before you review or edit any do-file

Work through these six checks. They exist because each one has already gone
wrong at least once.

1. **Read** the four "before touching code" documents in §1. Skipping
   `PITFALLS_AND_CORRECTIONS.md` is the most common cause of a rejected change.
2. **Find the current number in its log, never in a summary document.**
   `log_files/econ490_all_261109.log` is the paper chain's combined log: the
   master opens it and every numbered do-file writes into it, in run order.
   The poster's levels chain has its own authoritative log,
   `log_files/econ490_levels_261129.log`. Do not mix numbers across chains.
3. **Check whether the decision is closed.** Section 5 lists them. A patch that
   reopens a closed decision is declined regardless of how clean it is.
4. **Check the command against `docs/CODE_CONVENTIONS.md`.** If a command there
   is not listed, it is not allowed. Do not substitute a package command such as
   `reghdfe`, `csdid`, `eventdd`, `bacondecomp`, `winsor2`, `outreg2` or
   `esttab`.
5. **Check the comment rules** in the same file, section 3. Comments describe
   what a block of code does. They do not record who changed what, do not cite
   course material, do not instruct the paper's author, and do not defend a
   command choice.
6. **After editing, rerun `0_master` from `data_raw`.** The logs must be
   produced by the do-files they belong to, so a do-file edit without a rerun
   leaves the submission inconsistent.

## 3. What each file type is for

| Folder | Role | Rule |
|---|---|---|
| `do_files/` | One master and six numbered do-files that produce the paper's panel, results, tables and checks | Edit only these; the master calls the six in order |
| `do_files/poster/` | The entry file and two do-files that reproduce the poster's figures and model comparison | Separate from the paper chain; reads the same built panel without modifying it |
| `do_files/levels/` | Six do-files with their own master that rebuild the analysis in levels for the poster | Separate chain; its numbers live in the levels log, not the paper log |
| `poster/` | The finished poster, its figures, and the levels-chain tables under `poster/levels_261129/` | Regenerated by `do_files/poster/` and `do_files/levels/`; the poster uses the team-agreed version with the three author names |
| `log_files/` | `econ490_all_261109.log` (paper chain) and `econ490_levels_261129.log` (levels chain) | The evidence base for the respective chain. A number not present in the relevant log does not exist |
| `tables/` | Ten exported tables (main, build-up, subsets, winsorized, 2019 summary and the additional-check tables) | Regenerated by the do-files; never hand-edited except the post-export Word formatting the assignment explicitly asks for |
| `figures/` | PNG and SVG figures produced by the paper and levels chains | Regenerated by the do-files |
| `data_raw/` | Eight frozen source snapshots — six for the paper chain plus World Bank PPP GDP and UN WPP 2024 population for the levels chain's per-child check | Never overwritten. Official portals are cited as provenance, not read at run time |
| `data_final/` | The built panel, its CSV copy, the five intermediate files `1_build_data_261109.do` writes before the final merge, and `oecd_childcare_levels_261129.dta` plus the levels-chain intermediate files | Rebuilt from `data_raw/` by `1_build_data_261109.do` and `do_files/levels/1_build_levels_261129.do` |

## 4. Current research and results

Question: does lagged public spending on early childhood education and care
reduce the male-minus-female employment gap among parents of young children?
The employment panel contains 477 country-years within the 2000–2024 source
window. The estimation sample contains 347 observations from 23 OECD countries
over 2001–2023. Main explanatory variable: prior-year public ECEC spending as a
share of GDP (OECD SOCX TP521). Controls: lagged father-specific paid leave,
lagged mother-side paid leave, lagged real GDP per capita, and contemporaneous
public maternity and parental leave spending.

**The 11 Dec paper uses the levels specification.** The outcome is the
male-minus-female employment rate in percentage points and childcare spending
enters in levels, as a share of GDP, so coefficients read directly as
percentage points. Reported regressions use `xtpcse ..., het corr(ar1)` with
country and year fixed effects and country-specific linear trends, following
the Test7 panel workflow. The authoritative log is
`log_files/econ490_levels_261129.log`; the full number inventory is in
`poster/POSTER_HANDOFF.md` §3.

The headline childcare coefficient is −7.925 (SE 2.709, p = 0.003): a rise in
spending from 0.5% to 0.6% of GDP is associated with an employment gap about
0.8 percentage points smaller. R-squared is 0.9514. The full 1/99 winsorized
repeat gives −8.026 (SE 2.753); dropping any single country gives −9.376 to
−6.402, all significant. The EU-target subsample gives −7.650 and other OECD
−1.702 (imprecise, descriptive only). The mother-specific outcome estimate is
positive and significant (5.314, p = 0.043) while the father-specific one is
not (−1.877, p = 0.274), so the narrowing runs mainly through mothers. A
placebo using next-year spending is −2.078 (p = 0.409). Spending per child aged
0–5, in thousands of 2021 international dollars from World Bank PPP GDP and UN
WPP 2024 population, gives −0.379 (p = 0.206): negative but imprecise.

**The result depends on the trend specification.** Keeping both fixed effects
and removing only the country-specific trends gives +1.032 (p = 0.713). The
supported conclusion is a negative conditional association after accounting
for the specified country trajectories. This panel model does not establish a
causal policy effect.

**Earlier log-gap specification — the 18 Nov Econometric Files record.** The
first submitted chain used ln(employment gap) as the outcome and ln(1 + x) for
spending, with lagged log real GDP per capita as the only GDP control; its
headline coefficient was −0.472 (SE 0.135, p = 0.0005), the 1/99 winsorized
repeat −0.479, and no-trend +0.092. That chain, its log
`econ490_all_261109.log` and its tables are retained for the submission
record and must not be combined with the levels numbers in one table. GDP
growth is excluded from data preparation, sample selection, regressions and
winsorization in both chains.

The earlier father-specific paid leave analysis is retired. The earlier
single-file childcare PCSE variant is archived in `legacy/prior_pcse/` with its
old log and table. Its estimates use a different control set and data handling
and must not be combined with the current numbered analysis.

## 5. Closed decisions — do not reopen

Full reasoning and evidence in `docs/RESEARCH_DECISIONS.md`.

1. **The OECD childcare panel is the primary and only analysis.** The earlier
   Europe-primary father-leave design was retired on 16 November 2026. Do not
   resurrect its samples, coefficients or p-values.
2. **`lag_socx_ecec` is the main explanatory variable**, built on the full
   SOCX annual series before any merge, in the same way as every other lag.
3. **PCSE with `het corr(ar1)` is the reported estimator**, following Test7.
   The current project excludes `vce(...)` and the extra `robust` comparison.
   This restriction follows the user's latest instruction. It does not claim
   that such syntax is absent from every course document.
4. **Country-specific linear trends remain in the main model.** Removing them
   gives +0.092 (p = 0.5357). The quadratic term is insignificant
   (p = 0.5702) and is excluded from the main model.
5. **The 18 Nov submission package uses one combined log.** Its master opens
   `econ490_all_261109.log` and the numbered do-files write into it. The
   instructor's 18 Nov instruction asked for a single log containing every
   do-file's output, within 35 pages, and permitted `quietly` to keep it short.
   The later levels and poster chains are separate and do not alter that
   submission record. The 11 Dec paper adopted the levels specification, so the
   levels log is the authority for the paper's reported numbers while this
   combined log remains the 18 Nov log-gap submission record.
6. **No live downloads at run time.** `data_raw/` snapshots are the inputs.
7. **The 2019 summary table is restricted to observations with the main
   regressor observed** (23 rows), exported as CSV and Excel.
8. **The subset split is the EU childcare-targets group versus other OECD
   members**, used identically in the three-column table and the overlapping
   histograms.
9. **Winsorization is a robustness repeat, not the preferred specification.**
10. **Comments and command choice follow `docs/CODE_CONVENTIONS.md`.**
11. **No `reghdfe` or any other package estimator**, including in a "just for
    robustness" form.
12. **Every lag is built on its own full annual series before any merge.** A
    lag built after the merge disappears whenever the previous year's outcome
    is missing, which lets outcome availability decide the estimation sample.

## 6. Pitfalls worth knowing before you read the code

The ones that have already caused damage; the full list with evidence is in
`docs/PITFALLS_AND_CORRECTIONS.md`.

- The source workbook stores leave weeks as text, sometimes with two slash-
  separated options; `real()` plus literal replaces handle this. Do not
  "simplify" it to a numeric import.
- Country effects are assessed using the F test printed by `xtreg, fe`.
  There is no extra LSDV regression or `testparm i.country_id` in this chain.
- The "other OECD" subset column has 38 observations and is insignificant by
  construction of the small group; the table note must carry the warning.
- Log page limits are measured after 80-character wrapping, not by line count.
- A build-up table with different samples per column cannot be read as the
  effect of adding controls.
- Live official-source imports fail or drift; frozen snapshots do not.

## 7. Reproduce

Set Stata's working directory to the project root and run
`do do_files/0_master_261109.do`. The master calls the six numbered do-files
in order; `1_build_data` rebuilds the panel from `data_raw/`. No network
access is used at run time.

To rebuild the poster outputs after the paper chain has built the panel, run
`do do_files/poster/0_poster_master_261125.do`. Its two child do-files draw the
five figures and export the model comparison and sensitivity tables into
`poster/`. The poster scripts use only course-covered Stata commands.

To rebuild the levels outputs used by the 11 Dec paper and the poster, run
`do do_files/levels/0_master_levels_261129.do` after the paper chain has built
the panel. It writes `log_files/econ490_levels_261129.log` and the Word tables
and figures under `poster/levels_261129/`, and reads the two extra frozen
sources in `data_raw/`. The levels chain is the authority for the paper's
reported numbers; the paper chain's log-gap chain stays as the 18 Nov record.
Do not combine coefficients from the two chains in one table.

Requirements: Stata 17 or newer (developed on StataNow/BE 19) with `xttest3`,
`xtserial` and `coefplot` installed. Use `clear`, not `clear all`: the master
defines globals that the numbered do-files need.

The master opens with one editable line, `capture noisily cd "<path>"`, which
is the form the course itself demonstrates. Edit it to your project folder and
run the master; on this team's machine the line already points at the OneDrive
folder. Every other path is a global built from `global proj_main "."`, so
nothing else needs changing.

## 8. How this repository is maintained

- The formatted Word tables have been prepared after Stata export with
  distinct column headings and explicit country FE, year FE, and trend rows.
  Rerunning Stata recreates the raw exports, so repeat that formatting before
  submission. Coefficients, SEs, stars, and N come from the exported tables.
- The paper chain has one driver: `0_master` → six numbered do-files. The
  levels and poster chains have their own masters and do not replace it. Any
  manual edit to a log, table or figure is a defect.
- After a do-file change, the whole chain is rerun from `data_raw`. A change
  that moves a number must be explained, not just committed.
- Pull requests are reviewed against §2, §5 and `docs/RUBRIC_REDLINES.md`.
  A pull request that breaks a submission gate — restoring live source imports,
  splitting the single combined log back into per-file logs, dropping the
  required diagnostics, or relaxing the command rules — is closed with a
  written reason rather than merged.
- Hansen and Neal own the code; Sultana owns the paper text and the formatted
  tables. A teammate without the course's own Stata handouts should not decide
  which commands are permitted, and should not reinterpret p-value conventions
  — see `docs/TEAMMATE_NOTES.md`.
