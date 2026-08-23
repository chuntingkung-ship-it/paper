version 19.5
clear all
set more off
set linesize 255
local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/上市公司供应链金融指数Stata计算代码2000-2025年/上市公司供应链金融指数Stata计算代码2000-2025年"
local weather "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_极端降雨与供应链金融_20260819"
log using "`out'/scf_full_common_support.log", text replace
tempfile wx
import delimited using "`weather'", varnames(1) encoding(UTF-8) clear
capture rename Rain_p99_365d rain_p99
capture rename rain_p99_365d rain_p99
rename insurance_province province
isid province city year
egen wx_city_id=group(province city)
xtset wx_city_id year
gen rain_p99_l1=L.rain_p99
keep province city year rain_p99 rain_p99_l1
save `wx'

use "`raw'/供应链金融指数（已缩尾已剔除金融STPT）.dta", clear
keep if inrange(year,2001,2023)
rename 供应链金融指数 lnscf
rename 供应链金融关键词词频 scf_count
rename 所属省份 province
rename 所属城市 city
rename 行业代码 industry_code
gen byte scf_any=scf_count>0 if !missing(scf_count)
gen str3 industry3=substr(industry_code,1,3)
isid stkcd year
merge m:1 province city year using `wx'
keep if _merge==3
drop _merge
egen firm_id=group(stkcd)
egen city_id=group(province city)
egen province_id=group(province)
egen prov_year=group(province year)
egen ind_year=group(industry3 year)
egen firm_tag=tag(firm_id)
egen city_tag=tag(city_id)
assert !missing(lnscf,scf_count,scf_any,rain_p99_l1)
count
local N=r(N)
count if firm_tag
local F=r(N)
count if city_tag
local C=r(N)
display as result "Full common-support sample N=`N', firms=`F', cities=`C'"
est clear
* Direct adaptation of Ding-Deng baseline: lagged shock, firm/year FE, province trends.
reghdfe lnscf c.rain_p99_l1, absorb(firm_id year province_id#c.year) vce(cluster city_id)
est store a1_provtrend
* City trends: stricter local trend diagnostic.
reghdfe lnscf c.rain_p99_l1, absorb(firm_id year city_id#c.year) vce(cluster city_id)
est store a2_citytrend
* Province-year and industry-year FE: stringent cross-sectional shock comparison.
reghdfe lnscf c.rain_p99_l1, absorb(firm_id prov_year ind_year) vce(cluster city_id)
est store a3_strict
* Extensive margin.
reghdfe scf_any c.rain_p99_l1, absorb(firm_id year province_id#c.year) vce(cluster city_id)
est store a4_any
* Positive intensive margin (not baseline; measurement diagnostic).
reghdfe lnscf c.rain_p99_l1 if scf_count>0, absorb(firm_id year province_id#c.year) vce(cluster city_id)
est store a5_positive
esttab a1_provtrend a2_citytrend a3_strict a4_any a5_positive using "`out'/scf_full_common_support_table.csv", replace csv b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01)
esttab a1_provtrend a2_citytrend a3_strict a4_any a5_positive using "`out'/scf_full_common_support_table.txt", replace b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01) compress nogaps
tempname ph
postfile `ph' str24 model str18 term double b se p N using "`out'/scf_full_common_support_coefficients.dta", replace
foreach m in a1_provtrend a2_citytrend a3_strict a4_any a5_positive {
    est restore `m'
    scalar bb=_b[rain_p99_l1]
    scalar ss=_se[rain_p99_l1]
    scalar pp=2*ttail(e(df_r),abs(bb/ss))
    post `ph' ("`m'") ("rain_p99_l1") (bb) (ss) (pp) (e(N))
}
postclose `ph'
log close
