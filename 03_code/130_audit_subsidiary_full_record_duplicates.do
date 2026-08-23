version 19.5
clear all
set more off
set linesize 255

local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/1522 2023-2012上市公司企业子公司地理位置及加班数据/2012～2023年上市公司子公司基本信息.dta"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_子公司经营活动候选数据审计_20260820"
log using "`out'/full_record_duplicate_audit.log", text replace

use "`raw'", clear
rename 证券代码 parent_code
rename 年份 year
rename 子公司名称 subsidiary_name
duplicates tag parent_code subsidiary_name year, gen(dup_key)
drop zgsid

* A duplicate is removable only if every remaining vendor field agrees.
duplicates tag _all, gen(dup_full_record)
count if dup_key == 1
display as result "Rows in nonunique parent-subsidiary-year groups = " r(N)
count if dup_key == 1 & dup_full_record == 1
display as result "Rows that are full-record duplicates after excluding vendor row id = " r(N)
count if dup_key == 1 & dup_full_record == 0
display as result "Rows in nonunique key groups not proven full-record duplicates = " r(N)

preserve
keep if dup_key == 1
collapse (count) rows = year (sum) full_record_duplicate = dup_full_record, by(year)
gen full_record_duplicate_share = full_record_duplicate / rows
export delimited using "`out'/full_record_duplicate_profile.csv", replace
restore

log close
