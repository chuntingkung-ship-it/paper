version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/market_share_dynamic_wildbootstrap.log", text replace
capture which reghdfe
if _rc exit 499
use "`src'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
gen byte sample = full_control_sample & !missing(ln_city_share)
gen byte sample_dynamic = sample & !missing(F1_rain_p99,L2_rain_p99)
reghdfe ln_city_share L1_rain_p99 `all_controls' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store B1_main
* boottest cannot run after this three-way reghdfe absorption.  Do not silently
* substitute a weaker FE model merely to obtain a bootstrap p-value; retain the
* two-way clustered inference and disclose the limitation in the paper.
reghdfe ln_city_share L1_rain_p99 L2_rain_p99 F1_rain_p99 `all_controls' if sample_dynamic, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store D1_dynamic
reghdfe ln_city_share L1_rain_p99 if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store B2_nocontrol
esttab B1_main B2_nocontrol D1_dynamic using "`out'/table_10_market_share_dynamic.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_rain_p99 L2_rain_p99 F1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
file open reg using "`out'/market_share_dynamic_registry.txt", write replace
foreach m in B1_main B2_nocontrol D1_dynamic {
 estimates restore `m'
 file write reg "`m' N=" %12.0f (e(N)) _n
 foreach v in L1_rain_p99 L2_rain_p99 F1_rain_p99 {
  capture scalar b = _b[`v']
  if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
 }
}
file close reg
log close
exit, clear
