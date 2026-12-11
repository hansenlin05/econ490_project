/* Project info
   5_figures_levels_261129.do | adjusted scatter and build-up graph in levels */

use "${level_datadir}/oecd_childcare_levels_261129.dta", clear
keep if childcare_sample==1
generate year_centered = year - 2010
xtset country_id year, yearly

* distribution of prior-year spending with a normal reference curve
summarize lag_socx_ecec, detail
* cap marks at the sample mean and median of spending
quietly summarize lag_socx_ecec, detail
local spend_mean = r(mean)
local spend_med = r(p50)
histogram lag_socx_ecec, bin(20) ///
    color("23 46 49%80") lcolor(white) ///
    normal normopts(lcolor("173 76 20") lwidth(medthick)) ///
    xtitle("Prior-year public ECEC spending (% of GDP)") ytitle("Density") ///
    xline(`spend_mean' `spend_med', lcolor("20 53 72") lpattern(dash)) ///
    graphregion(color(white)) xsize(8) ysize(4) scale(2.2)
graph export "${level_figdir}/stata_hist_spending_levels_261129.png", as(png) replace width(1800)

* plot the raw spending-gap association in levels
twoway (scatter employment_gap lag_socx_ecec, msize(small) mcolor("23 46 49%65")) ///
    (lfit employment_gap lag_socx_ecec, lcolor("23 46 49") lwidth(medthick)), ///
    xtitle("Prior-year public ECEC spending (% of GDP)") ytitle("Employment gap (pp)") ///
    ylabel(, grid glcolor("203 218 216")) ///
    legend(off) graphregion(color(white)) xsize(10) ysize(4.4) scale(2.2)
graph export "${level_figdir}/stata_raw_scatter_levels_261129.png", as(png) replace width(2400)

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

* residualize both winsorized axes on the model terms and fit a line
local adjust_w w_father_weeks w_mother_weeks w_gdppc_k w_leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id
regress w_lag_socx_ecec `adjust_w'
predict spend_hat, xb
generate adjusted_spending = w_lag_socx_ecec - spend_hat
regress w_employment_gap `adjust_w'
predict gap_hat, xb
generate adjusted_gap = w_employment_gap - gap_hat
regress adjusted_gap adjusted_spending
twoway (scatter adjusted_gap adjusted_spending, msize(small) mcolor("23 46 49%65")) ///
    (lfit adjusted_gap adjusted_spending, lcolor("23 46 49") lwidth(medthick)), ///
    xtitle("Adjusted childcare spending (% of GDP)") ytitle("Adjusted employment gap (pp)") ///
    ylabel(, grid glcolor("203 218 216")) ///
    legend(off) graphregion(color(white)) xsize(10) ysize(4.4) scale(2.2)
graph export "${level_figdir}/stata_adjusted_scatter_levels_261129.png", as(png) replace width(2400)

* build-up graph with the winsorized full model as the last point
preserve
generate step = _n
generate coefficient = .
quietly xtpcse employment_gap lag_socx_ecec ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
replace coefficient = _b[lag_socx_ecec] if step == 1
quietly xtpcse employment_gap lag_socx_ecec father_weeks ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
replace coefficient = _b[lag_socx_ecec] if step == 2
quietly xtpcse employment_gap lag_socx_ecec father_weeks mother_weeks ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
replace coefficient = _b[lag_socx_ecec] if step == 3
quietly xtpcse employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
replace coefficient = _b[lag_socx_ecec] if step == 4
quietly xtpcse employment_gap lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp ///
    i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
replace coefficient = _b[lag_socx_ecec] if step == 5
quietly xtpcse w_employment_gap w_lag_socx_ecec w_father_weeks w_mother_weeks w_gdppc_k ///
    w_leave_gdp i.year i.country_id c.year_centered#i.country_id, het corr(ar1)
replace coefficient = _b[w_lag_socx_ecec] if step == 6
keep if !missing(coefficient)
twoway bar coefficient step, barwidth(0.62) color("23 46 49") base(-7.6) ///
    xlabel(1 "Childcare" 2 "+ Father" 3 "+ Mother" 4 "+ GDP" 5 "+ Leave" 6 "Winsor.", labsize(small)) ///
    ylabel(-9.4(.4)-7.6, angle(horizontal) format(%4.1f)) ytitle("Coefficient") xtitle("") ///
    xsize(9) ysize(3.2) scale(2.4) graphregion(color(white) margin(r+10))
graph export "${level_figdir}/stata_buildup_graph_levels_261129.png", as(png) replace width(1800)
restore

* plot the gap against each explanatory variable, one panel per variable
foreach var of varlist lag_socx_ecec father_weeks mother_weeks gdppc_k leave_gdp {
    local xt : variable label `var'
    twoway (scatter employment_gap `var', msize(small) mcolor("23 46 49%65")) ///
        (lfit employment_gap `var', lcolor("23 46 49") lwidth(medthick)), ///
        title("(`var')", size(medium) position(11)) ///
        xtitle("`xt'") ytitle("Employment gap (pp)") ///
        ylabel(, grid glcolor("203 218 216")) legend(off) graphregion(color(white)) ///
        name(g_`var', replace)
}
graph combine g_lag_socx_ecec g_father_weeks g_mother_weeks g_gdppc_k g_leave_gdp, ///
    cols(3) graphregion(color(white)) xsize(12) ysize(7.4)
graph export "${level_figdir}/stata_relationships_levels_261211.png", as(png) replace width(2520)

* annual change in the gap by country, one slope per country
local countries "AUT BEL CHL COL CZE DEU ESP EST FRA GBR GRC HUN IRL ITA LTU LUX LVA NLD POL PRT SVN TUR"
generate slope_country = .
foreach c of local countries {
    quietly regress employment_gap year if iso == "`c'"
    replace slope_country = _b[year] if iso == "`c'"
}
collapse (mean) slope_country, by(iso)
encode iso, gen(iso_id)
label variable slope_country "Slope of gap on year (pp per year)"
label variable iso_id "Country"
sort slope_country
twoway bar slope_country iso_id, barwidth(0.62) color("23 46 49") base(0) ///
    ytitle("Annual change in gap (pp per year)") xtitle("") ///
    ylabel(-2(.5)2, angle(horizontal) format(%4.1f)) ///
    graphregion(color(white)) xsize(10) ysize(4.4) scale(2.2)
graph export "${level_figdir}/stata_country_slopes_levels_261211.png", as(png) replace width(2400)
