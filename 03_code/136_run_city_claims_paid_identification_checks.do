version 19.5
clear all
set more off
set linesize 255

* Post-baseline checks registered in the 2026-08-20 BOM contract.  This file
* never changes the frozen baseline's outcome, shock, control block, or sample
* to seek a different coefficient.

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local base "`proj'/04_outputs/BOM_城市赔款支出基准回归_20260820/frozen_baseline_analysis_sample.dta"
local weather "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_城市赔款支出识别检验_20260820"
cap mkdir "`out'"
log using "`out'/city_claims_paid_identification_checks.log", text replace

use "`base'", clear
isid insurer_code province_name city_name_key year

* Add a precomputed one-year-ahead physical shock solely for the time-placebo.
tempfile weather_lead
import delimited using "`weather'", clear varnames(1) encoding(utf-8)
rename city city_name_key
rename insurance_province province_name
egen long weather_city_id = group(province_name city_name_key)
xtset weather_city_id year
gen double F1_rain_p99 = F1.rain_p99_365d
keep city_name_key province_name year F1_rain_p99
isid city_name_key province_name year
save `weather_lead', replace

use "`base'", clear
merge m:1 city_name_key province_name year using `weather_lead', keep(master match) gen(_merge_lead)
assert inlist(_merge_lead, 1, 3)
drop _merge_lead
isid insurer_code province_name city_name_key year
egen long insurer_id = group(insurer_code)
egen long insurer_year_id = group(insurer_code year)
egen long province_year_id = group(province_name year)

local controls "ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1"

* R1: firm-year FE, comparing locations served by the same insurer in a year.
* Company-wide controls are intentionally absorbed by this FE.
reghdfe asinh_paid_claims rain_p99_365d L1_rain_p99 ln_city_premium_lag1, ///
    absorb(insurer_city_id insurer_year_id) vce(cluster city_id insurer_id)
estimates store R1_insureryear

* R2: province-year FE, comparing cities within a province-year.
reghdfe asinh_paid_claims rain_p99_365d L1_rain_p99 `controls', ///
    absorb(insurer_city_id province_year_id) vce(cluster city_id insurer_id)
estimates store R2_provinceyear

* R3: a future weather event cannot explain current paid claims.  The future
* shock is substituted for the current and lagged shocks; controls/FE/sample
* stay fixed except the observed lead requirement.
reghdfe asinh_paid_claims F1_rain_p99 `controls' if !missing(F1_rain_p99), ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_id)
estimates store R3_futureplacebo

esttab R1_insureryear R2_provinceyear R3_futureplacebo using "`out'/table_2_identification_checks.csv", replace csv ///
    cells("b(star fmt(5)) se(par fmt(5))") ///
    keep(rain_p99_365d L1_rain_p99 F1_rain_p99 ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

save "`out'/identification_checks_analysis_sample.dta", replace
log close
exit, clear
