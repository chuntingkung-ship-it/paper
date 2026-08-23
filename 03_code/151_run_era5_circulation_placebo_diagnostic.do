version 19.5
clear all
set more off
set linesize 255

* Exclusion/anticipation diagnostic only. No 2SLS and no main-result update.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local city_panel "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local circ "`proj'/02_data/processed/ERA5_环流IV_城市降雨_v1/era5_circulation_city_year_candidate_1981_2024.csv"
local out "`proj'/04_outputs/causal_iv_route_diagnostic_20260821"

capture which reghdfe
if _rc exit 499

tempfile z
import delimited using "`circ'", clear varnames(1) encoding(utf-8)
rename province province_circ
rename city city_circ
rename year year_circ
keep province_circ city_circ year_circ circ_z_candidate
rename province_circ province
rename city_circ city
rename year_circ year
isid province city year
save `z'

use "`city_panel'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
merge m:1 province city year using `z', keep(master match) gen(_merge_circ)
xtset ic_id year
gen F1_circ_z = F.circ_z_candidate
gen L1_circ_z = L.circ_z_candidate
gen byte sample = full_control_sample & !missing(ln_city_share,L1_rain_p99,F1_circ_z)
gen byte reduced_sample = full_control_sample & !missing(ln_city_share,L1_rain_p99,L1_circ_z)

reghdfe ln_city_share F1_circ_z L1_rain_p99 if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo PL_future_share
reghdfe ln_city_share L1_circ_z L1_rain_p99 if reduced_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo RF_lag_share

file open reg using "`out'/era5_circulation_placebo_diagnostic_registry.txt", write replace
file write reg "Diagnostic only; future-circulation placebo and reduced-form association; no 2SLS and no causal claim." _n
foreach m in PL_future_share RF_lag_share {
    estimates restore `m'
    if "`m'" == "PL_future_share" local v F1_circ_z
    else local v L1_circ_z
    file write reg "`m' var=`v' N=" %12.0f (e(N)) " b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
}
file write reg "interpretation=future placebo is an exclusion/anticipation diagnostic; significance is a failure signal, non-significance is not proof of exclusion." _n
file close reg
exit, clear
