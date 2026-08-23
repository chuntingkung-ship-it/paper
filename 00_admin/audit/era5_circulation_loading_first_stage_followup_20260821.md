# ERA5 环流 loading 与第一阶段候选跟进（2026-08-21）

## 状态

`candidate_first_stage_relevance_pass; exclusion_and_direct_paths_pending`

该文件只记录候选工具的预冲击 loading 和降雨第一阶段，不包含保险结果回归、2SLS 或因果结论。

## 构造

- 原始输入：`02_data/raw/ERA5_pressure_level_circulation_monthly_1981_2024_probe_20260821/era5_pressure_monthly_1981_2024_00.grib`。
- 城市天气：ERA5-Land 城市 P99 年度极端降雨。
- 城市环流特征：固定城市加权质心最近网格，5–10 月月均 `u850/v850/q850/z500`。
- loading 窗口：1981–2007；每个城市以其预冲击降雨对四个环流特征的城市内 OLS loading 构造预测降雨成分；工具窗口为 2008–2024。
- 300 个城市均达到至少10个预冲击年且设计矩阵满秩；中位 loading 年数27，中位预冲击 R²=0.1871。

## 第一阶段相关性

城市固定效应、年份固定效应、城市聚类标准误下：

| 规格 | N | 候选工具 | 系数 | 标准误 | F |
|---|---:|---|---:|---:|---:|
| 当期 | 5,916 | `circ_z_candidate` | 0.1469 | 0.0230 | 40.72 |
| 滞后 | 5,579 | `L1_circ_z` | 0.1479 | 0.0253 | 34.08 |

两种规格均超过预注册 `F≥10`，因此候选工具相关性闸门通过。

## 尚未通过的识别闸门

1. 环流同时改变温度、风速、农业、交通和台风路径，排除限制尚未审计；
2. 当前数据没有保险结果回归，因此不能判断环流候选是否直接预测份额；
3. loading 使用城市最近网格而非最终城市面域/上游区域，空间测度仍需稳健性审计；
4. 必须做至少三期事前趋势、未来环流 placebo、非降雨结果、城市总保费安慰剂，并加入可得的非降雨天气控制后再决定是否进入 2SLS。

## 产物

- `03_code/149_build_era5_circulation_loading_candidate.py`
- `02_data/processed/ERA5_环流IV_城市降雨_v1/era5_circulation_loading_diagnostic.json`
- `02_data/processed/ERA5_环流IV_城市降雨_v1/era5_circulation_city_loading_1981_2007.csv`
- `02_data/processed/ERA5_环流IV_城市降雨_v1/era5_circulation_city_year_candidate_1981_2024.csv`
- `03_code/150_run_era5_circulation_first_stage_candidate.do`
- `04_outputs/causal_iv_route_diagnostic_20260821/era5_circulation_first_stage_candidate_registry.txt`

## 决策

保留为全国覆盖的独立候选路线，暂不放行因果 IV。下一步只做结果端 placebo/直接路径和面域聚合审计；不得因第一阶段显著而升级主结果表述。
