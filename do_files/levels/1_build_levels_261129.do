/* Project info
   1_build_levels_261129.do | level variables for the poster specification */

use "${level_datadir}/oecd_childcare_261109.dta", clear

* put the two lagged leave durations back in weeks
generate father_weeks = lag_fatherweeks10 * 10
generate mother_weeks = lag_motherweeks10 * 10
label variable father_weeks "Lagged father-specific paid leave in weeks"
label variable mother_weeks "Lagged mother-specific paid leave in weeks"

* put real GDP per capita in thousands of 2015 US dollars
generate gdppc_k = exp(lag_lngdp)/1000
label variable gdppc_k "Lagged real GDP per capita, thousands of 2015 US dollars"

label variable employment_gap "Male minus female employment rate (pp)"
label variable lag_socx_ecec "Prior-year public ECEC spending (% of GDP)"
label variable leave_gdp "Public maternity and parental leave spending (% of GDP)"

save "${level_datadir}/oecd_childcare_levels_261129.dta", replace
