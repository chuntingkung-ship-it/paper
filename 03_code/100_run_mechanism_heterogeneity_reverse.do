version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* This file completes the three missing links in the paper's evidence chain:
* (i) physical-loss and quantity/average-rate decomposition;
* (ii) theory-led subgroup slope differences; and
* (iii) a formal reverse-causality test in which current physical rainfall is
*     the dependent variable.  Interactions appear only in subgroup tests.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/mechanism_heterogeneity_reverse.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
isid ic_id year
xtset ic_id year

gen double ln_city_share = ln(city_share) if city_share > 0
gen double L1_ln_city_share = L1.ln_city_share
gen double L1_ln_premium = L1.ln_premium
gen double ln_city_premium = ln(city_premium_total) if city_premium_total > 0
gen double L1_ln_city_premium = L1.ln_city_premium

* source_031 is the field-map verified insurance amount (100 million RMB).
* It is a string in part of the historical export; real("") preserves those
* missing observations rather than silently treating them as zero.  The
* premium/amount ratio is an aggregate average price, not a contract rate.
gen double insured_amount_100m = real(source_031)
gen double ln_insured_amount = ln(insured_amount_100m) if insured_amount_100m > 0
gen double ln_avg_premium_rate = ln(city_premium_million_rmb/(insured_amount_100m*100)) if city_premium_million_rmb > 0 & insured_amount_100m > 0
gen double L1_ln_insured_amount = L1.ln_insured_amount
gen double L1_ln_avg_premium_rate = L1.ln_avg_premium_rate

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
gen byte base_share_sample = full_control_sample & !missing(ln_city_share,L1_rain_p99)

* Build the insurer-level lagged asset buffer exactly as in the prior audit.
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

* Ex ante medians are calculated within the common-support sample.
quietly summarize L2_ln_assets if base_share_sample, detail
scalar asset_median = r(p50)
quietly summarize L2_city_hhi if base_share_sample, detail
scalar hhi_median = r(p50)
quietly summarize L2_ln_premium if base_share_sample, detail
scalar relation_median = r(p50)
quietly summarize L2_share_source_007 if base_share_sample, detail
scalar property_mix_median = r(p50)
quietly summarize L2_share_source_008 if base_share_sample, detail
scalar motor_mix_median = r(p50)
gen byte high_assets = L2_ln_assets >= asset_median if !missing(L2_ln_assets)
gen byte high_hhi = L2_city_hhi >= hhi_median if !missing(L2_city_hhi)
gen byte strong_relation = L2_ln_premium >= relation_median if !missing(L2_ln_premium)
gen byte high_property_mix = L2_share_source_007 >= property_mix_median if !missing(L2_share_source_007)
gen byte high_motor_mix = L2_share_source_008 >= motor_mix_median if !missing(L2_share_source_008)

* ---------- Mechanism: loss realization, quantity and average-rate margins ----------
eststo clear
reghdfe asinh_claims rain_p99_365d `all_controls' if full_control_sample & !missing(asinh_claims), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo K1_claims
reghdfe asinh_claim_ratio rain_p99_365d `all_controls' if full_control_sample & !missing(asinh_claim_ratio), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo K2_claim_ratio
reghdfe ln_premium L1_rain_p99 `all_controls' if base_share_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo K3_premium
reghdfe ln_insured_amount L1_rain_p99 `all_controls' if base_share_sample & !missing(ln_insured_amount), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo K4_insured_amount
reghdfe ln_avg_premium_rate L1_rain_p99 `all_controls' if base_share_sample & !missing(ln_avg_premium_rate), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo K5_avg_rate
reghdfe ln_city_premium L1_rain_p99 `all_controls' if base_share_sample & !missing(ln_city_premium), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo K6_city_total

esttab K1_claims K2_claim_ratio K3_premium K4_insured_amount K5_avg_rate K6_city_total using "`out'/Table_5_mechanism_decomposition.csv", replace csv ///
    mtitles("当期赔款" "赔款率" "公司—城市保费" "保险金额" "聚合平均费率" "城市总保费") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(rain_p99_365d L1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab K1_claims K2_claim_ratio K3_premium K4_insured_amount K5_avg_rate K6_city_total using "`out'/Table_5_mechanism_decomposition.tex", replace booktabs label ///
    mtitles("当期赔款" "赔款率" "公司—城市保费" "保险金额" "聚合平均费率" "城市总保费") ///
    cells("b(star fmt(4)) se(par fmt(4))") keep(rain_p99_365d L1_rain_p99) stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("当期赔款和赔款率使用当期降雨，是物理风险实现验证；其余列使用灾前一年降雨解释下一年结果。" "保险金额单位为亿元；聚合平均费率为保费除以保险金额，不能解释为合同费率。" "所有列吸收公司×城市、公司×年和省份×年固定效应，标准误按城市与保险公司双向聚类。")

* ---------- Heterogeneity: interactions are used only for slope-difference tests ----------
reghdfe ln_city_share c.L1_rain_p99##i.high_assets `all_controls' if base_share_sample & !missing(high_assets), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H1_assets
reghdfe ln_city_share c.L1_rain_p99##i.high_hhi `all_controls' if base_share_sample & !missing(high_hhi), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H2_hhi
reghdfe ln_city_share c.L1_rain_p99##i.strong_relation `all_controls' if base_share_sample & !missing(strong_relation), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H3_relation
reghdfe ln_city_share c.L1_rain_p99##i.high_property_mix `all_controls' if base_share_sample & !missing(high_property_mix), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H4_property_mix
reghdfe ln_city_share c.L1_rain_p99##i.high_motor_mix `all_controls' if base_share_sample & !missing(high_motor_mix), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo H5_motor_mix

esttab H1_assets H2_hhi H3_relation H4_property_mix H5_motor_mix using "`out'/Table_6_theory_heterogeneity.csv", replace csv ///
    mtitles("资产缓冲" "市场集中度" "既有关系强度" "企业财产险占比" "机动车险占比") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_rain_p99 1.high_assets#c.L1_rain_p99 1.high_hhi#c.L1_rain_p99 1.strong_relation#c.L1_rain_p99 1.high_property_mix#c.L1_rain_p99 1.high_motor_mix#c.L1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab H1_assets H2_hhi H3_relation H4_property_mix H5_motor_mix using "`out'/Table_6_theory_heterogeneity.tex", replace booktabs label ///
    mtitles("资产缓冲" "市场集中度" "既有关系强度" "企业财产险占比" "机动车险占比") ///
    cells("b(star fmt(4)) se(par fmt(4))") keep(L1_rain_p99 1.high_assets#c.L1_rain_p99 1.high_hhi#c.L1_rain_p99 1.strong_relation#c.L1_rain_p99 1.high_property_mix#c.L1_rain_p99 1.high_motor_mix#c.L1_rain_p99) stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("交乘项仅检验事前组间斜率差异；基准回归不含交乘项。分组变量均取灾前两年值并按共同支持样本中位数划分。" "企业财产险和机动车险来自地方版业务统计表的已核验险种字段；结果反映组合暴露差异，不等同于单一险种因果效应。" "固定效应与聚类方式同基准回归。")

* ---------- Reverse causality: business history predicts current weather? ----------
* Current physical rainfall is the dependent variable.  L1 business is measured
* before current weather; L1/L2 weather history and t-2 business conditions are
* included so the test is not driven by persistent city climate or business.
reghdfe rain_p99_365d L1_ln_city_share L1_rain_p99 `all_controls' if base_share_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo RC1_share_predicts_weather
reghdfe rain_p99_365d L1_ln_premium L1_rain_p99 `all_controls' if full_control_sample & !missing(L1_ln_premium), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo RC2_prem_weather
reghdfe ln_city_share L1_rain_p99 F1_rain_p99 `all_controls' if base_share_sample & !missing(F1_rain_p99), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo RC3_future_weather_placebo

esttab RC1_share_predicts_weather RC2_prem_weather RC3_future_weather_placebo using "`out'/Table_7_reverse_causality.csv", replace csv ///
    mtitles("当前降雨←滞后份额" "当前降雨←滞后保费" "未来降雨安慰剂") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_ln_city_share L1_ln_premium L1_rain_p99 F1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab RC1_share_predicts_weather RC2_prem_weather RC3_future_weather_placebo using "`out'/Table_7_reverse_causality.tex", replace booktabs label ///
    mtitles("当前降雨←滞后份额" "当前降雨←滞后保费" "未来降雨安慰剂") ///
    cells("b(star fmt(4)) se(par fmt(4))") keep(L1_ln_city_share L1_ln_premium L1_rain_p99 F1_rain_p99) stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("列(1)和列(2)以当前物理降雨为因变量；滞后业务不能在经济意义上生成当前降雨。" "列(3)保留原有未来天气安慰剂。所有列吸收公司×城市、公司×年和省份×年固定效应，并控制天气历史。")

* Human-readable registry: every claim is tied to a named specification and output.
file open reg using "`out'/mechanism_heterogeneity_reverse_registry.txt", write replace
file write reg "asset_median_log_assets=" %12.6f (asset_median) " hhi_median=" %12.6f (hhi_median) " relation_median=" %12.6f (relation_median) _n
file write reg "property_mix_median=" %12.6f (property_mix_median) " motor_mix_median=" %12.6f (motor_mix_median) _n
foreach m in K1_claims K2_claim_ratio K3_premium K4_insured_amount K5_avg_rate K6_city_total RC1_share_predicts_weather RC2_prem_weather RC3_future_weather_placebo {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in rain_p99_365d L1_rain_p99 L1_ln_city_share L1_ln_premium L1_rain_p99 F1_rain_p99 {
        capture scalar bb = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
foreach m in H1_assets H2_hhi H3_relation H4_property_mix H5_motor_mix {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) _n
    capture scalar bb = _b[L1_rain_p99]
    if !_rc file write reg "  low-group slope b=" %12.8f (_b[L1_rain_p99]) " se=" %12.8f (_se[L1_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) _n
    foreach v in 1.high_assets#c.L1_rain_p99 1.high_hhi#c.L1_rain_p99 1.strong_relation#c.L1_rain_p99 1.high_property_mix#c.L1_rain_p99 1.high_motor_mix#c.L1_rain_p99 {
        capture scalar bb = _b[`v']
        if !_rc file write reg "  slope difference `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
* Report both subgroup slopes and the Wald test of their difference.
file open hreg using "`out'/heterogeneity_slopes_registry.csv", write replace
file write hreg "spec,low_slope,low_se,high_slope,high_se,difference,diff_se,diff_p,N" _n
estimates restore H1_assets
lincom L1_rain_p99 + 1.high_assets#c.L1_rain_p99
file write hreg "assets," %12.8f (_b[L1_rain_p99]) "," %12.8f (_se[L1_rain_p99]) "," %12.8f (r(estimate)) "," %12.8f (r(se)) "," %12.8f (_b[1.high_assets#c.L1_rain_p99]) "," %12.8f (_se[1.high_assets#c.L1_rain_p99]) "," %10.6f (2*ttail(e(df_r),abs(_b[1.high_assets#c.L1_rain_p99]/_se[1.high_assets#c.L1_rain_p99]))) "," %12.0f (e(N)) _n
estimates restore H2_hhi
lincom L1_rain_p99 + 1.high_hhi#c.L1_rain_p99
file write hreg "hhi," %12.8f (_b[L1_rain_p99]) "," %12.8f (_se[L1_rain_p99]) "," %12.8f (r(estimate)) "," %12.8f (r(se)) "," %12.8f (_b[1.high_hhi#c.L1_rain_p99]) "," %12.8f (_se[1.high_hhi#c.L1_rain_p99]) "," %10.6f (2*ttail(e(df_r),abs(_b[1.high_hhi#c.L1_rain_p99]/_se[1.high_hhi#c.L1_rain_p99]))) "," %12.0f (e(N)) _n
estimates restore H3_relation
lincom L1_rain_p99 + 1.strong_relation#c.L1_rain_p99
file write hreg "relation," %12.8f (_b[L1_rain_p99]) "," %12.8f (_se[L1_rain_p99]) "," %12.8f (r(estimate)) "," %12.8f (r(se)) "," %12.8f (_b[1.strong_relation#c.L1_rain_p99]) "," %12.8f (_se[1.strong_relation#c.L1_rain_p99]) "," %10.6f (2*ttail(e(df_r),abs(_b[1.strong_relation#c.L1_rain_p99]/_se[1.strong_relation#c.L1_rain_p99]))) "," %12.0f (e(N)) _n
estimates restore H4_property_mix
lincom L1_rain_p99 + 1.high_property_mix#c.L1_rain_p99
file write hreg "property_mix," %12.8f (_b[L1_rain_p99]) "," %12.8f (_se[L1_rain_p99]) "," %12.8f (r(estimate)) "," %12.8f (r(se)) "," %12.8f (_b[1.high_property_mix#c.L1_rain_p99]) "," %12.8f (_se[1.high_property_mix#c.L1_rain_p99]) "," %10.6f (2*ttail(e(df_r),abs(_b[1.high_property_mix#c.L1_rain_p99]/_se[1.high_property_mix#c.L1_rain_p99]))) "," %12.0f (e(N)) _n
estimates restore H5_motor_mix
lincom L1_rain_p99 + 1.high_motor_mix#c.L1_rain_p99
file write hreg "motor_mix," %12.8f (_b[L1_rain_p99]) "," %12.8f (_se[L1_rain_p99]) "," %12.8f (r(estimate)) "," %12.8f (r(se)) "," %12.8f (_b[1.high_motor_mix#c.L1_rain_p99]) "," %12.8f (_se[1.high_motor_mix#c.L1_rain_p99]) "," %10.6f (2*ttail(e(df_r),abs(_b[1.high_motor_mix#c.L1_rain_p99]/_se[1.high_motor_mix#c.L1_rain_p99]))) "," %12.0f (e(N)) _n
file close hreg
file write reg "Interpretation boundary: claims regressions validate loss realization; quantity/rate columns decompose aggregate premium; none is a causal mediation estimator." _n
file write reg "Reverse-causality gate: current physical rainfall is the dependent variable; failure to reject zero on lagged business is required before describing the weather shock as predetermined." _n
file close reg

log close
exit, clear
