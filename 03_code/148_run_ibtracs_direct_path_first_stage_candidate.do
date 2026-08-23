version 19.5
clear all
set more off
set linesize 255

* Candidate-only first-stage extension. No insurer outcome regression and no IV approval.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local city_panel "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local controls "`proj'/04_outputs/causal_iv_route_diagnostic_20260821/ibtracs_city_year_direct_path_controls_200km.csv"
local out "`proj'/04_outputs/causal_iv_route_diagnostic_20260821"

capture which reghdfe
if _rc exit 499

tempfile c
import delimited using "`controls'", clear varnames(1) encoding(utf-8)
rename season year
rename province province_track
rename city city_track
rename track_near200 track_storms_near200
rename max_wind_best max_wind_best
rename min_pressure_best min_pressure_best
rename max_storm_speed max_storm_speed
keep province_track city_track year track_storms_near200 max_wind_best min_pressure_best max_storm_speed
rename province_track province
rename city_track city
isid province city year
gen byte track_any = 1
save `c'

use "`city_panel'", clear
keep province city year rain_p99_365d L1_rain_p99
rename rain_p99_365d rain_p99
collapse (mean) rain_p99 L1_rain_p99, by(province city year)
egen long city_id = group(province city)
isid city_id year
merge 1:1 province city year using `c', keep(master match) gen(_merge_track)
replace track_any = 0 if missing(track_any)
replace track_storms_near200 = 0 if missing(track_storms_near200)
replace max_wind_best = 0 if track_any == 0
replace min_pressure_best = 0 if track_any == 0
replace max_storm_speed = 0 if track_any == 0
gen byte sample = inrange(year,2005,2024) & !missing(rain_p99,track_any,max_wind_best,min_pressure_best,max_storm_speed)
gen byte lag_sample = inrange(year,2005,2024) & !missing(L1_rain_p99,track_any,max_wind_best,min_pressure_best,max_storm_speed)

reghdfe rain_p99 track_any max_wind_best min_pressure_best max_storm_speed if sample, absorb(city_id year) vce(cluster city_id)
eststo FS_direct_current
reghdfe L1_rain_p99 track_any max_wind_best min_pressure_best max_storm_speed if lag_sample, absorb(city_id year) vce(cluster city_id)
eststo FS_direct_lag

file open reg using "`out'/ibtracs_direct_path_first_stage_candidate_registry.txt", write replace
file write reg "Candidate only; direct-path controls; no insurer outcome regression and no causal claim." _n
foreach m in FS_direct_current FS_direct_lag {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " F_track=" %12.4f ((_b[track_any]/_se[track_any])^2) " b_track=" %12.8f (_b[track_any]) " se_track=" %12.8f (_se[track_any]) " p_track=" %10.6f (2*ttail(e(df_r),abs(_b[track_any]/_se[track_any]))) _n
}
file write reg "controls=max_wind_best,min_pressure_best,max_storm_speed; missing intensity retained as missing for near-track rows and zero only for no-track city-years." _n
file write reg "interpretation=direct-path expansion only; F<10 after controls; stop IBTrACS IV化; retain composite-storm diagnostic only." _n
file close reg
exit, clear
