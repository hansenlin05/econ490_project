/* Project info
   2_results_levels_261129.do | main results and diagnostics in levels */

use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
keep if childcare_sample==1
generate year_centered = year - 2010
xtset country_id year, yearly

* diagnostics on the level specification
xtreg employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year c.year_centered#i.country_id, fe
testparm i.year
testparm c.year_centered#i.country_id
xttest3
xtserial employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp

* preferred PCSE model with country and year effects and country trends
xtpcse employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
estimates store level_pcse
testparm lag_socx_ecec
display e(r2)

* the same model without the country-specific trends
quietly xtpcse employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id, het corr(ar1)
estimates store level_no_trend
testparm lag_socx_ecec
display e(r2)

* cap each continuous variable at the 1st and 99th percentile
quietly summarize employment_gap, detail
local low_gap = r(p1)
local high_gap = r(p99)
generate w_employment_gap = employment_gap
replace w_employment_gap = `low_gap' if employment_gap<`low_gap'
replace w_employment_gap = `high_gap' if employment_gap>`high_gap'

quietly summarize lag_socx_ecec, detail
local low_spend = r(p1)
local high_spend = r(p99)
generate w_lag_socx_ecec = lag_socx_ecec
replace w_lag_socx_ecec = `low_spend' if lag_socx_ecec<`low_spend'
replace w_lag_socx_ecec = `high_spend' if lag_socx_ecec>`high_spend'

quietly summarize father_weeks, detail
local low_father = r(p1)
local high_father = r(p99)
generate w_father_weeks = father_weeks
replace w_father_weeks = `low_father' if father_weeks<`low_father'
replace w_father_weeks = `high_father' if father_weeks>`high_father'

quietly summarize mother_weeks, detail
local low_mother = r(p1)
local high_mother = r(p99)
generate w_mother_weeks = mother_weeks
replace w_mother_weeks = `low_mother' if mother_weeks<`low_mother'
replace w_mother_weeks = `high_mother' if mother_weeks>`high_mother'

quietly summarize gdppc_k, detail
local low_gdp = r(p1)
local high_gdp = r(p99)
generate w_gdppc_k = gdppc_k
replace w_gdppc_k = `low_gdp' if gdppc_k<`low_gdp'
replace w_gdppc_k = `high_gdp' if gdppc_k>`high_gdp'

quietly summarize leave_gdp, detail
local low_leave = r(p1)
local high_leave = r(p99)
generate w_leave_gdp = leave_gdp
replace w_leave_gdp = `low_leave' if leave_gdp<`low_leave'
replace w_leave_gdp = `high_leave' if leave_gdp>`high_leave'

label variable w_employment_gap "Male minus female employment rate (pp), winsorized"
label variable w_lag_socx_ecec "Prior-year public ECEC spending (% of GDP), winsorized"
label variable w_father_weeks "Lagged father leave in weeks, winsorized"
label variable w_mother_weeks "Lagged mother leave in weeks, winsorized"
label variable w_gdppc_k "Lagged real GDP per capita, thousands of 2015 US dollars, winsorized"
label variable w_leave_gdp "Public leave spending (% of GDP), winsorized"

quietly xtpcse w_employment_gap w_lag_socx_ecec w_father_weeks w_mother_weeks w_gdppc_k ///
    w_leave_gdp i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
estimates store level_winsor
testparm w_lag_socx_ecec
display e(r2)

etable, estimates(level_pcse level_no_trend level_winsor) ///
    keep(lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
         w_lag_socx_ecec w_father_weeks w_mother_weeks w_gdppc_k w_leave_gdp) ///
    mstat(N) showstars showstarsnote varlabel column(dvlabel) ///
    export("${level_tabledir}/results_levels_main_261129.docx", replace)

* check for curvature on the same sample
xtpcse employment_gap c.lag_socx_ecec##c.lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
testparm c.lag_socx_ecec#c.lag_socx_ecec
