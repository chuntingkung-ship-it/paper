version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Purpose: test a different economic question from city-market reallocation.
* A property insurer's pre-shock (2007) city premium weights define the
* geographic portfolio it carries into subsequent years.  The outcome is the
* following year's non-mandatory ceded-premium ratio.  The baseline contains
* a direct lagged disaster-exposure term only; interactions are not used.
*
* This is a company-year risk-transfer design, not a city-share design.
* It neither imputes unreported business as zero nor treats a reinsurance
* ratio as a solvency measure.  2007 is fixed before every usable 2008--2024
* weather realization, and t-2 controls predate the t-1 exposure.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local reins "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local out "`proj'/04_outputs/BOM_固定地域组合_极端降雨与再保险风险转移_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/fixed_portfolio_reinsurance.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* ---------- Reinsurance contract: non-mandatory ceded premium ----------
import excel using "`reins'", firstrow clear
rename 年份 year_s
rename 保险公司代码 insurer_code
rename J nonmandatory_ceded_premium_mn
rename L nonmandatory_recovered_claims_mn
destring year_s nonmandatory_ceded_premium_mn nonmandatory_recovered_claims_mn, replace force
rename year_s year
keep year insurer_code nonmandatory_ceded_premium_mn nonmandatory_recovered_claims_mn
drop if missing(year, insurer_code)

* Repeated insurer-year observations are only admitted if all nonmissing
* repeated values agree.  Conflicting vendor rows are kept out of outcomes.
bys insurer_code year: egen double ceded_min = min(nonmandatory_ceded_premium_mn)
bys insurer_code year: egen double ceded_max = max(nonmandatory_ceded_premium_mn)
gen byte ceded_conflict = ceded_min != ceded_max if !missing(ceded_min, ceded_max)
replace nonmandatory_ceded_premium_mn = . if ceded_conflict == 1
bys insurer_code year: egen double recovery_min = min(nonmandatory_recovered_claims_mn)
bys insurer_code year: egen double recovery_max = max(nonmandatory_recovered_claims_mn)
gen byte recovery_conflict = recovery_min != recovery_max if !missing(recovery_min, recovery_max)
replace nonmandatory_recovered_claims_mn = . if recovery_conflict == 1
bys insurer_code year: keep if _n == 1
isid insurer_code year
tempfile reinsurer_year
save `reinsurer_year'

* ---------- Build the pre-shock geography and firm-year controls ----------
use "`src'", clear
keep insurer_id insurer_code city_id year city_premium_million_rmb ///
     city_claims_paid_million_rmb rain_p99_365d L1_rain_p95 ///
     assets_million_rmb equity_million_rmb capital_ratio_equity_assets
isid insurer_id city_id year

* Use the observed 2007 city business configuration only.  A weight is never
* created from later outcomes, and insurers without a complete positive 2007
* observed portfolio never enter this design.
preserve
    keep if year == 2007 & !missing(city_premium_million_rmb) & city_premium_million_rmb > 0
    bys insurer_id: egen double base_premium_2007 = total(city_premium_million_rmb)
    gen double w_ic_2007 = city_premium_million_rmb / base_premium_2007 if base_premium_2007 > 0
    keep insurer_id city_id w_ic_2007
    isid insurer_id city_id
    bys insurer_id: egen double weight_sum = total(w_ic_2007)
    assert abs(weight_sum - 1) < 1e-10
    drop weight_sum
    tempfile frozen_weights
    save `frozen_weights'
restore

preserve
    keep city_id year rain_p99_365d L1_rain_p95
    bys city_id year: keep if _n == 1
    isid city_id year
    tempfile cityweather
    save `cityweather'
restore

use `frozen_weights', clear
joinby city_id using `cityweather'
gen double weighted_p99 = w_ic_2007 * rain_p99_365d
* L1 city P95 was correctly constructed on the complete weather panel before
* this analysis file was saved; carry it as the pre-specified P95 alternative.
gen double weighted_p95 = w_ic_2007 * L1_rain_p95
collapse (sum) portfolio_rain_p99_2007w = weighted_p99 ///
               portfolio_rain_p95_2007w = weighted_p95, by(insurer_id year)
isid insurer_id year
xtset insurer_id year
gen double L1_portfolio_rain_p99 = L1.portfolio_rain_p99_2007w
gen double L2_portfolio_rain_p99 = L2.portfolio_rain_p99_2007w
gen double F1_portfolio_rain_p99 = F1.portfolio_rain_p99_2007w
* portfolio_rain_p95_2007w already corresponds to city P95 at t-1.
gen double L1_portfolio_rain_p95 = portfolio_rain_p95_2007w
tempfile portfolio_exposure
save `portfolio_exposure'

* Firm-year scale, loss pressure and capital use only observed positive city
* records.  They are support controls, never a reconstruction of missing rows.
use "`src'", clear
keep insurer_id insurer_code city_id year city_premium_million_rmb ///
     city_claims_paid_million_rmb assets_million_rmb equity_million_rmb ///
     capital_ratio_equity_assets
isid insurer_id city_id year
bys insurer_id year: egen double firm_premium_mn = total(city_premium_million_rmb)
bys insurer_id year: egen double firm_claims_mn = total(city_claims_paid_million_rmb)
bys insurer_id year: egen double firm_assets_mn = max(assets_million_rmb)
bys insurer_id year: egen double firm_equity_mn = max(equity_million_rmb)
bys insurer_id year: egen double firm_equity_asset_ratio = max(capital_ratio_equity_assets)
bys insurer_id year: keep if _n == 1
isid insurer_id year
gen double firm_claim_ratio = firm_claims_mn / firm_premium_mn if firm_claims_mn >= 0 & firm_premium_mn > 0
xtset insurer_id year
gen double L2_ln_firm_premium = ln(L2.firm_premium_mn) if L2.firm_premium_mn > 0
gen double L2_firm_claim_ratio = L2.firm_claim_ratio
gen double L2_ln_assets = ln(L2.firm_assets_mn) if L2.firm_assets_mn > 0
gen double L2_equity_asset_ratio = L2.firm_equity_asset_ratio

merge 1:1 insurer_id year using `portfolio_exposure', keep(match) nogen
merge m:1 insurer_code year using `reinsurer_year', keep(master match) gen(reins_merge)

* The numerator is in million RMB; retain zero ceding in asinh/ln(1+x)
* outcomes.  Ratio outcomes reject negative cessions and ratios above five,
* with all exclusions counted below rather than silently transformed.
gen double ceded_ratio = nonmandatory_ceded_premium_mn / firm_premium_mn ///
    if nonmandatory_ceded_premium_mn >= 0 & firm_premium_mn > 0
gen double recovery_ratio = nonmandatory_recovered_claims_mn / firm_premium_mn ///
    if nonmandatory_recovered_claims_mn >= 0 & firm_premium_mn > 0
gen byte implausible_ceded_ratio = ceded_ratio > 5 if !missing(ceded_ratio)
replace ceded_ratio = . if implausible_ceded_ratio
gen byte implausible_recovery_ratio = recovery_ratio > 5 if !missing(recovery_ratio)
replace recovery_ratio = . if implausible_recovery_ratio
gen double asinh_ceded_ratio = asinh(ceded_ratio) if !missing(ceded_ratio)
gen double ln1p_ceded_premium = ln(1 + nonmandatory_ceded_premium_mn) if nonmandatory_ceded_premium_mn >= 0
gen double asinh_recovery_ratio = asinh(recovery_ratio) if !missing(recovery_ratio)

* Main sample begins in 2009: t-2 controls precede the t-1 portfolio shock.
local controls "L2_ln_firm_premium L2_firm_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_rain_p99"
gen byte base_sample = !missing(asinh_ceded_ratio, L1_portfolio_rain_p99)
gen byte main_sample = base_sample
foreach v of local controls {
    replace main_sample = 0 if missing(`v')
}
gen byte p95_sample = main_sample & !missing(L1_portfolio_rain_p95)
gen byte dynamic_sample = main_sample & !missing(F1_portfolio_rain_p99)

display as text "=== FIXED-PORTFOLIO REINSURANCE GATES ==="
count if base_sample
display as result "Base observations = " r(N)
count if main_sample
display as result "Main observations = " r(N)
quietly summarize year if main_sample
display as result "Main year range = " r(min) " to " r(max)
egen byte tag_insurer = tag(insurer_id) if main_sample
count if tag_insurer
display as result "Main insurers = " r(N)
count if reins_merge == 3 & !missing(L1_portfolio_rain_p99)
display as result "Exposure records with reinsurance match = " r(N)
count if implausible_ceded_ratio == 1
display as result "Dropped ceded ratios >5 = " r(N)

eststo clear
* Baseline: one lagged, directly entered portfolio-weather shock; no interaction.
reghdfe asinh_ceded_ratio L1_portfolio_rain_p99 if base_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo M1_uncontrolled
reghdfe asinh_ceded_ratio L1_portfolio_rain_p99 `controls' if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo M2_main
* Same estimand under a bounded-level and ceding-amount outcome.
reghdfe ceded_ratio L1_portfolio_rain_p99 `controls' if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo M3_ratio
reghdfe ln1p_ceded_premium L1_portfolio_rain_p99 `controls' if main_sample & !missing(ln1p_ceded_premium), absorb(insurer_id year) vce(cluster insurer_id)
eststo M4_ceded_amount

* Pre-specified timing and measurement checks, not alternatives chosen by sign.
reghdfe asinh_ceded_ratio L1_portfolio_rain_p95 `controls' if p95_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo R1_p95
reghdfe asinh_ceded_ratio L1_portfolio_rain_p99 F1_portfolio_rain_p99 `controls' if dynamic_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo R2_future_placebo
reghdfe asinh_ceded_ratio portfolio_rain_p99_2007w L1_portfolio_rain_p99 L2_portfolio_rain_p99 ///
    L2_ln_firm_premium L2_firm_claim_ratio L2_ln_assets L2_equity_asset_ratio if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo R3_dynamic

* Mechanism-consistent validation: exposure should affect next-year reinsurance
* recoveries only if the ceded-risk-transfer response is economically active.
reghdfe asinh_recovery_ratio L1_portfolio_rain_p99 `controls' if main_sample & !missing(asinh_recovery_ratio), absorb(insurer_id year) vce(cluster insurer_id)
eststo K1_recovery

esttab M1_uncontrolled M2_main M3_ratio M4_ceded_amount using "`out'/Table_1_fixed_portfolio_reinsurance_main.csv", replace csv ///
    mtitles("无控制" "主回归" "分出保费率" "分出保费金额") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_portfolio_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab R1_p95 R2_future_placebo R3_dynamic K1_recovery using "`out'/Table_2_reinsurance_timing_measurement_channel.csv", replace csv ///
    mtitles("P95替代" "未来暴露安慰剂" "当期-滞后动态" "摊回分保赔付") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(portfolio_rain_p99_2007w L1_portfolio_rain_p99 L2_portfolio_rain_p99 L1_portfolio_rain_p95 F1_portfolio_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/result_registry.txt", write replace
file write reg "Question: Does an insurer increase non-mandatory risk transfer after extreme rain in its fixed 2007 underwriting geography?" _n
file write reg "Portfolio weights: observed positive 2007 insurer-city premiums; weights sum to one within insurer." _n
file write reg "Main estimand: t-1 2007-weighted ERA5-Land city P99 days -> t asinh(nonmandatory ceded premium / observed national city-premium sum); insurer and year FE; insurer-clustered SE; no interaction." _n
foreach m in M1_uncontrolled M2_main M3_ratio M4_ceded_amount R1_p95 R2_future_placebo R3_dynamic K1_recovery {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in portfolio_rain_p99_2007w L1_portfolio_rain_p99 L2_portfolio_rain_p99 L1_portfolio_rain_p95 F1_portfolio_rain_p99 {
        capture scalar bb = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file write reg "Boundary: exposure is a fixed-portfolio weather index, not a randomized catastrophe assignment. The recovery result is a downstream consistency check, not a causal mediation estimate." _n
file close reg

preserve
    keep insurer_id insurer_code year portfolio_rain_p99_2007w L1_portfolio_rain_p99 L2_portfolio_rain_p99 ///
         F1_portfolio_rain_p99 ceded_ratio asinh_ceded_ratio recovery_ratio ///
         base_sample main_sample p95_sample dynamic_sample reins_merge ///
         implausible_ceded_ratio L2_ln_firm_premium L2_firm_claim_ratio ///
         L2_ln_assets L2_equity_asset_ratio L1_portfolio_rain_p95 ///
         ln1p_ceded_premium asinh_recovery_ratio
    save "`out'/fixed_portfolio_reinsurance_analysis.dta", replace
restore

log close
exit, clear
