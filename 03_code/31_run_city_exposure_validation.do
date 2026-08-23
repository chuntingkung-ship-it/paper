version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/city_exposure_validation.log", text replace

use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)
sort ic_id year
by ic_id: gen next_lnshare = ln_city_premium_share[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_lnshare = ln_city_premium_share[_n-1] if year[_n-1] == year - 1
gen next_year = year + 1 if !missing(next_lnshare)
egen iy_next_id = group(insurer_id next_year)

* Reconstruct the observed-network allocation share and predetermined log exposure.
bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen firm_city_alloc = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
sort ic_id year
by ic_id: gen lag_alloc0 = firm_city_alloc[_n-1] if year[_n-1] == year - 1
gen ln_lag_alloc = ln(lag_alloc0) if lag_alloc0 > 0
sum ln_lag_alloc if !missing(next_lnshare), detail
gen ln_lag_alloc_c = ln_lag_alloc - r(mean) if !missing(ln_lag_alloc)
gen delta_from_lag = next_lnshare - lag_lnshare if !missing(next_lnshare, lag_lnshare)
gen pre_delta = ln_city_premium_share - lag_lnshare if !missing(ln_city_premium_share, lag_lnshare)

* Weather lags/leads from a unique city-year weather panel.
preserve
keep city_id year Rain_p99_365d Rain_p95_365d
bys city_id year: keep if _n == 1
sort city_id year
by city_id: gen rain_lag1 = Rain_p99_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen rain_lead1 = Rain_p99_365d[_n+1] if year[_n+1] == year + 1
keep city_id year rain_lag1 rain_lead1
tempfile city_weather
save `city_weather'
restore
merge m:1 city_id year using `city_weather', nogen keep(master match)
gen rain_x_exp = Rain_p99_365d * ln_lag_alloc_c
gen rain_lag_x_exp = rain_lag1 * ln_lag_alloc_c
gen rain_lead_x_exp = rain_lead1 * ln_lag_alloc_c

* P95 sensitivity with the same predetermined exposure definition.
gen p95_x_exp = Rain_p95_365d * ln_lag_alloc_c

eststo clear
reghdfe delta_from_lag Rain_p99_365d rain_x_exp if !missing(delta_from_lag, rain_x_exp), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo delta_twocluster

reghdfe delta_from_lag Rain_p95_365d p95_x_exp if !missing(delta_from_lag, p95_x_exp), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo delta_p95

reghdfe delta_from_lag Rain_p99_365d rain_lag1 rain_x_exp rain_lag_x_exp if !missing(delta_from_lag, rain_lag1, rain_lag_x_exp), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo delta_dynamic_lag

reghdfe delta_from_lag Rain_p99_365d rain_lag1 rain_lead1 rain_x_exp rain_lag_x_exp rain_lead_x_exp if !missing(delta_from_lag, rain_lag1, rain_lead1, rain_lead_x_exp), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo delta_dynamic_lead

* Pre-trend/placebo: future rainfall should not explain the pre-shock change t-1 to t.
reghdfe pre_delta rain_lead1 rain_lead_x_exp if !missing(pre_delta, rain_lead1, rain_lead_x_exp), absorb(ic_id iy_id py_id) vce(cluster city_id)
eststo pretrend_placebo

* A compact outcome-level robustness check with city-specific trends.
gen year_c = year - 2013.5
reghdfe delta_from_lag Rain_p99_365d rain_x_exp if !missing(delta_from_lag, rain_x_exp), absorb(ic_id iy_next_id py_id i.city_id#c.year_c) vce(cluster city_id)
eststo delta_citytrend

esttab delta_twocluster delta_p95 delta_dynamic_lag delta_dynamic_lead pretrend_placebo delta_citytrend using "`out'/city_exposure_validation_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Validation of city exposure response") nonotes compress
display as text "City exposure validation completed."
log close
exit, clear
