version 19.5
clear all
set more off
set linesize 255

* Candidate B only: data-contract audit, not a result-producing model.
local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_理赔案件候选数据审计_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/claim_arrival_data_audit.log", text replace

use "`proj'/02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta", clear
keep if is_subtotal_or_total == 0
keep insurer_code province city year claim_cases_10k insured_amount_100m premium_total_mn claims_total_mn
drop if missing(insurer_code, city, year)

* Preserve missing-versus-zero information when resolving parallel reporting rows.
collapse (sum) claim_cases_10k insured_amount_100m premium_total_mn claims_total_mn ///
    (count) n_claim_cases=claim_cases_10k n_insured=insured_amount_100m ///
    n_premium=premium_total_mn n_paid=claims_total_mn, by(insurer_code province city year)
replace claim_cases_10k = . if n_claim_cases == 0
replace insured_amount_100m = . if n_insured == 0
replace premium_total_mn = . if n_premium == 0
replace claims_total_mn = . if n_paid == 0
duplicates tag insurer_code city year, gen(duplicate_name_key)
duplicates tag insurer_code province city year, gen(duplicate_geographic_key)
isid insurer_code province city year

* A city label can occur in multiple provinces.  It is not an admissible weather key
* until a province-city crosswalk resolves the actual geographic polygon.
bysort city province: gen byte tag_city_province = _n == 1
bysort city: egen n_provinces_per_city_name = total(tag_city_province)
gen byte ambiguous_city_name = n_provinces_per_city_name > 1

egen insurer_id = group(insurer_code)
egen city_id = group(province city)
egen ic_id = group(insurer_code province city)
xtset ic_id year
gen byte claim_nonmissing = !missing(claim_cases_10k)
gen byte row = 1
gen byte claim_zero = claim_cases_10k == 0 if claim_nonmissing
gen byte claim_negative = claim_cases_10k < 0 if claim_nonmissing
gen byte exposure_positive = insured_amount_100m > 0 & !missing(insured_amount_100m)
gen byte premium_positive = premium_total_mn > 0 & !missing(premium_total_mn)
gen byte valid_count_riskset = claim_nonmissing & exposure_positive
gen byte invalid_count_riskset = claim_nonmissing & !exposure_positive

* Current-period city-year cross-company variation: verifies the outcome is not a city total repeated on every row.
bysort province city year: egen n_insurer_cityyear = count(insurer_code)
bysort province city year: egen min_claim_cityyear = min(claim_cases_10k)
bysort province city year: egen max_claim_cityyear = max(claim_cases_10k)
gen byte claim_identical_cityyear = min_claim_cityyear == max_claim_cityyear if n_insurer_cityyear > 1 & claim_nonmissing
bysort province city year: egen n_nonmiss_claim_cityyear = total(claim_nonmissing)

* Persistence and record-generation diagnostics for a valid current-count risk set.
sort ic_id year
gen byte L1_claim_nonmissing = L.claim_nonmissing
gen byte F1_claim_nonmissing = F.claim_nonmissing
gen byte new_claim_record = claim_nonmissing & L1_claim_nonmissing == 0 if !missing(L1_claim_nonmissing)
gen byte next_claim_missing = claim_nonmissing & F1_claim_nonmissing == 0 if !missing(F1_claim_nonmissing)

display as text "=== CLAIM-ARRIVAL CANDIDATE DATA GATE ==="
count
display as result "collapsed company-city-year rows = " r(N)
count if inrange(year, 2019, 2024)
display as result "2019-2024 rows = " r(N)
count if inrange(year, 2019, 2024) & duplicate_name_key
display as result "2019-2024 duplicate company-city-name-year rows = " r(N)
count if inrange(year, 2019, 2024) & duplicate_geographic_key
display as result "2019-2024 duplicate company-province-city-year rows = " r(N)
count if inrange(year, 2019, 2024) & ambiguous_city_name
display as result "2019-2024 rows with province-ambiguous city label = " r(N)
count if inrange(year, 2019, 2024) & valid_count_riskset
display as result "2019-2024 valid count risk-set rows = " r(N)
count if inrange(year, 2019, 2024) & invalid_count_riskset
display as result "2019-2024 count observed but nonpositive/missing insured exposure = " r(N)
count if inrange(year, 2019, 2024) & claim_negative
display as result "2019-2024 negative claim counts = " r(N)
count if inrange(year, 2019, 2024) & claim_zero
display as result "2019-2024 zero claim counts = " r(N)
count if inrange(year, 2019, 2024) & n_nonmiss_claim_cityyear > 1 & claim_identical_cityyear
local identical = r(N)
count if inrange(year, 2019, 2024) & n_nonmiss_claim_cityyear > 1
local multico = r(N)
display as result "identical claims among multi-insurer city-years: `identical' / `multico' row observations"

tab year if inrange(year, 2019, 2024), missing
tab year claim_nonmissing if inrange(year, 2019, 2024), missing
tab year claim_zero if inrange(year, 2019, 2024) & claim_nonmissing, missing
tab year new_claim_record if inrange(year, 2020, 2024) & claim_nonmissing, missing
tab year next_claim_missing if inrange(year, 2019, 2023) & claim_nonmissing, missing
summ claim_cases_10k insured_amount_100m premium_total_mn claims_total_mn if inrange(year, 2019, 2024) & valid_count_riskset, detail

preserve
keep if inrange(year, 2019, 2024)
collapse (sum) rows=row claim_nonmissing claim_zero claim_negative exposure_positive premium_positive valid_count_riskset invalid_count_riskset ///
    (mean) p_claim_nonmissing=claim_nonmissing p_claim_zero=claim_zero p_valid_count_riskset=valid_count_riskset, by(year)
export delimited using "`out'/Table_A_claim_arrival_coverage_by_year.csv", replace
restore

preserve
keep if inrange(year, 2019, 2024) & ambiguous_city_name
keep province city n_provinces_per_city_name
duplicates drop
sort city province
export delimited using "`out'/Table_D_ambiguous_city_names.csv", replace
restore

preserve
keep if inrange(year, 2019, 2024) & n_nonmiss_claim_cityyear > 1
collapse (sum) rows=row (mean) p_identical_claim=claim_identical_cityyear, by(year)
export delimited using "`out'/Table_B_claim_arrival_cityyear_variation.csv", replace
restore

preserve
keep if inrange(year, 2020, 2024) & claim_nonmissing
collapse (sum) rows=row (mean) p_new_claim_record=new_claim_record p_next_claim_missing=next_claim_missing, by(year)
export delimited using "`out'/Table_C_claim_arrival_record_generation.csv", replace
restore

save "`out'/claim_arrival_audit_panel.dta", replace
log close
exit, clear
