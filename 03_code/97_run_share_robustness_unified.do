version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture log close _all
log using "`out'/share_robustness_unified.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499
use "`src'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
gen byte sample = full_control_sample & !missing(ln_city_share)
eststo clear
reghdfe ln_city_share L1_rain_p99 if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R1_nocontrol
reghdfe ln_city_share L1_rain_p99 `all_controls' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R2_full_p99
reghdfe ln_city_share L1_rain_p95 `all_controls' if sample & !missing(L1_rain_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R3_p95
reghdfe ln_city_share L1_rain_gt50 `all_controls' if sample & !missing(L1_rain_gt50), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R4_gt50
esttab R1_nocontrol R2_full_p99 R3_p95 R4_gt50 using "`out'/Table_4_share_robustness.csv", replace csv ///
    mtitles("无控制P99" "完整控制P99" "P95阈值" "50mm阈值") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 L1_rain_p95 L1_rain_gt50) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab R1_nocontrol R2_full_p99 R3_p95 R4_gt50 using "`out'/Table_4_share_robustness.tex", replace booktabs label ///
    mtitles("无控制P99" "完整控制P99" "P95阈值" "50mm阈值") ///
    cells("b(star fmt(4)) se(par fmt(4))") ///
    keep(L1_rain_p99 L1_rain_p95 L1_rain_gt50) ///
    stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("列(2)为主回归；列(1)、列(3)和列(4)分别用于控制变量、阈值和暴露定义稳健性。" "所有列吸收公司×城市、公司×年和省份×年固定效应，标准误按城市和保险公司双向聚类。")
file open reg using "`out'/share_robustness_registry.txt", write replace
foreach m in R1_nocontrol R2_full_p99 R3_p95 R4_gt50 {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) _n
    foreach v in L1_rain_p99 L1_rain_p95 L1_rain_gt50 {
        capture scalar b = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file close reg
log close
exit, clear
