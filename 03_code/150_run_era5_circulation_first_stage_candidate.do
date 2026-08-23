version 19.5
clear all
set more off
set linesize 255

* Candidate relevance only. No insurer outcome regression or causal claim.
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
keep province city year rain_p99_365d L1_rain_p99
rename rain_p99_365d rain_p99
collapse (mean) rain_p99 L1_rain_p99, by(province city year)
egen long city_id = group(province city)
isid city_id year
merge 1:1 province city year using `z', keep(master match) gen(_merge_circ)
gen byte sample = inrange(year,2005,2024) & !missing(rain_p99,circ_z_candidate)
xtset city_id year
gen L1_circ_z = L1.circ_z_candidate
gen byte lag_sample = inrange(year,2005,2024) & !missing(L1_rain_p99,L1_circ_z)

reghdfe rain_p99 circ_z_candidate if sample, absorb(city_id year) vce(cluster city_id)
eststo FS_circ_current
reghdfe L1_rain_p99 L1_circ_z if lag_sample, absorb(city_id year) vce(cluster city_id)
eststo FS_circ_lag

file open reg using "`out'/era5_circulation_first_stage_candidate_registry.txt", write replace
file write reg "Candidate only; fixed pre-shock circulation loading; no insurer outcome regression and no causal claim." _n
foreach m in FS_circ_current FS_circ_lag {
    estimates restore `m'
    if "`m'" == "FS_circ_current" local ivar circ_z_candidate
    else local ivar L1_circ_z
    file write reg "`m' var=`ivar' N=" %12.0f (e(N)) " F=" %12.4f ((_b[`ivar']/_se[`ivar'])^2) " b=" %12.8f (_b[`ivar']) " se=" %12.8f (_se[`ivar']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`ivar']/_se[`ivar']))) _n
}
file write reg "loading_window=1981-2007; rainy_season=May-October; instrument_window=2008-2024" _n
file write reg "interpretation=first-stage relevance only; direct circulation paths and exclusion restriction remain untested." _n
file close reg
exit, clear
