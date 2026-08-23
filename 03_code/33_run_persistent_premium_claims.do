version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/persistent_premium_claims.log", text replace

use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)
sort ic_id year
gen ln_premium = ln(premium_total_mn) if premium_total_mn > 0
by ic_id: gen next_ln_premium = ln_premium[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_ln_premium = ln_premium[_n-1] if year[_n-1] == year - 1
by ic_id: gen next_lnshare = ln_city_premium_share[_n+1] if year[_n+1] == year + 1
gen next_year = year + 1 if !missing(next_ln_premium)
egen iy_next_id = group(insurer_id next_year)
gen delta_premium_from_lag = next_ln_premium - lag_ln_premium if !missing(next_ln_premium, lag_ln_premium)

* Predetermined firm-city exposure.
bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen firm_city_alloc = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
sort ic_id year
by ic_id: gen lag_alloc = firm_city_alloc[_n-1] if year[_n-1] == year - 1
gen ln_lag_alloc = ln(lag_alloc) if lag_alloc > 0
sum ln_lag_alloc if !missing(delta_premium_from_lag), detail
gen ln_lag_alloc_c = ln_lag_alloc - r(mean) if !missing(ln_lag_alloc)

* Persistent rainfall signal from unique city-year rows.
preserve
keep city_id year Rain_p99_365d Rain_p95_365d
bys city_id year: keep if _n == 1
sort city_id year
by city_id: gen p99_lag1 = Rain_p99_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen p99_lag2 = Rain_p99_365d[_n-2] if year[_n-2] == year - 2
egen p99_ma3 = rowmean(Rain_p99_365d p99_lag1 p99_lag2)
gen p99_ma3_complete = !missing(Rain_p99_365d, p99_lag1, p99_lag2)
keep city_id year p99_ma3 p99_ma3_complete
tempfile weather
save `weather'
restore
merge m:1 city_id year using `weather', nogen keep(master match)
gen p99_x_exp = p99_ma3 * ln_lag_alloc_c

* Claims-ratio constructs.
gen claim_ratio = claims_total_mn / premium_total_mn if premium_total_mn > 0 & claims_total_mn >= 0
gen asinh_claim_ratio = asinh(claim_ratio) if !missing(claim_ratio)
sort ic_id year
by ic_id: gen next_claim_ratio = claim_ratio[_n+1] if year[_n+1] == year + 1

eststo clear
reghdfe delta_premium_from_lag p99_ma3 p99_x_exp if p99_ma3_complete & !missing(delta_premium_from_lag, p99_x_exp), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo premium_change

reghdfe asinh_claim_ratio p99_ma3 p99_x_exp if p99_ma3_complete & !missing(asinh_claim_ratio, p99_x_exp), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo claims_mechanism_current

reghdfe next_claim_ratio p99_ma3 p99_x_exp if p99_ma3_complete & !missing(next_claim_ratio, p99_x_exp), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo claims_mechanism_next

esttab premium_change claims_mechanism_current claims_mechanism_next using "`out'/persistent_premium_claims_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Persistent rainfall, premium adjustment, and claims") nonotes compress
display as text "Persistent premium and claims trials completed."
log close
exit, clear
