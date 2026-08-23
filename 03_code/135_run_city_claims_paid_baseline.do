version 19.5
clear all
set more off
set linesize 255

* Frozen by 2026-08-20_BOM_极端降雨与财险公司城市赔款支出_主回归合同.md.
* Do not alter the outcome, p99 shock, lag window, controls, FE, or sample to
* respond to the estimates produced by this file.

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local panel "`root'/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local weather "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_城市赔款支出基准回归_20260820"
cap mkdir "`out'"
log using "`out'/city_claims_paid_baseline.log", text replace

display as text "=== FROZEN CITY-INSURER PAID-CLAIMS BASELINE ==="
display as text "Contract: 2026-08-20_BOM_极端降雨与财险公司城市赔款支出_主回归合同.md"

* Weather contract: one city-province-year row, ERA5-Land baseline p99 days.
tempfile rain company_lags
import delimited using "`weather'", clear varnames(1) encoding(utf-8)
rename city city_name_key
rename insurance_province province_name
isid city_name_key province_name year
egen long rain_city_id = group(province_name city_name_key)
xtset rain_city_id year
gen double L1_rain_p99 = L1.rain_p99_365d
keep city_name_key province_name year rain_p99_365d L1_rain_p99 rain_p95_365d rain_gt50_grid_aw_365d rain_total_mm
save `rain', replace

use "`panel'", clear
assert !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year

* Create insurer-year lags in a true insurer-year file, never by sorting the
* repeated city rows. All city rows must agree on the reported company values.
preserve
keep insurer_code year national_premium_million_rmb assets_million_rmb equity_million_rmb capital_ratio_equity_assets
bysort insurer_code year: egen byte _np_n = nvals(national_premium_million_rmb)
bysort insurer_code year: egen byte _assets_n = nvals(assets_million_rmb)
bysort insurer_code year: egen byte _equity_n = nvals(equity_million_rmb)
assert _np_n <= 1 if !missing(_np_n)
assert _assets_n <= 1 if !missing(_assets_n)
assert _equity_n <= 1 if !missing(_equity_n)
collapse (firstnm) national_premium_million_rmb assets_million_rmb equity_million_rmb capital_ratio_equity_assets, by(insurer_code year)
isid insurer_code year
egen long insurer_id = group(insurer_code)
xtset insurer_id year
gen double national_premium_lag1_mn = L1.national_premium_million_rmb
gen double ln_national_premium_lag1 = ln(national_premium_lag1_mn) if national_premium_lag1_mn > 0
keep insurer_code year ln_national_premium_lag1
save `company_lags', replace
restore

merge m:1 insurer_code year using `company_lags', assert(master match) nogen
merge m:1 city_name_key province_name year using `rain', keep(master match) gen(_merge_weather)
tab _merge_weather
preserve
keep if _merge_weather != 3
keep insurer_code province_name city_name_key year _merge_weather
duplicates drop
sort province_name city_name_key year insurer_code
export delimited using "`out'/weather_unmatched_keys.csv", replace
restore

egen long insurer_city_id = group(insurer_code province_name city_name_key)
egen long city_id = group(province_name city_name_key)
xtset insurer_city_id year
gen double city_premium_lag1_mn = L1.city_premium_million_rmb
gen double ln_city_premium_lag1 = ln(city_premium_lag1_mn) if city_premium_lag1_mn > 0
gen double asinh_paid_claims = asinh(city_claims_paid_million_rmb) if city_claims_paid_million_rmb >= 0
gen byte claims_negative_adjustment = city_claims_paid_million_rmb < 0 if !missing(city_claims_paid_million_rmb)

gen byte main_sample = _merge_weather == 3 & inrange(year, 2009, 2023) & ///
    !missing(asinh_paid_claims, rain_p99_365d, L1_rain_p99, ln_city_premium_lag1, ///
             ln_national_premium_lag1, capital_ratio_lag1) & claims_negative_adjustment != 1

count if main_sample
display as result "Frozen baseline N = " r(N)
quietly count if main_sample
assert r(N) > 0
foreach v in rain_p99_365d L1_rain_p99 asinh_paid_claims ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1 {
    summarize `v' if main_sample, detail
}
egen byte tag_city = tag(city_id) if main_sample
egen byte tag_insurer = tag(insurer_code) if main_sample
count if tag_city
display as result "Baseline cities = " r(N)
count if tag_insurer
display as result "Baseline insurers = " r(N)
drop tag_city tag_insurer

capture which reghdfe
if _rc {
    display as error "reghdfe is required for the frozen fixed-effect specification."
    exit 499
}

local controls "ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1"
reghdfe asinh_paid_claims rain_p99_365d L1_rain_p99 `controls' if main_sample, ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store baseline_twocluster
lincom rain_p99_365d + L1_rain_p99
scalar joint_b_tw = r(estimate)
scalar joint_p_tw = r(p)

reghdfe asinh_paid_claims rain_p99_365d L1_rain_p99 `controls' if main_sample, ///
    absorb(insurer_city_id year) vce(cluster city_id)
estimates store baseline_citycluster
lincom rain_p99_365d + L1_rain_p99
scalar joint_b_city = r(estimate)
scalar joint_p_city = r(p)

esttab baseline_twocluster baseline_citycluster using "`out'/table_1_frozen_baseline.csv", replace csv ///
    cells("b(star fmt(5)) se(par fmt(5))") ///
    keep(rain_p99_365d L1_rain_p99 ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

file open fh using "`out'/joint_effects.txt", write replace text
file write fh "Specification,Joint effect (current + lag1),p-value" _n
file write fh "City and insurer two-way clustered," %12.8f (joint_b_tw) "," %10.6f (joint_p_tw) _n
file write fh "City clustered," %12.8f (joint_b_city) "," %10.6f (joint_p_city) _n
file close fh

keep if main_sample
keep insurer_code province_name city_name_key year city_id insurer_city_id ///
    city_claims_paid_million_rmb asinh_paid_claims rain_p99_365d L1_rain_p99 ///
    ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1
isid insurer_code province_name city_name_key year
save "`out'/frozen_baseline_analysis_sample.dta", replace

display as text "=== END FROZEN BASELINE ==="
log close
exit, clear
