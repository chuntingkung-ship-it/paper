version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/capital_buffer_heterogeneity.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499
use "`src'", clear
capture confirm variable assets_million_rmb
if _rc {
    display as error "assets_million_rmb is unavailable; capital heterogeneity is not estimated."
    log close
    exit 499
}
gen double ln_city_share = ln(city_share) if city_share > 0
preserve
bys insurer_id year: egen double insurer_assets = max(assets_million_rmb)
keep insurer_id year insurer_assets
bys insurer_id year: keep if _n == 1
isid insurer_id year
xtset insurer_id year
gen double L2_ln_assets = ln(L2.insurer_assets) if L2.insurer_assets > 0
keep insurer_id year L2_ln_assets
tempfile asset_lag
save `asset_lag'
restore
merge m:1 insurer_id year using `asset_lag', assert(match) nogen
summarize L2_ln_assets if full_control_sample, detail
scalar asset_median = r(p50)
gen byte high_assets = L2_ln_assets >= asset_median if !missing(L2_ln_assets)
gen byte sample = full_control_sample & !missing(ln_city_share,L2_ln_assets)
local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
eststo clear
reghdfe ln_city_share L1_rain_p99 `all_controls' if sample & high_assets == 1, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H1_high_assets
reghdfe ln_city_share L1_rain_p99 `all_controls' if sample & high_assets == 0, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H2_low_assets
esttab H1_high_assets H2_low_assets using "`out'/table_11_capital_buffer_heterogeneity.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
file open reg using "`out'/capital_buffer_registry.txt", write replace
file write reg "Asset median (log million RMB) = " %12.6f (asset_median) _n
foreach m in H1_high_assets H2_low_assets {
 estimates restore `m'
 file write reg "`m' N=" %12.0f (e(N)) " b=" %12.8f (_b[L1_rain_p99]) " se=" %12.8f (_se[L1_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) _n
}
file close reg
log close
exit, clear
