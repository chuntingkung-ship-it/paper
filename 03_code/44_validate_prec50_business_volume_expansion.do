version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/validate_prec50_business_volume_expansion.log", text replace

display as text "=== VALIDATE PREC50 -> NEXT-YEAR BUSINESS VOLUME EXPANSION ==="

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_weather
rename rain_gt50_grid_aw_365d prec50_aw
rename rain_gt50_grid_unweighted_365d prec50_unweighted
rename rain_gt50_citymean_365d prec50_wrong_order
isid city year
egen weather_city_id = group(city)
xtset weather_city_id year
gen prec50_aw_f2 = F2.prec50_aw
keep city year province_weather prec50_aw prec50_unweighted prec50_wrong_order prec50_aw_f2
tempfile weather
save `weather'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `weather', gen(_merge_weather)
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather
assert province == province_weather

xtset ic_id year
gen g_ln_premium_f1 = F1.ln_premium - ln_premium
bysort city_id year: egen city_premium_total = total(premium_total_mn)
gen ln_city_share = ln(premium_total_mn / city_premium_total) if premium_total_mn > 0 & city_premium_total > 0
xtset ic_id year
gen g_ln_share_f1 = F1.ln_city_share - ln_city_share
bysort ic_id: gen pair_years = _N

gen byte sample_growth = !missing(g_ln_premium_f1, prec50_aw, ic_id, iy_id, py_id)
gen byte sample_share = !missing(g_ln_share_f1, prec50_aw, ic_id, iy_id, py_id)

* Fat-tailed growth is retained literally in the baseline and treated at the
* 1st/99th percentiles only in an explicitly labeled robustness model.
_pctile g_ln_premium_f1 if sample_growth, p(1 99)
scalar growth_p1 = r(r1)
scalar growth_p99 = r(r2)
gen g_ln_premium_w = g_ln_premium_f1 if sample_growth
replace g_ln_premium_w = growth_p1 if g_ln_premium_w < growth_p1 & sample_growth
replace g_ln_premium_w = growth_p99 if g_ln_premium_w > growth_p99 & sample_growth

_pctile g_ln_share_f1 if sample_share, p(1 99)
scalar share_p1 = r(r1)
scalar share_p99 = r(r2)
gen g_ln_share_w = g_ln_share_f1 if sample_share
replace g_ln_share_w = share_p1 if g_ln_share_w < share_p1 & sample_share
replace g_ln_share_w = share_p99 if g_ln_share_w > share_p99 & sample_share

display as result "Growth p1/p99: " growth_p1 " / " growth_p99
display as result "Share-growth p1/p99: " share_p1 " / " share_p99

* V1: published-style fixed effects and clustering.
reghdfe g_ln_premium_f1 prec50_aw if sample_growth, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store v1_published

* V2: preferred strict fixed effects.
reghdfe g_ln_premium_f1 prec50_aw if sample_growth, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v2_strict

* V3-V4: transparent tail treatment for business volume and share.
reghdfe g_ln_premium_w prec50_aw if sample_growth, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v3_winsor

reghdfe g_ln_share_w prec50_aw if sample_share, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v4_share_winsor

* V5: literal unweighted grid-point averaging from the published description.
reghdfe g_ln_premium_w prec50_unweighted if sample_growth, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v5_unweighted

* V6 documents that the non-equivalent city-mean-first aggregation is not
* silently mixed with the corrected published construct.
reghdfe g_ln_premium_w prec50_wrong_order if sample_growth, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v6_wrong_order

reghdfe g_ln_premium_w prec50_aw if sample_growth & high_land_support, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v7_land

reghdfe g_ln_premium_w prec50_aw if sample_growth & pair_years >= 5, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store v8_stable_pairs

reghdfe g_ln_premium_w prec50_aw if sample_growth, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
estimates store v9_citytrend

* Rainfall in t+2 occurs after the t-to-t+1 outcome window and is the relevant
* future-weather falsification for this forward-growth design.
gen byte sample_f2 = sample_growth & !missing(prec50_aw_f2)
reghdfe g_ln_premium_w prec50_aw prec50_aw_f2 if sample_f2, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store f1_future2
test prec50_aw_f2

* City-market aggregate: if this is positive, the finding is market-wide
* business-volume expansion rather than pure redistribution among insurers.
preserve
    keep city_id year city_premium_total prec50_aw prec50_aw_f2
    bysort city_id year: keep if _n == 1
    isid city_id year
    xtset city_id year
    gen ln_city_premium_total = ln(city_premium_total) if city_premium_total > 0
    gen g_ln_citypremium_f1 = F1.ln_city_premium_total - ln_city_premium_total
    _pctile g_ln_citypremium_f1 if !missing(g_ln_citypremium_f1, prec50_aw), p(1 99)
    scalar citygrowth_p1 = r(r1)
    scalar citygrowth_p99 = r(r2)
    gen g_ln_citypremium_w = g_ln_citypremium_f1
    replace g_ln_citypremium_w = citygrowth_p1 if g_ln_citypremium_w < citygrowth_p1 & !missing(g_ln_citypremium_w)
    replace g_ln_citypremium_w = citygrowth_p99 if g_ln_citypremium_w > citygrowth_p99 & !missing(g_ln_citypremium_w)
    reghdfe g_ln_citypremium_f1 prec50_aw if !missing(g_ln_citypremium_f1, prec50_aw), ///
        absorb(city_id year) vce(cluster city_id)
    estimates store d1_city_raw
    reghdfe g_ln_citypremium_w prec50_aw if !missing(g_ln_citypremium_w, prec50_aw), ///
        absorb(city_id year) vce(cluster city_id)
    estimates store d2_city_winsor
restore

esttab v1_published v2_strict v3_winsor v4_share_winsor v5_unweighted v6_wrong_order ///
    v7_land v8_stable_pairs v9_citytrend f1_future2 d1_city_raw d2_city_winsor ///
    using "`out'/table_validate_prec50_business_volume.csv", replace csv b(5) se(5) ///
    keep(prec50_aw prec50_unweighted prec50_wrong_order prec50_aw_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/validate_prec50_business_volume_models.ster", replace
display as text "=== PREC50 BUSINESS VOLUME VALIDATION END ==="
log close
exit, clear
