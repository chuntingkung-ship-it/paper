version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Design stress tests: city-specific trends, incumbent/common-spell support,
* first differences, alternative rainfall scale, and a trend-adjusted
* cross-source measurement IV.  These are not replacements for the locked
* no-interaction baseline; they determine how far the paper's claim travels.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local era5 "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local nasa "`proj'/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2/nasa_city_year_extreme_rain_1981_2025.csv"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/design_stress_tests.log", text replace
capture which reghdfe
if _rc exit 499
capture which ivreg2
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
isid ic_id year
xtset ic_id year
gen double ln_city_share = ln(city_share) if city_share > 0
gen double ln_city_odds = ln(city_premium_million_rmb/(city_premium_total-city_premium_million_rmb)) if city_premium_million_rmb > 0 & city_premium_total > city_premium_million_rmb
gen double L1_ln_premium = L1.ln_premium
tempfile era5_panel
preserve
import delimited using "`era5'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_total_mm
isid province city year
egen long wcity_id = group(province city)
xtset wcity_id year
gen double L1_rain_total_w = L1.rain_total_mm
keep province city year L1_rain_total_w
save `era5_panel'
restore
merge m:1 province city year using `era5_panel', keep(master match) nogen
rename L1_rain_total_w L1_rain_total
sort ic_id year
xtset ic_id year
gen double D_ln_city_share = D.ln_city_share
gen double D_L2_ln_premium = D.L2_ln_premium
gen double D_L2_rel_claim_ratio = D.L2_rel_claim_ratio
gen double D_L2_ln_city_premium = D.L2_ln_city_premium
gen double D_L2_city_hhi = D.L2_city_hhi
gen double D_L2_ln_city_n_insurer = D.L2_ln_city_n_insurer
gen double D_L2_city_claim_ratio = D.L2_city_claim_ratio
gen double D_L2_rain_p99 = D.L2_rain_p99
gen double D_L2_rain_total = D.L2_rain_total
foreach v in 007 008 009 010 015 016 {
    gen double D_L2_share_source_`v' = D.L2_share_source_`v'
}

local controls "L2_ln_premium L2_rel_claim_ratio L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local dcontrols "D_L2_ln_premium D_L2_rel_claim_ratio D_L2_ln_city_premium D_L2_city_hhi D_L2_ln_city_n_insurer D_L2_city_claim_ratio D_L2_rain_p99 D_L2_rain_total D_L2_share_source_007 D_L2_share_source_008 D_L2_share_source_009 D_L2_share_source_010 D_L2_share_source_015 D_L2_share_source_016"
gen byte base = full_control_sample & !missing(ln_city_share,L1_rain_p99)
gen byte odds_sample = full_control_sample & !missing(ln_city_odds,L1_rain_p99)
gen byte incumbent = base & !missing(L1_ln_premium)
gen byte fd_sample = base & !missing(D_ln_city_share)
foreach v of local dcontrols {
    replace fd_sample = fd_sample & !missing(`v')
}

eststo clear
* Exact common-support benchmark.
reghdfe ln_city_share L1_rain_p99 `controls' if base, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S0_baseline
* City-specific linear trend absorbs smooth city business/climate trajectories.
reghdfe ln_city_share L1_rain_p99 `controls' if base, absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
eststo S1_citytrend
* Restrict to observed incumbent relations in the prior year.
reghdfe ln_city_share L1_rain_p99 `controls' if incumbent, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S2_incumbent
* First difference within company-city spells, with differenced pre-shock controls.
reghdfe D_ln_city_share L1_rain_p99 `dcontrols' if fd_sample, absorb(iy_id py_id) vce(cluster city_id insurer_id)
eststo S3_firstdiff
* Continuous annual rainfall scale rather than tail-day count.
reghdfe ln_city_share L1_rain_total `controls' if base & !missing(L1_rain_total), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S4_totalrain
reghdfe ln_city_odds L1_rain_p99 `controls' if odds_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo S5_logodds

esttab S0_baseline S1_citytrend S2_incumbent S3_firstdiff S4_totalrain S5_logodds using "`out'/Table_9_design_stress_tests.csv", replace csv ///
    mtitles("基准共同样本" "城市线性趋势" "灾前既有关系" "一阶差分" "滞后总雨量" "对数优势比") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_rain_p99 L1_rain_total) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab S0_baseline S1_citytrend S2_incumbent S3_firstdiff S4_totalrain S5_logodds using "`out'/Table_9_design_stress_tests.tex", replace booktabs label ///
    mtitles("基准共同样本" "城市线性趋势" "灾前既有关系" "一阶差分" "滞后总雨量" "对数优势比") ///
    cells("b(star fmt(4)) se(par fmt(4))") keep(L1_rain_p99 L1_rain_total) stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("城市线性趋势只作压力测试；基准模型不吸收城市×年份固定效应，因为该固定效应会直接吸收城市天气。" "灾前既有关系样本要求上一年度存在正保费记录，不将缺失记录编码为退出。" "一阶差分列使用公司×年份和省份×年份固定效应；滞后总雨量是暴露尺度替代，不是新的主处理变量。" "对数优势比为公司保费除以同城其他公司保费的对数，避免把结果完全归因于份额分母形式。")

* Trend-adjusted cross-source IV. Residualize all variables by the same FE
* stack, then estimate with city-clustered ivreg2 and show the first stage.
tempfile nasa_lag
preserve
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
keep province city year nasa_p99
isid province city year
egen long ncity_id = group(province city)
xtset ncity_id year
gen double L1_nasa_p99 = L1.nasa_p99
keep province city year L1_nasa_p99
save `nasa_lag'
restore
merge m:1 province city year using `nasa_lag', keep(master match) gen(_merge_nasa)
gen byte ivtrend = base & !missing(L1_nasa_p99)
local ivvars "ln_city_share L1_rain_p99 L1_nasa_p99 `controls'"
foreach v of local ivvars {
    capture drop __tr_`v'
    quietly reghdfe `v' if ivtrend, absorb(ic_id iy_id py_id city_id#c.year) resid(__tr_`v')
}
ivreg2 __tr_ln_city_share __tr_L2_ln_premium __tr_L2_rel_claim_ratio __tr_L2_ln_city_premium __tr_L2_city_hhi __tr_L2_ln_city_n_insurer __tr_L2_city_claim_ratio __tr_L2_rain_p99 __tr_L2_rain_total __tr_L2_share_source_007 __tr_L2_share_source_008 __tr_L2_share_source_009 __tr_L2_share_source_010 __tr_L2_share_source_015 __tr_L2_share_source_016 (__tr_L1_rain_p99 = __tr_L1_nasa_p99) if ivtrend, cluster(city_id) first
scalar ivtrend_b = _b[__tr_L1_rain_p99]
scalar ivtrend_se = _se[__tr_L1_rain_p99]
scalar ivtrend_N = e(N)
scalar ivtrend_wid = e(widstat)

file open reg using "`out'/design_stress_tests_registry.txt", write replace
file write reg "Design stress tests: all specifications preserve no-interaction baseline." _n
foreach m in S0_baseline S1_citytrend S2_incumbent S3_firstdiff S4_totalrain S5_logodds {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) _n
    foreach v in L1_rain_p99 L1_rain_total {
        capture scalar bb = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file write reg "IV_citytrend b=" %12.8f (ivtrend_b) " se=" %12.8f (ivtrend_se) " p=" %10.6f (2*normal(-abs(ivtrend_b/ivtrend_se))) " N=" %12.0f (ivtrend_N) " KP_F=" %12.6f (ivtrend_wid) _n
file write reg "Interpretation: citytrend and trend-IV test whether smooth city trajectories explain the result; they do not create a new external weather shock." _n
file close reg

log close
exit, clear
