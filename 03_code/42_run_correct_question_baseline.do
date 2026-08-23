version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata正式ERA5_20260819"
log using "`out'/correct_question_baseline.log", text replace

use "`out'/final_era5_city_reallocation_analysis_sample.dta", clear
sort ic_id year

* Outcome: next-year change in the insurer's own observed-city portfolio
* weight, not the city's raw premium or market share.
gen ln_alloc = ln(allocation) if allocation > 0
by ic_id: gen next_ln_alloc = ln_alloc[_n+1] if year[_n+1] == year + 1
gen delta_ln_alloc_t_to_t1 = next_ln_alloc - ln_alloc if !missing(next_ln_alloc,ln_alloc)

* Current portfolio weight is a required main effect, not an optional control.
gen ln_alloc_c = ln_alloc
sum ln_alloc if !missing(delta_ln_alloc_t_to_t1), meanonly
replace ln_alloc_c = ln_alloc - r(mean)

* Correct question: within the same insurer-year, do relatively riskier cities
* receive lower next-year weights? RiskMA3 is known at t; outcome is t+1.
gen risk_x_alloc = p99_ma3 * ln_alloc_c
capture drop year_c
gen year_c = year - 2013.5

eststo clear
reghdfe delta_ln_alloc_t_to_t1 p99_ma3 ln_alloc_c if risk_complete & !missing(delta_ln_alloc_t_to_t1,p99_ma3,ln_alloc_c), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo baseline_nointeraction

* Interaction is now explicitly secondary: does response differ by initial weight?
reghdfe delta_ln_alloc_t_to_t1 p99_ma3 ln_alloc_c risk_x_alloc if risk_complete & !missing(delta_ln_alloc_t_to_t1,p99_ma3,ln_alloc_c,risk_x_alloc), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo secondary_interaction

reghdfe delta_ln_alloc_t_to_t1 p95_ma3 ln_alloc_c if risk_complete & !missing(delta_ln_alloc_t_to_t1,p95_ma3,ln_alloc_c), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo p95_nointeraction

reghdfe delta_ln_alloc_t_to_t1 p99_ma3 ln_alloc_c if risk_complete & high_land_support & !missing(delta_ln_alloc_t_to_t1,p99_ma3,ln_alloc_c), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo highland_nointeraction

reghdfe delta_ln_alloc_t_to_t1 p99_ma3 ln_alloc_c if risk_complete & !missing(delta_ln_alloc_t_to_t1,p99_ma3,ln_alloc_c), absorb(ic_id iy_id py_id city_id#c.year_c) vce(cluster city_id insurer_id)
eststo trend_nointeraction

esttab baseline_nointeraction secondary_interaction p95_nointeraction highland_nointeraction trend_nointeraction using "`out'/correct_question_baseline.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Persistent rainfall and within-insurer city portfolio reallocation") nonotes compress
esttab baseline_nointeraction secondary_interaction p95_nointeraction highland_nointeraction trend_nointeraction using "`out'/correct_question_baseline.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(p99_ma3 p95_ma3 ln_alloc_c risk_x_alloc)
log close
exit, clear
