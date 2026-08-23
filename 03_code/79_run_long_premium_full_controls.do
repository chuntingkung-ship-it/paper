version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Purpose: the 2005--2024 paper-level premium specification.  All controls
* are measured at t-2, so they predate the t-1 rainfall exposure.  Missing
* company-city-year records are never converted to zero business.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local panel "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture mkdir "`out'"
capture log close _all
log using "`out'/long_premium_full_controls.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* Construct exposure lags on the complete city-year weather panel, rather
* than on the observed insurer-city spell.
tempfile weather
import delimited using "`rain'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_p99_365d rain_p95_365d rain_gt50_grid_aw_365d rain_total_mm
isid province city year
egen long city_id = group(province city)
xtset city_id year
gen double L1_rain_p99 = L1.rain_p99_365d
gen double L2_rain_p99 = L2.rain_p99_365d
gen double F1_rain_p99 = F1.rain_p99_365d
gen double L1_rain_p95 = L1.rain_p95_365d
gen double L1_rain_gt50 = L1.rain_gt50_grid_aw_365d
gen double L2_rain_total = L2.rain_total_mm
keep province city year rain_p99_365d L1_rain_p99 L2_rain_p99 F1_rain_p99 L1_rain_p95 L1_rain_gt50 L2_rain_total
save `weather'

* Observed company-city business records only.
use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year
rename province_name province
rename city_name_key city
merge m:1 province city year using `weather', keep(match) nogen
keep if city_premium_million_rmb > 0

egen long insurer_id = group(insurer_code)
egen long city_id = group(province city)
egen long ic_id = group(insurer_id city_id)
egen long iy_id = group(insurer_id year)
egen long py_id = group(province year)
sort ic_id year
gen double ln_premium = ln(city_premium_million_rmb)
gen double rel_claim_ratio = city_claims_paid_million_rmb / city_premium_million_rmb if city_claims_paid_million_rmb >= 0
gen double asinh_claims = asinh(city_claims_paid_million_rmb) if city_claims_paid_million_rmb >= 0
gen double asinh_claim_ratio = asinh(rel_claim_ratio) if rel_claim_ratio >= 0

* Company-city history.  t-2 predates the t-1 shock by construction.
xtset ic_id year
gen double L2_ln_premium = L2.ln_premium
gen double L2_rel_claim_ratio = L2.rel_claim_ratio

* City market structure and insurance composition are based only on reported,
* positive business records in that city-year.  They are controls for local
* market scale, incumbency and product composition, not post-shock mediators.
bys city_id year: egen double city_premium_total = total(city_premium_million_rmb)
gen double city_share = city_premium_million_rmb / city_premium_total if city_premium_total > 0
bys city_id year: egen double city_hhi = total(city_share^2)
bys city_id year: gen long city_n_insurer = _N
bys city_id year: egen double city_claims_total = total(city_claims_paid_million_rmb)
gen double city_claim_ratio = city_claims_total / city_premium_total if city_claims_total >= 0 & city_premium_total > 0

* The 2005--2024 source stores agriculture and short-term-health columns as
* strings in part of the historical file.  Do not silently destring them.
* The mix robustness therefore uses six consistently numeric lines only.
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    bys city_id year: egen double city_`v' = total(`v')
    gen double share_`v' = city_`v' / city_premium_total if city_premium_total > 0
}

preserve
keep city_id year city_premium_total city_hhi city_n_insurer city_claim_ratio ///
    share_source_007 share_source_008 share_source_009 share_source_010 share_source_015 share_source_016
bys city_id year: keep if _n == 1
isid city_id year
xtset city_id year
gen double L2_ln_city_premium = ln(L2.city_premium_total) if L2.city_premium_total > 0
gen double L2_city_hhi = L2.city_hhi
gen double L2_ln_city_n_insurer = ln(L2.city_n_insurer) if L2.city_n_insurer > 0
gen double L2_city_claim_ratio = L2.city_claim_ratio
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    gen double L2_share_`v' = L2.share_`v'
}
keep city_id year L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio ///
    L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016
tempfile citycontrols
save `citycontrols'
restore
merge m:1 city_id year using `citycontrols', assert(match) nogen

* 2005--2024 panel: year t outcome, rainfall in t-1.  2005 enters only when
* the weather lag exists; no unobserved business is imputed.
gen byte base_sample = !missing(ln_premium, L1_rain_p99)
gen byte relation_control_sample = base_sample & !missing(L2_ln_premium, L2_rel_claim_ratio)
gen byte market_control_sample = relation_control_sample & !missing(L2_ln_city_premium, L2_city_hhi, L2_ln_city_n_insurer, L2_city_claim_ratio, L2_rain_p99, L2_rain_total)
gen byte full_control_sample = market_control_sample & !missing(L2_share_source_007, L2_share_source_008, L2_share_source_009, L2_share_source_010, L2_share_source_015, L2_share_source_016)

display as text "=== LONG-PANEL GATES ==="
count if base_sample
display as result "Base long sample = " r(N)
count if relation_control_sample
display as result "Relationship-control common support = " r(N)
count if market_control_sample
display as result "Market-control common support = " r(N)
count if full_control_sample
display as result "Full pre-shock-control common support = " r(N)
quietly summarize year if full_control_sample
display as result "Full-control year range = " r(min) " to " r(max)
egen byte tag_city = tag(city_id) if full_control_sample
egen byte tag_insurer = tag(insurer_id) if full_control_sample
count if tag_city
display as result "Full-control cities = " r(N)
count if tag_insurer
display as result "Full-control insurers = " r(N)

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local market_controls_nohistory "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"

eststo clear
* Columns (1)--(4) are the nested main table.  Column (4), with all
* pre-specified t-2 controls, is the preferred long-panel specification.
reghdfe ln_premium L1_rain_p99 if base_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M1_fullsample
reghdfe ln_premium L1_rain_p99 if full_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M2_common
reghdfe ln_premium L1_rain_p99 `relation_controls' if full_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M3_relation
reghdfe ln_premium L1_rain_p99 `relation_controls' `market_controls' `mix_controls' if full_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo M4_preferred

* Exposure and timing tests retain the exact preferred common-support sample.
reghdfe ln_premium L1_rain_p95 `all_controls' if full_control_sample & !missing(L1_rain_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R1_p95
reghdfe ln_premium L1_rain_gt50 `all_controls' if full_control_sample & !missing(L1_rain_gt50), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R2_gt50
reghdfe ln_premium L1_rain_p99 F1_rain_p99 `all_controls' if full_control_sample & !missing(F1_rain_p99), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R3_future
reghdfe ln_premium rain_p99_365d L1_rain_p99 L2_rain_p99 `relation_controls' `market_controls_nohistory' `mix_controls' if full_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R4_dynamic

esttab M1_fullsample M2_common M3_relation M4_preferred using "`out'/table_1_long_premium_main.csv", replace csv ///
    cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 `relation_controls' `market_controls') ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab R1_p95 R2_gt50 R3_future R4_dynamic using "`out'/table_2_long_premium_timing_and_measurement.csv", replace csv ///
    cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p95 L1_rain_gt50 L1_rain_p99 F1_rain_p99 rain_p99_365d L2_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* These are validation outcomes, not baseline controls.  Current rainfall is
* used because paid claims are realized contemporaneously with the shock.
reghdfe asinh_claims rain_p99_365d `all_controls' if full_control_sample & !missing(asinh_claims), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V1_claims
reghdfe asinh_claim_ratio rain_p99_365d `all_controls' if full_control_sample & !missing(asinh_claim_ratio), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V2_claimratio
reghdfe asinh_claims rain_p99_365d L1_rain_p99 L2_rain_p99 `relation_controls' `market_controls_nohistory' `mix_controls' if full_control_sample & !missing(asinh_claims), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo V3_claimsdynamic
esttab V1_claims V2_claimratio V3_claimsdynamic using "`out'/table_3_physical_risk_validation.csv", replace csv ///
    cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") ///
    keep(rain_p99_365d L1_rain_p99 L2_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/result_registry.txt", write replace
foreach m in M1_fullsample M2_common M3_relation M4_preferred R1_p95 R2_gt50 R3_future R4_dynamic V1_claims V2_claimratio V3_claimsdynamic {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in L1_rain_p99 L1_rain_p95 L1_rain_gt50 F1_rain_p99 rain_p99_365d L2_rain_p99 {
        capture scalar b = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file close reg

save "`out'/long_premium_full_controls_analysis.dta", replace
log close
exit, clear
