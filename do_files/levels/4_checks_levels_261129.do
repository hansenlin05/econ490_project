/* Project info
   4_checks_levels_261129.do | mechanism and robustness checks in levels */

* employment outcomes estimated separately on the same controls
use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
keep if childcare_sample==1
generate year_centered = year - 2010
xtset country_id year, yearly
local mech_controls father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
quietly xtpcse employment_gap lag_socx_ecec `mech_controls', het corr(ar1)
testparm lag_socx_ecec
estimates store level_mech_gap
quietly xtpcse female_rate lag_socx_ecec `mech_controls', het corr(ar1)
testparm lag_socx_ecec
estimates store level_mech_mothers
quietly xtpcse male_rate lag_socx_ecec `mech_controls', het corr(ar1)
testparm lag_socx_ecec
estimates store level_mech_fathers
etable, estimates(level_mech_gap level_mech_mothers level_mech_fathers) ///
    keep(lag_socx_ecec) mstat(N) showstars showstarsnote varlabel column(dvlabel) ///
    export("${level_tabledir}/results_levels_gender_outcomes_261129.docx", replace)

* next-year spending as a placebo, built on the full series
import delimited "${proj_main}/data_raw/oecd_socx_ecec_gdp.csv", clear varnames(1)
keep if unit_measure=="PT_B1GQ" & expend_source=="ES10" & programme_type=="TP521"
rename ref_area iso
rename time_period year
encode iso, generate(spending_id)
xtset spending_id year, yearly
sort spending_id year
generate lead_spend_pp = F1.obs_value
label variable lead_spend_pp "Next-year public ECEC spending (% of GDP)"
keep iso year lead_spend_pp
sort iso year
save "${level_datadir}/tmp_level_lead_spending.dta", replace

use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
merge 1:1 iso year using "${level_datadir}/tmp_level_lead_spending.dta"
drop if _merge==2
drop _merge
keep if childcare_sample==1
generate year_centered = year - 2010
sort country_id year
xtset country_id year, yearly
local lead_controls father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
quietly xtpcse employment_gap lag_socx_ecec `lead_controls' if !missing(lead_spend_pp), het corr(ar1)
estimates store level_placebo_base
quietly xtpcse employment_gap lag_socx_ecec lead_spend_pp `lead_controls' if !missing(lead_spend_pp), het corr(ar1)
testparm lag_socx_ecec
testparm lead_spend_pp
estimates store level_placebo_joint
etable, estimates(level_placebo_base level_placebo_joint) ///
    keep(lag_socx_ecec lead_spend_pp) mstat(N) showstars showstarsnote varlabel ///
    export("${level_tabledir}/results_levels_placebo_261129.docx", replace)

* drop each country in turn
use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
keep if childcare_sample==1
generate year_centered = year - 2010
sort country_id year
xtset country_id year, yearly
local loo_controls father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
levelsof iso, local(countries)
foreach country of local countries {
    quietly xtpcse employment_gap lag_socx_ecec `loo_controls' if iso != "`country'", het corr(ar1)
    display "`country' " _b[lag_socx_ecec] " " _se[lag_socx_ecec]
}

* count narrowing national gaps with a simple trend per country
local n_trend = 0
local n_narrow = 0
foreach country of local countries {
    quietly summarize employment_gap if iso=="`country'"
    if r(N) >= 2 {
        local n_trend = `n_trend' + 1
        quietly regress employment_gap year if iso=="`country'"
        if _b[year] < 0 {
            local n_narrow = `n_narrow' + 1
        }
        display "`country' " _b[year] " " _se[year]
    }
}
display "countries with estimable national trends: `n_trend'"
display "countries where the gap narrowed: `n_narrow'"

* the full window, the pre-pandemic window, and the years outside 2020-2021
local covid_controls lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
quietly xtpcse employment_gap `covid_controls' if year < 2024, het corr(ar1)
estimates store level_covid_full
quietly xtpcse employment_gap `covid_controls' if !inrange(year, 2020, 2021), het corr(ar1)
estimates store level_covid_exclude
quietly xtpcse employment_gap `covid_controls' if year <= 2019, het corr(ar1)
testparm lag_socx_ecec
estimates store level_covid_pre
etable, estimates(level_covid_full level_covid_exclude level_covid_pre) ///
    keep(lag_socx_ecec) mstat(N) showstars showstarsnote varlabel ///
    export("${level_tabledir}/results_levels_covid_261129.docx", replace)

* the EU-target subsample and the remaining OECD subsample
quietly xtpcse employment_gap `covid_controls' if eu_childcare==1, het corr(ar1)
testparm lag_socx_ecec
estimates store level_eu
quietly xtpcse employment_gap `covid_controls' if eu_childcare==0, het corr(ar1)
testparm lag_socx_ecec
estimates store level_other
etable, estimates(level_eu level_other) ///
    keep(lag_socx_ecec) mstat(N) showstars showstarsnote varlabel ///
    export("${level_tabledir}/results_levels_subsets_261129.docx", replace)

* real ECEC spending per child from the SOCX share, PPP GDP and the 0-5 population
import delimited "${proj_main}/data_raw/wb_gdp_ppp_2021usd.csv", clear varnames(1)
* the CSV stamps each value in its own year, +1 turns it into the prior-year input
replace year = year + 1
save "${level_datadir}/tmp_level_ppp.dta", replace

import delimited "${proj_main}/data_raw/un_wpp_pop_0_5_2024.csv", clear varnames(1)
* the CSV stamps each value in its own year, +1 turns it into the prior-year input
replace year = year + 1
save "${level_datadir}/tmp_level_pop.dta", replace

use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
merge 1:1 iso year using "${level_datadir}/tmp_level_ppp.dta"
drop if _merge==2
drop _merge
merge 1:1 iso year using "${level_datadir}/tmp_level_pop.dta"
drop if _merge==2
drop _merge
keep if childcare_sample==1
generate per_child_1000 = (lag_socx_ecec/100) * gdp_ppp_2021usd / (pop05_thousands*1000) / 1000
label variable per_child_1000 "Real public ECEC spending per child, thousands of 2021 intl dollars"
summarize per_child_1000
generate year_centered = year - 2010
sort country_id year
xtset country_id year, yearly
local pc_controls father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
quietly xtpcse employment_gap per_child_1000 `pc_controls', het corr(ar1)
testparm per_child_1000
estimates store level_perchild_main
quietly xtpcse employment_gap per_child_1000 father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id, het corr(ar1)
testparm per_child_1000
estimates store level_perchild_notrend
etable, estimates(level_perchild_main level_perchild_notrend) ///
    keep(per_child_1000) mstat(N) showstars showstarsnote varlabel ///
    export("${level_tabledir}/results_levels_perchild_261203.docx", replace)

* split the sample at the mean of average real GDP per capita
preserve
collapse (mean) gdppc_k, by(country_id)
summarize gdppc_k
local gdp_mean = r(mean)
generate high_income = gdppc_k > `gdp_mean'
keep country_id high_income
save "${level_datadir}/tmp_income_group_261211.dta", replace
restore
use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
merge m:1 country_id using "${level_datadir}/tmp_income_group_261211.dta"
drop if _merge==2
drop _merge
keep if childcare_sample==1
generate year_centered = year - 2010
xtset country_id year, yearly
local split_controls father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
quietly xtpcse employment_gap lag_socx_ecec `split_controls' if high_income==1, het corr(ar1)
testparm lag_socx_ecec
estimates store level_income_high
quietly xtpcse employment_gap lag_socx_ecec `split_controls' if high_income==0, het corr(ar1)
testparm lag_socx_ecec
estimates store level_income_low
etable, estimates(level_income_high level_income_low) ///
    keep(lag_socx_ecec) mstat(N) showstars showstarsnote varlabel ///
    export("${level_tabledir}/results_levels_income_261211.docx", replace)
