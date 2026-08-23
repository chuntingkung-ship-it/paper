version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Independent weather-source test for the frozen city-market-reallocation
* model.  NASA POWER/MERRA-2 is a city-point measure and is therefore a
* robustness comparison only; ERA5-Land city-area aggregation remains the
* primary exposure.  The two specifications use the exact same controls,
* FE, clustering, and common support.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local nasa "`proj'/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2/nasa_city_year_extreme_rain_1981_2025.csv"
local out "`proj'/04_outputs/BOM_城市市场份额_独立天气源_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/city_share_independent_weather_source.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* Compute the NASA lag before combining with the insurer-city panel.
tempfile nasa_panel
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
keep province city year nasa_p99 nasa_p95 nasa_total_mm
isid province city year
egen long nasa_city_id = group(province city)
xtset nasa_city_id year
gen double L1_nasa_p99 = L1.nasa_p99
gen double L1_nasa_p95 = L1.nasa_p95
keep province city year nasa_p99 nasa_p95 nasa_total_mm L1_nasa_p99 L1_nasa_p95
save `nasa_panel'

use "`src'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
merge m:1 province city year using `nasa_panel', gen(_merge_nasa)
gen byte nasa_match = _merge_nasa == 3
gen byte nasa_sample = full_control_sample & nasa_match & !missing(ln_city_share, L1_rain_p99, L1_nasa_p99)

display as text "=== NASA POWER COMMON-SUPPORT AUDIT ==="
count
local input_rows = r(N)
count if nasa_match
local matched_rows = r(N)
count if nasa_sample
local analytic_rows = r(N)
quietly summarize year if nasa_sample
display as result "Common-support years = " r(min) " to " r(max)
egen byte tag_city = tag(city_id) if nasa_sample
egen byte tag_insurer = tag(insurer_id) if nasa_sample
count if tag_city
local ncity = r(N)
count if tag_insurer
local ninsurer = r(N)
quietly correlate L1_rain_p99 L1_nasa_p99 if nasa_sample
matrix CC = r(C)
scalar corr_p99 = CC[1,2]
display as result "L1 ERA5/NASA P99 correlation = " %9.4f corr_p99

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"

eststo clear
reghdfe ln_city_share L1_rain_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo ERA5_common
reghdfe ln_city_share L1_nasa_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo NASA_common
reghdfe ln_city_share L1_nasa_p95 `all_controls' if nasa_sample & !missing(L1_nasa_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo NASA_p95

esttab ERA5_common NASA_common NASA_p95 using "`out'/Table_10_independent_weather_source.csv", replace csv ///
    mtitles("ERA5共同样本P99" "NASA共同样本P99" "NASA共同样本P95") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 L1_nasa_p99 L1_nasa_p95) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab ERA5_common NASA_common NASA_p95 using "`out'/Table_10_independent_weather_source.tex", replace booktabs label ///
    mtitles("ERA5共同样本P99" "NASA共同样本P99" "NASA共同样本P95") ///
    cells("b(star fmt(4)) se(par fmt(4))") ///
    keep(L1_rain_p99 L1_nasa_p99 L1_nasa_p95) ///
    stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("三列使用同一预设控制组、公司×城市、公司×年份和省份×年份固定效应；标准误按城市和保险公司双向聚类。" "NASA POWER 为 MERRA-2 城市中心点测度，仅用于独立来源比较，不能替代 ERA5-Land 城市面域聚合主测度。")

file open audit using "`out'/nasa_measurement_audit.txt", write replace
file write audit "input_rows=" %12.0f (`input_rows') _n
file write audit "nasa_matched_rows=" %12.0f (`matched_rows') _n
file write audit "nasa_match_rate=" %10.6f (`matched_rows'/`input_rows') _n
file write audit "analytic_rows=" %12.0f (`analytic_rows') _n
file write audit "analytic_cities=" %12.0f (`ncity') _n
file write audit "analytic_insurers=" %12.0f (`ninsurer') _n
file write audit "era5_nasa_lag_p99_correlation=" %10.6f (corr_p99) _n
foreach m in ERA5_common NASA_common NASA_p95 {
    estimates restore `m'
    file write audit "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in L1_rain_p99 L1_nasa_p99 L1_nasa_p95 {
        capture scalar bb = _b[`v']
        if !_rc file write audit "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file close audit

keep if nasa_sample
save "`out'/nasa_independent_weather_analysis_sample.dta", replace
log close
exit, clear
