version 19.5
clear all
set more off
set linesize 255

* Exact main-sample inference check for the fixed-2007-portfolio baseline.
* OLS with insurer and year dummies is algebraically equivalent to the two-way
* FE main model in 111, but allows boottest to operate on the expanded design.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_固定地域组合_极端降雨与再保险风险转移_20260820/fixed_portfolio_reinsurance_analysis.dta"
local out "`proj'/04_outputs/BOM_固定地域组合_极端降雨与再保险风险转移_20260820"
capture log close _all
log using "`out'/explicit_fe_bootstrap.log", text replace

use "`src'", clear
local controls "L2_ln_firm_premium L2_firm_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_rain_p99"
reg asinh_ceded_ratio L1_portfolio_rain_p99 `controls' i.insurer_id i.year if main_sample, vce(cluster insurer_id)
estimates store E1_explicit_fe

file open reg using "`out'/explicit_fe_bootstrap_registry.txt", write replace
file write reg "Expanded insurer/year dummy OLS is an inference-equivalent re-estimation of the main two-way FE sample." _n
file write reg "OLS b=" %12.8f (_b[L1_portfolio_rain_p99]) " se=" %12.8f (_se[L1_portfolio_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_portfolio_rain_p99]/_se[L1_portfolio_rain_p99]))) " N=" %12.0f (e(N)) _n
capture which boottest
if _rc file write reg "boottest_status=not_installed rc=" %9.0f (_rc) _n
else {
    capture noisily boottest L1_portfolio_rain_p99, cluster(insurer_id) reps(9999) seed(20260820) weight(webb)
    if _rc file write reg "boottest_status=failed rc=" %9.0f (_rc) _n
    else {
        file write reg "boottest_status=completed p=" %10.6f (r(p)) " reps=" %9.0f (r(reps)) _n
    }
}
file close reg
log close
exit, clear
