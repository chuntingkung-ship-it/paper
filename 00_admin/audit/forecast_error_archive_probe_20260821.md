# 真实天气预报档案探针：NOAA GFS 与 ECMWF TIGGE

**审计日期：** 2026-08-21  
**任务范围：** 只核验官方档案的历史日期、起报时间、预报时效、降水变量、版本/许可和可审计性；不下载大文件，不构造城市面板，不运行 2SLS。

## 1. 结论先行

### NOAA/NCEP GFS：停止作为 2008–2024 主路线

NCEI 官方对象存储入口可访问，但历史 `forecast` 目录的可见范围不足以覆盖本项目 2008–2024 窗口。官方 `grid-003-1.0-degree` 目录列出的月目录为 2018-04、2018-05、2018-07、2018-12、2019 年若干月以及 2020-01 至 2020-05；对 2008-01、2010-01、2018-01、2021-01、2024-01 的官方 S3 前缀探针分别得到 `KeyCount=0`（2018-04 和 2020-01 得到对象）。`grid-004-0.5-degree` 更窄，仅见 2019-08 至 2020-05。该路线不能提供完整 2008–2024 真实 issue-time 档案，因此不作为本项目主 IV。

仍保留一份 32 KB 的官方 `.inv` 最小探针用于确认字段语义：

```text
gfs_3_20200101_0000_024.inv
sha256 e8c0c480c234a2f61248c8dfb3a493afdde274aa0b533333ca33a182950436ea
d=2020010100 ... 24 hour fcst
APCP:surface:18-24 hour acc fcst
APCP:surface:0-1 day acc fcst
```

这证明 GFS 对单个文件能表达起报时间和 lead，并含 `APCP`（总降水累积）字段；但**不**能弥补历史目录覆盖不足。

### ECMWF TIGGE/ECDS：历史元数据闸门通过，进入“认证小样本探针”

ECMWF Data Store 官方 TIGGE collection 声明：数据自 2006-10-01 起、全球、6 小时、GRIB2；ECDS 表单和检索过程显式提供：

- `year/month/day/time`：预测参考日期和起报时刻；
- `time`：`00:00`、`06:00`、`12:00`、`18:00`（ECMWF origin 的可用约束为 `00:00`、`12:00`）；
- `leadtime_hour`：0 至 384 小时、6 小时步长（ECMWF total precipitation 约束为 0 至 360 小时）；
- `variable=total_precipitation`，对应 TIGGE 参数 `tp`；该变量是 accumulated，累积从 step 0 开始；
- `forecast_type=control_forecast/perturbed_forecast/high_resolution_forecast`；
- ECDS 输出对象包含 `file:checksum` 和 `file:size` 字段，可形成可复核下载清单。

对官方 ECDS availability constraints（22,478 个约束组）按 `origin=ecmwf`、`variable=total_precipitation` 展开日期笛卡尔并集，2008–2024 每年均覆盖该年全部日历日；ECMWF 可用起报时刻为 00/12 UTC，lead 为 0–360 小时、6 小时步长。该结果是**官方可用性元数据证据**，不是已下载 payload 的城市覆盖证明。按同一规则，`origin=ncep` 的 total precipitation 在目标年份也有记录，但 2015、2016、2017 存在日期缺口，因此 ECMWF origin 更适合作为首选。

因此当前路线状态为：

```text
candidate_metadata_verified;
authenticated_minimal_payload_probe_pending;
no_city_panel;
no_2SLS;
identification_gate = pending
```

## 2. issue_time、valid_time、lead 与降水字段的审计口径

TIGGE/ECDS 没有把 `valid_time` 作为独立表单字段，而是由真实起报时间和 lead 唯一确定：

\[
  valid\_time = issue\_time + leadtime\_hour.
\]

在认证小样本中必须同时从 GRIB2 元数据读取 reference/initial time、forecast time 或 step，并用上式交叉核验；只看到日期列表或只用再分析数据反推，不能算通过。对于 `tp`，若要构造日降雨，应预先锁定一个固定信息集和固定时效，例如：

```text
issue_time = d−1 00 UTC（或 d−1 12 UTC）
lead = 24 h
forecast_total_precip = tp(step=24) − tp(step=0)
```

也可以直接使用官方定义的 0–24 小时累积，但必须保留原始 lead、起报时间、origin、forecast_type、模型版本、空间网格和文件校验值。不得用当前/事后再分析降雨重新模拟一个“预报”。

## 3. 许可、访问与版本风险

ECMWF 官方 TIGGE licence 明确：

1. 需要注册并接受 ECDS 条款和 TIGGE licence；
2. 通过账户访问的数据相对于预报 initial time 有 48 小时延迟；这不是 issue time 改写，但最终数据清单必须保存真实起报时间；
3. ECMWF、NCEP 等中心的数据适用 CC BY 4.0；部分其他中心适用 CC BY-NC 4.0。为减少许可复杂度，首选 ECMWF origin，论文保留正确的 TIGGE/ECMWF attribution；
4. TIGGE 模型和字段会发生版本变化，必须按官方 Models/TIGGE history 页面保存 origin、模型版本或变更日期，并在估计中控制版本/季节可比性。

当前没有在本机发现可用于 ECDS 下载的项目账户/API token，故未请求任何模型 GRIB2 大文件，也没有声称已取得 payload。

## 4. 对“直接降雨处理”与 IV 必要性的边界

保费发生在降雨之后，因此保费不可能反向改变既成降雨。这解决的是**反向因果**，但不是全部识别问题。若直接把自然降雨作为处理变量，城市和年份固定效应、事前趋势、季节效应以及非降雨天气控制能够支持如下更透明的条件因果解释：在给定预先可观测环境、城市固定特征和时间冲击后，意外降雨实现对后续保险市场份额的影响。仍需审计同一天气过程引起的温度、风、台风路径、交通、农业和灾后响应等共同路径，不能把时间先后自动当作排除限制。

预报误差 IV 的作用是把实际降雨拆成“事前信息集可预测部分”和“预报未预见部分”，作为条件因果设计的增强，而不是因为反向因果而必需。它只有在以下信息集假设成立时才有额外说服力：

- 预报 issue time 早于保险公司续保/承保决策窗口；
- 预报误差对保险份额的影响主要通过实现降雨，而不是通过温度、风、台风路径、灾后响应或保险人共同获得的预警信息；
- 预报误差的地形、季节、模型版本和台风选择性已被显式处理，且不存在预报误差本身预测未来份额的 placebo。

因此，若认证小样本或排除限制审计失败，项目仍可在预先声明的天气条件外生性、时间顺序、固定效应和丰富非降雨天气控制下报告直接降雨的条件因果估计；不能为了“必须有 IV”而把同源天气测度拼成伪 IV。反之，若完成 TIGGE payload 与识别闸门，预报误差应作为增强/稳健性路线，并报告其明确的 LATE/信息集含义，而不是替代主结果的无条件因果结论。

## 5. 下一步最小探针（不下载大文件）

仅在获得合法 ECDS 账户并接受许可后执行一次：

1. 预先注册一个 ECMWF `control_forecast`、`total_precipitation`、单一日期、单一 issue time、单一 lead（建议 24 h）、单一小区域的 GRIB2 请求；
2. 记录 ECDS job id、原始请求 JSON、返回 `file:checksum`、`file:size`、下载哈希；
3. 用 `eccodes`/`wgrib2` 读取 reference time、forecast step、accumulation period、单位、经纬度和模型版本；
4. 校验 `valid_time=issue_time+lead`，并确认 `tp` 可差分成预注册的 24 小时降雨；
5. 只在该探针通过后，按目标城市边界做小批量覆盖测试；覆盖不足、日期/lead 不一对一或无法审计模型版本时停止。

## 6. 停止规则

满足任一条件即将状态改为 `stop_or_change_topic`，不再堆叠同源天气测度：

- 不能获得合法 ECDS 账户或不能接受/复核 TIGGE licence；
- 认证请求不能返回真实 issue/reference time、lead、`tp` 及 checksum；
- 2008–2024 目标日的 ECMWF origin 实际 payload 与约束元数据不一致，或城市—日覆盖低于既定 250 城市、90% 城市—年、日缺失率 10% 闸门；
- 固定 issue/lead 后 forecast error 在固定效应和非降雨天气控制下没有第一阶段变异，或排除限制/安慰剂失败；
- 只能获得当前/近实时预报，无法复核历史 2008–2024 信息集。

## 7. 官方来源与可复核指纹

| 来源 | 用途 | 访问结果/指纹 |
|---|---|---|
| <https://www.ncei.noaa.gov/oa/prod-model/index.html#global-forecast-system/access/> | NOAA 对象存储入口 | 页面显示 `prod-model/global-forecast-system/access/` |
| <https://www.ncei.noaa.gov/oa/prod-model?list-type=2&prefix=global-forecast-system/access/historical/forecast/grid-003-1.0-degree/200801/&delimiter=/&max-keys=1> | NOAA 2008 前缀 | HTTP 200，`KeyCount=0` |
| 同上，prefix `.../202001/` | NOAA 代表性存在性探针 | HTTP 200，存在日文件夹和 GRIB2/INV 对 |
| <https://www.ncei.noaa.gov/data/global-forecast-system/readme.txt> | NOAA 官方迁移说明 | SHA-256 `d6a78817d446466836988286213aa5178880e297f45b7c8533f433f68d8f0bc4` |
| <https://ecds.ecmwf.int/api/catalogue/v1/collections/tigge-forecasts> | TIGGE 官方 catalogue | SHA-256 `5d613f7bdeae4b7eaf72508c65f0a7facf431d7c5f245b85afcd89f8b2b80b1a`; temporal coverage 2006-10-01/2026-08-18 |
| <https://ecds.ecmwf.int/api/retrieve/v1/processes/tigge-forecasts> | ECDS 检索 schema | 显式输入 origin、date/time、variable、forecast_type、leadtime_hour，输出含 checksum/size |
| ECDS form JSON | 字段与可选值 | 17,914 bytes；SHA-256 `3dfb8d8ba7f8450dfbc5071a21ab81aa2c73af88b65012d8adf422f688fed278` |
| ECDS constraints JSON | 日期/起报/lead 可用性 | 14,739,244 bytes；SHA-256 `216ac8ddecec194b6a5f8fac1124652a968feb791c3ebd98fad68c1957102bf1` |
| <https://confluence.ecmwf.int/spaces/TIGGE/pages/40109884/Parameters> | `tp` 参数语义 | accumulated total precipitation；accumulations start from step 0 |
| TIGGE licence PDF | 许可与 48h 延迟 | 72,157 bytes；SHA-256 `5a08d5ef121b263c870e46ddd923398f3f586bb696e866efb9da5bda97ae3e35` |

**关联过程文件：** [acquisition_manifest.json](../../02_data/raw/ECMWF_TIGGE_forecast_archive_metadata_20260821/acquisition_manifest.json)。
