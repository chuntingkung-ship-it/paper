version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/claims_mechanism_robust.log", text replace

use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)
sort ic_id year
by ic_id: gen next_claim_ratio = claims_total_mn[_n+1] / premium_total_mn[_n+1] if year[_n+1] == year + 1 & premium_total_mn[_n+1] > 0 & claims_total_mn[_n+1] >= 0
gen claim_ratio = claims_total_mn / premium_total_mn if premium_total_mn > 0 & claims_total_mn >= 0
gen asinh_claim_ratio = asinh(claim_ratio) if !missing(claim_ratio)
gen asinh_next_claim_ratio = asinh(next_claim_ratio) if !missing(next_claim_ratio)

* Predetermined exposure.
bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen firm_city_alloc = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
sort ic_id year
by ic_id: gen lag_alloc = firm_city_alloc[_n-1] if year[_n-1] == year - 1
gen ln_lag_alloc = ln(lag_alloc) if lag_alloc > 0
sum ln_lag_alloc if !missing(asinh_next_claim_ratio), detail
gen ln_lag_alloc_c = ln_lag_alloc - r(mean) if !missing(ln_lag_alloc)

* Persistent weather, unique city-year.
preserve
keep city_id year Rain_p99_365d Rain_p95_365d
bys city_id year: keep if _n == 1
sort city_id year
by city_id: gen p99_lag1 = Rain_p99_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen p99_lag2 = Rain_p99_365d[_n-2] if year[_n-2] == year - 2
by city_id: gen p95_lag1 = Rain_p95_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen p95_lag2 = Rain_p95_365d[_n-2] if year[_n-2] == year - 2
egen p99_ma3 = rowmean(Rain_p99_365d p99_lag1 p99_lag2)
egen p95_ma3 = rowmean(Rain_p95_365d p95_lag1 p95_lag2)
gen complete = !missing(Rain_p99_365d, p99_lag1, p99_lag2, Rain_p95_365d, p95_lag1, p95_lag2)
keep city_id year p99_ma3 p95_ma3 complete
tempfile weather
save `weather'
restore
merge m:1 city_id year using `weather', nogen keep(master match)
gen p99_x_exp = p99_ma3 * ln_lag_alloc_c
gen p95_x_exp = p95_ma3 * ln_lag_alloc_c
gen year_c = year - 2013.5

eststo clear
reghdfe asinh_claim_ratio p99_ma3 p99_x_exp if complete & !missing(asinh_claim_ratio, p99_x_exp), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo current_asinh_p99
reghdfe asinh_claim_ratio p95_ma3 p95_x_exp if complete & !missing(asinh_claim_ratio, p95_x_exp), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo current_asinh_p95
reghdfe asinh_next_claim_ratio p99_ma3 p99_x_exp if complete & !missing(asinh_next_claim_ratio, p99_x_exp), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo next_asinh_p99
reghdfe asinh_next_claim_ratio p99_ma3 p99_x_exp if complete & !missing(asinh_next_claim_ratio, p99_x_exp), absorb(ic_id iy_id py_id i.city_id#c.year_c) vce(cluster city_id)
eststo next_asinh_p99_trend

esttab current_asinh_p99 current_asinh_p95 next_asinh_p99 next_asinh_p99_trend using "`out'/claims_mechanism_robust_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Claims mechanism robustness") nonotes compress
display as text "Claims mechanism robustness completed."
log close
exit, clear
