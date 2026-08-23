#!/usr/bin/env python3
"""Estimate a clearly-labelled diagnostic version of the registered baseline.

This file is deliberately fenced off from the formal-analysis path.  It uses
the existing NASA/MERRA-2 city-point weather proxy only to reveal whether the
pre-specified province-year specification has a plausible signal while the
ERA5-Land provincial-area aggregation is being acquired.  It must never be
cited as the paper's main result.
"""
from __future__ import annotations

import json
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
import statsmodels.formula.api as smf


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
INPUT = PROJECT / "02_data/processed/省级财险赔付压力面板_route_diagnostic_v1/province_year_claim_pressure_analysis_sample_2008_2024.csv.gz"
OUT = PROJECT / "04_outputs/省级财险赔付压力_路线诊断基准回归_v1"


def extract(model, term: str) -> dict:
    return {"coefficient": float(model.params[term]), "cluster_se": float(model.bse[term]),
            "p_value": float(model.pvalues[term]), "ci_95_low": float(model.conf_int().loc[term, 0]),
            "ci_95_high": float(model.conf_int().loc[term, 1])}


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError("Refusing to overwrite a diagnostic output")
    data = pd.read_csv(INPUT)
    required = ["province_name", "year", "claim_pressure_lag_premium", "Rain_p99_365d", "lag_rain_p99_365d"]
    if data.duplicated(["province_name", "year"]).any() or data[required].isna().any().any():
        raise ValueError("Diagnostic baseline requires a complete unique province-year panel")
    if len(data) != 527 or data.province_name.nunique() != 31 or data.year.nunique() != 17:
        raise ValueError("The contracted diagnostic sample must be 31 provinces x 17 years")
    formula = "claim_pressure_lag_premium ~ Rain_p99_365d + lag_rain_p99_365d + C(province_name) + C(year)"
    joint = smf.ols(formula, data=data).fit(cov_type="cluster", cov_kwds={"groups": data.province_name})
    current = smf.ols("claim_pressure_lag_premium ~ Rain_p99_365d + C(province_name) + C(year)", data=data).fit(cov_type="cluster", cov_kwds={"groups": data.province_name})
    lagged = smf.ols("claim_pressure_lag_premium ~ lag_rain_p99_365d + C(province_name) + C(year)", data=data).fit(cov_type="cluster", cov_kwds={"groups": data.province_name})
    vector = np.zeros(len(joint.params))
    vector[joint.params.index.get_loc("Rain_p99_365d")] = 1
    vector[joint.params.index.get_loc("lag_rain_p99_365d")] = 1
    joint_sum = joint.t_test(vector)
    values = {
        "status": "route_diagnostic_only_not_admissible_as_formal_result",
        "estimated_at": datetime.now(timezone.utc).isoformat(),
        "observation_unit": "province x year", "observations": int(joint.nobs), "provinces": int(data.province_name.nunique()),
        "years": [int(data.year.min()), int(data.year.max())],
        "outcome": "property claim paid in year t / property premium income in year t-1",
        "weather_proxy": "NASA POWER/MERRA-2 city-point equal-weight aggregation; not ERA5-Land province-area weighted",
        "fixed_effects": ["province", "year"], "inference": "CR1 standard errors clustered by province (31 clusters); wild-cluster bootstrap remains required for any formal result",
        "joint_current_and_lag": {"current": extract(joint, "Rain_p99_365d"), "lag": extract(joint, "lag_rain_p99_365d"),
                                 "sum_coefficient": float(joint_sum.effect[0]), "sum_cluster_se": float(joint_sum.sd[0]),
                                 "sum_p_value": float(joint_sum.pvalue), "sum_ci_95_low": float(joint_sum.conf_int()[0, 0]), "sum_ci_95_high": float(joint_sum.conf_int()[0, 1])},
        "current_only": extract(current, "Rain_p99_365d"), "lag_only": extract(lagged, "lag_rain_p99_365d"),
        "blocking_gates": ["Replace the weather proxy with the fully downloaded ERA5-Land province-area-weighted panel.",
                           "Verify the insurance outcome against at least three official yearbook/NBS tables.",
                           "Use wild-cluster bootstrap inference for the 31-province formal specification."],
    }
    OUT.mkdir(parents=True)
    pd.DataFrame([{"model": "joint_current_lag", "term": "当期 p99 极端降雨日数", **values["joint_current_and_lag"]["current"]},
                  {"model": "joint_current_lag", "term": "滞后一期 p99 极端降雨日数", **values["joint_current_and_lag"]["lag"]},
                  {"model": "current_only", "term": "当期 p99 极端降雨日数", **values["current_only"]},
                  {"model": "lag_only", "term": "滞后一期 p99 极端降雨日数", **values["lag_only"]}]).to_csv(OUT / "route_diagnostic_coefficients.csv", index=False)
    (OUT / "route_diagnostic_results.json").write_text(json.dumps(values, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    (OUT / "sample_construction.json").write_text(json.dumps({"status": "route_diagnostic_only", "input": str(INPUT),
        "steps": [{"step": "Input province-year route-diagnostic panel", "rows_before": 527, "rows_after": 527},
                  {"step": "Require nonmissing outcome, current and lagged weather", "rows_before": 527, "rows_after": 527},
                  {"step": "Assert unique province-year key and 31 x 17 balanced support", "rows_before": 527, "rows_after": 527}]}, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    r = values["joint_current_and_lag"]
    text = f"""# 极端降雨与省级财险赔付压力：路线诊断基准回归

## 先读结论

以现有的**城市点等权天气代理**运行预先写明的省份—年度基准式后，当期与滞后一期 p99 极端降雨日数的联合系数为 {r['sum_coefficient']:.5f}（省份聚类标准误 {r['sum_cluster_se']:.5f}，p={r['sum_p_value']:.3f}）。在这个不合格天气口径下，尚没有足够证据说明极端降雨与滞后保费标准化的财险赔付支出存在稳定的正向关系。

这不是“题目失败”的结论，更不是正式回归结果。它只说明：不能因模型可运行就宣称结果成立。正式 ERA5-Land 省域面积加权指标和保险年鉴三年逐字段核验完成前，本表只能用于决定下一步检查重点。

## 规格

观察单位为省份—年度，2008—2024 年，共 527 条观测、31 个省份。结果变量为当年财产险赔付支出除以上一年财产险保费收入。回归含省份固定效应和年份固定效应，标准误按省份聚类。

\[
Pressure_{{pt}}=\\beta_0 Rain_{{pt}}+\\beta_1 Rain_{{p,t-1}}+\\alpha_p+\\lambda_t+\\varepsilon_{{pt}}.
\]

## 结果（仅路线诊断）

| 项目 | 系数 | 省份聚类标准误 | p 值 |
|---|---:|---:|---:|
| 当期 p99 极端降雨日数 | {r['current']['coefficient']:.5f} | {r['current']['cluster_se']:.5f} | {r['current']['p_value']:.3f} |
| 滞后一期 p99 极端降雨日数 | {r['lag']['coefficient']:.5f} | {r['lag']['cluster_se']:.5f} | {r['lag']['p_value']:.3f} |
| 当期与滞后联合效应 | {r['sum_coefficient']:.5f} | {r['sum_cluster_se']:.5f} | {r['sum_p_value']:.3f} |

系数单位为“极端降雨日增加一天”对应的赔付压力变化。正式报告还必须以 wild-cluster bootstrap 处理仅 31 个省份聚类的推断问题。

## 不可越过的边界

当前天气变量来自 NASA POWER/MERRA-2 的城市点等权聚合，不是正式所需的 ERA5-Land 省域面积加权暴露；结果变量仍待用至少三年《中国保险年鉴》或国家统计局原表核验。因此，本文件不允许进入论文主表、摘要或结论。正式数据到位后将使用同一公式替换重跑，届时再判断是否继续本题。
"""
    (OUT / "路线诊断基准回归结果.md").write_text(text, encoding="utf-8")


if __name__ == "__main__":
    main()
