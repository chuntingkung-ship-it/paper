version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_极端降雨与财险组合平均费率_20260819/premium_rate_baseline_analysis.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障控制变量审计_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/coverage_controls.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear

* Build city-year market controls from the observed, hard-valid insurer-city records.
tempfile citytot cityhhi citycontrols cityweather
preserve
keep if hard_valid
collapse (sum) city_insured_total=insured_amount_100m city_premium_total=premium_total_mn, by(city_id year)
isid city_id year
save `citytot'
restore

preserve
keep if hard_valid
merge m:1 city_id year using `citytot', assert(match) nogen
gen double insured_share = insured_amount_100m / city_insured_total if city_insured_total > 0
gen double insured_share_sq = insured_share^2 if insured_share < .
collapse (sum) insured_hhi=insured_share_sq, by(city_id year)
isid city_id year
save `cityhhi'
restore

use `citytot', clear
merge 1:1 city_id year using `cityhhi', assert(match) nogen
sort city_id year
xtset city_id year
gen double L2_city_insured_total = L2.city_insured_total
gen double L2_city_premium_total = L2.city_premium_total
gen double L2_insured_hhi = L2.insured_hhi
keep city_id year L2_city_insured_total L2_city_premium_total L2_insured_hhi
save `citycontrols'

use "`src'", clear
merge m:1 city_id year using `citycontrols', assert(match) nogen

* Construct rainfall lags on the unique city-year weather sequence.
preserve
keep city_id year rain_p99_365d
duplicates drop
isid city_id year
sort city_id year
xtset city_id year
gen double L2_rain_p99_city = L2.rain_p99_365d
keep city_id year L2_rain_p99_city
save `cityweather'
restore
merge m:1 city_id year using `cityweather', assert(match) nogen

* Construct pre-shock relationship controls: t-2 precedes the t-1 rainfall exposure.
sort ic_id year
xtset ic_id year
gen double L2_ln_insured_amount = L2.ln_insured_amount
gen double L2_ln_premium_rate = L2.ln_premium_rate
gen double L2_ln_premium = L2.ln_premium
gen double L2_ln_city_insured_total = ln(L2_city_insured_total) if L2_city_insured_total > 0

gen byte common_control_sample = main_sample & L2_ln_insured_amount < . & L2_ln_premium_rate < .
gen byte market_control_sample = common_control_sample & L2_city_insured_total > 0 & L2_insured_hhi < .
gen byte full_controls_sample = market_control_sample & L2_rain_p99_city < .

display as text "=== CONTROL SAMPLE GATE ==="
count if main_sample
display as result "main sample = " r(N)
count if common_control_sample
display as result "common relationship-control sample = " r(N)
count if market_control_sample
display as result "market-control sample = " r(N)
count if full_controls_sample
display as result "full pre-shock-control sample = " r(N)

eststo clear
* Full-sample baseline and common-support baseline are both reported.
reghdfe ln_insured_amount L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B_full
reghdfe ln_insured_amount L1_rain_p99 if common_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B_common

* Pre-shock relationship scale and pricing controls.
reghdfe ln_insured_amount L1_rain_p99 L2_ln_insured_amount L2_ln_premium_rate if common_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C_relationship

* Add pre-shock city market size and concentration controls.
reghdfe ln_insured_amount L1_rain_p99 L2_ln_insured_amount L2_ln_premium_rate ///
    L2_ln_city_insured_total L2_insured_hhi if market_control_sample, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C_market

* Add t-2 rainfall to separate the t-1 shock from persistent local rainfall.
reghdfe ln_insured_amount L1_rain_p99 L2_rain_p99_city L2_ln_insured_amount L2_ln_premium_rate ///
    L2_ln_city_insured_total L2_insured_hhi if full_controls_sample, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C_rainhistory

esttab B_full B_common C_relationship C_market C_rainhistory using "`out'/coverage_controls.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99 L2_rain_p99_city L2_ln_insured_amount L2_ln_premium_rate L2_ln_city_insured_total L2_insured_hhi) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* Extract a compact registry for the paper audit.
file open reg using "`out'/coverage_controls_registry.txt", write replace
foreach m in B_full B_common C_relationship C_market C_rainhistory {
    estimates restore `m'
    file write reg "`m' beta_L1_P99=" %12.8f (_b[L1_rain_p99]) " se=" %12.8f (_se[L1_rain_p99]) " N=" %12.0f (e(N)) _n
}
file close reg
save "`out'/coverage_controls_analysis.dta", replace
log close
exit, clear
