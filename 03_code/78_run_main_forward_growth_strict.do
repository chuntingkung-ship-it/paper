version 17
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local panel "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_主回归_下一年保费增长_20200820"
capture mkdir "`out'"
log using "`out'/main_forward_growth_strict.log", text replace

* Local observed company-city business panel; no missing row is coded as zero.
use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year
rename province_name province
rename city_name_key city

* Local authoritative ERA5-Land exposure.
import delimited using "`rain'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_gt50_grid_aw_365d rain_gt50_grid_unweighted_365d rain_p99_365d rain_p95_365d
isid province city year
egen weather_city_id = group(province city)
sort weather_city_id year
by weather_city_id: gen F2_prec50 = rain_gt50_grid_aw_365d[_n+2] if year[_n+2] == year + 2
tempfile weather
save `weather'

use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year
rename province_name province
rename city_name_key city
merge m:1 province city year using `weather'
keep if _merge == 3
drop _merge
keep if city_premium_million_rmb > 0

egen insurer_id = group(insurer_code)
egen city_id = group(province city)
egen ic_id = group(insurer_id city_id)
sort ic_id year
gen ln_premium = ln(city_premium_million_rmb)
by ic_id: gen outcome_year = year[_n+1] if year[_n+1] == year + 1
by ic_id: gen g_ln_premium_f1 = ln_premium[_n+1] - ln_premium if outcome_year < .
egen iy_next_id = group(insurer_id outcome_year)
egen py_next_id = group(province outcome_year)

* Forward growth of the insurer's observed city share distinguishes relationship adjustment from pure city growth.
bys city_id year: egen city_premium_total = total(city_premium_million_rmb)
gen ln_city_share = ln(city_premium_million_rmb / city_premium_total) if city_premium_total > 0
sort ic_id year
by ic_id: gen g_ln_share_f1 = ln_city_share[_n+1] - ln_city_share if outcome_year < .

* Predetermined controls for a separate robustness specification.
by ic_id: gen L1_ln_premium = ln_premium[_n-1] if year[_n-1] == year - 1
bys city_id year: egen city_hhi = total((city_premium_million_rmb / city_premium_total)^2)
preserve
keep city_id year ln_city_share city_hhi
bys city_id year: keep if _n == 1
sort city_id year
by city_id: gen L1_city_hhi = city_hhi[_n-1] if year[_n-1] == year - 1
keep city_id year L1_city_hhi
tempfile citycontrols
save `citycontrols'
restore
merge m:1 city_id year using `citycontrols', assert(match) nogen

gen sample_main = !missing(g_ln_premium_f1, rain_gt50_grid_aw_365d, ic_id, iy_next_id, py_next_id)
gen sample_share = sample_main & !missing(g_ln_share_f1)
gen sample_controls = sample_main & !missing(L1_ln_premium, L1_city_hhi)

count if sample_main
display as result "Main forward-growth N = " r(N)
count if sample_controls
display as result "Control forward-growth N = " r(N)

* Main regression: no interaction, outcome-year FE timing aligned.
eststo clear
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d if sample_main, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo main_prec50
reghdfe g_ln_premium_f1 rain_p99_365d if sample_main, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo main_p99
reghdfe g_ln_premium_f1 rain_p95_365d if sample_main, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo main_p95

* Distinguishing test: local relationship share rather than city-wide volume.
reghdfe g_ln_share_f1 rain_gt50_grid_aw_365d if sample_share, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo share_prec50

* Predetermined-controls robustness, not the baseline.
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d L1_ln_premium L1_city_hhi if sample_controls, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo main_controls
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d L1_ln_premium if sample_controls, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo controls_lagprem
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d L1_city_hhi if sample_controls, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo controls_hhi

* Future-rain falsification: t+2 exposure should not explain t-to-t+1 growth.
gen sample_future = sample_main & !missing(F2_prec50)
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d F2_prec50 if sample_future, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo future_placebo

* City aggregate test: the city-wide market should not grow if the main effect is insurer reallocation.
preserve
collapse (sum) city_premium_million_rmb (mean) rain_gt50_grid_aw_365d, by(city_id year)
sort city_id year
gen ln_city_premium = ln(city_premium_million_rmb) if city_premium_million_rmb > 0
by city_id: gen g_ln_city_premium_f1 = ln_city_premium[_n+1] - ln_city_premium if year[_n+1] == year + 1
reghdfe g_ln_city_premium_f1 rain_gt50_grid_aw_365d if !missing(g_ln_city_premium_f1), absorb(city_id year) vce(cluster city_id)
eststo city_aggregate
restore

esttab main_prec50 main_p99 main_p95 share_prec50 main_controls controls_lagprem controls_hhi future_placebo city_aggregate using "`out'/main_forward_growth_table.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(rain_gt50_grid_aw_365d rain_p99_365d rain_p95_365d L1_ln_premium L1_city_hhi F2_prec50) stats(N r2_a, labels("N" "Adj. R2"))
save "`out'/main_forward_growth_analysis.dta", replace
log close
exit, clear
