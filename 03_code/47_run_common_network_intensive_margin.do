version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/common_network_intensive_margin.log", text replace

display as text "=== COMMON-NETWORK INTENSIVE-MARGIN PORTFOLIO TEST ==="
display as text "No entry/exit coding: t and t+1 shares are renormalized on common observed city pairs."

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_weather
rename rain_gt50_grid_aw_365d prec50_aw
isid city year
egen weather_city_id = group(city)
bysort weather_city_id: egen prec50_normal_8110 = mean(cond(inrange(year, 1981, 2010), prec50_aw, .))
gen prec50_anomaly = prec50_aw - prec50_normal_8110
keep city year province_weather prec50_normal_8110 prec50_anomaly
tempfile weather
save `weather'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `weather', gen(_merge_weather)
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather
assert province == province_weather
drop if missing(insurer_id)

bysort insurer_id year: egen insurer_premium_total = total(premium_total_mn)
gen double allocation_share = premium_total_mn / insurer_premium_total if premium_total_mn > 0 & insurer_premium_total > 0
xtset ic_id year
gen lag_share = L1.allocation_share
gen next_share = F1.allocation_share

* Shock exposure uses the observed t-1 network matched into t.
bysort insurer_id year: egen lag_coverage = total(lag_share)
gen lag_weight = lag_share / lag_coverage if lag_coverage >= 0.90 & !missing(lag_share)
gen shock_piece = lag_weight * prec50_anomaly if !missing(lag_weight)
bysort insurer_id year: egen shock_exposure = total(shock_piece)

* Fix the outcome network to city pairs observed in both t and t+1. Shares in
* each year are renormalized over the same common set. Nothing is imputed for
* pairs absent in either year.
gen current_common_share = allocation_share if !missing(next_share)
gen next_common_share = next_share if !missing(next_share)
bysort insurer_id year: egen current_common_coverage = total(current_common_share)
bysort insurer_id year: egen next_common_coverage = total(next_common_share)
gen current_common_weight = current_common_share / current_common_coverage if current_common_coverage >= 0.90 & next_common_coverage >= 0.90
gen next_common_weight = next_common_share / next_common_coverage if current_common_coverage >= 0.90 & next_common_coverage >= 0.90

gen hhi_current_piece = current_common_weight^2
gen hhi_next_piece = next_common_weight^2
gen risk_current_piece = current_common_weight * prec50_normal_8110
gen risk_next_piece = next_common_weight * prec50_normal_8110
bysort insurer_id year: egen hhi_current_common = total(hhi_current_piece)
bysort insurer_id year: egen hhi_next_common = total(hhi_next_piece)
bysort insurer_id year: egen risk_current_common = total(risk_current_piece)
bysort insurer_id year: egen risk_next_common = total(risk_next_piece)
gen d_hhi_common = hhi_next_common - hhi_current_common
gen d_risk_common = risk_next_common - risk_current_common

keep insurer_id year shock_exposure lag_coverage current_common_coverage next_common_coverage d_hhi_common d_risk_common
bysort insurer_id year: keep if _n == 1
isid insurer_id year
xtset insurer_id year
gen shock_exposure_f2 = F2.shock_exposure

gen byte sample_common = !missing(d_hhi_common, shock_exposure) & lag_coverage >= 0.90 & current_common_coverage >= 0.90 & next_common_coverage >= 0.90
gen byte sample_f2 = sample_common & !missing(shock_exposure_f2)
summarize shock_exposure lag_coverage current_common_coverage next_common_coverage d_hhi_common d_risk_common if sample_common, detail

* Locked intensive-margin baseline.
reghdfe d_hhi_common shock_exposure if sample_common, absorb(insurer_id year) vce(cluster insurer_id year)
estimates store c1_hhi_twocluster

reghdfe d_hhi_common shock_exposure if sample_common, absorb(insurer_id year) vce(cluster insurer_id)
estimates store c2_hhi_insurercluster

* Does the common-network share shift lower structural rainfall risk?
reghdfe d_risk_common shock_exposure if sample_common, absorb(insurer_id year) vce(cluster insurer_id)
estimates store m1_risk

* Raise all three network-coverage gates to 98%.
reghdfe d_hhi_common shock_exposure if sample_common & lag_coverage >= 0.98 & current_common_coverage >= 0.98 & next_common_coverage >= 0.98, ///
    absorb(insurer_id year) vce(cluster insurer_id)
estimates store r1_coverage98

reghdfe d_hhi_common shock_exposure shock_exposure_f2 if sample_f2, absorb(insurer_id year) vce(cluster insurer_id)
estimates store f1_future2
test shock_exposure_f2

esttab c1_hhi_twocluster c2_hhi_insurercluster m1_risk r1_coverage98 f1_future2 ///
    using "`out'/table_common_network_intensive_margin.csv", replace csv b(6) se(6) ///
    keep(shock_exposure shock_exposure_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/common_network_intensive_margin_models.ster", replace
display as text "=== COMMON-NETWORK TEST END ==="
log close
exit, clear
