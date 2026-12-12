# Review response: xtpcse collinearity note

Date: 2026-12-11  
Related log: `log_files/econ490_levels_261129.log`  
Related do-file: `do_files/levels/2_results_levels_261129.do`

## Review comment

The header of the `xtpcse` output reports that both `3.country_id#c.year_centered` (CAN) and `25.country_id#c.year_centered` (TUR) are omitted because of collinearity. The printed coefficient table, however, shows only CAN omitted and reports a TUR trend coefficient. The comment asks whether the header note is a leftover from an internal estimation step.

## Finding

The comment is correct. The two header notes are emitted by the initial OLS regression that `xtpcse` runs internally before constructing the Prais-Winsten transformation. The final posted estimates come from a later regression and use a different, equivalent parameterization of the same model space.

## Reproduction

Use `data_final/oecd_childcare_levels_261129.dta`, keep `childcare_sample == 1`, define `year_centered = year - 2010`, and run:

```stata
xtset country_id year, yearly

regress employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id, noheader

xtpcse employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)

matrix list e(b)
```

## Evidence

| Step | Omitted year indicators | Omitted country trends | TUR trend coefficient |
|---|---|---|---|
| Same-specification OLS | None | CAN and TUR | Not estimated |
| Final `xtpcse` table | 2023 | CAN | -0.6436508 (SE 0.1113688) |
| Final `e(b)` matrix | 2023 | CAN | Column 74, -0.64365082 |

The `xtpcse` table reports 71 estimated coefficients and Wald chi2(70). The `e(b)` matrix contains `25.country_id#c.year_centered`, so TUR is estimated in the posted model.

## Root cause

Stata's `xtpcse.ado` runs an initial `_regress` with `noheader notable` before estimating rho and applying the Prais-Winsten transformation. That initial OLS parameterization omits both CAN and TUR trends. The final posted regression uses a different but equivalent parameterization: it omits the 2023 year indicator and the CAN trend, and retains the TUR trend. The two parameterizations span the same column space, so the final fitted values and the reported coefficient on prior-year ECEC spending are unaffected.

## Resolution

No model specification or reported number is changed. The note is a display artifact of `xtpcse`'s internal initialization, not evidence that TUR is omitted from the final model. The final printed table and `e(b)` are authoritative for the reported 21 year indicators and 22 country trends. The original log is retained unchanged as the record of Stata's output.
