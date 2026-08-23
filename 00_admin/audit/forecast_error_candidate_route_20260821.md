# 真实天气预报误差 IV：可得性与识别合同审计

## 当前状态

`NOAA_GFS_coverage_failed; ECMWF_TIGGE_metadata_verified; authenticated_payload_pending; no 2SLS`。

最新档案审计见 `forecast_error_archive_probe_20260821.md`。NOAA/NCEI GFS historical forecast 目录不足以覆盖 2008—2024，已停止作为主路线；ECMWF TIGGE/ECDS 的官方 metadata 和 constraints 对 ECMWF origin 的 `total_precipitation` 覆盖 2008—2024 每个日历日，进入合法账户下的最小 GRIB2 payload 探针。当前没有 ECDS token，未下载大文件，也未改变 identification gate。

ERA5 环流×固定敏感度路线在加入温度、10米风、海平面气压和露点后，滞后第一阶段 F 代理仅 0.11，已停止 IV 化。下一条外部天气路线改为“事前发布的数值天气预报—实际降雨”的真实预报误差，但必须先证明预报发布时间和历史档案可追溯。

## 候选构造

对城市—日（或城市—雨季）构造：

\[
FE_{ctd}=R_{ctd}-\widehat{R}_{ctd\mid issue\ time,\ lead},
\]

其中 `R` 为项目预先定义的城市面域实际降雨，`forecast` 必须来自实际决策日前已经发布的 NWP 运行；固定起报时间、预报时效、版本和空间插值规则。不得用事后再分析重新模拟预报，也不得用当前城市降雨本身作为工具。

## 首选来源与可行性风险

1. NOAA/NCEP GFS 历史档案：NCEI 官方 `readme.txt` 已提示产品访问迁移至 `https://www.ncei.noaa.gov/oa/prod-model/index.html#global-forecast-system/access/`。对象存储历史 `forecast` 前缀的可见月份集中在 2018–2020，2008、2010、2021、2024 探针为空，因此不能覆盖本项目 2008–2024 主窗口；仅保留为字段语义最小探针。
2. ECMWF/MARS 或 TIGGE 预报档案：ECDS 官方 metadata/constraints 已核验 2006–2026 collection、`year/month/day/time`、`leadtime_hour`、`total_precipitation`、GRIB2、许可及校验字段；ECMWF origin 的 `total_precipitation` 约束日期并集覆盖 2008–2024 每个日历日。仍需合法账户下的单一小区域 GRIB2 payload 探针，不能据 metadata 直接运行 2SLS。
3. NOAA NOMADS/GFS 当前产品：可作接口探针，但当前公开目录不等于 2005–2024 历史档案可得，不能直接进入工具构造。

## 必须通过的闸门

- 每个预测值有 `issue_time`、`valid_time`、`lead`、`run_id/version` 和下载哈希；发布时间必须早于保险续保/承保决策窗口。
- 2008–2024 至少 250 个城市、≥90% 城市—年覆盖，城市—日缺失率≤10%，实际降雨与预报的键为一对一。
- 预报误差在公司—城市、公司—年、省份—年固定效应后有足够变异；加入温度、风、气压、台风路径和城市宏观变量后第一阶段 KP-F≥10。
- 未来预报误差、冲击前份额和非保险结果 placebo 不显著；沿海/台风和地形分组不能解释全部相关性。
- 不把“预报误差不显著影响未来份额”当作排除限制证明；需说明信息集、保险人可得信息和决策时序。
- 保费发生在降雨之后，因此反向因果不是必须引入 IV 的理由；在明确天气条件外生性、时间顺序、固定效应和非降雨天气路径后，直接自然降雨可以作为条件因果处理。预报误差 IV 只作为信息集更细的增强/稳健性路线。

## 停止规则

若只能得到当前/近实时预报、没有稳定历史 issue time，无法获得合法 ECDS 账户/接受许可，或认证小样本不能同时复核 GRIB2 reference time、lead、`tp` 和 checksum，立即 `stop_or_change_topic`。届时不再堆叠同源天气测度，保留天气冲击在明确条件外生性假设下的直接降雨条件因果估计边界，并将 IV 作为未完成的识别增强，而不是伪造有效工具。详见 `forecast_error_archive_probe_20260821.md`。

## 2026-08-21 GEFSv12 retrospective 补充探针

NOAA/NCEP 官方公开 S3 桶 `noaa-gefs-retrospective` 已核验，GEFSv12 retrospective 覆盖 2000–2019；每日 00 UTC 起报，通常 5 个成员，每周一次 11 个成员；前 10 天为 0.25°、3 小时频率 GRIB2 预报。2008-01-01 与 2019-01-01 的 `APCP` 累计降水索引文件均可取得。说明文件与索引哈希见：

`02_data/raw/NOAA_GEFSv12_retrospective_probe_20260821/acquisition_manifest.json`

该档案是回报试验，不是实时预报存档，因此仅把它列为当前最高优先级的候选。须先证明固定起报信息集、预报误差构造、城市覆盖和排除限制；在此之前不得运行 2SLS 或写成因果 IV。若信息集不可辩护，则退回条件外生性主路线。
