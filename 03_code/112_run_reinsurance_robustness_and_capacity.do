version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Robustness, case validation, and theory-led heterogeneity for the fixed
* underwriting-geography/reinsurance design.  This script must be read with
* 111_run_fixed_portfolio_reinsurance_response.do: it never changes the main
* outcome, the t-1 direct-effect baseline, or the no-interaction rule.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local reins "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local out "`proj'/04_outputs/BOM_固定地域组合_极端降雨与再保险风险转移_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/reinsurance_robustness_capacity.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* Reproduce the audited insurer-year reinsurance outcome contract.
import excel using "`reins'", firstrow clear
rename 年份 year_s
rename 保险公司代码 insurer_code
rename J ceded_mn
destring year_s ceded_mn, replace force
rename year_s year
keep year insurer_code ceded_mn
bys insurer_code year: egen double ceded_min = min(ceded_mn)
bys insurer_code year: egen double ceded_max = max(ceded_mn)
gen byte ceded_conflict = ceded_min != ceded_max if !missing(ceded_min, ceded_max)
replace ceded_mn = . if ceded_conflict == 1
bys insurer_code year: keep if _n == 1
isid insurer_code year
tempfile ceded
save `ceded'

use "`src'", clear
keep insurer_id insurer_code city_id year city_premium_million_rmb city_claims_paid_million_rmb ///
    rain_p99_365d assets_million_rmb capital_ratio_equity_assets
isid insurer_id city_id year

* Complete weather and existing business observations are already aligned in
* the master analytic file.  Build three immutable pre-shock geographies.
tempfile cityweather firmyear
preserve
    keep city_id year rain_p99_365d
    bys city_id year: keep if _n == 1
    isid city_id year
    save `cityweather'
restore

* Insurer-year outcomes, controls and shock-realization validation outcome.
bys insurer_id year: egen double firm_premium_mn = total(city_premium_million_rmb)
bys insurer_id year: egen double firm_claims_mn = total(city_claims_paid_million_rmb)
bys insurer_id year: egen double firm_assets_mn = max(assets_million_rmb)
bys insurer_id year: egen double firm_capital_ratio = max(capital_ratio_equity_assets)
bys insurer_id year: keep if _n == 1
isid insurer_id year
gen double firm_claim_ratio = firm_claims_mn / firm_premium_mn if firm_claims_mn >= 0 & firm_premium_mn > 0
gen double asinh_firm_claims = asinh(firm_claims_mn) if firm_claims_mn >= 0
xtset insurer_id year
gen double L2_ln_firm_premium = ln(L2.firm_premium_mn) if L2.firm_premium_mn > 0
gen double L2_firm_claim_ratio = L2.firm_claim_ratio
gen double L2_ln_assets = ln(L2.firm_assets_mn) if L2.firm_assets_mn > 0
gen double L2_capital_ratio = L2.firm_capital_ratio
save `firmyear'

* Generate a weighted exposure for each base year separately.  A base year is
* used only for outcomes at least two years later so each t-2 control can be
* observed before the t-1 shock.  This is a predeclared measurement check,
* not an outcome-guided selection of one base year.
foreach base in 2006 2007 2008 {
    use "`src'", clear
    keep insurer_id city_id year city_premium_million_rmb
    keep if year == `base' & !missing(city_premium_million_rmb) & city_premium_million_rmb > 0
    bys insurer_id: egen double base_premium = total(city_premium_million_rmb)
    gen double w = city_premium_million_rmb / base_premium if base_premium > 0
    keep insurer_id city_id w
    isid insurer_id city_id
    bys insurer_id: egen double wsum = total(w)
    assert abs(wsum - 1) < 1e-10
    drop wsum
    joinby city_id using `cityweather'
    gen double wp99 = w * rain_p99_365d
    collapse (sum) portfolio_p99_`base' = wp99, by(insurer_id year)
    isid insurer_id year
    xtset insurer_id year
    gen double L1_portfolio_p99_`base' = L1.portfolio_p99_`base'
    gen double L2_portfolio_p99_`base' = L2.portfolio_p99_`base'
    tempfile exposure`base'
    save `exposure`base''
}

use `firmyear', clear
merge 1:1 insurer_id year using `exposure2006', keep(match) nogen
merge 1:1 insurer_id year using `exposure2007', keep(match) nogen
merge 1:1 insurer_id year using `exposure2008', keep(match) nogen
merge m:1 insurer_code year using `ceded', keep(master match) gen(reins_merge)
gen double ceded_ratio = ceded_mn / firm_premium_mn if ceded_mn >= 0 & firm_premium_mn > 0
replace ceded_ratio = . if ceded_ratio > 5
gen double asinh_ceded_ratio = asinh(ceded_ratio) if !missing(ceded_ratio)

local controls "L2_ln_firm_premium L2_firm_claim_ratio L2_ln_assets L2_capital_ratio"
gen byte sample_2006 = !missing(asinh_ceded_ratio, L1_portfolio_p99_2006, L2_portfolio_p99_2006)
gen byte sample_2007 = !missing(asinh_ceded_ratio, L1_portfolio_p99_2007, L2_portfolio_p99_2007)
gen byte sample_2008 = !missing(asinh_ceded_ratio, L1_portfolio_p99_2008, L2_portfolio_p99_2008)
foreach s in 2006 2007 2008 {
    foreach v of local controls {
        replace sample_`s' = 0 if missing(`v')
    }
    replace sample_`s' = 0 if year <= `s' + 1
}

* Main 2007 baseline and alternate immutable pre-shock geography measurements.
eststo clear
reghdfe asinh_ceded_ratio L1_portfolio_p99_2006 `controls' L2_portfolio_p99_2006 if sample_2006, absorb(insurer_id year) vce(cluster insurer_id)
eststo W1_base2006
reghdfe asinh_ceded_ratio L1_portfolio_p99_2007 `controls' L2_portfolio_p99_2007 if sample_2007, absorb(insurer_id year) vce(cluster insurer_id)
eststo W2_base2007
reghdfe asinh_ceded_ratio L1_portfolio_p99_2008 `controls' L2_portfolio_p99_2008 if sample_2008, absorb(insurer_id year) vce(cluster insurer_id)
eststo W3_base2008

* Case validation: fixed portfolio weather should be reflected in current
* portfolio claims before it is asked to predict next year's risk transfer.
reghdfe asinh_firm_claims portfolio_p99_2007 `controls' L2_portfolio_p99_2007 if sample_2007 & !missing(asinh_firm_claims), absorb(insurer_id year) vce(cluster insurer_id)
eststo C1_claims_current
reghdfe firm_claim_ratio portfolio_p99_2007 `controls' L2_portfolio_p99_2007 if sample_2007 & !missing(firm_claim_ratio), absorb(insurer_id year) vce(cluster insurer_id)
eststo C2_claimratio_current

* Theory-led capacity heterogeneity: t-2 capital ratio is prior to the
* t-1 shock.  The interaction is explicitly not a baseline specification.
quietly summarize L2_capital_ratio if sample_2007 & !missing(L2_capital_ratio), detail
scalar capital_median = r(p50)
gen byte high_capital = L2_capital_ratio >= capital_median if !missing(L2_capital_ratio)
reghdfe asinh_ceded_ratio c.L1_portfolio_p99_2007##i.high_capital `controls' L2_portfolio_p99_2007 if sample_2007 & !missing(high_capital), absorb(insurer_id year) vce(cluster insurer_id)
eststo H1_capital

* No business outcome can generate future physical rain.  This is a direction
* check, not an IV.  A valid IV would need an exclusion-restricted source of
* insurer portfolio exposure; no such variable is claimed here.
xtset insurer_id year
gen double F1_portfolio_p99_2007 = F1.portfolio_p99_2007
reghdfe asinh_ceded_ratio L1_portfolio_p99_2007 F1_portfolio_p99_2007 `controls' L2_portfolio_p99_2007 if sample_2007 & !missing(F1_portfolio_p99_2007), absorb(insurer_id year) vce(cluster insurer_id)
eststo P1_future_weather

* Cluster count is 39, so report a wild-cluster bootstrap p-value whenever
* boottest is installed.  Failure to have the package is a recorded QA gap,
* never silently substituted with conventional clustered inference.
file open boot using "`out'/wild_cluster_bootstrap_registry.txt", write replace
file write boot "Main specification: insurer and year FE; 2007 fixed weights; insurer-clustered inference." _n
estimates restore W2_base2007
capture which boottest
if _rc {
    file write boot "boottest_status=not_installed rc=" %9.0f (_rc) _n
}
else {
    capture noisily boottest L1_portfolio_p99_2007, cluster(insurer_id) reps(9999) seed(20260820) weight(webb)
    if _rc file write boot "boottest_status=failed rc=" %9.0f (_rc) _n
    else file write boot "boottest_status=completed; inspect Stata log for bootstrap statistic and p-value." _n
}
file close boot

esttab W1_base2006 W2_base2007 W3_base2008 using "`out'/Table_3_fixed_weight_base_years.csv", replace csv ///
    mtitles("2006固定权重" "2007固定权重（主）" "2008固定权重") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_portfolio_p99_2006 L1_portfolio_p99_2007 L1_portfolio_p99_2008) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab C1_claims_current C2_claimratio_current H1_capital P1_future_weather using "`out'/Table_4_case_validation_capacity_placebo.csv", replace csv ///
    mtitles("当期赔款" "当期赔付率" "资本缓冲异质性" "未来暴露安慰剂") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(portfolio_p99_2007 L1_portfolio_p99_2007 1.high_capital#c.L1_portfolio_p99_2007 F1_portfolio_p99_2007) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/robustness_capacity_registry.txt", write replace
file write reg "Base-year comparison: all portfolios use observed positive insurer-city premiums from their named pre-shock year, with no outcome-period reweighting." _n
foreach m in W1_base2006 W2_base2007 W3_base2008 C1_claims_current C2_claimratio_current H1_capital P1_future_weather {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in portfolio_p99_2007 L1_portfolio_p99_2006 L1_portfolio_p99_2007 L1_portfolio_p99_2008 1.high_capital#c.L1_portfolio_p99_2007 F1_portfolio_p99_2007 {
        capture scalar bb = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file write reg "Capital median=" %12.8f (capital_median) _n
file write reg "Interpretation boundary: current claims validate loss exposure; capital interaction is a heterogeneous response test, not a mechanism proof; future weather is a timing placebo, not IV identification." _n
file close reg

log close
exit, clear
