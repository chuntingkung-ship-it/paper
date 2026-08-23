version 19.5
clear all
set more off
set linesize 255

* A predeclared measurement robustness: substitute the 95th-percentile city
* extreme-rain-day count for the frozen 99th-percentile count.  It does not
* replace the primary p99 measure even if its coefficient is more precise.

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local base "`proj'/04_outputs/BOM_城市赔款支出基准回归_20260820/frozen_baseline_analysis_sample.dta"
local weather "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_城市赔款支出天气测度稳健性_20260820"
cap mkdir "`out'"
log using "`out'/city_claims_paid_weather_measurement_robustness.log", text replace

tempfile p95
import delimited using "`weather'", clear varnames(1) encoding(utf-8)
rename city city_name_key
rename insurance_province province_name
egen long weather_city_id = group(province_name city_name_key)
xtset weather_city_id year
gen double L1_rain_p95 = L1.rain_p95_365d
keep city_name_key province_name year rain_p95_365d L1_rain_p95
isid city_name_key province_name year
save `p95', replace

use "`base'", clear
merge m:1 city_name_key province_name year using `p95', keep(master match) gen(_merge_p95)
assert _merge_p95 == 3
drop _merge_p95
isid insurer_code province_name city_name_key year

local controls "ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1"
reghdfe asinh_paid_claims rain_p95_365d L1_rain_p95 `controls', ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store P95

esttab P95 using "`out'/table_4_p95_measurement_robustness.csv", replace csv ///
    cells("b(star fmt(5)) se(par fmt(5))") ///
    keep(rain_p95_365d L1_rain_p95 ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

save "`out'/p95_measurement_robustness_sample.dta", replace
log close
exit, clear
