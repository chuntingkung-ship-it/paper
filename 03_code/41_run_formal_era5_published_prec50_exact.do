version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/formal_era5_published_prec50_exact.log", text replace

display as text "=== EXACT PUBLISHED PREC50 BASELINE, NO INTERACTION ==="
display as text "Published estimand: current city PREC50 -> current level loss ratio."
display as text "Aggregation: count >50mm days per grid cell first, then average within city."

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_prec50
rename rain_gt50_grid_aw_365d prec50_aw
rename rain_gt50_grid_unweighted_365d prec50_unweighted
rename rain_gt50_citymean_365d prec50_wrong_order
isid city year
egen weather_city_id = group(city)
xtset weather_city_id year
gen prec50_aw_f1 = F1.prec50_aw
gen prec50_aw_f2 = F2.prec50_aw
keep city year province_prec50 prec50_aw prec50_unweighted prec50_wrong_order prec50_aw_f1 prec50_aw_f2
tempfile prec50
save `prec50'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `prec50', gen(_merge_prec50)
tab _merge_prec50
count if _merge_prec50 == 1
display as result "Insurance rows not matched to corrected formal PREC50: " r(N)
assert _merge_prec50 != 1
keep if _merge_prec50 == 3
drop _merge_prec50
assert province == province_prec50

gen loss_ratio_pct = 100 * loss_ratio
label var prec50_aw "Area-weighted mean grid-cell days >50 mm"
label var prec50_unweighted "Unweighted mean grid-cell days >50 mm"
label var prec50_wrong_order "Days city-mean precipitation >50 mm"

* The published paper reports PAYRAT in levels and a support of 1.003--435.
* Keep the literal positive-ratio sample as the baseline. A 1/99 winsorized
* outcome is reported separately because the paper does not state its tail
* rule in the retrieved text; it is never substituted silently.
gen byte sample_raw = !missing(loss_ratio_pct, prec50_aw) & loss_ratio_pct > 0
summarize loss_ratio_pct if sample_raw, detail
_pctile loss_ratio_pct if sample_raw, p(1 99)
scalar payrat_p1 = r(r1)
scalar payrat_p99 = r(r2)
display as result "Local positive PAYRAT p1: " payrat_p1
display as result "Local positive PAYRAT p99: " payrat_p99
gen payrat_w = loss_ratio_pct if sample_raw
replace payrat_w = payrat_p1 if payrat_w < payrat_p1 & sample_raw
replace payrat_w = payrat_p99 if payrat_w > payrat_p99 & sample_raw
summarize payrat_w if sample_raw, detail

summarize prec50_aw prec50_unweighted prec50_wrong_order if sample_raw, detail
correlate prec50_aw prec50_unweighted prec50_wrong_order if sample_raw

* P1: literal Ding & Li (2025) city + insurer + year FE baseline.
reghdfe loss_ratio_pct prec50_aw if sample_raw, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store p1_published_raw

* P2: literal unweighted grid-point averaging described in the paper.
reghdfe loss_ratio_pct prec50_unweighted if sample_raw, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store p2_published_unweighted

* P3: transparent tail diagnostic, not silently promoted to the baseline.
reghdfe payrat_w prec50_aw if sample_raw, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store p3_published_winsor

* P4: preferred local identification, absorbing persistent insurer-city
* matching, insurer-wide annual shocks, and province-wide annual shocks.
reghdfe loss_ratio_pct prec50_aw if sample_raw, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store p4_strict_raw

reghdfe payrat_w prec50_aw if sample_raw, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store p5_strict_winsor

* Functional-form checks keep the same exposure, sample logic, and no
* interaction terms.
reghdfe ln_loss_ratio prec50_aw if sample_raw & !missing(ln_loss_ratio), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r1_strict_log

reghdfe asinh_loss_ratio prec50_aw if sample_raw & !missing(asinh_loss_ratio), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r2_strict_asinh

reghdfe loss_ratio_pct prec50_aw if sample_raw & high_land_support, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r3_strict_land

reghdfe loss_ratio_pct prec50_aw if sample_raw, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
estimates store r4_strict_citytrend

* Future rainfall must not explain today's loss ratio in a causal reading.
gen byte sample_lead = sample_raw & !missing(prec50_aw_f1, prec50_aw_f2)
reghdfe loss_ratio_pct prec50_aw prec50_aw_f1 prec50_aw_f2 if sample_lead, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store f1_future
test prec50_aw_f1 prec50_aw_f2

esttab p1_published_raw p2_published_unweighted p3_published_winsor p4_strict_raw p5_strict_winsor ///
    r1_strict_log r2_strict_asinh r3_strict_land r4_strict_citytrend f1_future ///
    using "`out'/table_published_prec50_exact.csv", replace csv b(4) se(4) ///
    keep(prec50_aw prec50_unweighted prec50_aw_f1 prec50_aw_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/formal_era5_published_prec50_exact_models.ster", replace
display as text "=== EXACT PUBLISHED PREC50 END ==="
log close
exit, clear
