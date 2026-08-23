#!/usr/bin/env python3
"""Run the pre-specified p95 threshold diagnostic with the unchanged baseline."""
from __future__ import annotations

import json
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
import statsmodels.formula.api as smf


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
INPUT = PROJECT / "02_data/processed/省级财险赔付压力面板_route_diagnostic_v1/province_year_claim_pressure_panel_2007_2024.csv.gz"
OUT = PROJECT / "04_outputs/省级财险赔付压力_p95阈值路线诊断_v1"


def term(model, name: str) -> dict:
    ci = model.conf_int().loc[name]
    return {"coefficient": float(model.params[name]), "cluster_se": float(model.bse[name]),
            "p_value": float(model.pvalues[name]), "ci_95_low": float(ci.iloc[0]), "ci_95_high": float(ci.iloc[1])}


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError("Refusing to overwrite a diagnostic output")
    data = pd.read_csv(INPUT)
    data = data.sort_values(["province_name", "year"]).copy()
    data["lag_rain_p95_365d"] = data.groupby("province_name")["Rain_p95_365d"].shift(1)
    data = data.loc[data.year.between(2008, 2024)].copy()
    need = ["province_name", "year", "claim_pressure_lag_premium", "Rain_p95_365d", "lag_rain_p95_365d"]
    if data.duplicated(["province_name", "year"]).any() or data[need].isna().any().any():
        raise ValueError("p95 diagnostic requires unique complete province-year observations")
    if len(data) != 527 or data.province_name.nunique() != 31 or data.year.nunique() != 17:
        raise ValueError("Unexpected diagnostic support")
    model = smf.ols("claim_pressure_lag_premium ~ Rain_p95_365d + lag_rain_p95_365d + C(province_name) + C(year)", data=data).fit(cov_type="cluster", cov_kwds={"groups": data.province_name})
    vector = np.zeros(len(model.params))
    vector[model.params.index.get_loc("Rain_p95_365d")] = 1
    vector[model.params.index.get_loc("lag_rain_p95_365d")] = 1
    test = model.t_test(vector)
    result = {"status": "route_diagnostic_only_not_admissible_as_formal_result", "estimated_at": datetime.now(timezone.utc).isoformat(),
              "observations": int(model.nobs), "provinces": 31, "years": [2008, 2024],
              "outcome": "property claim paid(t) / property premium income(t-1)",
              "exposure": "current and lagged annual count of days above province-specific 1981-2010 wet-day p95", 
              "weather_proxy": "NASA POWER/MERRA-2 city-point equal-weight aggregation; not the forthcoming ERA5-Land province-area weighted construction",
              "fixed_effects": ["province", "year"], "cluster": "province (CR1; wild-cluster bootstrap required before formal interpretation)",
              "current": term(model, "Rain_p95_365d"), "lag": term(model, "lag_rain_p95_365d"),
              "joint_sum": {"coefficient": float(np.asarray(test.effect).item()), "cluster_se": float(np.asarray(test.sd).item()),
                            "p_value": float(np.asarray(test.pvalue).item()), "ci_95_low": float(test.conf_int()[0, 0]), "ci_95_high": float(test.conf_int()[0, 1])},
              "purpose": "pre-specified threshold-stringency check; it changes only the definition of extreme rain, not the economic object or regression design"}
    OUT.mkdir(parents=True)
    pd.DataFrame([{"term": "当期 p95 极端降雨日数", **result["current"]}, {"term": "滞后一期 p95 极端降雨日数", **result["lag"]}, {"term": "当期与滞后联合效应", **result["joint_sum"]}]).to_csv(OUT / "p95_route_diagnostic_coefficients.csv", index=False)
    (OUT / "p95_route_diagnostic_results.json").write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    (OUT / "p95阈值路线诊断结果.md").write_text(f"""# p95 阈值下的财险赔付压力路线诊断

## 设计不变，只放宽极端降雨阈值

本检验保持省份—年度样本（2008—2024 年，527 个观测）、赔付压力因变量、省份和年份固定效应、以及省份聚类标准误不变。唯一改变是把降雨暴露从“超过省内湿日 p99 的天数”改为“超过省内 1981—2010 年湿日 p95 的天数”。当期和滞后一期冲击仍同时纳入。

## 结果（仅路线诊断）

| 项目 | 系数 | 省份聚类标准误 | p 值 |
|---|---:|---:|---:|
| 当期 p95 超阈日数 | {result['current']['coefficient']:.5f} | {result['current']['cluster_se']:.5f} | {result['current']['p_value']:.3f} |
| 滞后一期 p95 超阈日数 | {result['lag']['coefficient']:.5f} | {result['lag']['cluster_se']:.5f} | {result['lag']['p_value']:.3f} |
| 两期联合效应 | {result['joint_sum']['coefficient']:.5f} | {result['joint_sum']['cluster_se']:.5f} | {result['joint_sum']['p_value']:.3f} |

这里的 p95 结果用于检验 p99 阈值是否过于严苛，不得事后按显著性选择其中一个阈值作为主结果。当前天气仍是城市点等权代理；正式 ERA5-Land 省域面积加权数据完成后，p99 与 p95 必须成对重跑，并以同一推断规则报告。
""", encoding="utf-8")


if __name__ == "__main__":
    main()
