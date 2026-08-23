version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Pre-shock geography sensitivity for the corrected reinsurance outcome.
* All three base years predate the common 2010--2023 estimation window.  This
* is a pre-declared construct check, not a search over years for significance.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local in "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820/reinsurance_national_denominator_analysis.dta"
local out "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820"
capture log close _all
log using "`out'/national_denominator_weight_sensitivity.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* Create full weather panel once; its year structure, not business reporting,
* determines the lagged exposure.
use "`src'", clear
keep insurer_id city_id year city_premium_million_rmb rain_p99_365d
isid insurer_id city_id year
preserve
    keep city_id year rain_p99_365d
    bys city_id year: keep if _n==1
    isid city_id year
    tempfile cityweather
    save `cityweather'
restore

foreach b in 2006 2007 2008 {
    preserve
        keep if year==`b' & city_premium_million_rmb>0 & !missing(city_premium_million_rmb)
        bys insurer_id: egen double base_premium=total(city_premium_million_rmb)
        gen double weight=city_premium_million_rmb/base_premium
        keep insurer_id city_id weight
        isid insurer_id city_id
        bys insurer_id: egen double wsum=total(weight)
        assert abs(wsum-1)<1e-10
        drop wsum
        joinby city_id using `cityweather'
        gen double weighted_p99=weight*rain_p99_365d
        collapse (sum) portfolio_p99_`b'=weighted_p99, by(insurer_id year)
        isid insurer_id year
        xtset insurer_id year
        gen double L1_portfolio_p99_`b'=L1.portfolio_p99_`b'
        keep insurer_id year L1_portfolio_p99_`b'
        tempfile exposure`b'
        save `exposure`b''
    restore
}

use "`in'", clear
isid insurer_id year
foreach b in 2006 2007 2008 {
    * A firm may have no observed positive portfolio in an alternative base
    * year.  Retain it as missing and define the common support below; never
    * manufacture a base-year weight or force a false one-to-one match.
    merge 1:1 insurer_id year using `exposure`b'', keep(master match) nogen
}
local controls "L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_p99"
gen byte common_weight_sample=main_sample & !missing(L1_portfolio_p99_2006,L1_portfolio_p99_2007,L1_portfolio_p99_2008)
count if common_weight_sample
display as result "Common weight sensitivity N=" r(N)
egen byte tag_insurer=tag(insurer_id) if common_weight_sample
count if tag_insurer
display as result "Common weight sensitivity insurers=" r(N)

eststo clear
foreach b in 2006 2007 2008 {
    reghdfe asinh_ceded_intensity L1_portfolio_p99_`b' `controls' if common_weight_sample, ///
        absorb(insurer_id year) vce(cluster insurer_id)
    eststo W`b'
}

esttab W2006 W2007 W2008 using "`out'/Table_3_national_denominator_weight_sensitivity.csv", replace csv ///
    mtitles("2006固定权重" "2007固定权重" "2008固定权重") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_portfolio_p99_2006 L1_portfolio_p99_2007 L1_portfolio_p99_2008) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/national_denominator_weight_registry.txt", write replace
file write reg "Outcome: asinh(non-mandatory ceded premium / national property premium); common 2010-2023 support; insurer/year FE; insurer-clustered SE." _n
file write reg "Base weights are observed positive insurer-city premiums in 2006, 2007, and 2008. All predate the common outcome period." _n
foreach b in 2006 2007 2008 {
    estimates restore W`b'
    file write reg "W`b' b=" %12.8f (_b[L1_portfolio_p99_`b']) " se=" %12.8f (_se[L1_portfolio_p99_`b']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_portfolio_p99_`b']/_se[L1_portfolio_p99_`b']))) " N=" %12.0f (e(N)) _n
}
file close reg
log close
exit, clear
