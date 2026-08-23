version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* This is a pre-registered stability diagnostic for the exploratory SCF
* heterogeneity branch. It does not alter the no-interaction insurance
* baseline and cannot promote SCF to a mechanism.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local scfraw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/上市公司供应链金融指数Stata计算代码2000-2025年/上市公司供应链金融指数Stata计算代码2000-2025年/供应链金融指数（已缩尾已剔除金融STPT）.dta"
local panel "`proj'/04_outputs/BOM_财险单位保额费率数据闸门_20260819/premium_rate_gate_panel_2019_2024.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障_供应链金融预定异质性_20260819"
capture mkdir "`out'"
log using "`out'/scf_multiyear_preperiod_stability.log", text replace

tempfile base weather2015 weather2016 weather2017

* Insurance panel and the locked main-sample rule.
use "`panel'", clear
isid insurer_code province city year
preserve
keep city_id city year rain_p99_365d
duplicates drop
isid city_id year
xtset city_id year
gen L1_rain_p99 = L.rain_p99_365d
keep city_id year L1_rain_p99
save `weather2015', replace
restore
merge m:1 city_id year using `weather2015', assert(match) nogen
gen double ln_insured_amount = ln(insured_amount_100m) if insured_amount_100m > 0
gen byte hard_valid = premium_rate > 0 & premium_rate <= 1 & premium_rate < .
gen byte main_sample = hard_valid & inrange(year,2020,2024) & L1_rain_p99 < .
keep if main_sample
save `base'

* Construct one city-level pre-shock SCF background measure per year.
foreach sy in 2015 2016 2017 {
    use "`scfraw'", clear
    keep if year == `sy'
    rename 所属省份 province
    rename 所属城市 city
    rename 供应链金融指数 scf_index
    rename 供应链金融关键词词频 scf_count
    gen byte scf_any = scf_count > 0 if !missing(scf_count)
    collapse (mean) scf_city_mean=scf_index scf_city_share=scf_any ///
        (count) n_listed_firms=scf_index, by(province city)
    isid province city
    rename scf_city_mean scf`sy'_mean
    rename scf_city_share scf`sy'_share
    rename n_listed_firms n_listed_firms`sy'
    if `sy' == 2015 {
        save `weather2015', replace
    }
    if `sy' == 2016 {
        save `weather2016', replace
    }
    if `sy' == 2017 {
        save `weather2017', replace
    }
}

* Separate-year baseline comparisons on exactly the same insurance outcome
* and rainfall support. These are not selected by significance.
tempname ph
postfile `ph' int pre_shock_year double beta se p long N cities matched_cities using ///
    "`out'/scf_multiyear_preperiod_coefficients.dta", replace

foreach sy in 2015 2016 2017 {
    use `base', clear
    if `sy' == 2015 {
        merge m:1 province city using `weather2015', keep(match) nogen
    }
    if `sy' == 2016 {
        merge m:1 province city using `weather2016', keep(match) nogen
    }
    if `sy' == 2017 {
        merge m:1 province city using `weather2017', keep(match) nogen
    }
    reghdfe ln_insured_amount L1_rain_p99, absorb(ic_id iy_id py_id) ///
        vce(cluster city_id insurer_id)
    scalar b = _b[L1_rain_p99]
    scalar s = _se[L1_rain_p99]
    scalar p = 2*ttail(e(df_r), abs(b/s))
    egen tag_city = tag(city_id)
    quietly count if tag_city
    local C = r(N)
    quietly count
    local N = r(N)
    post `ph' (`sy') (b) (s) (p) (`N') (`C') (`C')
}
postclose `ph'

* Equal-support comparison: cities observed in all three pre-shock years.
use `base', clear
merge m:1 province city using `weather2015', keep(match) nogen
merge m:1 province city using `weather2016', keep(match) nogen
merge m:1 province city using `weather2017', keep(match) nogen
reghdfe ln_insured_amount L1_rain_p99, absorb(ic_id iy_id py_id) ///
    vce(cluster city_id insurer_id)
scalar b_common = _b[L1_rain_p99]
scalar s_common = _se[L1_rain_p99]
scalar p_common = 2*ttail(e(df_r), abs(b_common/s_common))
egen common_city_tag = tag(city_id)
quietly count if common_city_tag
local C_common = r(N)
quietly count
local N_common = r(N)

use "`out'/scf_multiyear_preperiod_coefficients.dta", clear
gen str30 specification = "separate_pre_shock_year"
gen byte common_support = 0
preserve
clear
set obs 1
gen int pre_shock_year = 9999
gen double beta = b_common
gen double se = s_common
gen double p = p_common
gen long N = `N_common'
gen long cities = `C_common'
gen long matched_cities = `C_common'
gen str30 specification = "all_three_year_common_support"
gen byte common_support = 1
tempfile commonrow
save `commonrow'
restore
append using `commonrow'
sort common_support pre_shock_year
export delimited using "`out'/scf_multiyear_preperiod_stability.csv", replace

file open reg using "`out'/scf_multiyear_preperiod_stability_registry.txt", write replace
file write reg "status=pending_until_stata_execution" _n
file write reg "role=exploratory_pre_shock_stability_not_main_or_mechanism" _n
file write reg "pre_shock_years=2015,2016,2017" _n
file write reg "common_support_row=9999" _n
file write reg "main_sample_rule=hard_valid_and_2020_2024_and_lagged_P99_available" _n
file write reg "if_any_year_or_common_support_sign_changes=retain_as_exploratory_or_drop_SCf_branch" _n
file close reg
log close
