version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_极端降雨与财险保障扩张验证_20260819/coverage_price_claims_analysis.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障市场结构审计_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/insured_amount_market_structure_audit.log", text replace

use "`src'", clear
keep if hard_valid & inrange(year, 2019, 2024) & insured_amount_100m > 0

bysort city_id year: egen double city_insured_total = total(insured_amount_100m)
gen double insured_share = insured_amount_100m / city_insured_total
gen double hhi_part = insured_share^2
gen double entropy_part = -insured_share * ln(insured_share)

collapse (sum) insured_hhi=hhi_part insured_entropy=entropy_part ///
    (max) insured_top1=insured_share ///
    (count) n_insurer=insurer_id ///
    (mean) L1_rain_p99 rain_p99_365d ///
    (firstnm) province, by(city_id city year)

isid city_id year
assert inrange(insured_hhi, 0, 1)
assert inrange(insured_top1, 0, 1)
egen long py_market = group(province year)
gen byte market_sample = inrange(year, 2020, 2024) & L1_rain_p99 < .

eststo clear
reghdfe insured_hhi L1_rain_p99 if market_sample, absorb(city_id py_market) vce(cluster city_id)
eststo M1
reghdfe insured_top1 L1_rain_p99 if market_sample, absorb(city_id py_market) vce(cluster city_id)
eststo M2
reghdfe insured_entropy L1_rain_p99 if market_sample, absorb(city_id py_market) vce(cluster city_id)
eststo M3
reghdfe n_insurer L1_rain_p99 if market_sample, absorb(city_id py_market) vce(cluster city_id)
eststo M4
reghdfe insured_hhi L1_rain_p99 if market_sample, absorb(city_id py_market city_id#c.year) vce(cluster city_id)
eststo M5

esttab M1 M2 M3 M4 M5 using "`out'/insured_amount_market_structure_audit.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99) stats(N r2_a)

save "`out'/insured_amount_market_structure_2019_2024.dta", replace
log close
exit, clear
