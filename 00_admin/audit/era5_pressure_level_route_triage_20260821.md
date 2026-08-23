# ERA5 pressure-level 环流×固定敏感度路线核验（2026-08-21）

## 当前状态

`monthly_1981_2024_probe_acquired_parsed_hash_verified; no_loading_no_estimation`

本轮只核验 Copernicus Climate Data Store 一手目录信息，没有下载压力层大文件，也没有把再分析变量当作已通过的因果工具。

## 官方目录事实

- 数据集：`ERA5 hourly data on pressure levels from 1940 to present`。
- 官方目录页：<https://cds.climate.copernicus.eu/datasets/reanalysis-era5-pressure-levels?tab=overview>。
- 官方 catalogue API：<https://cds.climate.copernicus.eu/api/catalogue/v1/collections/reanalysis-era5-pressure-levels>。
- DOI：`10.24381/cds.bd0915c6`。
- 覆盖：1940 年起、全球；页面说明为 0.25° 规则经纬网重网格；许可为 CC-BY-4.0，接受适用许可条款后免费访问。
- 产品说明明确该数据集是上层大气 pressure-level 子集，并提供逐小时估计；当前页面显示数据更新存在约5天延迟。

## 适用于本项目的候选构造

待下载变量：850 hPa `u`、`v`、`q` 和 500 hPa geopotential `z`。预先固定城市降雨敏感度只使用 1981–2007 年，工具期使用 2008–2024 年；环流冲击按雨季窗口和城市/上游区域预注册聚合，禁止用当年城市降雨估计 loading。

## 尚未核验的关键事实

1. 多年度、全样本请求的稳定性、配额和失败重试；
2. 城市面域权重与上游区域定义能否在不改变 estimand 的前提下复现；
3. 环流工具在控制温度、风速、气压/湿度、省份—年固定效应后，是否仍有足够城市内变异，以及是否存在通过交通、农业或台风路径的直接路径。

按官方 `how-to-api` 页面推荐的 `cdsapi>=0.7.7` 客户端完成了一个最小探针请求（2005-06-01 00:00、850/500 hPa、华北—华东小区域、4个候选变量）。请求成功，得到 157,680 字节 GRIB v1 文件并记录 SHA-256；探针仅证明账号、接口和字段请求路径可用，不代表大样本覆盖、变量单位解析或识别成立。此前直接 POST retrieve endpoint 的 HTTP 405 作为接口调用方式不兼容记录保留，不再作为数据不可得证据。

探针解析结果已核验：变量 short-name 为 `z/u/v/q`，单位分别为 `m**2 s**-2`、`m s**-1`、`m s**-1`、`kg kg**-1`；压力层为500/850 hPa；网格为0.25°，区域格点数为81×121。解析信息和哈希写入 `02_data/raw/ERA5_pressure_level_circulation_probe_20260821/acquisition_manifest.json`。

在探针通过后，已按同一字段合同取得 1981–2024 年逐月、00:00 时次、500/850 hPa、四变量的有界区域文件：528 个时间点、81×121 网格、83,255,040 字节，SHA-256 为 `f8425d98845b878b10b2bd0a29d947bfd3928e097257e219f9198e9022f450ed`。文件和解析元数据登记于 `02_data/raw/ERA5_pressure_level_circulation_monthly_1981_2024_probe_20260821/acquisition_manifest.json`。这仍是候选路线输入，不是 loading 或 IV 结果。

## 放行顺序

下一步先固定 1981–2007 loading 规则和雨季窗口，再从该文件构造城市/上游网格环流特征；完成覆盖、单位、合并键和预冲击有效年数审计后，才运行 loading、第一阶段和未来环流 placebo。若第一阶段或直接路径审计失败，停止该路线，不以显著性或扩大数据量修补。

## 与 IBTrACS 路线的关系

IBTrACS 近轨指标在加入直接风暴控制后 F=1.24/4.49，已停止 IV 化。ERA5 pressure-level 路线是独立候选，不继承台风路线的有效性，也不能把同一再分析降雨测度当作排除限制工具。
