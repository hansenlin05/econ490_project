# Notes for a teammate joining the project

Read `README.md` first for the reading order and the closed decisions, then
`HANDOVER.md`. This page is the short version for a teammate who is joining
with only this repository.

Before reviewing or editing any do-file, read `CODE_CONVENTIONS.md`. It lists
the permitted commands, the banned ones, the documented exceptions and the
comment rules. A patch that violates it is declined even if the numbers are
correct. For the 18 Nov submission rules, read `RUBRIC_REDLINES.md`.

## What this repository is

A public, self-contained record of the team's ECON 490 analysis. It holds the
frozen source data, do-files, combined log, tables, figures and documentation
so a reader with only this repository can inspect and reproduce the work. It is
**not** the course submission. The 18 Nov 2026 Econometric Files and the 11 Dec
2026 final paper are uploaded from the team's OneDrive project to Canvas.
Nothing here is graded. By standing instruction, changes are synced to OneDrive
by default and to this public repository when the team asks.

Contributors: Hansen Lin and Neal Jin (Zewen Jin) wrote and reviewed the Stata
code and research design; Sultana wrote the paper text and formatted tables.

All rules in this repository are justified with filenames or URLs. If a source
file named in a rule is not available, ask the team for the file rather than
filling the gap from general knowledge.

## What the project uses

- Read the do-files, logs, tables and figures to understand the current state.
- Draft or polish paper prose, format exported Word tables, check reference
  metadata, summarise meetings.
- Answer "what does this file do" and "what are the current numbers" from the
  logs in `log_files/`.

## Course constraints on Stata syntax

The course restricts Stata syntax to what is literally demonstrated in the
COMET notebooks (including `18 - Stata Workflow Guide – COMET.pdf`), the Stata
Test do-files (Test One-Seven) and the quiz do-files. The Stata CheatSheet was
removed from this list on 16 November 2026 and is no longer a permitted source.
Two local indexes record the vocabulary: `docs/CODE_CONVENTIONS.md` lists every
permitted command and where the course demonstrates it.

Do not use `reghdfe` / `csdid` / `eventdd` / `bacondecomp` or any other command
from general Stata practice that the handouts do not show. Do not reinterpret
p-values or standard-error conventions — the reading used in the logs is the
one the course notes teach. Raise a question rather than changing the
specification on an unverified convention.

Also avoid: quoting any number from the retired father-leave chain,
reintroducing a retired p-value, changing the subset definition without
changing both `2_descriptive_261109.do` and the subset table export, or
treating a GitHub commit as a Canvas submission.

## Frozen decisions (need a written group decision to reopen)

- The OECD childcare panel (23 countries, 2000-2024, 477 panel rows, 347
  complete-case estimation rows) is the primary and only analysis. The earlier
  Europe-primary father-leave design was retired on 16 November 2026.
- Main explanatory variable: lagged public ECEC spending (SOCX TP521).
  Father-specific leave weeks stay in the model as a control. Every regression
  includes lagged log real GDP per capita.
- Year effects, country effects and country-specific linear trends are in the
  main specification. Reported regressions use the Test7 form
  `xtpcse ..., het corr(ar1)`. VCE options and the extra robust comparison
  are excluded by the user’s latest instruction.
- The quadratic spending term is not in the main model; the unwinsorized
  specification is preferred.
- The 18 Nov tables use 2019 as the representative year and the EU
  childcare-targets group vs other OECD members as the subsets. The small
  other-OECD column is kept for the required three columns but is disclosed as
  low-power (38 observations) and must not be interpreted.
- Conclusion: a statistically significant negative conditional association,
  phrased as an association rather than a causal effect.
- All coefficients and p-values of the retired father-leave chain are retired.

Full rationale in `docs/RESEARCH_DECISIONS.md`.

## Current headline numbers — 11 Dec paper (levels)

The 11 Dec paper and the poster use the levels specification
(`log_files/econ490_levels_261129.log`). All regressions use N = 347; the
subset columns use 309 and 38 observations. The primary PCSE AR(1) coefficient
is −7.925 (SE 2.709, p = 0.003, R² = 0.9514) on the employment gap in
percentage points, so a 0.1 pp-of-GDP spending rise maps to ≈ 0.8 pp smaller
gap. The all-variable 1/99 winsorized repeat gives −8.026 (SE 2.753); without
country trends, keeping both fixed effects, +1.032 (p = 0.713); leave-one-out
−9.376 to −6.402, all significant. EU-target −7.650 (SE 2.871), other OECD
−1.702 (SE 2.958, imprecise). Mother-specific outcome +5.314 (p = 0.043),
father-specific −1.877 (p = 0.274): the narrowing runs mainly through mothers.
Next-year placebo −2.078 (p = 0.409). Spending per child aged 0–5 in thousands
of 2021 international dollars −0.379 (p = 0.206), negative but imprecise.

The model does not establish causality and its negative association depends on
the country trend specification. PCSE uses the Test7 assumption of
panel-specific heteroskedasticity and common AR(1). Read
`poster/POSTER_HANDOFF.md` §3 before quoting any number; do not combine the
two chains' coefficients in one table.

## Earlier log-gap record — 18 Nov Econometric Files

Retained as the 18 Nov submission record (`log_files/econ490_all_261109.log`),
not the paper's headline. Outcome ln(employment gap), spending ln(1+x), lagged
log real GDP per capita the only GDP control. Primary PCSE AR(1) −0.472
(SE 0.135, p = 0.0005); winsorized −0.479 (SE 0.133, p = 0.0003); no-trend
+0.092 (p = 0.5357); level comparison −7.496 (p = 0.0050); EU-target −0.447
(SE 0.143, p = 0.002), other OECD −0.198 (SE 0.243, p = 0.416). Local spending
elasticity at mean 0.538 is ≈ −0.17. Diagnostics: year effects p = 0.1342,
country-effects F test in `xtreg` output p < 0.001, `xttest3` p < 0.001,
`xtserial` p = 0.0006, quadratic term p = 0.5702.

## Evidence hierarchy

Primary course PDFs > original logs and data > authoritative web sources >
any earlier conclusion in a conversation (verify each one). Do not treat a
summary or a second-hand paraphrase as primary evidence. Compare file contents
before claiming a version changed. Keep denominators closed. Do not infer
agreement from silence.

## People and dates

Hansen and Neal own code; Sultana owns paper text and formatted tables.
18 Nov 2026: one set of do, log, data and image files. 2 and 7 Dec 2026:
posters. 11 Dec 2026: final paper. Details in
`docs/COURSE_REQUIREMENTS.md`; remaining manual work in
`docs/SUBMISSION_STATUS.md`.
