version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local nasa "`proj'/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2/nasa_city_year_extreme_rain_1981_2025.csv"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/full_nasa_measurement_robustness.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

tempfile nw
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
keep province city year nasa_p99 nasa_p95 nasa_total_mm
isid province city year
egen long ncity_id = group(province city)
xtset ncity_id year
gen double L1_nasa_p99 = L1.nasa_p99
gen double L1_nasa_p95 = L1.nasa_p95
gen double L2_nasa_p99 = L2.nasa_p99
keep province city year L1_nasa_p99 L1_nasa_p95 L2_nasa_p99
save `nw'

use "`src'", clear
merge m:1 province city year using `nw', gen(_merge_nasa)
tab _merge_nasa if full_control_sample, missing
gen byte nasa_sample = full_control_sample & _merge_nasa == 3 & !missing(L1_nasa_p99)
count if nasa_sample
display as result "Full NASA common-support N = " r(N)
summarize year if nasa_sample
display as result "NASA year range = " r(min) " to " r(max)

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
eststo clear
reghdfe ln_premium L1_rain_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo E1_era5
reghdfe ln_premium L1_nasa_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo N1_nasa_p99
reghdfe ln_premium L1_nasa_p95 `all_controls' if nasa_sample & !missing(L1_nasa_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo N2_nasa_p95
reghdfe ln_premium L1_nasa_p99 L2_nasa_p99 `all_controls' if nasa_sample & !missing(L2_nasa_p99), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo N3_nasa_dynamic
reghdfe ln_premium L1_rain_p99 L1_nasa_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo N4_both_sources

esttab E1_era5 N1_nasa_p99 N2_nasa_p95 N3_nasa_dynamic N4_both_sources using "`out'/table_5_full_nasa_measurement_robustness.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_rain_p99 L1_nasa_p99 L1_nasa_p95 L2_nasa_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
file open reg using "`out'/full_nasa_measurement_registry.txt", write replace
foreach m in E1_era5 N1_nasa_p99 N2_nasa_p95 N3_nasa_dynamic N4_both_sources {
 estimates restore `m'
 file write reg "`m' N=" %12.0f (e(N)) _n
 foreach v in L1_rain_p99 L1_nasa_p99 L1_nasa_p95 L2_nasa_p99 {
  capture scalar b = _b[`v']
  if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
 }
}
file close reg
log close
exit, clear
