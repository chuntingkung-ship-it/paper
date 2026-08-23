version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Theory-led tests for the local competitive reallocation interpretation.
* Baseline remains a direct rainfall term. Interactions appear only here.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local reins "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local out "`proj'/04_outputs/BOM_机制异质性重构_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/theory_channels_and_heterogeneity.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* ---------- Firm-year non-mandatory ceded-premium intensity ----------
import excel using "`reins'", firstrow clear
rename 年份 year_s
rename 保险公司代码 insurer_code
rename J nonmandatory_ceded_premium_mn
destring year_s nonmandatory_ceded_premium_mn, replace force
rename year_s year
keep year insurer_code nonmandatory_ceded_premium_mn
drop if missing(year,insurer_code)
* The vendor workbook contains a small number of repeated insurer-year rows.
* Keep a value only when repeats agree; otherwise leave it missing for audit.
bys insurer_code year: egen double ceded_min = min(nonmandatory_ceded_premium_mn)
bys insurer_code year: egen double ceded_max = max(nonmandatory_ceded_premium_mn)
gen byte ceded_conflict = ceded_min!=ceded_max if !missing(ceded_min,ceded_max)
replace nonmandatory_ceded_premium_mn=. if ceded_conflict==1
bys insurer_code year: keep if _n==1
drop ceded_min ceded_max ceded_conflict
isid insurer_code year
tempfile reinsurer_year
save `reinsurer_year'

use "`src'", clear
merge m:1 insurer_code year using `reinsurer_year', keep(master match) gen(reins_merge)

gen double ln_city_share = ln(city_share) if city_share > 0
gen double insured_amount_100m = real(source_031)
gen double ln_insured_amount = ln(insured_amount_100m) if insured_amount_100m > 0
gen double ln_avg_premium_rate = ln(city_premium_million_rmb/(insured_amount_100m*100)) if city_premium_million_rmb > 0 & insured_amount_100m > 0

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local controls "`relation_controls' `market_controls' `mix_controls'"

* Insurer-year capacity and diversification variables. All moderators enter
* with a two-year lag, before the t-1 rainfall exposure.
bys insurer_id year: egen double insurer_city_premium_sum = total(city_premium_million_rmb)
gen double insurer_city_weight = city_premium_million_rmb/insurer_city_premium_sum if insurer_city_premium_sum>0
bys insurer_id year: egen double insurer_geo_hhi = total(insurer_city_weight^2)
bys insurer_id year: egen int insurer_city_count = count(city_id)

preserve
    keep insurer_id year assets_million_rmb equity_million_rmb capital_ratio_equity_assets national_premium_million_rmb nonmandatory_ceded_premium_mn insurer_geo_hhi insurer_city_count
    bys insurer_id year: keep if _n==1
    isid insurer_id year
    gen double ceded_intensity = nonmandatory_ceded_premium_mn/national_premium_million_rmb if nonmandatory_ceded_premium_mn>=0 & national_premium_million_rmb>0
    replace ceded_intensity = . if ceded_intensity>5
    quietly summarize ceded_intensity, detail
    scalar ceded_p1=r(p1)
    scalar ceded_p99=r(p99)
    replace ceded_intensity=ceded_p1 if ceded_intensity<ceded_p1 & !missing(ceded_intensity)
    replace ceded_intensity=ceded_p99 if ceded_intensity>ceded_p99 & !missing(ceded_intensity)
    xtset insurer_id year
    gen double L2_ln_assets = ln(L2.assets_million_rmb) if L2.assets_million_rmb>0
    gen double L2_equity_asset_ratio = L2.capital_ratio_equity_assets
    gen double L2_ceded_intensity = L2.ceded_intensity
    gen double L2_geo_hhi = L2.insurer_geo_hhi
    gen double L2_ln_city_count = ln(L2.insurer_city_count) if L2.insurer_city_count>0
    keep insurer_id year L2_ln_assets L2_equity_asset_ratio L2_ceded_intensity L2_geo_hhi L2_ln_city_count
    tempfile firmmods
    save `firmmods'
restore
merge m:1 insurer_id year using `firmmods', assert(match) nogen

gen byte common = full_control_sample & !missing(ln_premium,ln_city_share,L1_rain_p99)
foreach v in L2_ln_assets L2_equity_asset_ratio L2_ceded_intensity L2_geo_hhi L2_share_source_007 {
    quietly summarize `v' if common & !missing(`v'), detail
    scalar med_`v'=r(p50)
}
gen byte high_assets = L2_ln_assets>=med_L2_ln_assets if !missing(L2_ln_assets)
gen byte high_equity = L2_equity_asset_ratio>=med_L2_equity_asset_ratio if !missing(L2_equity_asset_ratio)
gen byte high_ceded = L2_ceded_intensity>=med_L2_ceded_intensity if !missing(L2_ceded_intensity)
gen byte high_diversified = L2_geo_hhi<med_L2_geo_hhi if !missing(L2_geo_hhi)
gen byte high_property_mix = L2_share_source_007>=med_L2_share_source_007 if !missing(L2_share_source_007)

* ---------- Main outcome heterogeneity: company-city premium ----------
eststo clear
reghdfe ln_premium c.L1_rain_p99##i.high_assets `controls' if common & !missing(high_assets), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HP_assets
reghdfe ln_premium c.L1_rain_p99##i.high_equity `controls' if common & !missing(high_equity), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HP_equity
reghdfe ln_premium c.L1_rain_p99##i.high_ceded `controls' if common & !missing(high_ceded), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HP_ceded
reghdfe ln_premium c.L1_rain_p99##i.high_diversified `controls' if common & !missing(high_diversified), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HP_diversified
reghdfe ln_premium c.L1_rain_p99##i.high_property_mix `controls' if common & !missing(high_property_mix), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HP_property

esttab HP_assets HP_equity HP_ceded HP_diversified HP_property using "`out'/Table_H1_premium_heterogeneity.csv", replace csv ///
    mtitles("资产规模" "账面权益比率" "非强制分出保费强度" "地域多元化" "企业财产险占比") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 1.high_assets#c.L1_rain_p99 1.high_equity#c.L1_rain_p99 1.high_ceded#c.L1_rain_p99 1.high_diversified#c.L1_rain_p99 1.high_property_mix#c.L1_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* ---------- Relative local-market-share corroboration ----------
reghdfe ln_city_share c.L1_rain_p99##i.high_assets `controls' if common & !missing(high_assets), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HS_assets
reghdfe ln_city_share c.L1_rain_p99##i.high_ceded `controls' if common & !missing(high_ceded), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HS_ceded
reghdfe ln_city_share c.L1_rain_p99##i.high_diversified `controls' if common & !missing(high_diversified), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HS_diversified
reghdfe ln_city_share c.L1_rain_p99##i.high_property_mix `controls' if common & !missing(high_property_mix), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo HS_property

esttab HS_assets HS_ceded HS_diversified HS_property using "`out'/Table_H2_share_heterogeneity.csv", replace csv ///
    mtitles("资产规模" "非强制分出保费强度" "地域多元化" "企业财产险占比") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 1.high_assets#c.L1_rain_p99 1.high_ceded#c.L1_rain_p99 1.high_diversified#c.L1_rain_p99 1.high_property_mix#c.L1_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* ---------- Quantity/rate decomposition on comparable rows ----------
gen byte amount_sample = common & !missing(ln_insured_amount,ln_avg_premium_rate)
reghdfe ln_insured_amount L1_rain_p99 `controls' if amount_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M_amount
reghdfe ln_avg_premium_rate L1_rain_p99 `controls' if amount_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M_rate
reghdfe ln_insured_amount c.L1_rain_p99##i.high_assets `controls' if amount_sample & !missing(high_assets), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M_amount_assets
reghdfe ln_insured_amount c.L1_rain_p99##i.high_property_mix `controls' if amount_sample & !missing(high_property_mix), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M_amount_property

esttab M_amount M_rate M_amount_assets M_amount_property using "`out'/Table_M_quantity_rate_channel.csv", replace csv ///
    mtitles("保险金额" "组合平均费率" "保险金额×资产" "保险金额×企业财产险") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 1.high_assets#c.L1_rain_p99 1.high_property_mix#c.L1_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* Registry with subgroup slopes rather than interaction coefficients alone.
file open reg using "`out'/theory_channel_registry.txt", write replace
file write reg "Ceded intensity = non-mandatory ceded premium / national premium; winsorized p1/p99; t-2 moderator; not called solvency or reinsurance capacity." _n
file write reg "Outcome roles: ln_premium=published-form business-volume baseline candidate; ln_city_share=within-city relative competitive position; insured amount/rate=quantity-price decomposition." _n
foreach pair in "HP_assets high_assets" "HP_equity high_equity" "HP_ceded high_ceded" "HP_diversified high_diversified" "HP_property high_property_mix" "HS_assets high_assets" "HS_ceded high_ceded" "HS_diversified high_diversified" "HS_property high_property_mix" "M_amount_assets high_assets" "M_amount_property high_property_mix" {
    gettoken model group : pair
    estimates restore `model'
    lincom L1_rain_p99
    scalar low_b=r(estimate)
    scalar low_se=r(se)
    lincom L1_rain_p99 + 1.`group'#c.L1_rain_p99
    scalar high_b=r(estimate)
    scalar high_se=r(se)
    scalar diff_b=_b[1.`group'#c.L1_rain_p99]
    scalar diff_se=_se[1.`group'#c.L1_rain_p99]
    scalar diff_p=2*ttail(e(df_r),abs(diff_b/diff_se))
    file write reg "`model' low=" %12.8f (low_b) " low_se=" %12.8f (low_se) " high=" %12.8f (high_b) " high_se=" %12.8f (high_se) " diff=" %12.8f (diff_b) " diff_p=" %10.6f (diff_p) " N=" %12.0f (e(N)) _n
}
file close reg
log close
exit, clear
