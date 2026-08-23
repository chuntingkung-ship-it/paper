version 19.5
clear all
set more off
set maxvar 10000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/capital_explicit_stata.log", text replace
use "`proj'/04_outputs/公司监管地区业务配置_资本异质性pilot_v1/capital_merge_audit.dta", clear
egen region_id = group(region)
gen cap_valid = !missing(cap_ratio) & cap_ratio <= 1 & cap_ratio >= -.5
sum cap_ratio if cap_valid
gen cap_c = cap_ratio - r(mean) if cap_valid
gen rain_cap = Rain_p99_365d * cap_c if cap_valid
egen insurer_id = group(insurer_code)
egen ir_id = group(insurer_id region_id)
gen outcome_year = year + 1 if !missing(y_next_asinh)
egen iy_next_id = group(insurer_id outcome_year)
gen year_c = year - 2014.5

* One absorbed FE plus explicit insurer-year FE is equivalent to the
* two-way FE specification and permits boottest.
reghdfe y_next_asinh Rain_p99_365d rain_cap i.iy_next_id i.region_id#c.year_c if cap_valid & !missing(y_next_asinh), absorb(ir_id) vce(cluster region_id)
boottest Rain_p99_365d rain_cap, cluster(region_id) reps(999) seed(20260819) nograph
boottest rain_cap, cluster(region_id) reps(999) seed(20260820) nograph
esttab using "`out'/capital_heterogeneity_explicit_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: capital heterogeneity explicit FE") nonotes compress
log close
exit, clear
