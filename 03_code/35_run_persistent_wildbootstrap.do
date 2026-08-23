version 19.5
clear all
set more off
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/persistent_wildbootstrap.log", text replace
use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
egen py_id = group(province year)
sort ic_id year
gen ln_premium = ln(premium_total_mn) if premium_total_mn > 0
by ic_id: gen next_ln_premium = ln_premium[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_ln_premium = ln_premium[_n-1] if year[_n-1] == year - 1
gen next_year = year + 1 if !missing(next_ln_premium)
egen iy_next_id = group(insurer_id next_year)
gen delta_premium = next_ln_premium - lag_ln_premium if !missing(next_ln_premium, lag_ln_premium)
bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen firm_city_alloc = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
sort ic_id year
by ic_id: gen lag_alloc = firm_city_alloc[_n-1] if year[_n-1] == year - 1
gen ln_lag_alloc = ln(lag_alloc) if lag_alloc > 0
sum ln_lag_alloc if !missing(delta_premium), detail
gen ln_lag_alloc_c = ln_lag_alloc - r(mean) if !missing(ln_lag_alloc)
preserve
keep city_id year Rain_p99_365d
bys city_id year: keep if _n == 1
sort city_id year
by city_id: gen lag1 = Rain_p99_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen lag2 = Rain_p99_365d[_n-2] if year[_n-2] == year - 2
egen p99_ma3 = rowmean(Rain_p99_365d lag1 lag2)
gen complete = !missing(Rain_p99_365d, lag1, lag2)
keep city_id year p99_ma3 complete
tempfile w
save `w'
restore
merge m:1 city_id year using `w', nogen keep(master match)
gen p99_x_exp = p99_ma3 * ln_lag_alloc_c
gen year_c = year - 2013.5
reghdfe delta_premium p99_ma3 p99_x_exp i.iy_next_id i.py_id if complete & !missing(delta_premium, p99_x_exp), absorb(ic_id) vce(cluster city_id)
boottest p99_x_exp, cluster(city_id) reps(999) seed(20260823) nograph
boottest p99_ma3 p99_x_exp, cluster(city_id) reps(999) seed(20260824) nograph
log close
exit, clear
