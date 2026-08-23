version 19.5
clear all
set more off
set linesize 255

* Read-only schema inventory.  This does not create an empirical result or
* recode missing business records.  It exposes which economic objects are
* actually observable before any new question is proposed.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local datadir "`proj'/02_data/processed/INSD_财险Stata中间层_v1"
local out "`proj'/04_outputs/BOM_本地保险数据对象盘点_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/insurance_outcome_inventory.log", text replace

local files "insd_property_city_2005_2024_analysis_candidate_v1.dta insd_property_branch_2005_2024_analysis_candidate_v1.dta insd_property_national_2008_2023_analysis_candidate_v1.dta insd_property_market_share_2005_2024_analysis_candidate_v1.dta"
foreach f of local files {
    display as text "============================================================"
    display as result "FILE: `f'"
    use "`datadir'/`f'", clear
    describe
    ds
    display as text "VARIABLES: `r(varlist)'"
    capture noisily codebook year insurer_code province city branch_name
}

log close
exit, clear
