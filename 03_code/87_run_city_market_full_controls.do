version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local panel "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/city_market_full_controls.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

tempfile weather
import delimited using "`rain'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_p99_365d rain_gt50_grid_aw_365d rain_p95_365d rain_total_mm
isid province city year
egen long city_id = group(province city)
xtset city_id year
gen double L1_p99 = L1.rain_p99_365d
gen double L1_prec50 = L1.rain_gt50_grid_aw_365d
gen double L2_p99 = L2.rain_p99_365d
gen double L2_total = L2.rain_total_mm
save `weather'

use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(province_name, city_name_key, year)
rename province_name province
rename city_name_key city
merge m:1 province city year using `weather', keep(match) nogen
keep if city_premium_million_rmb > 0
egen long city_id2 = group(province city)
collapse (sum) city_premium_million_rmb city_claims_paid_million_rmb source_007 source_008 source_009 source_010 source_015 source_016, by(province city year city_id2 L1_p99 L1_prec50 L2_p99 L2_total)
isid city_id2 year
gen double ln_city_premium = ln(city_premium_million_rmb)
gen double city_claim_ratio = city_claims_paid_million_rmb / city_premium_million_rmb if city_claims_paid_million_rmb >= 0
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    gen double share_`v' = `v' / city_premium_million_rmb if city_premium_million_rmb > 0
}
xtset city_id2 year
gen double L2_ln_city_premium = ln(L2.city_premium_million_rmb) if L2.city_premium_million_rmb > 0
gen double L2_city_claim_ratio = L2.city_claim_ratio
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    gen double L2_share_`v' = L2.share_`v'
}
egen long py_id = group(province year)
local ctrls "L2_ln_city_premium L2_city_claim_ratio L2_p99 L2_total L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
gen byte sample = !missing(ln_city_premium, L1_p99, city_id2, py_id)
foreach v of local ctrls {
    replace sample = 0 if missing(`v')
}
count if sample
display as result "City-market full-control N = " r(N)
eststo clear
reghdfe ln_city_premium L1_p99 if !missing(ln_city_premium,L1_p99), absorb(city_id2 py_id) vce(cluster city_id2)
eststo M1_nocontrol
reghdfe ln_city_premium L1_p99 `ctrls' if sample, absorb(city_id2 py_id) vce(cluster city_id2)
eststo M2_controls
reghdfe ln_city_premium L1_prec50 `ctrls' if sample, absorb(city_id2 py_id) vce(cluster city_id2)
eststo M3_prec50
esttab M1_nocontrol M2_controls M3_prec50 using "`out'/table_7_city_market_full_controls.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_p99 L1_prec50) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
file open reg using "`out'/city_market_registry.txt", write replace
foreach m in M1_nocontrol M2_controls M3_prec50 {
 estimates restore `m'
 file write reg "`m' N=" %12.0f (e(N)) _n
 foreach v in L1_p99 L1_prec50 {
  capture scalar b = _b[`v']
  if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
 }
}
file close reg
log close
exit, clear
