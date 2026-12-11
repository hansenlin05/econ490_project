/* Project info
   2_descriptive_261109.do | descriptives, figures and the subset runs */
use "${datadir_final}/oecd_childcare_261109.dta", clear

* mean, sd, min, max and N for every model variable, 2019 only
preserve
    keep if year==2019 & !missing(ln_childcare_spending)
    collapse ///
        (mean) mean_gap=ln_gender_gap (sd) sd_gap=ln_gender_gap ///
        (min) min_gap=ln_gender_gap (max) max_gap=ln_gender_gap ///
        (count) n_gap=ln_gender_gap ///
        (mean) mean_spend=ln_childcare_spending (sd) sd_spend=ln_childcare_spending ///
        (min) min_spend=ln_childcare_spending (max) max_spend=ln_childcare_spending ///
        (count) n_spend=ln_childcare_spending ///
        (mean) mean_leave=ln_father_leaveweeks (sd) sd_leave=ln_father_leaveweeks ///
        (min) min_leave=ln_father_leaveweeks (max) max_leave=ln_father_leaveweeks ///
        (count) n_leave=ln_father_leaveweeks ///
        (mean) mean_lngdp=lag_lngdp (sd) sd_lngdp=lag_lngdp ///
        (min) min_lngdp=lag_lngdp (max) max_lngdp=lag_lngdp ///
        (count) n_lngdp=lag_lngdp ///
        (mean) mean_mleave=ln_leave_spending (sd) sd_mleave=ln_leave_spending ///
        (min) min_mleave=ln_leave_spending (max) max_mleave=ln_leave_spending ///
        (count) n_mleave=ln_leave_spending ///
        (mean) mean_mother=ln_mother_leaveweeks (sd) sd_mother=ln_mother_leaveweeks ///
        (min) min_mother=ln_mother_leaveweeks (max) max_mother=ln_mother_leaveweeks ///
        (count) n_mother=ln_mother_leaveweeks
    list
    export excel using "${tabledir}/descriptive_2019_oecd_childcare_261109.xlsx", replace
    export delimited using "${tabledir}/descriptive_2019_oecd_childcare_261109.csv", replace
restore

* summary statistics in levels for the paper table, prior-year values, 2019 estimation sample
preserve
    use "${datadir_raw}/wdi_raw.dta", clear
    keep countrycode year ny_gdp_pcap_kd
    rename countrycode iso
    rename ny_gdp_pcap_kd gdppc_prior
    * the WDI year stamps the source year, +1 makes each row carry the prior-year value
    replace year = year + 1
    save "${datadir_final}/tmp_gdp_prior_2015usd.dta", replace

    use "${datadir_final}/oecd_childcare_261109.dta", clear
    merge 1:1 iso year using "${datadir_final}/tmp_gdp_prior_2015usd.dta"
    drop if _merge==2
    drop _merge
    keep if year==2019 & !missing(lag_socx_ecec) & !missing(employment_gap)
    generate father_weeks_prior = lag_fatherweeks10*10
    generate mother_weeks_prior = lag_motherweeks10*10
    generate gdppc_k_prior = gdppc_prior/1000

    collapse ///
        (mean) mean_gap=employment_gap (sd) sd_gap=employment_gap ///
        (min) min_gap=employment_gap (max) max_gap=employment_gap ///
        (count) n_gap=employment_gap ///
        (mean) mean_spend=lag_socx_ecec (sd) sd_spend=lag_socx_ecec ///
        (min) min_spend=lag_socx_ecec (max) max_spend=lag_socx_ecec ///
        (count) n_spend=lag_socx_ecec ///
        (mean) mean_fw=father_weeks_prior (sd) sd_fw=father_weeks_prior ///
        (min) min_fw=father_weeks_prior (max) max_fw=father_weeks_prior ///
        (count) n_fw=father_weeks_prior ///
        (mean) mean_mw=mother_weeks_prior (sd) sd_mw=mother_weeks_prior ///
        (min) min_mw=mother_weeks_prior (max) max_mw=mother_weeks_prior ///
        (count) n_mw=mother_weeks_prior ///
        (mean) mean_gdp=gdppc_k_prior (sd) sd_gdp=gdppc_k_prior ///
        (min) min_gdp=gdppc_k_prior (max) max_gdp=gdppc_k_prior ///
        (count) n_gdp=gdppc_k_prior ///
        (mean) mean_leave=leave_gdp (sd) sd_leave=leave_gdp ///
        (min) min_leave=leave_gdp (max) max_leave=leave_gdp ///
        (count) n_leave=leave_gdp
    list
    export excel using "${tabledir}/descriptive_2019_levels_261209.xlsx", replace
    export delimited using "${tabledir}/descriptive_2019_levels_261209.csv", replace
restore

keep if childcare_sample==1
generate year_centered = year - 2010
xtset country_id year, yearly
tabulate eu_childcare

* scatter of spending against the gap
twoway (scatter ln_gender_gap ln_childcare_spending) (lfit ln_gender_gap ln_childcare_spending), ///
    title("Public childcare spending and the employment gap") ///
    xtitle("Log of one plus prior-year ECEC spending (% of GDP)") ///
    ytitle("Log of the male minus female employment rate") ///
    legend(label(1 "Country-year observation") label(2 "Linear fit")) ///
    graphregion(color(white))
graph export "${figdir}/scatter_gap_childcare_261109.png", as(png) replace

* logged spending by the two groups used in the subsets
twoway (histogram ln_childcare_spending if eu_childcare==1, color(navy) lcolor(black)) ///
    (histogram ln_childcare_spending if eu_childcare==0, color(maroon) lcolor(black)), ///
    title("Public childcare spending by subgroup") ///
    xtitle("Log of one plus prior-year ECEC spending (% of GDP)") ///
    ytitle("Density") ///
    legend(label(1 "EU-target group") label(2 "Other OECD")) graphregion(color(white))
graph export "${figdir}/histogram_childcare_byregion_261109.png", as(png) replace

* observed gaps and separate country fits over the shared window
twoway (line employment_gap year if iso=="FRA" & inrange(year,2001,2021), sort lcolor("20 53 72") lwidth(medthick)) ///
    (lfit employment_gap year if iso=="FRA" & inrange(year,2001,2021), lcolor("20 53 72") lpattern(dash)) ///
    (line employment_gap year if iso=="AUT" & inrange(year,2001,2021), sort lcolor("20 125 135") lwidth(medthick)) ///
    (lfit employment_gap year if iso=="AUT" & inrange(year,2001,2021), lcolor("20 125 135") lpattern(dash)) ///
    (line employment_gap year if iso=="BEL" & inrange(year,2001,2021), sort lcolor("174 92 51") lwidth(medthick)) ///
    (lfit employment_gap year if iso=="BEL" & inrange(year,2001,2021), lcolor("174 92 51") lpattern(dash)), ///
    legend(order(1 "France" 3 "Austria" 5 "Belgium") rows(1) size(small) position(6) ring(1)) ///
    xtitle("Year") ytitle("Gap (pp)") xlabel(2001(2)2021, angle(45) labsize(medium)) ///
    ylabel(15(5)35, labsize(medium) format(%3.0f)) ///
    xsize(8) ysize(5) scale(2.0) graphregion(color(white))
graph export "${figdir}/country_paths_261129.png", as(png) replace width(2700)

* same specification in each group and in the full sample
* the EU Barcelona targets tied childcare access to parental work
* https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:32022H1220(01)
quietly xtpcse ln_gender_gap ln_childcare_spending ln_father_leaveweeks ln_mother_leaveweeks lag_lngdp ln_leave_spending ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
estimates store childcare_all
quietly xtpcse ln_gender_gap ln_childcare_spending ln_father_leaveweeks ln_mother_leaveweeks lag_lngdp ln_leave_spending ///
    i.year i.country_id c.year_centered#i.country_id if eu_childcare==1, het corr(ar1)
estimates store childcare_eu
quietly xtpcse ln_gender_gap ln_childcare_spending ln_father_leaveweeks ln_mother_leaveweeks lag_lngdp ln_leave_spending ///
    i.year i.country_id c.year_centered#i.country_id if eu_childcare==0, het corr(ar1)
estimates store childcare_other

* columns, all countries, EU group, other OECD, with country, year and trend effects in each
etable, estimates(childcare_all childcare_eu childcare_other) ///
    keep(ln_childcare_spending ln_father_leaveweeks ln_mother_leaveweeks lag_lngdp ln_leave_spending) ///
    mstat(N) showstars showstarsnote varlabel column(dvlabel) ///
    export("${tabledir}/results_childcare_subsets_261109.docx", replace)
