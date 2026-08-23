version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
log using "`out'/city_data_audit.log", text replace

use "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta", clear
display as text "=== CITY DATA AUDIT ==="
describe, fullnames
display as text "--- Missingness ---"
misstable summarize year province city insurer_code premium_total_mn claims_total_mn city_premium_share ln_city_premium_share Rain_p99_365d Rain_p95_365d rain_total_mm

display as text "--- Key duplicates ---"
duplicates tag insurer_code city year, gen(dup_icy)
count if dup_icy > 0
display as text "Duplicate insurer-city-year rows: " r(N)
drop dup_icy

display as text "--- Missing/invalid identifiers ---"
count if missing(year, province, city, insurer_code)
count if missing(city_premium_share)
count if (city_premium_share < 0 | city_premium_share > 1) & !missing(city_premium_share)
count if ln_city_premium_share != ln(city_premium_share) & city_premium_share > 0 & !missing(city_premium_share, ln_city_premium_share)

display as text "--- Numeric anomalies ---"
count if premium_total_mn < 0
count if claims_total_mn < 0
count if premium_total_mn == 0
count if claims_total_mn == 0
count if Rain_p99_365d < 0 | Rain_p95_365d < 0 | rain_total_mm < 0
summarize premium_total_mn claims_total_mn city_premium_share Rain_p99_365d Rain_p95_365d rain_total_mm, detail

display as text "--- City/province consistency ---"
egen nprov_city = nvals(province), by(city)
count if nprov_city > 1
egen ncity_province = nvals(city), by(province)
tab nprov_city

display as text "--- Weather uniqueness within city-year ---"
egen rain_p99_min = min(Rain_p99_365d), by(city year)
egen rain_p99_max = max(Rain_p99_365d), by(city year)
egen rain_p95_min = min(Rain_p95_365d), by(city year)
egen rain_p95_max = max(Rain_p95_365d), by(city year)
egen rain_total_min = min(rain_total_mm), by(city year)
egen rain_total_max = max(rain_total_mm), by(city year)
count if rain_p99_min != rain_p99_max
count if rain_p95_min != rain_p95_max
count if rain_total_min != rain_total_max
preserve
keep city year Rain_p99_365d Rain_p95_365d rain_total_mm
duplicates drop
isid city year
count
restore

display as text "--- Continuous insurer-city windows ---"
egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_id city_id)
sort ic_id year
by ic_id: gen has_next = year[_n+1] == year + 1
by ic_id: gen has_lag = year[_n-1] == year - 1
by ic_id: gen has_two_sided = year[_n-1] == year - 1 & year[_n+1] == year + 1
count if has_next
count if has_two_sided
tab year if has_two_sided

display as text "--- Observed-network allocation audit ---"
bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen firm_city_alloc = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
bys insurer_id year: egen alloc_sum = total(firm_city_alloc)
summarize alloc_sum if firm_premium_observed > 0, detail
count if (alloc_sum < .999999 | alloc_sum > 1.000001) & firm_premium_observed > 0
count if (firm_city_alloc < 0 | firm_city_alloc > 1) & !missing(firm_city_alloc)

display as text "--- Main audit sample ---"
gen ln_premium = ln(premium_total_mn) if premium_total_mn > 0
sort ic_id year
by ic_id: gen next_ln_premium = ln_premium[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_ln_premium = ln_premium[_n-1] if year[_n-1] == year - 1
count if !missing(next_ln_premium, lag_ln_premium, firm_city_alloc)
display as text "Complete premium t-1 to t+1 rows with current allocation: " r(N)

display as text "=== AUDIT END ==="
log close
exit, clear
