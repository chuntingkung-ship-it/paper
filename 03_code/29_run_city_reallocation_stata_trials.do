version 19.5
clear all
set more off
set linesize 255
set maxvar 20000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
capture mkdir "`out'"
log using "`out'/city_reallocation_stata_trials.log", text replace

display as text "City reallocation trials started: " c(current_date) " " c(current_time)
use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear

* The city file records observed insurer-city-year cells only. No missing row is coded as zero.
egen insurer_id = group(insurer_code)
egen city_id    = group(city)
egen ic_id      = group(insurer_id city_id)
egen iy_id      = group(insurer_id year)
egen py_id      = group(province year)
sort ic_id year

by ic_id: gen next_lnshare = ln_city_premium_share[_n+1] if year[_n+1] == year + 1
by ic_id: gen next_asinh_premium = asinh(premium_total_mn[_n+1]) if year[_n+1] == year + 1 & premium_total_mn[_n+1] >= 0
by ic_id: gen next_claim_ratio = claims_total_mn[_n+1] / premium_total_mn[_n+1] if year[_n+1] == year + 1 & premium_total_mn[_n+1] > 0 & claims_total_mn[_n+1] >= 0
gen ln_claim_ratio = ln(claims_total_mn / premium_total_mn) if premium_total_mn > 0 & claims_total_mn > 0
gen asinh_claim_ratio = asinh(claims_total_mn / premium_total_mn) if premium_total_mn > 0 & claims_total_mn >= 0
gen next_year = year + 1 if !missing(next_lnshare)
egen iy_next_id = group(insurer_id next_year)
egen py_next_id = group(province next_year)

* Predefined nonlinear shock bins: 0, 1-2, and 3+ annual P99 exceedance days.
gen rain_1to2 = inrange(Rain_p99_365d,1,2) if !missing(Rain_p99_365d)
gen rain_3plus = Rain_p99_365d >= 3 if !missing(Rain_p99_365d)
gen rain_any = Rain_p99_365d > 0 if !missing(Rain_p99_365d)

eststo clear
* ================================================================
* D1. Strict city reallocation: next-year within-city insurer share
* ================================================================
reghdfe next_lnshare Rain_p99_365d if !missing(next_lnshare), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo city_share_linear

reghdfe next_lnshare rain_1to2 rain_3plus if !missing(next_lnshare), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo city_share_bins

reghdfe next_lnshare Rain_p99_365d if !missing(next_lnshare), absorb(ic_id iy_next_id py_next_id) vce(cluster city_id)
eststo city_share_py_next

* Dynamic response: current and one-year lagged rainfall.
sort city_id year
by city_id: gen Rain_p99_city_lag1 = Rain_p99_365d[_n-1] if year[_n-1] == year - 1
reghdfe next_lnshare Rain_p99_365d Rain_p99_city_lag1 if !missing(next_lnshare, Rain_p99_city_lag1), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo city_share_dynamic

* Direct business intensity rather than market share.
reghdfe next_asinh_premium Rain_p99_365d if !missing(next_asinh_premium), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo city_premium_linear

* ================================================================
* D2. Mechanism diagnostic: city claims ratio response to rainfall
* ================================================================
reghdfe asinh_claim_ratio Rain_p99_365d if !missing(asinh_claim_ratio), absorb(ic_id iy_id py_id) vce(cluster city_id)
eststo city_claim_ratio_current

reghdfe next_claim_ratio Rain_p99_365d if !missing(next_claim_ratio), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo city_claim_ratio_next

* A lead-rain placebo for the contemporaneous claims-ratio mechanism.
sort city_id year
by city_id: gen Rain_p99_city_lead1 = Rain_p99_365d[_n+1] if year[_n+1] == year + 1
reghdfe asinh_claim_ratio Rain_p99_city_lead1 if !missing(asinh_claim_ratio, Rain_p99_city_lead1), absorb(ic_id iy_id py_id) vce(cluster city_id)
eststo city_claim_ratio_placebo

* ================================================================
* D3. Exposure heterogeneity: incumbent city share at t
* ================================================================
gen baseline_share = city_premium_share if city_premium_share >= 0
sum baseline_share if !missing(next_lnshare), detail
gen baseline_share_c = baseline_share - r(mean) if !missing(baseline_share)
gen rain_x_baseline = Rain_p99_365d * baseline_share_c if !missing(baseline_share_c)
reghdfe next_lnshare Rain_p99_365d rain_x_baseline if !missing(next_lnshare, rain_x_baseline), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo city_share_exposure_het

esttab city_share_linear city_share_bins city_share_py_next city_share_dynamic city_premium_linear city_claim_ratio_current city_claim_ratio_next city_claim_ratio_placebo city_share_exposure_het using "`out'/city_reallocation_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM trials: city reallocation and claims mechanism") nonotes compress

estimates dir
display as text "City reallocation trials completed. All estimates are pilot diagnostics."
log close
exit, clear
