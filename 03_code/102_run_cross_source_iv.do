version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* This is a cross-source measurement-error IV, not a claim that rainfall
* requires an instrument to prevent insurers from causing weather. NASA's
* centre-point P99 is used to instrument ERA5-Land area-weighted P99. The
* exclusion restriction is explicitly limited to independent measurement
* error around the same latent physical rainfall exposure.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local nasa "`proj'/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2/nasa_city_year_extreme_rain_1981_2025.csv"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/cross_source_iv.log", text replace

capture which ivreg2
if _rc exit 499
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

tempfile nasa_lag
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
keep province city year nasa_p99 nasa_p95
isid province city year
egen long ncity_id = group(province city)
xtset ncity_id year
gen double L1_nasa_p99 = L1.nasa_p99
gen double L1_nasa_p95 = L1.nasa_p95
keep province city year L1_nasa_p99 L1_nasa_p95
save `nasa_lag'

use "`src'", clear
isid ic_id year
merge m:1 province city year using `nasa_lag', keep(master match) gen(_merge_nasa)
gen double ln_city_share = ln(city_share) if city_share > 0
gen byte iv_sample = full_control_sample & !missing(ln_city_share,L1_rain_p99,L1_nasa_p99)

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"

* OLS on the exact IV common-support sample for a transparent comparison.
reghdfe ln_city_share L1_rain_p99 `all_controls' if iv_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo OLS_common

* Cross-source IV: NASA first stage -> ERA5-Land treatment -> city share.
* The installed ivreghdfe is an older wrapper incompatible with reghdfe 6.
* We therefore apply the exact Frisch-Waugh-Lovell residualization by the
* three fixed-effect sets, then run ivreg2 on residualized variables.
local ivvars "ln_city_share L1_rain_p99 L1_nasa_p99 `all_controls'"
foreach v of local ivvars {
    capture drop __r_`v'
    quietly reghdfe `v' if iv_sample, absorb(ic_id iy_id py_id) resid(__r_`v')
}
ivreg2 __r_ln_city_share __r_L2_ln_premium __r_L2_rel_claim_ratio __r_L2_ln_city_premium __r_L2_city_hhi __r_L2_ln_city_n_insurer __r_L2_city_claim_ratio __r_L2_rain_p99 __r_L2_rain_total __r_L2_share_source_007 __r_L2_share_source_008 __r_L2_share_source_009 __r_L2_share_source_010 __r_L2_share_source_015 __r_L2_share_source_016 (__r_L1_rain_p99 = __r_L1_nasa_p99) if iv_sample, cluster(city_id) first
eststo IV_P99
scalar iv_p99_b = _b[__r_L1_rain_p99]
scalar iv_p99_se = _se[__r_L1_rain_p99]
scalar iv_p99_N = e(N)
scalar iv_p99_widstat = e(widstat)
ivreg2 __r_ln_city_share __r_L2_ln_premium __r_L2_rel_claim_ratio __r_L2_ln_city_premium __r_L2_city_hhi __r_L2_ln_city_n_insurer __r_L2_city_claim_ratio __r_L2_rain_p99 __r_L2_rain_total __r_L2_share_source_007 __r_L2_share_source_008 __r_L2_share_source_009 __r_L2_share_source_010 __r_L2_share_source_015 __r_L2_share_source_016 (__r_L1_rain_p99 = __r_L1_nasa_p99) if iv_sample, cluster(insurer_id) first
eststo IV_P99_insurer
scalar iv_p99_b_ins = _b[__r_L1_rain_p99]
scalar iv_p99_se_ins = _se[__r_L1_rain_p99]

* A pre-specified threshold sensitivity uses NASA P95 as the instrument for
* ERA5-Land P99 only as a measurement check, not as a new preferred design.
gen byte iv_p95_sample = full_control_sample & !missing(ln_city_share,L1_rain_p99,L1_nasa_p95)
local ivvars95 "ln_city_share L1_rain_p99 L1_nasa_p95 `all_controls'"
foreach v of local ivvars95 {
    capture drop __r95_`v'
    quietly reghdfe `v' if iv_p95_sample, absorb(ic_id iy_id py_id) resid(__r95_`v')
}
ivreg2 __r95_ln_city_share __r95_L2_ln_premium __r95_L2_rel_claim_ratio __r95_L2_ln_city_premium __r95_L2_city_hhi __r95_L2_ln_city_n_insurer __r95_L2_city_claim_ratio __r95_L2_rain_p99 __r95_L2_rain_total __r95_L2_share_source_007 __r95_L2_share_source_008 __r95_L2_share_source_009 __r95_L2_share_source_010 __r95_L2_share_source_015 __r95_L2_share_source_016 (__r95_L1_rain_p99 = __r95_L1_nasa_p95) if iv_p95_sample, cluster(city_id) first
eststo IV_P95_instrument
scalar iv_p95_b = _b[__r95_L1_rain_p99]
scalar iv_p95_se = _se[__r95_L1_rain_p99]
scalar iv_p95_N = e(N)
scalar iv_p95_widstat = e(widstat)
ivreg2 __r95_ln_city_share __r95_L2_ln_premium __r95_L2_rel_claim_ratio __r95_L2_ln_city_premium __r95_L2_city_hhi __r95_L2_ln_city_n_insurer __r95_L2_city_claim_ratio __r95_L2_rain_p99 __r95_L2_rain_total __r95_L2_share_source_007 __r95_L2_share_source_008 __r95_L2_share_source_009 __r95_L2_share_source_010 __r95_L2_share_source_015 __r95_L2_share_source_016 (__r95_L1_rain_p99 = __r95_L1_nasa_p95) if iv_p95_sample, cluster(insurer_id) first
eststo IV_P95_insurer
scalar iv_p95_b_ins = _b[__r95_L1_rain_p99]
scalar iv_p95_se_ins = _se[__r95_L1_rain_p99]

* Write a harmonized table because ivreg2 names residualized regressors
* differently from the OLS specification.
estimates restore OLS_common
scalar ols_b = _b[L1_rain_p99]
scalar ols_se = _se[L1_rain_p99]
scalar ols_p = 2*ttail(e(df_r),abs(ols_b/ols_se))
scalar ols_N = e(N)
file open tab using "`out'/Table_8_cross_source_iv.csv", write replace
file write tab "spec,b,se,p,N" _n
file write tab "OLS_common," %12.8f (ols_b) "," %12.8f (ols_se) "," %10.6f (ols_p) "," %12.0f (ols_N) _n
file write tab "IV_NASA_P99," %12.8f (iv_p99_b) "," %12.8f (iv_p99_se) "," %10.6f (2*normal(-abs(iv_p99_b/iv_p99_se))) "," %12.0f (iv_p99_N) _n
file write tab "IV_NASA_P95," %12.8f (iv_p95_b) "," %12.8f (iv_p95_se) "," %10.6f (2*normal(-abs(iv_p95_b/iv_p95_se))) "," %12.0f (iv_p95_N) _n
file close tab
file open tex using "`out'/Table_8_cross_source_iv.tex", write replace
file write tex "\\begin{tabular}{lrrrr}" _n "\\toprule" _n "规格 & 系数 & 标准误 & p值 & N \\\\" _n "\\midrule" _n
file write tex "OLS共同样本 & " %8.4f (ols_b) " & " %8.4f (ols_se) " & " %8.4f (ols_p) " & " %8.0f (ols_N) " \\\\" _n
file write tex "IV：NASA P99→ERA5 P99 & " %8.4f (iv_p99_b) " & " %8.4f (iv_p99_se) " & " %8.4f (2*normal(-abs(iv_p99_b/iv_p99_se))) " & " %8.0f (iv_p99_N) " \\\\" _n
file write tex "IV：NASA P95→ERA5 P99 & " %8.4f (iv_p95_b) " & " %8.4f (iv_p95_se) " & " %8.4f (2*normal(-abs(iv_p95_b/iv_p95_se))) " & " %8.0f (iv_p95_N) " \\\\" _n
file write tex "\\bottomrule" _n "\\multicolumn{5}{l}{\\footnotesize NASA 城市中心点测度作为 ERA5-Land 城市面内面积加权测度的跨源测量工具变量。}\\\\" _n "\\end{tabular}" _n
file close tex

file open reg using "`out'/cross_source_iv_registry.txt", write replace
file write reg "Design: cross-source measurement-error IV; not a reverse-causality proof." _n
foreach m in OLS_common IV_P99 IV_P95_instrument {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) _n
    if "`m'" == "OLS_common" {
        file write reg "  L1_rain_p99 b=" %12.8f (_b[L1_rain_p99]) " se=" %12.8f (_se[L1_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) _n
    }
}
file write reg "IV_P99 residualized-city-cluster b=" %12.8f (iv_p99_b) " se=" %12.8f (iv_p99_se) " N=" %12.0f (iv_p99_N) " weak-ID stat=" %12.6f (iv_p99_widstat) _n
file write reg "IV_P95 residualized-city-cluster b=" %12.8f (iv_p95_b) " se=" %12.8f (iv_p95_se) " N=" %12.0f (iv_p95_N) " weak-ID stat=" %12.6f (iv_p95_widstat) _n
file write reg "IV_P99 insurer-cluster b=" %12.8f (iv_p99_b_ins) " se=" %12.8f (iv_p99_se_ins) _n
file write reg "IV_P95 insurer-cluster b=" %12.8f (iv_p95_b_ins) " se=" %12.8f (iv_p95_se_ins) _n
file write reg "Exclusion boundary: NASA centre-point rainfall is an instrument for independent measurement error around latent physical rainfall, not an external shock unrelated to rainfall." _n
file close reg

log close
exit, clear
