version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/formal_era5_prec50_baseline.log", text replace

display as text "=== PUBLISHED PREC50, NO-INTERACTION DYNAMIC BASELINE ==="
display as text "PREC50 is fixed ex ante from Ding & Li (2025): days with precipitation >50 mm."

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v3/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_prec50
rename rain_gt50_365d rain50
isid city year
egen weather_city_id = group(city)
xtset weather_city_id year
gen rain50_l1 = L1.rain50
gen rain50_l2 = L2.rain50
gen rain50_f1 = F1.rain50
gen rain50_f2 = F2.rain50
keep city year province_prec50 rain50 rain50_l1 rain50_l2 rain50_f1 rain50_f2
tempfile prec50
save `prec50'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `prec50', gen(_merge_prec50)
tab _merge_prec50
count if _merge_prec50 == 1
display as result "Insurance rows not matched to formal PREC50: " r(N)
assert _merge_prec50 != 1
keep if _merge_prec50 == 3
drop _merge_prec50
assert province == province_prec50

xtset ic_id year
capture confirm variable l1_ln_premium
if _rc gen l1_ln_premium = L1.ln_premium
gen loss_ratio_pct = 100 * loss_ratio

label var rain50 "Days with rain >50 mm (t)"
label var rain50_l1 "Days with rain >50 mm (t-1)"
label var rain50_l2 "Days with rain >50 mm (t-2)"
label var rain50_f1 "Days with rain >50 mm (t+1)"
label var rain50_f2 "Days with rain >50 mm (t+2)"

summarize rain50 rain50_l1 rain50_l2, detail
tabstat rain50, by(year) statistics(n mean sd min p50 max)

gen byte sample_log = !missing(ln_loss_ratio, rain50, rain50_l1, rain50_l2)
gen byte sample_asinh = !missing(asinh_loss_ratio, rain50, rain50_l1, rain50_l2)
gen byte sample_level = !missing(loss_ratio_pct, rain50, rain50_l1, rain50_l2)
gen byte sample_lead = !missing(ln_loss_ratio, rain50, rain50_l1, rain50_l2, rain50_f1, rain50_f2)
gen byte sample_claims = !missing(asinh_claims, rain50, rain50_l1, rain50_l2)
gen byte sample_premium = !missing(ln_premium, l1_ln_premium, rain50, rain50_l1, rain50_l2)

count if sample_log
display as result "Locked PREC50/log-loss-ratio rows: " r(N)

* C1 follows the fixed-effect structure of the same-unit published China paper.
reghdfe ln_loss_ratio rain50 rain50_l1 rain50_l2 if sample_log, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store c1_published_fe
lincom rain50 + rain50_l1 + rain50_l2
test rain50_l1 rain50_l2

* C2 absorbs persistent insurer-city matching.
reghdfe ln_loss_ratio rain50 rain50_l1 rain50_l2 if sample_log, ///
    absorb(ic_id year) vce(cluster city_id insurer_id)
estimates store c2_pair_fe
lincom rain50 + rain50_l1 + rain50_l2
test rain50_l1 rain50_l2

* C3 is the preferred high-dimensional fixed-effect baseline.
reghdfe ln_loss_ratio rain50 rain50_l1 rain50_l2 if sample_log, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store c3_preferred
lincom rain50 + rain50_l1 + rain50_l2
test rain50_l1 rain50_l2

* C4 tests the exact level-loss-ratio outcome used by Ding & Li. It is a
* comparator only because the raw local ratio has extreme right-tail values.
reghdfe loss_ratio_pct rain50 rain50_l1 rain50_l2 if sample_level, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store c4_level_comparator
lincom rain50 + rain50_l1 + rain50_l2

* R1-R3 are predeclared measurement and trend checks.
reghdfe asinh_loss_ratio rain50 rain50_l1 rain50_l2 if sample_asinh, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r1_asinh
lincom rain50 + rain50_l1 + rain50_l2

reghdfe ln_loss_ratio rain50 rain50_l1 rain50_l2 if sample_log & high_land_support, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r2_land
lincom rain50 + rain50_l1 + rain50_l2

reghdfe ln_loss_ratio rain50 rain50_l1 rain50_l2 if sample_log, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
estimates store r3_citytrend
lincom rain50 + rain50_l1 + rain50_l2

* Falsification: future rainfall may not explain today's loss ratio. Joint
* rejection bounds causal interpretation and is reported, never screened out.
reghdfe ln_loss_ratio rain50 rain50_l1 rain50_l2 rain50_f1 rain50_f2 if sample_lead, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store f1_leads
test rain50_f1 rain50_f2

* Claims/premium decomposition uses the identical distributed-lag RHS.
reghdfe asinh_claims rain50 rain50_l1 rain50_l2 if sample_claims, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store d1_claims
lincom rain50 + rain50_l1 + rain50_l2

reghdfe ln_premium l1_ln_premium rain50 rain50_l1 rain50_l2 if sample_premium, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store d2_premium
lincom rain50 + rain50_l1 + rain50_l2

esttab c1_published_fe c2_pair_fe c3_preferred r1_asinh r2_land r3_citytrend f1_leads ///
    using "`out'/table_prec50_dynamic_loss_ratio.csv", replace csv b(4) se(4) ///
    keep(rain50 rain50_l1 rain50_l2 rain50_f1 rain50_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

esttab c4_level_comparator using "`out'/table_prec50_level_comparator.csv", replace csv b(4) se(4) ///
    keep(rain50 rain50_l1 rain50_l2) stats(N r2_a, fmt(0 4)) ///
    star(* 0.10 ** 0.05 *** 0.01)

esttab d1_claims d2_premium using "`out'/table_prec50_claims_premium.csv", replace csv b(4) se(4) ///
    keep(l1_ln_premium rain50 rain50_l1 rain50_l2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/formal_era5_prec50_models.ster", replace
display as text "Saved formal PREC50 no-interaction models."
display as text "=== PREC50 END ==="
log close
exit, clear
