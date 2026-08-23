version 19.5
clear all
set more off
set linesize 255

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_理赔压力数据闸门_20260820"
cap mkdir "`out'"
log using "`out'/city_claims_pressure_data_audit.log", text replace

display as text "=== CITY-INSURER CLAIMS-PRESSURE ROUTE: DATA AUDIT ONLY ==="
* This pre-weather panel is the documented, one-key-per-observation layer. Its
* builder excludes 328 raw duplicate business-unit rows rather than summing
* them; the raw conversion candidate is not an admissible regression panel.
use "`root'/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta", clear

describe
assert !missing(insurer_code, province_name, city_name_key, year)
isid insurer_code province_name city_name_key year
codebook insurer_code province_name city_name_key year city_premium_million_rmb city_claims_paid_million_rmb city_claims_cases_10k source_031 source_030
tab year, missing
summarize city_premium_million_rmb city_claims_paid_million_rmb city_claims_cases_10k source_031 source_030, detail

gen byte flag_premium_nonpositive = missing(city_premium_million_rmb) | city_premium_million_rmb <= 0
gen byte flag_claim_missing = missing(city_claims_paid_million_rmb)
gen byte flag_claim_negative = city_claims_paid_million_rmb < 0 if !missing(city_claims_paid_million_rmb)
gen byte flag_claim_zero = city_claims_paid_million_rmb == 0 if !missing(city_claims_paid_million_rmb)
gen byte flag_case_missing = missing(city_claims_cases_10k)
gen byte flag_case_negative = city_claims_cases_10k < 0 if !missing(city_claims_cases_10k)
gen byte flag_case_zero = city_claims_cases_10k == 0 if !missing(city_claims_cases_10k)

foreach flag in flag_premium_nonpositive flag_claim_missing flag_claim_negative flag_claim_zero flag_case_missing flag_case_negative flag_case_zero {
    quietly count if `flag' == 1
    display as result "`flag' = " r(N)
}

egen long insurer_city_id = group(insurer_code city_name_key)
xtset insurer_city_id year
gen double lag_premium_total_mn = L1.city_premium_million_rmb
gen double paid_pressure_lagpremium = city_claims_paid_million_rmb / lag_premium_total_mn ///
    if city_claims_paid_million_rmb >= 0 & lag_premium_total_mn > 0
gen double ln_paid_claims = ln(city_claims_paid_million_rmb) if city_claims_paid_million_rmb > 0
gen double asinh_paid_claims = asinh(city_claims_paid_million_rmb) if city_claims_paid_million_rmb >= 0
gen double ln_lag_premium = ln(lag_premium_total_mn) if lag_premium_total_mn > 0

foreach v in lag_premium_total_mn paid_pressure_lagpremium ln_paid_claims asinh_paid_claims ln_lag_premium {
    quietly count if !missing(`v')
    display as result "nonmissing `v' = " r(N)
    summarize `v', detail
}

by insurer_city_id: gen int relation_years = _N
tab relation_years
egen byte tag_city = tag(city_name_key)
egen byte tag_insurer = tag(insurer_code)
count if tag_city
display as result "unique cities = " r(N)
count if tag_insurer
display as result "unique insurers = " r(N)
drop tag_city tag_insurer

save "`out'/city_claims_pressure_audit_panel.dta", replace
display as text "=== END DATA AUDIT; NO ESTIMATION WAS RUN ==="
log close
exit, clear
