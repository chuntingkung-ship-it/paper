version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_极端降雨与财险保障扩张验证_20260819/coverage_price_claims_analysis.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障扩张推断_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/coverage_explicit_fe_wildbootstrap.log", text replace

use "`src'", clear

* Recover the exact recursively singleton-pruned sample from the locked
* three-way absorbed specification before switching to explicit indicators.
quietly reghdfe ln_insured_amount L1_rain_p99 if main_sample, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
gen byte locked_esample = e(sample)

* Keep only insurer-city fixed effects absorbed.  Insurer-year and province-year
* fixed effects are explicit indicators so boottest is not blocked by multiple
* absorbed fixed-effect sets.
reghdfe ln_insured_amount L1_rain_p99 i.iy_id i.py_id if locked_esample, ///
    absorb(ic_id) vce(cluster city_id insurer_id)

display as text "=== LOCKED COEFFICIENT WITH EXPLICIT FE ==="
display as result "beta = " _b[L1_rain_p99]
display as result "se   = " _se[L1_rain_p99]
display as result "N    = " e(N)

capture which boottest
if _rc == 0 {
    display as text "=== WILD CLUSTER BOOTSTRAP: CITY (treatment level) ==="
    boottest L1_rain_p99, cluster(city_id) reps(9999) seed(20260819) nograph
    display as text "=== WILD CLUSTER BOOTSTRAP: INSURER (second clustering dimension) ==="
    boottest L1_rain_p99, cluster(insurer_id) reps(9999) seed(20260819) nograph
}

log close
exit, clear
