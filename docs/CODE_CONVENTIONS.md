# Code conventions — permitted commands, comment rules, and coding level

This file is the gate for any change to the do-files. It restates what the
course materials themselves demonstrate, so that a reader who has only this
repository can check a patch without owning the handouts.

Sources, by filename: the COMET Notebook modules 02–18 (including
`18 - Stata Workflow Guide – COMET.pdf`), the `StataTest` / `ECON490Quizzes`
question sets, and the lecture note `Preparing for Panel Data Analysis.pdf`
(added on 17 November 2026: it demonstrates `vce(cluster id)` verbatim and
requires clustered standard errors, which the 16 November source set had
wrongly excluded). The lecture note was re-checked on 17 November against the
original PDF in the local `Admin/` folder, not only the extracted text: every
command form in §7 was found verbatim and the note contains no `tsset`. A command is permitted when one of those sources shows or
explains it. `StataCheatSheet_analysis_19.pdf` was removed from the whitelist
on 16 November 2026 and remains out for **analysis**: no data-construction,
estimation or inference command is permitted on the strength of that handout
alone. A scoped amendment from 10 December 2026 permits CheatSheet syntax for
**table and figure presentation** — colours, marker and line styles, sizes,
scale factors, legend and axis formatting, and display or export options on
`graph` / `twoway` / `etable` calls. Commands that produce or transform an
estimate stay under the course sources; the levels and poster do-files rely on
the amendment for figure options only.

Commands that appeared only in the CheatSheet and are therefore not permitted
as analysis commands are listed in §7. All of them were removed from the
do-files by 16 November 2026; §7 records what replaced them.

## Current project restriction

The user's 17 November instruction takes precedence over the broader course
coverage inventory. The active analysis follows Test7 and excludes every
`vce(...)` option and the separate `regress ..., robust` comparison. The main,
subset, build-up, comparison and winsorized regressions use
`xtpcse ..., het corr(ar1)`. The initial `xtreg, fe` and the taught diagnostic
commands remain. Existing informal code comments are retained except where a
removed block or changed estimator makes them inaccurate.

The lecture-note verification remains a record of source coverage. It does
not authorize reintroducing the excluded options into this project.

## 1. Permitted command set

If a command is not on this list, it is not permitted. Do not substitute a
package command.

**Data input and output**

- `import delimited`, `import excel` (the command names; the `sheet()`,
  `cellrange()` and `firstrow()` options came from the CheatSheet and are not
  covered by this whitelist — see §7)
- `use`, `save`, `clear`, `preserve`, `restore`
- `export excel`, `export delimited`
- `log using ..., text replace`, `log close`, `capture noisily`
- `cd`, `dir`

`quietly` as a command prefix is permitted by the professor's 18 November
instruction. Its use is limited to intermediate regressions whose coefficients
already appear in an exported Word table (build-up columns, subset columns,
no-trend, level, quadratic and winsorized runs) and to the `summarize v, detail`
call inside the winsorizing loop. Diagnostics, the main specification,
`etable` and the data build must not be quieted. The purpose is to keep the
single combined log inside the page limit.

**Inspection and descriptive work**

- `describe`, `list`, `summarize varlist` and `summarize v, detail`
- `duplicates report varlist` — key check before a merge
- `tabulate` (one-way and two-way, `missing`, `gen()`)
- `collapse (mean) (sd) (min) (max) (count)`
- `sort`, `bysort`, `order`, `drop`, `keep`, `rename`, `label variable`
- `encode`, `xtset panel time, yearly`

The commands `count`, `isid` and `tempfile` are not on this list; they appear
only in the CheatSheet and are now out (see §7).

**Variable construction**

- `generate`, `replace`
- `egen ... = mean()`; see the documented extensions below for `min()` / `max()`
- functions `missing()`, `inlist()`, `inrange()`, `log()`; `real()` is a
  documented extension (§2)
- operators `== != > < >= <=`, `& | !`
- factor notation `i.` `c.` `#` `##`; lag and lead operators `L1.` `L2.` `F1.`
- reshaping: `reshape long`, `reshape wide`
- `foreach`, `forvalues`, `local`, `global`, `if` / `else`

`recast double` is not on this list; it appeared only in the CheatSheet (see §7).
The `string()` function is not on this list either: two targeted searches of
the COMET and Test/Quiz sets found no verbatim use, and the one place the do-files
needed it (writing corrected leave weeks back into a text column) was replaced
on 16 November 2026 by numeric parsing plus literal `replace` values, which
left every downstream number unchanged.

**Estimation**

- `regress` and factor terms as course coverage. The active chain uses
  `xtpcse ..., het corr(ar1)` for its reported results
- `xtreg ..., fe`, `xtreg ..., re`
- `xtpcse ..., het corr(ar1)`
- post-estimation: `estimates store`, `testparm`, `hausman`, `predict`
- diagnostics: `xttest3`, `xtserial`

`vce(...)` options and the extra `robust` comparison are excluded from the
current project by the user's latest instruction, even though some broader
course sources show them. `lincom` and `margins` are also excluded. The
`testparm` command is the taught testing form used here.

**Tables and figures**

- `etable, estimates(...) keep(...) mstat(N) mstat(r2) showstars showstarsnote`
  `varlabel column(dvlabel) export(...)` — the option set shown in the COMET
  and Test/Quiz materials
- `twoway (scatter ...) (lfit ...) (connected ...) (histogram ...)`,
  `histogram ...`
- graph options `title() xtitle() ytitle() legend() yline() xline()`
  `graphregion(color(white))`, `graph export ..., as(png) replace`
- `coefplot, keep(...) vertical rename(...)`

`dtable`, `collect export` and `column(index)` are not on this list; they are
CheatSheet additions and are now out (see §7). The `note()` option on `etable`
is not demonstrated in any of the source sets, so the exported table's
fixed-effects statement belongs in a plain comment instead.

`column()` accepts only the course-verbatim values `index`, `dvlabel` and
`dlabel`; there is no course form that passes a custom column title as a
string. To make an exported table readable, set `label variable` on the
relevant variables (COMET 06) and add `varlabel` to `etable` (COMET 12).
Verified on 18 November for the winsorized table: applying `label variable`
to each `w_` variable, including the dependent variable `w_ln_gender_gap`,
together with `varlabel`, replaced every `w_ln_*` name in the export with a
readable label and changed the column heading from `w_ln_gender_gap` to the
dependent variable's label. All of these are on the whitelist.

**Banned, with no exceptions**

`reghdfe`, `csdid`, `eventdd`, `bacondecomp`, `winsor2`, `outreg2`, `estout`,
`esttab`, `split parse()`, `egen rowmin/rowmax/rownonmiss`,
`cond()`, `[_n±1]` and `[1]` subscripts, `generate double`.

They are either package estimators the course never demonstrates, or
higher-level idioms that make the code harder to read than the equivalent
`generate` / `replace` sequence.

**Removed when the source restriction was applied (16 Nov 2026; re-verified
against the local PDF/MD originals on 16 Nov)**

`isid`, `count` (as a command), `tempfile`, `recast double`, `dtable`,
`collect export`, `column(index)`, `note()` (on `etable`), `test coef = 0`,
`lincom`, `margins`, `vce(robust)`, and the `sheet()`, `cellrange()`,
`firstrow()` import options. The exact source status differs:
`isid`, `tempfile`, `recast double`, `dtable`, `collect export`, `column(index)`,
`lincom`, `margins`, `vce(robust)` and the three import options
are demonstrated only in the CheatSheet, which is out as an analysis source
(presentation-only under the 10 December amendment). The
`count` command, `test varname = 0` and `etable note()` have no verbatim form in
any of the source sets. None is demonstrated in the COMET or Test/Quiz
course text. The lecture note documents additional VCE syntax, but the current project
restriction above excludes it. §7 preserves the source coverage record.

## 2. The three documented exceptions

These are deliberate and are described here so that they are not treated as
violations. None of them can change an estimated coefficient, standard error
or sample size.

| Exception | Where | Why | Authority |
|---|---|---|---|
| `egen min()` / `egen max()` | `1_build_data_261109.do` (ILOSTAT unreliability flag) | Flag a country-year when any underlying row is flagged; `max()` of a 0/1 expression is the direct form | `egen ... = mean()` in the COMET within-group module; `min()` and `max()` are the same function family |
| `real()` | `1_build_data_261109.do` (leave-week parsing) | The OECD workbook ships leave weeks as text, sometimes with two slash-separated options; the numeric value must be parsed from the text and the slash options replaced by their lower bound | No verbatim form in either source set; `destring` is not course material either, so parsing with `real()` plus literal `replace` values is the only in-vocabulary reading |
| `quietly summarize` | `4_tables_261109.do` (1/99 percentile cut-offs only) | The instructor confirmed on 16 November 2026 that `quietly` may be used to keep logs short because descriptive output does not need to be printed; only the six percentile `summarize` calls are silenced, and every `r(p1)` / `r(p99)` value is still applied | Instructor's verbal permission. **Scope limit:** never on a regression, `test`, `tabulate`, `list`, `estimates` table or any command whose output is evidence for a submitted number. A silenced regression would break the rubric rule that every reported number is traceable to a log. |

There used to be four exceptions. The other three relied on the CheatSheet and
were removed with it on 16 November 2026: the three-step `generate` +
`recast double` + `replace` pattern, the `dtable ..., continuous(...,
statistic(...))` form, and `etable ..., note(...)`. The `string()` function was
removed from the do-files the same day for lack of a first-hand source.

**Poster and levels do-files (26 November – 9 December 2026).** The poster
figure chain and the levels specification chain use a small set of commands
beyond the paper-chain list, none of which enters an estimate — every
coefficient in the poster tables comes from `xtpcse` + `etable` as in the
paper chain:

| Command | Where | Authority |
|---|---|---|
| `levelsof` | country lists for the loops and the coverage counts | COMET 03 / 04 |
| `input` | the three-row data backboard behind the sample-coverage bar chart | COMET 03 |
| `: word count` | counting the country lists that feed that backboard | CheatSheet, presentation layer |
| `_b[]` / `_se[]` | writing loop coefficient summaries into the log | COMET 14 |
| `graph combine`, `graph hbar`, `relabel`, `cols()`, `asis`, `connected` | poster figure assembly and formatting | CheatSheet, presentation layer (10 December amendment) |
| `exp()` in `1_build_levels_261129.do` | restoring GDP per capita from its stored log | declared with the levels build, same role as the log transform in the paper chain |

## 3. Comment rules

The purpose of a comment is to tell a reader what the next block of code does.
One short sentence, on its own line, is almost always enough.

**Required**

- Every section of a do-file starts with a comment saying what it does.
- Data merges carry a comment saying why rows do not match.
- A specification choice that a reader would question (why the non-linear term
  is dropped, why the unwinsorized model is preferred, why the sample is fixed)
  carries one sentence of justification.

**Forbidden**

| Do not write | Example of the problem |
|---|---|
| Delivery or version records | "merged from the 13 Nov version", "previously documented", a date-and-version line |
| Course-material references | "Module 18 requires", "the checklist asks", "as the rubric says" |
| Instructions to the paper's author | "the paper must explain why theory predicts non-linearity" |
| Defences of a command choice | "plain `generate` stores a float, so the replace refills at double precision" |
| Process labels | "Step 0", "locked panels", "apply the existing sample rule" |
| Decoration | `==========` rules, emoji. Exception: the `********* * Directory Settings *********` and `* Project Settings *` banners in `0_master` are copied verbatim from COMET module 18 (§18.3.2, §18.5.1); course text outranks this rule. |

The test: a grader who has never seen this project should be able to read the
comment and learn what the code does — not what the team did last week.

**`display` is not a commenting device.** Every current use writes a result
into the log that a submitted number relies on: the R-squared of a
`quietly`-suppressed regression (`display e(r2)`), the per-country
leave-one-out coefficients, and the counts behind the 19-of-22 trend
statement. No section headers, no sample-size announcements, no "done"
messages.

## 4. Coding level

The code is written at the level of an undergraduate who has taken the course's
Stata sequence, and it is read by a teaching assistant who may run it line by
line.

- One operation per line where possible; `generate` + `replace` rather than a
  nested expression.
- Lagged and leading variables use `L1.` / `F1.` after `encode` + `xtset` +
  `sort`, not subscript arithmetic.
- Panel setup is explicit: `encode`, `xtset`, then `sort`.
- No macro metaprogramming beyond `global` for paths and `local` for
  percentile cut-offs. A `global` that is never referenced is dead code and is
  removed (a former `global controls` was deleted on 17 November 2026).
- One build of each raw source, written to fixed intermediate files
  (`tmp_*.dta` in `data_final/`) and reused by the later `use` and `merge`
  steps.
- No no-op commands. A command that prints "already numeric; no replace" or
  "(0 real changes made)" must be removed or restructured. The two `weeks_all`
  slash-option replaces were deleted on 17 November 2026 because the slash text
  occurs only in the paid column, so they never changed a value. The matching
  `fatherweeks` replaces are kept; they do make real changes. The "(0 real
  changes made)" lines that remain in `econ490_all_261109.log` come from the
  winsorize loop where a variable has no observation beyond a percentile. They
  are the expected result of the fixed `generate` + `replace` pattern, not
  redundant commands, and are kept.
- Fixed-effects tests belong where the coefficients exist: `testparm
  i.country_id` runs after the LSDV `regress` that includes `i.country_id`.
  After `xtreg, fe` the country effects are absorbed and the test aborts with
  "no such variables".

## 5. Structure of a do-file

Every numbered do-file follows the course workflow guide:

```
/* Project info
   <file name> | <one line on what this file produces>. */

//If log setting is activated, we record a log file in the log folder
if ${store_log_<name>}==1 {
    cap log close
    capture noisily log using "${log_dir}/<file>.log", text replace
}

... body ...

//Close log if needed
if ${store_log_<name>}==1 {
    cap log close
}
```

`0_master` sets the paths and the run/store globals, then calls the four
numbered files with `capture noisily do`. It uses `clear`, never `clear all`,
because the numbered files depend on the globals it defines.

## 6. Pre-commit checks

Run these before any push. All six are cheap and each has caught a real defect.

1. `grep` the do-files for the banned list in §1 — expect zero hits.
2. `grep` the comments for the forbidden categories in §3 — expect zero hits.
3. Rerun `0_master` from `data_raw`; expect no `r()` error in any log.
4. Compare the analysis CSV checksums with the previous run; a difference must
   be explainable.
5. Recheck the single combined log length after 80-character wrapping against
   the assignment's log limit (the instructor confirmed a 35-page ceiling on
   16 November 2026 and asked for one combined log on 18 November).

## 7. Where each permitted command is demonstrated

This table records the remaining sources: the COMET Notebook modules, the
StataTest / ECON490Quizzes question sets, and (since 17 November 2026) the
lecture note `Preparing for Panel Data Analysis`. If a command is not
demonstrated in one of those sources and is not one of the exceptions in §2,
it is not permitted as an analysis command. The CheatSheet is a presentation
source only: it backs figure and table display options (10 December
amendment), never analysis commands.

**COMET Notebook modules 02–18** (`02 - Working with Do-Files` through
`18 - Stata Workflow Guide`), the **Test / Quiz** question sets, and the
**lecture note `Preparing for Panel Data Analysis`**, combined:

| Area | Course syntax coverage subject to the current restriction |
|---|---|
| 02 Do-files and logs | `do`, `log using ..., text replace`, `log close`, `capture noisily`, `*` and `//` comments |
| 03 Stata essentials | `use`, `describe`, `list`, `summarize`, `summarize, detail`, `tabulate`, `keep`, `drop`, `sort`, `clear`, `missing()`, `inlist()`, `inrange()`, `foreach`, `forvalues` |
| 04 Locals and globals | `local`, `global`, `` `local' ``, `$global` |
| 05 Opening data | `import delimited`, `import excel`, `export excel`, `export delimited`, `save` (command names only; the CheatSheet import options are out) |
| 06 Generating variables | `generate`, `replace`, `label variable`, `rename`, `encode`, `xtset`, arithmetic and comparison operators |
| 07 Within-group analysis | `bysort`, `collapse (mean) (sd) (min) (max) (count)`, `preserve`, `restore`, `keep if`, `egen ... = mean()` |
| 08 Combining datasets | `merge m:1`, `merge 1:1`, `duplicates report` |
| 08a Reshaping | `reshape long`, `reshape wide` |
| 09 Visuals | `twoway (scatter) (lfit) (connected) (histogram)`, `histogram`, `title()`, `xtitle()`, `ytitle()`, `legend()`, `graphregion(color(white))`, `graph export ..., as(png) replace` |
| 11 Regression | `regress`, `i.var`, `c.var`, `#`, `##`, `predict` |
| 12 Exporting output | `etable, estimates() mstat(N) mstat(r2) showstars showstarsnote varlabel column(dvlabel) keep() export()`, `coefplot` |
| 13 Dummies and interactions | `i.` and `c.` notation, `##` adding both main effects and the product |
| 14 Good regression practice | `regress ..., robust` (the verbatim form; equivalent to the CheatSheet `vce(robust)` but that spelling is not in the course text), winsorizing with `generate` + `replace` + `r(p1)` / `r(p99)`, omitted base categories, collinearity warnings, `regress ... c.age##c.age`, `predict yhat, xb` |
| 15 Panel data | `xtset`, `xtreg ..., fe`, `xtreg ..., re`, `hausman`, `testparm i.year`, `xttest3`, `xtserial`, `xtpcse ..., het corr(ar1)`, `L1.` / `F1.` |
| 16 Differences-in-differences | `1.treated#1.post`, event-time dummies built with `generate` + `replace` |
| 18 Stata Workflow Guide | `/* Project info */` header, directory globals, `capture noisily do` in a fixed order, `clear` rather than `clear all` |
| Lecture note `Preparing for Panel Data Analysis` | `reshape long y x, i(id) j(year)`, `xtset id year`, `xtreg y x, fe vce(cluster id)`, `reg y x1 x2, vce(cluster id)`, `xtreg y x, re`, `hausman fe re`, `estimates store`, `i.treated##i.post`, `testparm i.year`, `xttest3`, `xtserial`, `xtpcse ..., het corr(ar1)`; "Always cluster your SEs" |

**Removed with the CheatSheet, and no longer used anywhere.** Each row names
what replaced it in the current do-files. `vce(cluster id)` is excluded from
this historical removal table because the lecture note demonstrates it.
The current project override separately excludes it from active code.

| Command or option | Replacement in the current chain |
|---|---|
| `isid` | `duplicates report` on the panel key |
| `tempfile` | fixed intermediate files `tmp_*.dta` written to `data_final/` and reused by `use` / `merge` |
| `recast double` | not needed; the corrections are literal numeric replaces |
| `count` | `tabulate`, `duplicates report`, or the per-variable `(count)` statistics in `collapse` |
| `dtable` / `collect export` | `collapse` with `(mean) (sd) (min) (max) (count)` plus `export excel` / `export delimited` |
| `test coef = 0` | `testparm` on the same term |
| `column(index)` | `column(dvlabel)` |
| `note()` on `etable` | the fixed-effects statement goes into the exported Word table by post-export editing |
| `sheet()`, `cellrange()`, `firstrow()` on `import excel` | the workbook content is pre-converted to a plain CSV (`oecd_leave_timeseries.csv`, latin-1) and read with `import delimited ..., varnames(1)` |
| `string()` function | numeric parsing with `real()` plus literal `replace` values; the built panel is bit-identical |

**Not used, and not to be introduced:** `reghdfe`, `csdid`, `eventdd`,
`bacondecomp`, `winsor2`, `outreg2`, `estout`, `esttab`, `putdocx`, `collect
style`, `split parse()`, `egen rowmin/rowmax/rownonmiss`, `cond()`,
subscript arithmetic such as `[_n-1]`, `generate double`.
