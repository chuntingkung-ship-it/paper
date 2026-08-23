version 17
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local panel "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_长期城市财险结果_2005_2024"
capture mkdir "`out'"
log using "`out'/long_city_premium_claims.log", text replace

* Unique observed company-city-year panel already built locally.
use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year
rename province_name province
rename city_name_key city

* Authoritative local ERA5-Land city rainfall.
import delimited using "`rain'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_p99_365d rain_p95_365d rain_total_mm mean_daily_precip_mm
isid province city year
tempfile rainpanel
save `rainpanel'

use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year
rename province_name province
rename city_name_key city
merge m:1 province city year using `rainpanel'
count if _merge == 1
display as text "Unmatched observed insurer-city-year records without local ERA5 city coverage = " r(N)
keep if _merge == 3
drop _merge

* Keep only positive observed business for log outcomes; do not infer zeros from missing rows.
keep if city_premium_million_rmb > 0
egen insurer_id = group(insurer_code)
egen city_id = group(province city)
egen ic_id = group(insurer_id city_id)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)
sort ic_id year

gen ln_premium = ln(city_premium_million_rmb)
gen asinh_claims = asinh(city_claims_paid_million_rmb) if city_claims_paid_million_rmb >= 0
gen claim_ratio = city_claims_paid_million_rmb / city_premium_million_rmb if city_claims_paid_million_rmb >= 0
gen asinh_claim_ratio = asinh(claim_ratio) if !missing(claim_ratio)

by ic_id: gen L1_rain_p99 = rain_p99_365d[_n-1] if year[_n-1] == year - 1
by ic_id: gen L1_rain_p95 = rain_p95_365d[_n-1] if year[_n-1] == year - 1
by ic_id: gen L2_ln_premium = ln_premium[_n-2] if year[_n-2] == year - 2
by ic_id: gen L2_claim_ratio = claim_ratio[_n-2] if year[_n-2] == year - 2

* City-year market controls, constructed only from observed positive business records.
bys city_id year: egen city_premium_total = total(city_premium_million_rmb)
gen city_share = city_premium_million_rmb / city_premium_total if city_premium_total > 0
bys city_id year: egen city_hhi = total(city_share^2)
gen ln_city_premium_total = ln(city_premium_total)
preserve
keep city_id year ln_city_premium_total city_hhi
bys city_id year: keep if _n == 1
sort city_id year
by city_id: gen L2_ln_city_premium = ln_city_premium_total[_n-2] if year[_n-2] == year - 2
by city_id: gen L2_city_hhi = city_hhi[_n-2] if year[_n-2] == year - 2
keep city_id year L2_ln_city_premium L2_city_hhi
tempfile citycontrols
save `citycontrols'
restore
merge m:1 city_id year using `citycontrols', assert(match) nogen

gen long_sample = year >= 2006 & year <= 2024 & !missing(L1_rain_p99)
gen common_controls = long_sample & !missing(L2_ln_premium, L2_claim_ratio, L2_ln_city_premium, L2_city_hhi)
count if long_sample
display as result "Long premium sample N = " r(N)
count if common_controls
display as result "Long premium common-control sample N = " r(N)
sum year ln_premium asinh_claims asinh_claim_ratio L1_rain_p99 if long_sample

eststo clear
reghdfe ln_premium L1_rain_p99 if long_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo premium_base
reghdfe ln_premium L1_rain_p95 if long_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo premium_p95
reghdfe asinh_claims L1_rain_p99 if long_sample & !missing(asinh_claims), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo claims_base
reghdfe asinh_claim_ratio L1_rain_p99 if long_sample & !missing(asinh_claim_ratio), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo ratio_base

* Predetermined controls are a separate specification, not the baseline.
reghdfe ln_premium L1_rain_p99 L2_ln_premium L2_claim_ratio L2_ln_city_premium L2_city_hhi if common_controls, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo premium_controls
reghdfe asinh_claims L1_rain_p99 L2_ln_premium L2_claim_ratio L2_ln_city_premium L2_city_hhi if common_controls & !missing(asinh_claims), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo claims_controls

esttab premium_base premium_p95 claims_base ratio_base premium_controls claims_controls using "`out'/long_city_premium_claims.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_rain_p99 L1_rain_p95 L2_ln_premium L2_claim_ratio L2_ln_city_premium L2_city_hhi) stats(N r2_a, labels("N" "Adj. R2"))
save "`out'/long_city_premium_claims_analysis.dta", replace
log close
exit, clear
