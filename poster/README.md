# ECON 490 poster replication

This folder contains the code that reproduces the figures and the model
comparison tables used in the conference poster. It is kept separate from the
paper chain in `do_files/` so the poster can be rebuilt on its own.

## Files

- `do_files/levels/0_master_levels_261129.do` runs the levels specification
  used on the poster: it builds the level variables, estimates the main PCSE
  model with fixed effects and country trends, and produces every statistic
  shown on the poster (build-up, mechanism, robustness, placebo) plus two of
  the five figures.
- `do_files/poster/0_poster_master_261125.do` runs the three
  specification-independent figures (sample coverage, country paths, country
  slopes) and the supplemental checks.
- `do_files/poster/childcare_poster_figures_261125.do` draws the three
  specification-independent figures from the analysis panel.
- `do_files/poster/childcare_poster_checks_261125.do` produces the supplemental
  checks for the poster's own replication package.
- `do_files/levels/5_figures_levels_261129.do` draws the adjusted scatter and
  the build-up graph in levels into `poster/levels_261129/`.

## How to run

Set Stata's working directory to the project root, then run
`do do_files/levels/0_master_levels_261129.do` followed by
`do do_files/poster/0_poster_master_261125.do`. The analysis panel
`oecd_childcare_261109.dta` must be present in `data_final/` (the paper chain
builds it). Output figures and tables are written to `poster/` and
`poster/levels_261129/`.

The model uses the employment gap in percentage points as the outcome and
prior-year public ECEC spending in percent of GDP as the main predictor, with
2010 as the reference year for country-specific trends, the same 347 complete
country-years from 23 OECD countries, and Prais-Winsten estimation with
panel-corrected standard errors and a common AR(1) process.

The figure scripts use Stata's built-in graphics commands and the commands
covered by the course COMET notebooks and the Stata cheat sheet. The model
comparison and sensitivity tables are written with `etable` so stars and
standard errors come directly from the stored estimates. Figure text is
enlarged with `scale()` and `labsize()` so axis labels and legends stay
readable at poster size.
