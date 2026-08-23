* 本文件只加载已转换的候选面板；不得在未核验重复键前估计模型。
version 18
clear all
set more off

use "../02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta", clear

* 结构性闸门：当前应当失败，从而防止误把候选层用于基准回归。
assert is_subtotal_or_total == 0
assert is_duplicate_key == 0

* 以上第二条断言在重复键分类完成前会报错；这正是预期行为。
* 重复键处理规则、官方年鉴核验和城市天气合并完成后，再另建主分析面板。
