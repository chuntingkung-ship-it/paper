version 19.5
clear all
set more off
local panel "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture mkdir "`out'"
capture log close _all
log using "`out'/long_control_field_type_audit.log", text replace
use "`panel'", clear
describe source_007 source_008 source_009 source_010 source_011 source_012 source_013 source_014 source_015 source_016
codebook source_007 source_008 source_009 source_010 source_011 source_012 source_013 source_014 source_015 source_016
log close
exit, clear
