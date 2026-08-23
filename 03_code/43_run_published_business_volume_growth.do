version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/published_business_volume_growth.log", text replace

display as text "=== CLIMATE RISK AND NEXT-YEAR LOCAL BUSINESS VOLUME GROWTH ==="
display as text "No interaction; no missing-to-zero; premium income is business volume, not price."

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_weather
rename rain_gt50_grid_aw_365d prec50_aw
isid city year
egen weather_city_id = group(city)
xtset weather_city_id year
gen pnorm20 = rain_total_mm
forvalues k = 1/19 {
    replace pnorm20 = pnorm20 + L`k'.rain_total_mm
}
replace pnorm20 = . if missing(L19.rain_total_mm)
replace pnorm20 = pnorm20 / 20
keep city year province_weather pnorm20 prec50_aw
tempfile weather
save `weather'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `weather', gen(_merge_weather)
tab _merge_weather
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather
assert province == province_weather

* Construct forward growth only when the same insurer-city pair is observed
* in the next calendar year. Missing future records remain missing.
xtset ic_id year
gen g_ln_premium_f1 = F1.ln_premium - ln_premium

* Market-share growth distinguishes insurer-specific local adjustment from
* aggregate city-market growth. The denominator uses all observed positive
* premium records in that city-year, including the one row lacking a company
* code; this row itself cannot enter pair-level estimation.
bysort city_id year: egen city_premium_total = total(premium_total_mn)
gen ln_city_share = ln(premium_total_mn / city_premium_total) if premium_total_mn > 0 & city_premium_total > 0
xtset ic_id year
gen g_ln_share_f1 = F1.ln_city_share - ln_city_share

gen byte sample_growth = !missing(g_ln_premium_f1, pnorm20, ic_id, iy_id, py_id)
gen byte sample_share = !missing(g_ln_share_f1, pnorm20, ic_id, iy_id, py_id)
summarize g_ln_premium_f1 g_ln_share_f1 pnorm20 prec50_aw if sample_growth, detail

* B1 mirrors the fixed-effect structure used in the same-unit China paper,
* while using the forward premium-growth outcome defined in the published
* catastrophe-supply literature.
reghdfe g_ln_premium_f1 pnorm20 if sample_growth, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store b1_published_fe

* B2 is the preferred local-business-volume specification.
reghdfe g_ln_premium_f1 pnorm20 if sample_growth, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store b2_strict

* B3 asks whether the firm loses local market share, rather than whether the
* entire city insurance market expands or contracts.
reghdfe g_ln_share_f1 pnorm20 if sample_share, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store b3_share

* Short-run published exposure is a pre-declared comparison, not a selected
* replacement for PNORM20.
reghdfe g_ln_premium_f1 prec50_aw if sample_growth & !missing(prec50_aw), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r1_prec50

reghdfe g_ln_share_f1 prec50_aw if sample_share & !missing(prec50_aw), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r2_prec50_share

reghdfe g_ln_premium_f1 pnorm20 if sample_growth & high_land_support, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r3_land

reghdfe g_ln_premium_f1 pnorm20 if sample_growth, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
estimates store r4_citytrend

* Aggregate city-market comparison: one observation per city-year.
preserve
    keep city_id year city_premium_total pnorm20 prec50_aw
    bysort city_id year: keep if _n == 1
    isid city_id year
    xtset city_id year
    gen ln_city_premium_total = ln(city_premium_total) if city_premium_total > 0
    gen g_ln_citypremium_f1 = F1.ln_city_premium_total - ln_city_premium_total
    reghdfe g_ln_citypremium_f1 pnorm20 if !missing(g_ln_citypremium_f1, pnorm20), ///
        absorb(city_id year) vce(cluster city_id)
    estimates store d1_citymarket
restore

esttab b1_published_fe b2_strict b3_share r1_prec50 r2_prec50_share r3_land r4_citytrend d1_citymarket ///
    using "`out'/table_business_volume_growth.csv", replace csv b(5) se(5) ///
    keep(pnorm20 prec50_aw) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/published_business_volume_growth_models.ster", replace
display as text "=== BUSINESS VOLUME GROWTH END ==="
log close
exit, clear
