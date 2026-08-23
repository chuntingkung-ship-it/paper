version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/rain_product_mix_baseline.log", text replace

display as text "=== LOCKED PRODUCT-MIX BASELINE: NO INTERACTION, NO EXIT ==="

* Formal ERA5-Land city weather. Grid-first PREC50 is the locked measure.
import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_weather
rename rain_gt50_grid_aw_365d prec50_aw
isid city year
egen weather_city_id = group(city)
bysort weather_city_id: egen prec50_normal_8110 = mean(cond(inrange(year, 1981, 2010), prec50_aw, .))
bysort weather_city_id: egen p99_normal_8110 = mean(cond(inrange(year, 1981, 2010), rain_p99_365d, .))
gen double prec50_anomaly = prec50_aw - prec50_normal_8110
gen double p99_anomaly = rain_p99_365d - p99_normal_8110
keep city year province_weather prec50_anomaly p99_anomaly
tempfile weather
save `weather'

* Insurer exposure uses t-1 positive observed city premium records only.
* No absent city-insurer record is created or set to zero.
use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `weather', gen(_merge_weather)
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather
assert province == province_weather
drop if missing(insurer_id) | missing(insurer_code)

bysort insurer_id year: egen double insurer_premium_total_observed = total(premium_total_mn) if premium_total_mn > 0
gen double allocation_share = premium_total_mn / insurer_premium_total_observed if premium_total_mn > 0 & insurer_premium_total_observed > 0
bysort insurer_id year: egen double allocation_sum = total(allocation_share)
assert abs(allocation_sum - 1) < 1e-5 if !missing(allocation_sum)

xtset ic_id year
gen double lag_allocation_share = L1.allocation_share
bysort insurer_id year: egen double lag_network_coverage = total(lag_allocation_share)
gen double lag_matched_weight = lag_allocation_share / lag_network_coverage if lag_network_coverage >= 0.90 & !missing(lag_allocation_share)
gen double prec50_piece = lag_matched_weight * prec50_anomaly if !missing(lag_matched_weight)
gen double p99_piece = lag_matched_weight * p99_anomaly if !missing(lag_matched_weight)
bysort insurer_id year: egen double shock_prec50 = total(prec50_piece)
bysort insurer_id year: egen double shock_p99 = total(p99_piece)

keep insurer_id insurer_code year shock_prec50 shock_p99 lag_network_coverage
bysort insurer_id year: keep if _n == 1
isid insurer_id year
tempfile exposure
save `exposure'

* National insurer-by-line table. Dashes remain missing; they are not zero-filled.
import excel using "`root'/02_data/raw/保险数据/各财产保险公司业务统计表（全国版）/各财产保险公司业务统计表（全国版）.xlsx", ///
    sheet("各财产保险公司业务统计表（全国版）") firstrow clear

rename 年份 year_s
rename 保险公司代码 insurer_code
rename 保险公司名称 insurer_name_product
rename 保费收入合计 premium_total_s
rename 企业财产保险 premium_enterprise_s
rename 赔付支出 claims_total_s
rename W claims_enterprise_s

foreach v in premium_total_s premium_enterprise_s claims_total_s claims_enterprise_s {
    replace `v' = "" if inlist(strtrim(`v'), "-", "--", "—")
    destring `v', replace force
}
destring year_s, gen(year) force
drop year_s
isid insurer_code year

rename premium_total_s premium_total_product
rename premium_enterprise_s premium_enterprise
rename claims_total_s claims_total_product
rename claims_enterprise_s claims_enterprise

merge 1:1 insurer_code year using `exposure', gen(_merge_exposure)
tab year _merge_exposure
keep if _merge_exposure == 3
drop _merge_exposure
isid insurer_id year

gen byte invalid_total_premium = premium_total_product <= 0 if !missing(premium_total_product)
gen byte invalid_enterprise_premium = premium_enterprise < 0 if !missing(premium_enterprise)
gen double share_enterprise = premium_enterprise / premium_total_product ///
    if premium_total_product > 0 & premium_enterprise >= 0 & !missing(premium_enterprise)
gen byte invalid_share = !inrange(share_enterprise, 0, 1) if !missing(share_enterprise)
count if invalid_total_premium == 1
display as result "invalid total premium rows = " r(N)
count if invalid_enterprise_premium == 1
display as result "invalid enterprise premium rows = " r(N)
count if invalid_share == 1
display as result "enterprise share outside [0,1] = " r(N)
replace share_enterprise = . if invalid_share == 1

gen double lossratio_enterprise = claims_enterprise / premium_enterprise ///
    if claims_enterprise >= 0 & premium_enterprise > 0 & !missing(claims_enterprise)

xtset insurer_id year
gen double d_share_enterprise_f1 = F1.share_enterprise - share_enterprise
gen double g_ln_enterprise_f1 = ln(F1.premium_enterprise) - ln(premium_enterprise) ///
    if F1.premium_enterprise > 0 & premium_enterprise > 0
gen double g_ln_total_f1 = ln(F1.premium_total_product) - ln(premium_total_product) ///
    if F1.premium_total_product > 0 & premium_total_product > 0
gen double shock_prec50_f2 = F2.shock_prec50

gen byte sample_main = !missing(d_share_enterprise_f1, shock_prec50) & lag_network_coverage >= 0.90
gen byte sample_98 = sample_main & lag_network_coverage >= 0.98
gen byte sample_future = sample_main & !missing(shock_prec50_f2)

display as text "=== DATA GATE ==="
count if sample_main
display as result "main insurer-year N = " r(N)
egen byte tag_insurer = tag(insurer_id) if sample_main
count if tag_insurer == 1
display as result "main insurers = " r(N)
egen byte tag_year = tag(year) if sample_main
count if tag_year == 1
display as result "main shock years = " r(N)
drop tag_insurer tag_year
summarize year lag_network_coverage shock_prec50 shock_p99 share_enterprise d_share_enterprise_f1 ///
    g_ln_enterprise_f1 g_ln_total_f1 lossratio_enterprise if sample_main, detail
bysort insurer_id: egen double sd_shock_within = sd(shock_prec50) if sample_main
summarize sd_shock_within if sample_main
drop sd_shock_within

* B1: locked baseline, firm and year FE; no interaction.
reghdfe d_share_enterprise_f1 shock_prec50 if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store b1_main

* B2: inference sensitivity to common year shocks.
reghdfe d_share_enterprise_f1 shock_prec50 if sample_main, absorb(insurer_id year) vce(cluster insurer_id year)
estimates store b2_twocluster

* R1: stricter lagged network match.
reghdfe d_share_enterprise_f1 shock_prec50 if sample_98, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r1_coverage98

* R2: condition on the starting portfolio share (mean-reversion diagnostic).
reghdfe d_share_enterprise_f1 shock_prec50 share_enterprise if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r2_startshare

* R3: alternative formal extreme-rain measure, pre-specified P99.
reghdfe d_share_enterprise_f1 shock_p99 if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r3_p99

* R4: insurer-specific linear trends.
reghdfe d_share_enterprise_f1 shock_prec50 if sample_main, absorb(insurer_id year insurer_id#c.year) vce(cluster insurer_id)
estimates store r4_firmtrend

* F1: t+2 rainfall is outside the t to t+1 outcome window.
reghdfe d_share_enterprise_f1 shock_prec50 shock_prec50_f2 if sample_future, absorb(insurer_id year) vce(cluster insurer_id)
estimates store f1_future2
test shock_prec50_f2

* Scale decomposition. These do not replace the locked share baseline.
reghdfe g_ln_enterprise_f1 shock_prec50 if sample_main & !missing(g_ln_enterprise_f1), absorb(insurer_id year) vce(cluster insurer_id)
estimates store d1_enterprise_growth
reghdfe g_ln_total_f1 shock_prec50 if sample_main & !missing(g_ln_total_f1), absorb(insurer_id year) vce(cluster insurer_id)
estimates store d2_total_growth

esttab b1_main b2_twocluster r1_coverage98 r2_startshare r3_p99 r4_firmtrend f1_future2 d1_enterprise_growth d2_total_growth ///
    using "`out'/table_rain_product_mix_baseline.csv", replace csv b(7) se(7) ///
    keep(shock_prec50 shock_p99 share_enterprise shock_prec50_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

save "`out'/rain_product_mix_analysis_panel.dta", replace
estimates save "`out'/rain_product_mix_models.ster", replace
display as text "=== PRODUCT-MIX BASELINE END ==="
log close
exit, clear
