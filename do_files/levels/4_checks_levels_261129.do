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
