version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_极端降雨与财险保障扩张验证_20260819/coverage_price_claims_analysis.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障扩张敏感性_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/coverage_sensitivity.log", text replace

use "`src'", clear

* Absolute-threshold lag, built at the city-year level.
tempfile cityweather
preserve
keep city_id year rain_gt50_grid_aw_365d
duplicates drop
isid city_id year
xtset city_id year
gen double L1_rain_gt50 = L1.rain_gt50_grid_aw_365d
keep city_id year L1_rain_gt50
save `cityweather'
restore
merge m:1 city_id year using `cityweather', assert(match) nogen

gen byte municipality = inlist(province, "北京", "天津", "上海", "重庆", "北京市", "天津市", "上海市", "重庆市")

eststo clear

* S1: locked P99 quantity baseline.
reghdfe ln_insured_amount L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S1
capture which boottest
if _rc == 0 {
    boottest L1_rain_p99, cluster(city_id) reps(999) seed(20260819) nograph
    boottest L1_rain_p99, cluster(insurer_id) reps(999) seed(20260819) nograph
}

* S2: absolute 50 mm threshold, same timing and fixed effects.
reghdfe ln_insured_amount L1_rain_gt50 if hard_valid & inrange(year, 2020, 2024) & L1_rain_gt50 < ., absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S2

* S3: exclude municipalities.
reghdfe ln_insured_amount L1_rain_p99 if main_sample & municipality == 0, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S3

* S4-S7: one-at-a-time horizons on a common 2021-2023 support.
gen byte horizon_common = hard_valid & inrange(year, 2021, 2023) & rain_p99_365d < . & L1_rain_p99 < . & L2_rain_p99 < . & F1_rain_p99 < .
reghdfe ln_insured_amount rain_p99_365d if horizon_common, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S4
reghdfe ln_insured_amount L1_rain_p99 if horizon_common, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S5
reghdfe ln_insured_amount L2_rain_p99 if horizon_common, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S6
reghdfe ln_insured_amount F1_rain_p99 if horizon_common, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S7

esttab S1 S2 S3 S4 S5 S6 S7 using "`out'/coverage_sensitivity.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99 L1_rain_gt50 rain_p99_365d L2_rain_p99 F1_rain_p99) stats(N r2_a)

* Systematic leave-one-out audit; no year is selected after seeing its coefficient.
tempname handle
postfile `handle' int omitted_year double beta se p N using "`out'/leave_one_year_out.dta", replace
foreach yy of numlist 2020/2024 {
    quietly reghdfe ln_insured_amount L1_rain_p99 if main_sample & year != `yy', absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
    local b = _b[L1_rain_p99]
    local s = _se[L1_rain_p99]
    local p = 2*ttail(e(df_r), abs(`b'/`s'))
    local n = e(N)
    post `handle' (`yy') (`b') (`s') (`p') (`n')
}
postclose `handle'
preserve
use "`out'/leave_one_year_out.dta", clear
gen ci_lo = beta - 1.96*se
gen ci_hi = beta + 1.96*se
list, noobs abbreviate(20)
export delimited using "`out'/leave_one_year_out.csv", replace
restore

* Absolute-threshold physical-risk validation.
eststo clear
reghdfe asinh_claim_ratio rain_gt50_grid_aw_365d if hard_valid & claims_valid, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R1
reghdfe asinh_claim_cost_bp rain_gt50_grid_aw_365d if hard_valid & claims_valid, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R2
esttab R1 R2 using "`out'/claims_absolute_threshold.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(rain_gt50_grid_aw_365d) stats(N r2_a)

log close
exit, clear
