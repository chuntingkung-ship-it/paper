version 19.5
clear all
set more off
set linesize 255

local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/1522 2023-2012上市公司企业子公司地理位置及加班数据/2012～2023年上市公司子公司基本信息.dta"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_子公司经营活动候选数据审计_20260820"
log using "`out'/duplicate_meaning_audit.log", text replace

use "`raw'", clear
keep zgsid 证券代码 年份 子公司名称 直接持股 间接持股 总资产 营业收入 净利润 是否退出 注册资本 币种 注册地
rename 证券代码 parent_code
rename 年份 year
rename 子公司名称 subsidiary_name
rename 直接持股 direct_holding
rename 间接持股 indirect_holding
rename 总资产 subsidiary_assets
rename 营业收入 subsidiary_revenue
rename 净利润 subsidiary_net_income
rename 是否退出 reported_exit_flag
rename 注册资本 registered_capital

bysort parent_code subsidiary_name year: gen long multiplicity = _N
keep if multiplicity == 2

foreach v in direct_holding indirect_holding subsidiary_assets subsidiary_revenue subsidiary_net_income reported_exit_flag registered_capital {
    bysort parent_code subsidiary_name year: egen min_`v' = min(`v')
    bysort parent_code subsidiary_name year: egen max_`v' = max(`v')
    gen byte conflict_`v' = min_`v' != max_`v' if !missing(min_`v', max_`v')
    count if conflict_`v' == 1
    display as result "Duplicate rows with conflicting `v' = " r(N)
}

count if !missing(direct_holding) & !missing(indirect_holding)
display as result "Duplicate rows with both direct and indirect holding reported = " r(N)

sort parent_code subsidiary_name year zgsid
list zgsid parent_code year subsidiary_name direct_holding indirect_holding subsidiary_assets subsidiary_revenue subsidiary_net_income reported_exit_flag registered_capital 币种 in 1/40, noobs abbreviate(20)
keep zgsid parent_code year subsidiary_name direct_holding indirect_holding subsidiary_assets subsidiary_revenue subsidiary_net_income reported_exit_flag registered_capital 币种 multiplicity conflict_*
keep in 1/100
export delimited using "`out'/duplicate_key_examples.csv", replace

log close
