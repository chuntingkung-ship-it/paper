version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local panel "`proj'/04_outputs/BOM_极端降雨与财险组合平均费率_20260819/premium_rate_baseline_analysis.dta"
local raw "`proj'/02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障扩张验证_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/coverage_price_claims_validation.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* Recover claim amounts using the same non-total aggregation contract as the rate audit.
tempfile claims
use "`raw'", clear
keep if is_subtotal_or_total == 0
drop if missing(insurer_code)
gen byte n_claim_valid = claims_total_mn < .
collapse (sum) claims_total_mn (sum) n_claim_valid, by(insurer_code province city year)
replace claims_total_mn = . if n_claim_valid == 0
keep insurer_code province city year claims_total_mn
isid insurer_code province city year
save `claims'

use "`panel'", clear
merge 1:1 insurer_code province city year using `claims', keep(master match) gen(_merge_claims)
assert inlist(_merge_claims, 1, 3)

gen byte claims_valid = claims_total_mn >= 0 & claims_total_mn < .
gen double claim_cost = claims_total_mn / (insured_amount_100m * 100) if claims_valid & insured_amount_100m > 0
gen double claim_cost_bp = claim_cost * 10000 if claim_cost >= 0
gen double asinh_claim_cost_bp = asinh(claim_cost_bp) if claim_cost_bp >= 0
gen double claim_ratio = claims_total_mn / premium_total_mn if claims_valid & premium_total_mn > 0
gen double asinh_claim_ratio = asinh(claim_ratio) if claim_ratio >= 0

display as text "=== CLAIM MEASUREMENT GATE ==="
count if hard_valid
display as result "hard-valid rate rows = " r(N)
count if hard_valid & claims_valid
display as result "hard-valid rows with nonnegative claims = " r(N)
summarize claim_cost_bp claim_ratio if hard_valid & claims_valid, detail

eststo clear

* V1-V3: exact premium = rate x insured amount decomposition.
reghdfe ln_insured_amount L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V1
reghdfe ln_premium L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V2
reghdfe ln_premium_rate L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V3

* V4: dynamic response. Current, lag-1, and lag-2 are entered jointly as in disaster-insurance precedents.
reghdfe ln_insured_amount rain_p99_365d L1_rain_p99 L2_rain_p99 if hard_valid & inrange(year, 2021, 2024), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V4

* V5: city-specific trends, matching the geographic-trend logic in published disaster-demand work.
reghdfe ln_insured_amount L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
eststo V5

* V6: exclude 2020, fixed before looking at this regression.
reghdfe ln_insured_amount L1_rain_p99 if main_sample & year >= 2021, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V6

* V7: P95 is robustness only.
reghdfe ln_insured_amount L1_rain_p95 if hard_valid & inrange(year, 2020, 2024) & L1_rain_p95 < ., absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V7

* V8: future-rain placebo. A nonzero coefficient limits causal interpretation.
reghdfe ln_insured_amount F1_rain_p99 if hard_valid & inrange(year, 2019, 2023) & F1_rain_p99 < ., absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V8

* V9: first-difference quantity response for continuously observed relationships.
xtset ic_id year
gen double D_ln_insured_amount = D.ln_insured_amount
gen byte amount_change_sample = main_sample & D_ln_insured_amount < . & L.hard_valid == 1
reghdfe D_ln_insured_amount L1_rain_p99 if amount_change_sample, absorb(iy_id py_id) vce(cluster city_id insurer_id)
eststo V9

esttab V1 V2 V3 V4 V5 V6 V7 V8 V9 using "`out'/coverage_price_validation.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99 rain_p99_365d L2_rain_p99 L1_rain_p95 F1_rain_p99) stats(N r2_a)

* Physical-risk validation. Same-year claims should respond to same-year weather if P99 captures insured loss pressure.
eststo clear
reghdfe asinh_claim_cost_bp rain_p99_365d if hard_valid & claims_valid, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C1
reghdfe asinh_claim_ratio rain_p99_365d if hard_valid & claims_valid, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C2
reghdfe asinh_claim_cost_bp L1_rain_p99 if main_sample & claims_valid, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C3
reghdfe asinh_claim_ratio L1_rain_p99 if main_sample & claims_valid, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C4
reghdfe asinh_claim_cost_bp rain_p99_365d L1_rain_p99 L2_rain_p99 if hard_valid & claims_valid & inrange(year, 2021, 2024), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C5
reghdfe asinh_claim_ratio rain_p99_365d L1_rain_p99 L2_rain_p99 if hard_valid & claims_valid & inrange(year, 2021, 2024), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C6

esttab C1 C2 C3 C4 C5 C6 using "`out'/claims_risk_validation.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(rain_p99_365d L1_rain_p99 L2_rain_p99) stats(N r2_a)

save "`out'/coverage_price_claims_analysis.dta", replace
log close
exit, clear
