version 19.5
clear all
set more off
set linesize 255
set maxvar 30000
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata正式ERA5_20260819"
log using "`out'/final_era5_wildbootstrap.log", text replace

* Same sample and covariates as specification (1) of script 38.  Only the
* representation of non-city fixed effects changes: they are made explicit so
* boottest can conduct a city-cluster wild bootstrap.
use "`out'/final_era5_city_reallocation_analysis_sample.dta", clear
reghdfe delta_lnprem p99_ma3 p99_x_allocation i.iy_next_id i.py_id if risk_complete & !missing(delta_lnprem, p99_x_allocation), absorb(ic_id) vce(cluster city_id insurer_id)
eststo explicit_fe_main
boottest p99_x_allocation, cluster(city_id) reps(999) seed(20260819) nograph
esttab explicit_fe_main using "`out'/final_era5_wildbootstrap_explicit_fe.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(p99_x_allocation)
log close
exit, clear
