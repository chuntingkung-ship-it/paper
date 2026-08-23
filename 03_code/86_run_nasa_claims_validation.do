version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local nasa "`proj'/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2/nasa_city_year_extreme_rain_1981_2025.csv"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/nasa_claims_validation.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499
tempfile nw
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
keep province city year nasa_p99 nasa_p95
isid province city year
save `nw'
use "`src'", clear
merge m:1 province city year using `nw', gen(_merge_nasa)
gen byte sample = full_control_sample & _merge_nasa == 3 & !missing(asinh_claims, rain_p99_365d, nasa_p99)
count if sample
display as result "Claims NASA common-support N = " r(N)
local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
eststo clear
reghdfe asinh_claims rain_p99_365d `all_controls' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C1_era5
reghdfe asinh_claims nasa_p99 `all_controls' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C2_nasa
reghdfe asinh_claims rain_p99_365d nasa_p99 `all_controls' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C3_both
esttab C1_era5 C2_nasa C3_both using "`out'/table_6_nasa_claims_validation.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(rain_p99_365d nasa_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
file open reg using "`out'/nasa_claims_registry.txt", write replace
foreach m in C1_era5 C2_nasa C3_both {
 estimates restore `m'
 file write reg "`m' N=" %12.0f (e(N)) _n
 foreach v in rain_p99_365d nasa_p99 {
  capture scalar b = _b[`v']
  if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
 }
}
file close reg
log close
exit, clear
