version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Construct audit, not a specification search.  The earlier fixed-portfolio
* pilot divided company-level ceded premium by the sum of reported city
* premiums.  This script replaces that incomplete denominator with the
* matched company-level national property-insurance premium from the INSD
* national table (2008--2023).  No city record is treated as zero.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local reins "`root'/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local out "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/reinsurance_national_denominator_audit.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* ----- Company-year numerator: non-mandatory ceded premium -----
import excel using "`reins'", firstrow clear
rename 年份 year_s
rename 保险公司代码 insurer_code
rename J nonmandatory_ceded_premium_mn
rename L nonmandatory_recovered_claims_mn
destring year_s nonmandatory_ceded_premium_mn nonmandatory_recovered_claims_mn, replace force
rename year_s year
keep insurer_code year nonmandatory_ceded_premium_mn nonmandatory_recovered_claims_mn
drop if missing(insurer_code, year)
bys insurer_code year: egen double ceded_min=min(nonmandatory_ceded_premium_mn)
bys insurer_code year: egen double ceded_max=max(nonmandatory_ceded_premium_mn)
gen byte ceded_conflict=ceded_min!=ceded_max if !missing(ceded_min,ceded_max)
replace nonmandatory_ceded_premium_mn=. if ceded_conflict
bys insurer_code year: egen double recovery_min=min(nonmandatory_recovered_claims_mn)
bys insurer_code year: egen double recovery_max=max(nonmandatory_recovered_claims_mn)
gen byte recovery_conflict=recovery_min!=recovery_max if !missing(recovery_min,recovery_max)
replace nonmandatory_recovered_claims_mn=. if recovery_conflict
bys insurer_code year: keep if _n==1
isid insurer_code year
tempfile reinsurer_year
save `reinsurer_year'

* ----- Pre-shock geographic portfolio: observed 2007 positive city premiums -----
use "`src'", clear
keep insurer_id insurer_code city_id year city_premium_million_rmb city_claims_paid_million_rmb ///
     rain_p99_365d L1_rain_p95 assets_million_rmb equity_million_rmb ///
     capital_ratio_equity_assets national_premium_million_rmb
isid insurer_id city_id year

preserve
    keep if year==2007 & city_premium_million_rmb>0 & !missing(city_premium_million_rmb)
    bys insurer_id: egen double base_premium_2007=total(city_premium_million_rmb)
    gen double w_ic_2007=city_premium_million_rmb/base_premium_2007
    keep insurer_id city_id w_ic_2007
    isid insurer_id city_id
    bys insurer_id: egen double wsum=total(w_ic_2007)
    assert abs(wsum-1)<1e-10
    drop wsum
    tempfile weights
    save `weights'
restore

preserve
    keep city_id year rain_p99_365d L1_rain_p95
    bys city_id year: keep if _n==1
    isid city_id year
    tempfile cityweather
    save `cityweather'
restore

use `weights', clear
joinby city_id using `cityweather'
gen double wp99=w_ic_2007*rain_p99_365d
gen double wp95=w_ic_2007*L1_rain_p95
collapse (sum) portfolio_p99_2007w=wp99 portfolio_p95_2007w=wp95, by(insurer_id year)
isid insurer_id year
xtset insurer_id year
gen double L1_portfolio_p99=L1.portfolio_p99_2007w
gen double L2_portfolio_p99=L2.portfolio_p99_2007w
gen double F1_portfolio_p99=F1.portfolio_p99_2007w
* In the source, city P95 has already been lagged before the fixed-weight sum.
gen double L1_portfolio_p95=portfolio_p95_2007w
tempfile portfolio
save `portfolio'

* ----- Firm-year denominator and pre-treatment controls -----
use "`src'", clear
keep insurer_id insurer_code city_id year city_premium_million_rmb city_claims_paid_million_rmb ///
     assets_million_rmb equity_million_rmb capital_ratio_equity_assets national_premium_million_rmb
isid insurer_id city_id year
bys insurer_id year: egen double national_premium_min=min(national_premium_million_rmb)
bys insurer_id year: egen double national_premium_max=max(national_premium_million_rmb)
gen byte national_premium_conflict=national_premium_min!=national_premium_max if !missing(national_premium_min,national_premium_max)
replace national_premium_million_rmb=. if national_premium_conflict
bys insurer_id year: egen double city_premium_observed_mn=total(city_premium_million_rmb)
bys insurer_id year: egen double city_claims_observed_mn=total(city_claims_paid_million_rmb)
bys insurer_id year: egen double assets_mn=max(assets_million_rmb)
bys insurer_id year: egen double equity_mn=max(equity_million_rmb)
bys insurer_id year: egen double equity_asset_ratio=max(capital_ratio_equity_assets)
bys insurer_id year: keep if _n==1
isid insurer_id year
gen double observed_city_claim_ratio=city_claims_observed_mn/city_premium_observed_mn if city_claims_observed_mn>=0 & city_premium_observed_mn>0
gen double city_coverage_ratio=city_premium_observed_mn/national_premium_million_rmb if city_premium_observed_mn>=0 & national_premium_million_rmb>0
xtset insurer_id year
gen double L2_ln_national_premium=ln(L2.national_premium_million_rmb) if L2.national_premium_million_rmb>0
gen double L2_observed_city_claim_ratio=L2.observed_city_claim_ratio
gen double L2_ln_assets=ln(L2.assets_mn) if L2.assets_mn>0
gen double L2_equity_asset_ratio=L2.equity_asset_ratio
merge 1:1 insurer_id year using `portfolio', keep(match) nogen
merge m:1 insurer_code year using `reinsurer_year', keep(master match) gen(reins_merge)

* The primary outcome is now a same-unit company-year ratio.  Values outside
* [0,1] are reported and excluded from bounded outcomes rather than winsorized
* into admissibility.
gen double nonmandatory_ceded_intensity=nonmandatory_ceded_premium_mn/national_premium_million_rmb ///
    if nonmandatory_ceded_premium_mn>=0 & national_premium_million_rmb>0
gen double asinh_ceded_intensity=asinh(nonmandatory_ceded_intensity) if !missing(nonmandatory_ceded_intensity)
gen double ln1p_ceded_premium=ln(1+nonmandatory_ceded_premium_mn) if nonmandatory_ceded_premium_mn>=0
gen byte ceded_ratio_outside_unit=!inrange(nonmandatory_ceded_intensity,0,1) if !missing(nonmandatory_ceded_intensity)
gen byte bounded_ratio_sample=inrange(nonmandatory_ceded_intensity,0,1)

local controls "L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_p99"
gen byte base_sample=!missing(asinh_ceded_intensity,L1_portfolio_p99)
gen byte main_sample=base_sample
foreach v of local controls {
    replace main_sample=0 if missing(`v')
}
gen byte p95_sample=main_sample & !missing(L1_portfolio_p95)
gen byte dynamic_sample=main_sample & !missing(F1_portfolio_p99)
gen byte fractional_sample=main_sample & bounded_ratio_sample

display as text "=== NATIONAL-DENOMINATOR REINSURANCE AUDIT ==="
count if base_sample
display as result "Base observations=" r(N)
count if main_sample
display as result "Main observations=" r(N)
egen byte tag_insurer=tag(insurer_id) if main_sample
count if tag_insurer
display as result "Main insurers=" r(N)
quietly summarize year if main_sample
display as result "Main years=" r(min) "-" r(max)
count if ceded_ratio_outside_unit & main_sample
display as result "Main ratios outside [0,1]=" r(N)
summarize nonmandatory_ceded_intensity city_coverage_ratio if main_sample, detail

eststo clear
* Direct lagged exposure only; no interaction in every baseline model.
reghdfe asinh_ceded_intensity L1_portfolio_p99 if base_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo M1_uncontrolled
reghdfe asinh_ceded_intensity L1_portfolio_p99 `controls' if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo M2_main
reghdfe ln1p_ceded_premium L1_portfolio_p99 `controls' if main_sample & !missing(ln1p_ceded_premium), absorb(insurer_id year) vce(cluster insurer_id)
eststo M3_amount
reghdfe asinh_ceded_intensity L1_portfolio_p95 `controls' if p95_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo R1_p95
reghdfe asinh_ceded_intensity L1_portfolio_p99 F1_portfolio_p99 `controls' if dynamic_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo R2_future
reghdfe asinh_ceded_intensity portfolio_p99_2007w L1_portfolio_p99 L2_portfolio_p99 ///
    L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio ///
    if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo R3_dynamic

capture noisily fracreg logit nonmandatory_ceded_intensity L1_portfolio_p99 `controls' i.insurer_id i.year if fractional_sample, vce(cluster insurer_id)
if !_rc estimates store R4_fractional_logit

esttab M1_uncontrolled M2_main M3_amount using "`out'/Table_1_national_denominator_main.csv", replace csv ///
    mtitles("无控制强度" "主回归强度" "分出保费金额") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_portfolio_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab R1_p95 R2_future R3_dynamic using "`out'/Table_2_national_denominator_checks.csv", replace csv ///
    mtitles("P95替代" "未来暴露安慰剂" "当期—滞后动态") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(portfolio_p99_2007w L1_portfolio_p99 L2_portfolio_p99 L1_portfolio_p95 F1_portfolio_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/result_registry.txt", write replace
file write reg "Question: after extreme rain in an insurer's fixed 2007 underwriting geography, does its next-year non-mandatory ceded-premium intensity change?" _n
file write reg "Outcome correction: non-mandatory ceded premium / INSD national property-insurance premium, both company-year million RMB; coverage 2008-2023." _n
file write reg "Main estimator: direct lagged fixed-portfolio P99 term; insurer and year FE; insurer-clustered SE; no interaction." _n
file write reg "City premiums are used only to construct pre-shock geography and a separately-labelled observed-city claim control; they are not the ratio denominator." _n
quietly count if main_sample
file write reg "main_N=" %12.0f (r(N)) _n
quietly count if fractional_sample
file write reg "bounded_fractional_N=" %12.0f (r(N)) _n
quietly count if ceded_ratio_outside_unit & main_sample
file write reg "outside_unit_ratio_N=" %12.0f (r(N)) _n
foreach m in M1_uncontrolled M2_main M3_amount R1_p95 R2_future R3_dynamic {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in portfolio_p99_2007w L1_portfolio_p99 L2_portfolio_p99 L1_portfolio_p95 F1_portfolio_p99 {
        capture scalar bb=_b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
capture estimates restore R4_fractional_logit
if !_rc file write reg "R4_fractional_logit b=" %12.8f (_b[L1_portfolio_p99]) " se=" %12.8f (_se[L1_portfolio_p99]) " p=" %10.6f (2*normal(-abs(_b[L1_portfolio_p99]/_se[L1_portfolio_p99]))) " N=" %12.0f (e(N)) _n
file close reg

keep insurer_id insurer_code year national_premium_million_rmb city_premium_observed_mn city_coverage_ratio ///
     assets_mn equity_mn equity_asset_ratio observed_city_claim_ratio ///
     nonmandatory_ceded_premium_mn nonmandatory_ceded_intensity asinh_ceded_intensity ///
     L1_portfolio_p99 L2_portfolio_p99 F1_portfolio_p99 L1_portfolio_p95 ///
     L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio ///
     main_sample fractional_sample ceded_ratio_outside_unit reins_merge
save "`out'/reinsurance_national_denominator_analysis.dta", replace

log close
exit, clear
