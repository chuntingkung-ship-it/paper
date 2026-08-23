version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_极端降雨与财险保障控制变量审计_20260820/coverage_controls_analysis.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障控制变量审计_20260820"
capture log close _all
log using "`out'/control_decomposition.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear

eststo clear
* Common-support baseline, for an apples-to-apples comparison.
reghdfe ln_insured_amount L1_rain_p99 if common_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo Q0
reghdfe ln_premium L1_rain_p99 if common_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo P0
reghdfe ln_premium_rate L1_rain_p99 if common_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R0

* Full pre-shock controls: t-2 relationship scale/rate, city market size/HHI, and t-2 rainfall.
local ctrls "L2_rain_p99_city L2_ln_insured_amount L2_ln_premium_rate L2_ln_city_insured_total L2_insured_hhi"
reghdfe ln_insured_amount L1_rain_p99 `ctrls' if full_controls_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo Q1
reghdfe ln_premium L1_rain_p99 `ctrls' if full_controls_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo P1
reghdfe ln_premium_rate L1_rain_p99 `ctrls' if full_controls_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R1

esttab Q0 P0 R0 Q1 P1 R1 using "`out'/control_decomposition.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/control_decomposition_registry.txt", write replace
foreach m in Q0 P0 R0 Q1 P1 R1 {
    estimates restore `m'
    file write reg "`m' beta_L1_P99=" %12.8f (_b[L1_rain_p99]) " se=" %12.8f (_se[L1_rain_p99]) " p=" %12.8f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) " N=" %12.0f (e(N)) _n
}
file close reg
log close
exit, clear
