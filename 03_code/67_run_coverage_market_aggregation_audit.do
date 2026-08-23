version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_极端降雨与财险保障扩张验证_20260819/coverage_price_claims_analysis.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障扩张市场层审计_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/coverage_market_aggregation_audit.log", text replace

use "`src'", clear

* A1: exact six-year continuously observed insurer-city relationships.
bysort ic_id: egen byte valid_years_2019_2024 = total(hard_valid & inrange(year, 2019, 2024))
gen byte balanced_pair = valid_years_2019_2024 == 6
reghdfe ln_insured_amount L1_rain_p99 if main_sample & balanced_pair, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo A1

* A2-A4: collapse the same hard-valid records to city-market totals.  This
* tests whether the quantity result survives without repeating the city-year
* weather treatment across insurers.
preserve
keep if hard_valid & inrange(year, 2019, 2024)
collapse (sum) insured_amount_100m premium_total_mn claims_total_mn ///
    (mean) rain_p99_365d L1_rain_p99 L2_rain_p99 F1_rain_p99 ///
    (firstnm) province, by(city_id city year)

isid city_id year
egen long py_market = group(province year)
gen double ln_market_insured = ln(insured_amount_100m) if insured_amount_100m > 0
gen double ln_market_premium = ln(premium_total_mn) if premium_total_mn > 0
gen double market_rate = premium_total_mn / (insured_amount_100m * 100) if insured_amount_100m > 0 & premium_total_mn > 0
gen double ln_market_rate = ln(market_rate) if market_rate > 0
gen double market_claim_ratio = claims_total_mn / premium_total_mn if claims_total_mn >= 0 & premium_total_mn > 0
gen double asinh_market_claim_ratio = asinh(market_claim_ratio) if market_claim_ratio >= 0
gen byte market_main = inrange(year, 2020, 2024) & L1_rain_p99 < . & ln_market_insured < . & ln_market_premium < . & ln_market_rate < .

reghdfe ln_market_insured L1_rain_p99 if market_main, absorb(city_id py_market) vce(cluster city_id)
eststo A2
reghdfe ln_market_premium L1_rain_p99 if market_main, absorb(city_id py_market) vce(cluster city_id)
eststo A3
reghdfe ln_market_rate L1_rain_p99 if market_main, absorb(city_id py_market) vce(cluster city_id)
eststo A4

* A5: published-disaster-study geographic trend logic at the market level.
reghdfe ln_market_insured L1_rain_p99 if market_main, ///
    absorb(city_id py_market city_id#c.year) vce(cluster city_id)
eststo A5

* A6: current-year physical loss pressure aggregated to the same market.
reghdfe asinh_market_claim_ratio rain_p99_365d if inrange(year, 2019, 2024) & asinh_market_claim_ratio < ., ///
    absorb(city_id py_market) vce(cluster city_id)
eststo A6

esttab A1 A2 A3 A4 A5 A6 using "`out'/coverage_market_aggregation_audit.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99 rain_p99_365d) stats(N r2_a)

capture which boottest
if _rc == 0 {
    estimates restore A2
    boottest L1_rain_p99, cluster(city_id) reps(9999) seed(20260819) nograph
}

save "`out'/city_market_coverage_panel_2019_2024.dta", replace
restore

log close
exit, clear
