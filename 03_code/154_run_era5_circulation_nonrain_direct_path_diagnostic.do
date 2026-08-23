version 19.5
clear all
set more off
set linesize 255

* Exclusion/direct-path diagnostic only. No 2SLS and no causal claim.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local city_panel "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local circ_ctrl "`proj'/02_data/processed/ERA5_非降雨天气控制_城市诊断_v1/era5_circulation_candidate_with_nonrain_controls_2008_2024.csv"
local out "`proj'/04_outputs/causal_iv_route_diagnostic_20260821"

capture which reghdfe
if _rc exit 499

tempfile z
import delimited using "`circ_ctrl'", clear varnames(1) encoding(utf-8)
rename province province_circ
rename city city_circ
rename year year_circ
keep province_circ city_circ year_circ circ_z_candidate t2m_may_oct_k wind10_may_oct_ms msl_may_oct_pa d2m_may_oct_k
rename province_circ province
rename city_circ city
rename year_circ year
isid province city year
save `z'

use "`city_panel'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
merge m:1 province city year using `z', keep(master match) gen(_merge_circ_ctrl)
xtset ic_id year
gen F1_circ_z = F.circ_z_candidate
gen L1_circ_z = L.circ_z_candidate
local weather_ctrl "t2m_may_oct_k wind10_may_oct_ms msl_may_oct_pa d2m_may_oct_k"
foreach v of local weather_ctrl {
    gen L1_`v' = L.`v'
}
local weather_lag_ctrl "L1_t2m_may_oct_k L1_wind10_may_oct_ms L1_msl_may_oct_pa L1_d2m_may_oct_k"
gen byte sample = full_control_sample & inrange(year,2008,2023) & !missing(ln_city_share,L1_rain_p99,F1_circ_z) & !missing(t2m_may_oct_k) & !missing(wind10_may_oct_ms) & !missing(msl_may_oct_pa) & !missing(d2m_may_oct_k)
gen byte reduced_sample = full_control_sample & inrange(year,2009,2024) & !missing(ln_city_share,L1_rain_p99,L1_circ_z) & !missing(L1_t2m_may_oct_k) & !missing(L1_wind10_may_oct_ms) & !missing(L1_msl_may_oct_pa) & !missing(L1_d2m_may_oct_k)

reghdfe ln_city_share F1_circ_z L1_rain_p99 `weather_ctrl' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo PL_future_share_controls
reghdfe ln_city_share L1_circ_z L1_rain_p99 `weather_lag_ctrl' if reduced_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo RF_lag_share_controls

preserve
keep province city year rain_p99_365d L1_rain_p99 circ_z_candidate L1_circ_z `weather_ctrl'
rename rain_p99_365d rain_p99
collapse (mean) rain_p99 L1_rain_p99 circ_z_candidate L1_circ_z `weather_ctrl', by(province city year)
egen long city_id_fs = group(province city)
xtset city_id_fs year
foreach v of local weather_ctrl {
    gen L1_`v' = L.`v'
}
gen byte fs_current = inrange(year,2008,2024) & !missing(rain_p99,circ_z_candidate) & !missing(t2m_may_oct_k) & !missing(wind10_may_oct_ms) & !missing(msl_may_oct_pa) & !missing(d2m_may_oct_k)
gen byte fs_lag = inrange(year,2009,2024) & !missing(L1_rain_p99,L1_circ_z) & !missing(L1_t2m_may_oct_k) & !missing(L1_wind10_may_oct_ms) & !missing(L1_msl_may_oct_pa) & !missing(L1_d2m_may_oct_k)
reghdfe rain_p99 circ_z_candidate `weather_ctrl' if fs_current, absorb(city_id_fs year) vce(cluster city_id_fs)
eststo FS_current_controls
reghdfe L1_rain_p99 L1_circ_z `weather_lag_ctrl' if fs_lag, absorb(city_id_fs year) vce(cluster city_id_fs)
eststo FS_lag_controls
restore

file open reg using "`out'/era5_circulation_nonrain_direct_path_registry.txt", write replace
file write reg "Diagnostic only; non-rain weather controls and circulation placebo/relevance; no 2SLS and no causal claim." _n
file write reg "controls=current t2m_may_oct_k wind10_may_oct_ms msl_may_oct_pa d2m_may_oct_k; lagged outcome specs use L1 controls; city centroid nearest 0.25-degree diagnostic; tool period=2008-2024" _n
foreach m in PL_future_share_controls RF_lag_share_controls FS_current_controls FS_lag_controls {
    estimates restore `m'
    if strpos("`m'", "PL_") local v F1_circ_z
    else if strpos("`m'", "RF_") local v L1_circ_z
    else if "`m'" == "FS_current_controls" local v circ_z_candidate
    else local v L1_circ_z
    file write reg "`m' var=`v' N=" %12.0f (e(N)) " b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " F_proxy=" %12.4f ((_b[`v']/_se[`v'])^2) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
}
file write reg "interpretation=non-significance is not proof of exclusion; any direct-path failure or weak first stage stops IV化." _n
file close reg
exit, clear
