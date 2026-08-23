version 19.5
clear all
set more off
set linesize 255

local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/1522 2023-2012上市公司企业子公司地理位置及加班数据/2012～2023年上市公司子公司基本信息.dta"
local weather "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_子公司经营活动候选数据审计_20260820"
capture mkdir "`out'"
log using "`out'/data_audit.log", text replace

tempfile wx
import delimited using "`weather'", varnames(1) encoding(UTF-8) clear
capture rename insurance_province province
capture rename Rain_p99_365d rain_p99
capture rename rain_p99_365d rain_p99
isid province city year
keep province city year rain_p99
save `wx'

use "`raw'", clear
describe, fullnames
codebook, compact
lookfor 子公司 公司 证券 股票 年 年份 城市 省份 地址 经度 纬度 灯光 加班 夜间 经营
misstable summarize

* Candidate-panel audit only: no missing row is coded as zero activity or exit.
rename 证券代码 parent_code
rename 年份 year
rename 子公司名称 subsidiary_name
rename 省 province
rename 市 city
rename 营业收入 subsidiary_revenue
rename 净利润 subsidiary_net_income
rename 总资产 subsidiary_assets
rename 是否退出 reported_exit_flag

* The intended parent-subsidiary-year key is an auditable gate.  Do not
* collapse duplicate rows until the vendor's record meaning is verified.
duplicates tag parent_code subsidiary_name year, gen(dup_parent_sub_year)
tab dup_parent_sub_year, missing
bysort parent_code subsidiary_name year: gen long parent_sub_year_multiplicity = _N
tab parent_sub_year_multiplicity if parent_sub_year_multiplicity <= 10, missing
count if parent_sub_year_multiplicity > 1
display as result "Rows in nonunique parent-subsidiary-year groups = " r(N)
count if parent_sub_year_multiplicity > 1 & !missing(subsidiary_revenue)
display as result "Nonmissing revenue rows in nonunique groups = " r(N)
egen subsidiary_id = group(parent_code subsidiary_name)
egen parent_id = group(parent_code)
egen city_id = group(province city)
egen parent_tag = tag(parent_id)
egen subsidiary_tag = tag(subsidiary_id)
egen city_tag = tag(city_id)

count
display as result "Raw subsidiary-year rows = " r(N)
count if subsidiary_tag
display as result "Candidate subsidiary identities = " r(N)
count if parent_tag
display as result "Candidate parent firms = " r(N)
count if city_tag & !missing(province, city)
display as result "Geocoded city identities = " r(N)
count if !missing(subsidiary_revenue)
display as result "Nonmissing subsidiary revenue rows = " r(N)
count if !missing(subsidiary_net_income)
display as result "Nonmissing subsidiary net income rows = " r(N)
count if !missing(subsidiary_assets)
display as result "Nonmissing subsidiary assets rows = " r(N)

merge m:1 province city year using `wx', keep(master match)
tab _merge, missing
gen byte weather_matched = _merge == 3
gen byte revenue_risk_set = weather_matched & !missing(subsidiary_revenue)
gen byte income_risk_set = weather_matched & !missing(subsidiary_net_income)
gen byte assets_risk_set = weather_matched & !missing(subsidiary_assets)
tab year weather_matched, missing
tab year revenue_risk_set, missing
tab year income_risk_set, missing
summ rain_p99 if weather_matched, detail
summ subsidiary_revenue if revenue_risk_set, detail
summ subsidiary_net_income if income_risk_set, detail
summ subsidiary_assets if assets_risk_set, detail

preserve
collapse (count) rows = parent_id (sum) weather_matched revenue_risk_set income_risk_set assets_risk_set, by(year)
gen weather_match_rate = weather_matched / rows
gen revenue_risk_set_rate = revenue_risk_set / rows
gen income_risk_set_rate = income_risk_set / rows
gen assets_risk_set_rate = assets_risk_set / rows
export delimited using "`out'/yearly_coverage.csv", replace
restore

preserve
keep if parent_sub_year_multiplicity > 1
collapse (count) rows = parent_id (mean) mean_group_multiplicity = parent_sub_year_multiplicity, by(year)
export delimited using "`out'/duplicate_key_profile.csv", replace
restore

log close
