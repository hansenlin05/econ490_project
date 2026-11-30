/* Project info
   ECON 490 team project | childcare_poster_figures_261125.do
   reproduce the three specification-independent figures used in the poster
   (the adjusted scatter and the build-up graph come from the levels chain)
   run after setting the working directory to the project root */

clear

/* Directory settings */
********************* * Directory Settings ***********************

global datadir_final "./data_final"                 // panel built by the main chain
global poster_figdir "./poster"          // output folder for the poster figures

/* Load the estimation sample and set the panel */
********************* * Panel Setup ***********************

use "${datadir_final}/oecd_childcare_261109.dta", clear
quietly levelsof iso if !missing(employment_gap), local(matched_iso)
local matched_count : word count `matched_iso'
keep if childcare_sample == 1
quietly levelsof iso, local(estimation_iso)
local estimation_count : word count `estimation_iso'
generate year_centered = year - 2010
sort country_id year
xtset country_id year, yearly

/* Country paths: observed gaps and separate fits over a shared window */
********************* * Country Paths ***********************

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
graph export "${poster_figdir}/stata_country_paths.png", as(png) replace width(2700)

/* Country slopes: raw annual trends, one fit per country, split across two panels */
********************* * Country Slopes ***********************

preserve
bysort iso: generate observations = _N
keep if observations >= 2
replace country = "UK" if iso=="GBR"
generate slope = .
levelsof iso, local(slope_countries)
foreach code of local slope_countries {
    quietly regress employment_gap year if iso == "`code'"
    replace slope = _b[year] if iso == "`code'"
}
collapse (mean) slope, by(country)
sort slope
generate row = _n
generate negative = slope if slope < 0
generate positive = slope if slope >= 0
forvalues column = 1/2 {
    local first = 1 + 11*(`column'-1)
    local last = 11*`column'
    graph hbar (asis) negative positive if inrange(row,`first',`last'), ///
        over(country, sort(slope) label(labsize(medium))) stack ///
        bar(1, color("20 125 135")) bar(2, color("174 92 51")) legend(off) ///
        ylabel(-1.6 0, format(%3.1f) labsize(medium)) ytitle("") ///
        graphregion(color(white)) name(slopes`column', replace) ///
        xsize(5.5) ysize(5.5) scale(2.2)
}
graph combine slopes1 slopes2, cols(2) graphregion(color(white))
graph export "${poster_figdir}/stata_country_slopes.png", as(png) replace width(2200)
restore

/* Sample coverage: countries included versus excluded at each selection step */
********************* * Sample Coverage ***********************

preserve
clear
input category country_count
1 .
2 .
3 .
end
replace country_count = `estimation_count' if category == 1
replace country_count = 38 - `matched_count' if category == 2
replace country_count = `matched_count' - `estimation_count' if category == 3
graph hbar (asis) country_count, over(category, relabel(1 "Included" 2 "No ILOSTAT match" 3 "No leave spending") label(labsize(large))) ///
    bar(1, color(teal)) title("Countries", size(large)) graphregion(color(white)) ///
    ylabel(0 10 20, labsize(large)) ///
    xsize(3.4) ysize(2.4) scale(2.0)
graph export "${poster_figdir}/stata_sample_coverage.png", as(png) replace width(2700)
restore
