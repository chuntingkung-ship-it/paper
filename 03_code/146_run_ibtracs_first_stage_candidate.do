version 19.5
clear all
set more off
set linesize 255

* Candidate-only diagnostic. This is not the paper's main IV and does not
* update the result registry. It tests whether an IBTrACS near-track indicator
* predicts the city rainfall exposure before any insurer outcome regression.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local city_panel "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local track "`proj'/04_outputs/causal_iv_route_diagnostic_20260821/ibtracs_city_year_track_preview_200km.csv"
local out "`proj'/04_outputs/causal_iv_route_diagnostic_20260821"

capture which reghdfe
if _rc exit 499

tempfile tracks
import delimited using "`track'", clear varnames(1) encoding(utf-8)
rename season year
rename province province_track
rename city city_track
rename storms track_storms
rename min_distance_deg track_min_distance_deg
keep province_track city_track year track_storms track_min_distance_deg track_points
rename province_track province
rename city_track city
gen byte track_near200 = 1
isid province city year
save `tracks'

use "`city_panel'", clear
keep province city year rain_p99_365d L1_rain_p99
rename rain_p99_365d rain_p99
collapse (mean) rain_p99 L1_rain_p99, by(province city year)
egen long city_id = group(province city)
isid city_id year
merge 1:1 province city year using `tracks', keep(master match) gen(_merge_track)
replace track_near200 = 0 if missing(track_near200)
replace track_storms = 0 if missing(track_storms)
replace track_points = 0 if missing(track_points)
gen byte track_sample = inrange(year,2005,2024)
xtset city_id year
gen L1_track_near200 = L1.track_near200
gen L1_track_storms = L1.track_storms
gen L1_track_min_distance_deg = L1.track_min_distance_deg
gen byte fs_sample = track_sample & !missing(rain_p99,track_near200)
gen byte fs_lag_sample = track_sample & !missing(L1_rain_p99,L1_track_near200)

reghdfe rain_p99 track_near200 if fs_sample, absorb(city_id year) vce(cluster city_id)
eststo FS_current
reghdfe L1_rain_p99 L1_track_near200 if fs_lag_sample, absorb(city_id year) vce(cluster city_id)
eststo FS_lag

preserve
collapse (mean) rain_p99 L1_rain_p99 track_near200 L1_track_near200 track_storms, by(year)
export delimited using "`out'/ibtracs_first_stage_year_summary.csv", replace
restore

file open reg using "`out'/ibtracs_first_stage_candidate_registry.txt", write replace
file write reg "Candidate only; no insurer outcome regression and no causal claim." _n
foreach m in FS_current FS_lag {
    estimates restore `m'
    if "`m'" == "FS_current" local ivar track_near200
    else local ivar L1_track_near200
    file write reg "`m' var=`ivar' N=" %12.0f (e(N)) " b=" %12.8f (_b[`ivar']) " se=" %12.8f (_se[`ivar']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`ivar']/_se[`ivar']))) _n
}
file write reg "coverage_artifact=04_outputs/causal_iv_route_diagnostic_20260821/ibtracs_since1980_route_diagnostic.json" _n
file write reg "interpretation=first-stage relevance only; direct wind/storm-surge exclusion restriction remains untested" _n
file close reg
exit, clear
