version 19.5
clear all
set more off
set linesize 255

* Independent-source measurement check. NASA POWER is a city-point weather
* series and therefore is not a replacement for the ERA5-Land area-aggregated
* primary measure. It tests whether the tail-event finding survives a distinct
* provider/grid construction on the common 2009--2019 support.

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local base "`proj'/04_outputs/BOM_城市赔款支出基准回归_20260820/frozen_baseline_analysis_sample.dta"
local nasa_gz "`root'/02_data/processed/NASA_POWER_城市极端降雨暴露_v1/city_year_rain_exposure.csv.gz"
local out "`proj'/04_outputs/BOM_城市赔款支出独立天气源_20260820"
cap mkdir "`out'"
log using "`out'/city_claims_paid_independent_weather_source.log", text replace

tempfile nasa_csv nasa
copy "`nasa_gz'" `nasa_csv'.gz, replace
shell gzip -dc `nasa_csv'.gz > `nasa_csv'
import delimited using `nasa_csv', clear varnames(1) encoding(utf-8)
rename weather_city city_name_key
rename panel_year year
rename rain_p99_365d nasa_p99
isid city_name_key year
egen long nasa_city_id = group(city_name_key)
xtset nasa_city_id year
gen double L1_nasa_p99 = L1.nasa_p99
keep city_name_key year nasa_p99 L1_nasa_p99
save `nasa', replace

use "`base'", clear
* The NASA legacy file is city-point-only. Admit only city labels that map to
* one province in the frozen sample, then audit its actual match rate.
preserve
keep city_name_key province_name
duplicates drop
bysort city_name_key: gen byte unique_city_label = _N == 1
keep if unique_city_label
keep city_name_key
duplicates drop
tempfile unambiguous
save `unambiguous', replace
restore
merge m:1 city_name_key using `unambiguous', keep(master match) gen(_merge_citylabel)
gen byte nasa_sample = _merge_citylabel == 3
merge m:1 city_name_key year using `nasa', keep(master match) gen(_merge_nasa)
replace nasa_sample = nasa_sample & _merge_nasa == 3 & !missing(nasa_p99, L1_nasa_p99)
tab _merge_nasa if nasa_sample | _merge_nasa == 1
count if nasa_sample
display as result "NASA common-support frozen-sample N = " r(N)
summarize year if nasa_sample
display as result "NASA common-support years = " r(min) " to " r(max)

local controls "ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1"

* Same short support first with the primary measurement, then NASA P99.
reghdfe asinh_paid_claims rain_p99_365d L1_rain_p99 `controls' if nasa_sample, ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store ERA5_COMMON

reghdfe asinh_paid_claims nasa_p99 L1_nasa_p99 `controls' if nasa_sample, ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store NASA_P99

esttab ERA5_COMMON NASA_P99 using "`out'/table_5_independent_weather_source.csv", replace csv ///
    cells("b(star fmt(5)) se(par fmt(5))") ///
    keep(rain_p99_365d L1_rain_p99 nasa_p99 L1_nasa_p99 ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

keep if nasa_sample
save "`out'/independent_weather_source_analysis_sample.dta", replace
log close
exit, clear
