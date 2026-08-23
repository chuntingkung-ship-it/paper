version 19.5
clear all
set more off
set linesize 255
local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_机制异质性重构_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/reinsurance_import_inspect.log", text replace
import excel using "`raw'", firstrow clear
describe
ds
list in 1/3, abbreviate(20)
log close
exit, clear
