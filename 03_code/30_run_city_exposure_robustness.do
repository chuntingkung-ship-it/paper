version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/city_exposure_robustness.log", text replace

use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)
sort ic_id year
by ic_id: gen next_lnshare = ln_city_premium_share[_n+1] if year[_n+1] == year + 1
gen next_year = year + 1 if !missing(next_lnshare)
egen iy_next_id = group(insurer_id next_year)
* Lagged city market share is predetermined relative to year-t rainfall.
by ic_id: gen lag_city_share = city_premium_share[_n-1] if year[_n-1] == year - 1
by ic_id: gen lag_ln_city_share = ln_city_premium_share[_n-1] if year[_n-1] == year - 1

* Firm's observed-network allocation share at t and its predetermined lag.
bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen firm_city_alloc = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
sort ic_id year
by ic_id: gen lag_firm_city_alloc = firm_city_alloc[_n-1] if year[_n-1] == year - 1
gen ln_lag_firm_city_alloc = ln(lag_firm_city_alloc) if lag_firm_city_alloc > 0

* Centering constants are recorded in the log; no outcome-based trimming is used.
sum lag_city_share if !missing(next_lnshare), detail
scalar p99_city = r(p99)
scalar med_city = r(p50)
gen lag_city_share_w = min(lag_city_share, p99_city) if !missing(lag_city_share)
sum lag_city_share_w if !missing(next_lnshare)
gen lag_city_share_wc = lag_city_share_w - r(mean) if !missing(lag_city_share_w)
sum lag_ln_city_share if !missing(next_lnshare)
gen lag_ln_city_share_c = lag_ln_city_share - r(mean) if !missing(lag_ln_city_share)

sum lag_firm_city_alloc if !missing(next_lnshare), detail
scalar p99_alloc = r(p99)
gen lag_firm_city_alloc_w = min(lag_firm_city_alloc, p99_alloc) if !missing(lag_firm_city_alloc)
sum lag_firm_city_alloc_w if !missing(next_lnshare)
gen lag_firm_city_alloc_wc = lag_firm_city_alloc_w - r(mean) if !missing(lag_firm_city_alloc_w)
sum ln_lag_firm_city_alloc if !missing(next_lnshare), detail
gen ln_lag_firm_city_alloc_c = ln_lag_firm_city_alloc - r(mean) if !missing(ln_lag_firm_city_alloc)

gen rain_x_lag_city = Rain_p99_365d * lag_city_share_wc
gen rain_x_lag_city_log = Rain_p99_365d * lag_ln_city_share_c
gen rain_x_lag_alloc = Rain_p99_365d * lag_firm_city_alloc_wc
gen rain_x_lag_alloc_log = Rain_p99_365d * ln_lag_firm_city_alloc_c

eststo clear
reghdfe next_lnshare Rain_p99_365d rain_x_lag_city if !missing(next_lnshare, rain_x_lag_city), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo lag_city_share_level
reghdfe next_lnshare Rain_p99_365d rain_x_lag_city_log if !missing(next_lnshare, rain_x_lag_city_log), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo lag_city_share_log
reghdfe next_lnshare Rain_p99_365d rain_x_lag_alloc if !missing(next_lnshare, rain_x_lag_alloc), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo lag_network_alloc_level
reghdfe next_lnshare Rain_p99_365d rain_x_lag_alloc_log if !missing(next_lnshare, rain_x_lag_alloc_log), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo lag_network_alloc_log

* Exclude monopoly-like city shares to test whether the interaction is leverage from 100% cells.
reghdfe next_lnshare Rain_p99_365d rain_x_lag_city if lag_city_share < .5 & !missing(next_lnshare, rain_x_lag_city), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo lag_city_share_no_monopoly
reghdfe next_lnshare Rain_p99_365d rain_x_lag_alloc if lag_firm_city_alloc < .5 & !missing(next_lnshare, rain_x_lag_alloc), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo lag_net_alloc_no_conc

* Add city-specific linear trends as a demanding sensitivity check.
gen year_c = year - 2013.5
reghdfe next_lnshare Rain_p99_365d rain_x_lag_alloc_log if !missing(next_lnshare, rain_x_lag_alloc_log), absorb(ic_id iy_next_id py_id i.city_id#c.year_c) vce(cluster city_id)
eststo lag_net_alloc_log_trend

* Change-score outcome and contemporaneous outcome are alternative timing checks.
gen delta_lnshare = next_lnshare - ln_city_premium_share if !missing(next_lnshare, ln_city_premium_share)
reghdfe delta_lnshare Rain_p99_365d rain_x_lag_alloc_log if !missing(delta_lnshare, rain_x_lag_alloc_log), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo delta_share_alloc_log
reghdfe ln_city_premium_share Rain_p99_365d rain_x_lag_alloc_log if !missing(ln_city_premium_share, rain_x_lag_alloc_log), absorb(ic_id iy_id py_id) vce(cluster city_id)
eststo current_share_alloc_log

* Pre-shock baseline change: t+1 relative to t-1, using only pre-shock share.
gen delta_from_lag = next_lnshare - lag_ln_city_share if !missing(next_lnshare, lag_ln_city_share)
reghdfe delta_from_lag Rain_p99_365d rain_x_lag_alloc_log if !missing(delta_from_lag, rain_x_lag_alloc_log), absorb(ic_id iy_next_id py_id) vce(cluster city_id)
eststo delta_from_lag_alloc_log

* Marginal effect at the 25th, 50th, and 75th percentile of lagged network exposure.
sum ln_lag_firm_city_alloc if !missing(next_lnshare), detail
scalar q25 = r(p25)
scalar q50 = r(p50)
scalar q75 = r(p75)
scalar meanlog = r(mean)
lincom Rain_p99_365d + (q25-meanlog)*rain_x_lag_alloc_log
lincom Rain_p99_365d + (q50-meanlog)*rain_x_lag_alloc_log
lincom Rain_p99_365d + (q75-meanlog)*rain_x_lag_alloc_log

* Explicit-FE wild bootstrap for the key lagged-network-exposure interaction.
reghdfe next_lnshare Rain_p99_365d rain_x_lag_alloc_log i.iy_next_id i.py_id i.city_id#c.year_c if !missing(next_lnshare, rain_x_lag_alloc_log), absorb(ic_id) vce(cluster city_id)
boottest rain_x_lag_alloc_log, cluster(city_id) reps(999) seed(20260821) nograph
boottest Rain_p99_365d rain_x_lag_alloc_log, cluster(city_id) reps(999) seed(20260822) nograph

esttab lag_city_share_level lag_city_share_log lag_network_alloc_level lag_network_alloc_log lag_city_share_no_monopoly lag_net_alloc_no_conc lag_net_alloc_log_trend delta_share_alloc_log current_share_alloc_log delta_from_lag_alloc_log using "`out'/city_exposure_robustness_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("City exposure heterogeneity robustness") nonotes compress
display as text "City exposure robustness trials completed."
log close
exit, clear
