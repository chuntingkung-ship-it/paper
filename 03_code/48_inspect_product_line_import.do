version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"

log using "`out'/inspect_product_line_import.log", text replace

import excel using "`root'/02_data/raw/保险数据/各财产保险公司业务统计表（全国版）/各财产保险公司业务统计表（全国版）.xlsx", ///
    sheet("各财产保险公司业务统计表（全国版）") firstrow clear

describe
codebook 年份 保险公司代码, compact
summarize

log close
exit, clear
