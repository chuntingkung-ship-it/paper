version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Paper-level forward-growth specification.  The current-year rainfall shock
* predicts the next calendar year's business-volume growth within an observed
* insurer-city relationship; every control is measured in t-1.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local panel "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_前瞻保费增长_预定控制_2005_2024"
capture mkdir "`out'"
capture log close _all
log using "`out'/forward_premium_full_controls.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

* Build weather lags/leads on the complete city-year series before merging.
tempfile weather
import delimited using "`rain'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_gt50_grid_aw_365d rain_gt50_grid_unweighted_365d rain_p99_365d rain_p95_365d rain_total_mm
isid province city year
egen long city_id = group(province city)
xtset city_id year
gen double L1_prec50 = L1.rain_gt50_grid_aw_365d
gen double L1_p99 = L1.rain_p99_365d
gen double L1_total = L1.rain_total_mm
gen double F2_prec50 = F2.rain_gt50_grid_aw_365d
keep province city year rain_gt50_grid_aw_365d rain_gt50_grid_unweighted_365d rain_p99_365d rain_p95_365d L1_prec50 L1_p99 L1_total F2_prec50
save `weather'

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
sort ic_id year
gen double ln_premium = ln(city_premium_million_rmb)
gen double rel_claim_ratio = city_claims_paid_million_rmb / city_premium_million_rmb if city_claims_paid_million_rmb >= 0

* Outcome: only an observed t-to-t+1 relation enters.  No absent record is zero.
by ic_id: gen double g_ln_premium_f1 = ln_premium[_n+1] - ln_premium if year[_n+1] == year + 1
gen int outcome_year = year + 1 if !missing(g_ln_premium_f1)
egen long iy_next_id = group(insurer_id outcome_year)
egen long py_next_id = group(province outcome_year)

* Predetermined relationship controls (t-1).
xtset ic_id year
gen double L1_ln_premium = L1.ln_premium
gen double L1_rel_claim_ratio = L1.rel_claim_ratio

* City market controls and six consistently numeric product shares at t-1.
bys city_id year: egen double city_premium_total = total(city_premium_million_rmb)
gen double city_share = city_premium_million_rmb / city_premium_total if city_premium_total > 0
bys city_id year: egen double city_hhi = total(city_share^2)
bys city_id year: gen long city_n_insurer = _N
bys city_id year: egen double city_claims_total = total(city_claims_paid_million_rmb)
gen double city_claim_ratio = city_claims_total / city_premium_total if city_premium_total > 0 & city_claims_total >= 0
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    bys city_id year: egen double city_`v' = total(`v')
    gen double share_`v' = city_`v' / city_premium_total if city_premium_total > 0
}
preserve
keep city_id year city_premium_total city_hhi city_n_insurer city_claim_ratio share_source_007 share_source_008 share_source_009 share_source_010 share_source_015 share_source_016
bys city_id year: keep if _n == 1
isid city_id year
xtset city_id year
gen double L1_ln_city_premium = ln(L1.city_premium_total) if L1.city_premium_total > 0
gen double L1_city_hhi = L1.city_hhi
gen double L1_ln_city_n_insurer = ln(L1.city_n_insurer) if L1.city_n_insurer > 0
gen double L1_city_claim_ratio = L1.city_claim_ratio
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    gen double L1_share_`v' = L1.share_`v'
}
keep city_id year L1_ln_city_premium L1_city_hhi L1_ln_city_n_insurer L1_city_claim_ratio L1_share_source_007 L1_share_source_008 L1_share_source_009 L1_share_source_010 L1_share_source_015 L1_share_source_016
tempfile citycontrols
save `citycontrols'
restore
merge m:1 city_id year using `citycontrols', assert(match) nogen

local relation_controls "L1_ln_premium L1_rel_claim_ratio"
local market_controls "L1_ln_city_premium L1_city_hhi L1_ln_city_n_insurer L1_city_claim_ratio L1_prec50 L1_p99 L1_total"
local mix_controls "L1_share_source_007 L1_share_source_008 L1_share_source_009 L1_share_source_010 L1_share_source_015 L1_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
gen byte base_sample = !missing(g_ln_premium_f1, rain_gt50_grid_aw_365d, ic_id, iy_next_id, py_next_id)
gen byte full_control_sample = base_sample
foreach v of local all_controls {
    replace full_control_sample = 0 if missing(`v')
}
count if base_sample
display as result "Forward-growth base sample = " r(N)
count if full_control_sample
display as result "Forward-growth full-control sample = " r(N)
summarize year if full_control_sample
display as result "Full-control shock years = " r(min) " to " r(max)

* Baseline: published-style physical exposure, direct main effect, no interaction.
eststo clear
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d if base_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo M1_base
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d if full_control_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo M2_common
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d `relation_controls' if full_control_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo M3_relation
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d `all_controls' if full_control_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo M4_preferred

* Pre-declared measurement and falsification checks; none replaces M4.
reghdfe g_ln_premium_f1 rain_gt50_grid_unweighted_365d `all_controls' if full_control_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo R1_unweighted
reghdfe g_ln_premium_f1 rain_p99_365d `all_controls' if full_control_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo R2_p99
reghdfe g_ln_premium_f1 rain_p95_365d `all_controls' if full_control_sample, absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo R3_p95
reghdfe g_ln_premium_f1 rain_gt50_grid_aw_365d F2_prec50 `all_controls' if full_control_sample & !missing(F2_prec50), absorb(ic_id iy_next_id py_next_id) vce(cluster city_id insurer_id)
eststo R4_future

esttab M1_base M2_common M3_relation M4_preferred using "`out'/table_1_forward_premium_main.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(rain_gt50_grid_aw_365d `relation_controls' `market_controls') stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab R1_unweighted R2_p99 R3_p95 R4_future using "`out'/table_2_forward_premium_measurement.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(rain_gt50_grid_unweighted_365d rain_p99_365d rain_p95_365d rain_gt50_grid_aw_365d F2_prec50) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/result_registry.txt", write replace
foreach m in M1_base M2_common M3_relation M4_preferred R1_unweighted R2_p99 R3_p95 R4_future {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in rain_gt50_grid_aw_365d rain_gt50_grid_unweighted_365d rain_p99_365d rain_p95_365d F2_prec50 {
        capture scalar b = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file close reg
save "`out'/forward_premium_full_controls_analysis.dta", replace
log close
exit, clear
