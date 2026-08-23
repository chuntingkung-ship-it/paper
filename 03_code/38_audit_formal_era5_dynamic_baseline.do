version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
capture mkdir "`out'"
log using "`out'/formal_era5_dynamic_audit.log", text replace

display as text "=== FORMAL ERA5-LAND DYNAMIC BASELINE AUDIT ==="

* Formal city-year weather contract.
import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v2/era5_land_city_year_extreme_rain_1981_2024.csv", clear varnames(1) encoding(UTF-8)
rename rain_p99_365d rain_p99
rename rain_p95_365d rain_p95
rename insurance_province province_era5
isid city year
count
display as text "Formal weather city-years: " r(N)
egen weather_city_id = group(city)
xtset weather_city_id year
gen rain_p99_l1 = L1.rain_p99
gen rain_p99_l2 = L2.rain_p99
gen rain_p99_f1 = F1.rain_p99
gen rain_p99_f2 = F2.rain_p99
gen rain_p95_l1 = L1.rain_p95
gen rain_p95_l2 = L2.rain_p95
keep city province_era5 year rain_p99 rain_p99_l1 rain_p99_l2 rain_p99_f1 rain_p99_f2 rain_p95 rain_p95_l1 rain_p95_l2 rain_total_mm mean_daily_precip_mm
tempfile weather
save `weather'

* Finite-land support is an ex-ante measurement boundary, not a result screen.
import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v2/era5_land_city_land_support_audit.csv", clear varnames(1) encoding(UTF-8)
rename insurance_province province_support
isid city
gen high_land_support = min_land_support >= 0.75
count if !high_land_support
display as text "Cities below 75% finite-land support: " r(N)
list province_support city min_land_support if !high_land_support, noobs abbreviate(24)
keep city province_support min_land_support max_land_support high_land_support
tempfile support
save `support'

* Insurance city-business panel; old route-diagnostic weather is discarded.
use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
* The route-diagnostic file has changed across builds; remove only fields that
* actually exist so the formal-weather audit is version tolerant.
foreach v in Rain_p99_365d Rain_p95_365d rain_total_mm mean_daily_precip_mm {
    capture drop `v'
}
isid insurer_code city year, missok
merge m:1 city year using `weather', gen(_merge_weather)
tab _merge_weather
count if _merge_weather == 1
display as text "Insurance rows not matched to formal ERA5 city-year: " r(N)
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather

merge m:1 city using `support', gen(_merge_support)
tab _merge_support
count if _merge_support == 1
display as text "Insurance rows not matched to land-support audit: " r(N)
assert _merge_support != 1
keep if _merge_support == 3
drop _merge_support

count if province != province_era5
display as text "Province mismatch versus formal weather: " r(N)
count if province != province_support
display as text "Province mismatch versus land-support audit: " r(N)

display as text "--- Identifiers and outcome validity ---"
count if missing(insurer_code)
display as text "Rows with missing insurer code: " r(N)
count if premium_total_mn <= 0 | missing(premium_total_mn)
display as text "Nonpositive/missing premium rows: " r(N)
count if claims_total_mn < 0 & !missing(claims_total_mn)
display as text "Negative claim rows: " r(N)
count if missing(claims_total_mn)
display as text "Missing claim rows: " r(N)
count if claims_total_mn == 0
display as text "Zero claim rows: " r(N)

gen loss_ratio = claims_total_mn / premium_total_mn if premium_total_mn > 0 & claims_total_mn >= 0 & !missing(claims_total_mn)
gen asinh_loss_ratio = asinh(loss_ratio) if !missing(loss_ratio)
gen ln_loss_ratio = ln(loss_ratio) if loss_ratio > 0
gen asinh_claims = asinh(claims_total_mn) if claims_total_mn >= 0 & !missing(claims_total_mn)
gen ln_premium = ln(premium_total_mn) if premium_total_mn > 0
summarize loss_ratio asinh_loss_ratio ln_loss_ratio asinh_claims ln_premium, detail

display as text "--- Fixed-effect and dynamic sample support ---"
drop if missing(insurer_code)
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)
count if !missing(loss_ratio, rain_p99, rain_p99_l1, rain_p99_l2)
display as text "Complete P99 distributed-lag loss-ratio rows: " r(N)
count if !missing(loss_ratio, rain_p95, rain_p95_l1, rain_p95_l2)
display as text "Complete P95 distributed-lag loss-ratio rows: " r(N)
count if !missing(loss_ratio, rain_p99, rain_p99_l1, rain_p99_l2) & high_land_support
display as text "High-land-support P99 rows: " r(N)

* Verify treatment variation survives the locked fixed effects.
reghdfe rain_p99 if !missing(loss_ratio, rain_p99, rain_p99_l1, rain_p99_l2), absorb(ic_id iy_id py_id) resid(rain_p99_resid) vce(cluster city_id)
summarize rain_p99_resid, detail
count if abs(rain_p99_resid) > 1e-10 & !missing(rain_p99_resid)
display as text "Rows with surviving P99 variation: " r(N)

compress
save "`out'/formal_era5_dynamic_analysis_panel.dta", replace
display as text "Saved audited analysis panel."
display as text "=== AUDIT END ==="
log close
exit, clear
