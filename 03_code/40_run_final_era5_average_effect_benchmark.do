version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata正式ERA5_20260819"
log using "`out'/average_effect_benchmark.log", text replace

* This is the required no-interaction benchmark.  It estimates the average
* response of already-observed insurer-city relationships.  It does not by
* itself identify reallocation across firms; that is the role of the exposure
* gradient in script 38.
use "`out'/final_era5_city_reallocation_analysis_sample.dta", clear
eststo clear
reghdfe delta_lnprem p99_ma3 if risk_complete & !missing(delta_lnprem,p99_ma3), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo avg_p99_premium
reghdfe delta_lnprem p95_ma3 if risk_complete & !missing(delta_lnprem,p95_ma3), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo avg_p95_premium
reghdfe delta_lnprem p99_ma3 if risk_complete & high_land_support & !missing(delta_lnprem,p99_ma3), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo avg_highland_p99
reghdfe delta_lnprem p99_ma3 if risk_complete & !missing(delta_lnprem,p99_ma3), absorb(ic_id iy_next_id py_id city_id#c.year_c) vce(cluster city_id insurer_id)
eststo avg_citytrend_p99
reghdfe delta_lnshare p99_ma3 if risk_complete & !missing(delta_lnshare,p99_ma3), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo avg_share_p99
reghdfe delta_lnprem p99_ma3 ln_lag_allocation_c if risk_complete & !missing(delta_lnprem,p99_ma3,ln_lag_allocation_c), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo avg_p99_plus_allocation

esttab avg_p99_premium avg_p95_premium avg_highland_p99 avg_citytrend_p99 avg_share_p99 avg_p99_plus_allocation using "`out'/average_effect_benchmark.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Average effect benchmark without interaction") nonotes compress
esttab avg_p99_premium avg_p95_premium avg_highland_p99 avg_citytrend_p99 avg_share_p99 avg_p99_plus_allocation using "`out'/average_effect_benchmark.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(p99_ma3 p95_ma3 ln_lag_allocation_c)
log close
exit, clear
