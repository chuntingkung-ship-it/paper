version 19.5
clear all
set more off
set linesize 255

* This script contains auxiliary evidence only.  The primary model remains the
* no-interaction market-share regression in 88/94.  Lagged claims are a
* post-shock channel variable and are never included in the baseline model.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/channel_and_heterogeneity.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
isid ic_id year
gen double ln_city_share = ln(city_share) if city_share > 0
xtset ic_id year
gen double L1_asinh_claims = L1.asinh_claims

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
gen byte base_share_sample = full_control_sample & !missing(ln_city_share)

* Channel diagnostic: prior-year claims are downstream of prior-year rain.
* It therefore diagnoses the loss-pressure path; it is not a causal mediation
* estimator and column (2) must not be described as the primary estimate.
gen byte channel_sample = base_share_sample & !missing(L1_asinh_claims)
eststo clear
reghdfe ln_city_share L1_asinh_claims `all_controls' if channel_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C1_lag_claims
reghdfe ln_city_share L1_rain_p99 L1_asinh_claims `all_controls' if channel_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo C2_rain_and_claims

* Theory-led heterogeneity.  Assets are measured two years before the outcome.
* The interaction is permitted only here, where it tests capital-buffer
* heterogeneity; it is not inserted into the no-interaction baseline.
capture confirm variable assets_million_rmb
if _rc exit 499
preserve
bys insurer_id year: egen double insurer_assets = max(assets_million_rmb)
keep insurer_id year insurer_assets
bys insurer_id year: keep if _n == 1
isid insurer_id year
xtset insurer_id year
gen double L2_ln_assets = ln(L2.insurer_assets) if L2.insurer_assets > 0
keep insurer_id year L2_ln_assets
tempfile assets
save `assets'
restore
merge m:1 insurer_id year using `assets', assert(match) nogen
quietly summarize L2_ln_assets if base_share_sample, detail
scalar asset_median = r(p50)
gen byte high_assets = L2_ln_assets >= asset_median if !missing(L2_ln_assets)
gen byte hetero_sample = base_share_sample & !missing(L2_ln_assets,high_assets)
reghdfe ln_city_share c.L1_rain_p99##i.high_assets `all_controls' if hetero_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H1_asset_interaction
lincom L1_rain_p99 + 1.high_assets#c.L1_rain_p99
scalar high_b = r(estimate)
scalar high_se = r(se)
scalar high_p = r(p)
estimates restore H1_asset_interaction
scalar low_b = _b[L1_rain_p99]
scalar low_se = _se[L1_rain_p99]
scalar low_p = 2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))
scalar diff_b = _b[1.high_assets#c.L1_rain_p99]
scalar diff_se = _se[1.high_assets#c.L1_rain_p99]
scalar diff_p = 2*ttail(e(df_r),abs(_b[1.high_assets#c.L1_rain_p99]/_se[1.high_assets#c.L1_rain_p99]))

esttab C1_lag_claims C2_rain_and_claims H1_asset_interaction using "`out'/Table_3_channel_and_heterogeneity.csv", replace csv ///
    mtitles("滞后赔款诊断" "雨量与滞后赔款" "资本缓冲异质性") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_asinh_claims L1_rain_p99 1.high_assets#c.L1_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab C1_lag_claims C2_rain_and_claims H1_asset_interaction using "`out'/Table_3_channel_and_heterogeneity.tex", replace booktabs label ///
    mtitles("滞后赔款诊断" "雨量与滞后赔款" "资本缓冲异质性") ///
    cells("b(star fmt(4)) se(par fmt(4))") ///
    keep(L1_asinh_claims L1_rain_p99 1.high_assets#c.L1_rain_p99) ///
    stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("列(1)和列(2)中的滞后赔款是冲击后的通道变量，仅作描述性机制诊断，不属于基准控制。" "列(3)的交乘只用于两年前资本缓冲的异质性检验；基准回归不含交乘项。" "所有列吸收公司×城市、公司×年和省份×年固定效应，标准误按城市和保险公司双向聚类。")

file open reg using "`out'/channel_and_heterogeneity_registry.txt", write replace
estimates restore C1_lag_claims
file write reg "C1 lagged-claims diagnostic: N=" %12.0f (e(N)) " b_claim=" %12.8f (_b[L1_asinh_claims]) " se=" %12.8f (_se[L1_asinh_claims]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_asinh_claims]/_se[L1_asinh_claims]))) _n
estimates restore C2_rain_and_claims
file write reg "C2 post-treatment conditioned diagnostic: N=" %12.0f (e(N)) " b_rain=" %12.8f (_b[L1_rain_p99]) " se_rain=" %12.8f (_se[L1_rain_p99]) " p_rain=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) " b_claim=" %12.8f (_b[L1_asinh_claims]) " se_claim=" %12.8f (_se[L1_asinh_claims]) " p_claim=" %10.6f (2*ttail(e(df_r),abs(_b[L1_asinh_claims]/_se[L1_asinh_claims]))) _n
file write reg "H1 asset-interaction: median_log_assets=" %12.6f (asset_median) " N=" %12.0f (e(N)) _n
file write reg "  low-assets rain slope=" %12.8f (low_b) " se=" %12.8f (low_se) " p=" %10.6f (low_p) _n
file write reg "  high-assets rain slope=" %12.8f (high_b) " se=" %12.8f (high_se) " p=" %10.6f (high_p) _n
file write reg "  slope difference (high-low)=" %12.8f (diff_b) " se=" %12.8f (diff_se) " p=" %10.6f (diff_p) _n
file write reg "Interpretation: channel regressions are post-treatment descriptive diagnostics; no causal mediation claim is permitted." _n
file close reg

log close
exit, clear
