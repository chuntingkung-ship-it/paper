version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata正式ERA5_20260819"
log using "`out'/portfolio_reallocation_baseline.log", text replace

* The main outcome is an insurer's observed-network city allocation, not raw
* city premium.  This directly measures the intensive-margin reallocation
* among continuously observed insurer-city relationships.
use "`out'/final_era5_city_reallocation_analysis_sample.dta", clear
sort ic_id year
gen ln_allocation = ln(allocation) if allocation > 0
by ic_id: gen next_ln_allocation = ln_allocation[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_ln_allocation = ln_allocation[_n-1] if year[_n-1] == year - 1
gen delta_ln_allocation = next_ln_allocation - lag_ln_allocation if !missing(next_ln_allocation, lag_ln_allocation)
by ic_id: gen next_allocation = allocation[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_allocation_pp = allocation[_n-1] if year[_n-1] == year - 1
gen delta_allocation_pp = next_allocation - lag_allocation_pp if !missing(next_allocation, lag_allocation_pp)

* Pre-treatment allocation enters both as a main effect (mean-reversion and
* portfolio-arithmetic adjustment) and interacted with the persistent risk.
* Centre only to make the risk main effect interpretable at average exposure.
sum lag_ln_allocation if !missing(delta_ln_allocation), meanonly
gen lag_ln_allocation_c_main = lag_ln_allocation - r(mean)
gen p99_x_preallocation = p99_ma3 * lag_ln_allocation_c_main
gen p95_x_preallocation = p95_ma3 * lag_ln_allocation_c_main
capture drop year_c
gen year_c = year - 2013.5

eststo clear
* M1: paper baseline.  Delta log allocation is a proportional reweighting of
* the firm's observed city portfolio from t-1 to t+1.
reghdfe delta_ln_allocation p99_ma3 lag_ln_allocation_c_main p99_x_preallocation if risk_complete & !missing(delta_ln_allocation,p99_ma3,lag_ln_allocation_c_main,p99_x_preallocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo m1_p99_allocation

* Economic-units complement: percentage-point reweighting.
reghdfe delta_allocation_pp p99_ma3 lag_ln_allocation_c_main p99_x_preallocation if risk_complete & !missing(delta_allocation_pp,p99_ma3,lag_ln_allocation_c_main,p99_x_preallocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo m1_pp_allocation

* Pre-specified measurement/trend/support alternatives.
reghdfe delta_ln_allocation p95_ma3 lag_ln_allocation_c_main p95_x_preallocation if risk_complete & !missing(delta_ln_allocation,p95_ma3,lag_ln_allocation_c_main,p95_x_preallocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo p95_allocation
reghdfe delta_ln_allocation p99_ma3 lag_ln_allocation_c_main p99_x_preallocation if risk_complete & high_land_support & !missing(delta_ln_allocation,p99_ma3,lag_ln_allocation_c_main,p99_x_preallocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo highland_allocation
reghdfe delta_ln_allocation p99_ma3 lag_ln_allocation_c_main p99_x_preallocation if risk_complete & !missing(delta_ln_allocation,p99_ma3,lag_ln_allocation_c_main,p99_x_preallocation), absorb(ic_id iy_next_id py_id city_id#c.year_c) vce(cluster city_id insurer_id)
eststo citytrend_allocation

* Decomposition result: raw city premium remains a support outcome, but now
* uses the same properly specified exposure main effect.
reghdfe delta_lnprem p99_ma3 lag_ln_allocation_c_main p99_x_preallocation if risk_complete & !missing(delta_lnprem,p99_ma3,lag_ln_allocation_c_main,p99_x_preallocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo premium_support

esttab m1_p99_allocation m1_pp_allocation p95_allocation highland_allocation citytrend_allocation premium_support using "`out'/portfolio_reallocation_baseline.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Persistent extreme rainfall and insurer portfolio reallocation") nonotes compress
esttab m1_p99_allocation m1_pp_allocation p95_allocation highland_allocation citytrend_allocation premium_support using "`out'/portfolio_reallocation_baseline.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(p99_ma3 p95_ma3 lag_ln_allocation_c_main p99_x_preallocation p95_x_preallocation)
save "`out'/portfolio_reallocation_analysis_sample.dta", replace
log close
exit, clear
