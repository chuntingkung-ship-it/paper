#!/usr/bin/env python3
"""Diagnostic estimate of city-level insurer claim pressure after extreme rain.

This code uses only legacy NASA POWER/MERRA-2 city-point rain and quarantines
unresolved duplicate keys.  It is a design screen, not a paper estimate.
"""

from __future__ import annotations

import json
import hashlib
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.stats import t as student_t


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
INSURANCE = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"
RAIN = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/NASA_POWER_城市极端降雨暴露_v1/city_year_rain_exposure.csv.gz")
OUT_DATA = PROJECT / "02_data/processed/公司城市财险赔付压力_route_diagnostic_v1"
OUT_TABLE = PROJECT / "04_outputs/候选主回归_公司城市财险赔付压力_route_diagnostic_v1.md"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as file:
        for block in iter(lambda: file.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def residualize(frame, columns, fixed_effects, tol=1e-10, max_iter=1000):
    values = frame[columns].to_numpy(dtype=float).copy()
    codes = [pd.factorize(frame[col], sort=False)[0] for col in fixed_effects]
    for iteration in range(1, max_iter + 1):
        old = values.copy()
        for code in codes:
            values -= pd.DataFrame(values).groupby(code, sort=False).transform("mean").to_numpy()
        if np.max(np.abs(values - old)) < tol:
            return values, iteration
    raise RuntimeError("Fixed-effect residualization did not converge")


def cluster_covariance(x, resid, cluster):
    codes, levels = pd.factorize(cluster, sort=False)
    scores = np.zeros((len(levels), x.shape[1]))
    np.add.at(scores, codes, x * resid[:, None])
    meat = scores.T @ scores
    n_groups = len(levels)
    if n_groups > 1:
        meat *= n_groups / (n_groups - 1)
    bread = np.linalg.inv(x.T @ x)
    return bread @ meat @ bread, n_groups


def inference(beta, covariance, contrast, degrees_freedom):
    estimate = float(contrast @ beta)
    se = float(np.sqrt(contrast @ covariance @ contrast))
    t_value = estimate / se if se else np.nan
    p_value = float(2 * student_t.sf(abs(t_value), degrees_freedom)) if np.isfinite(t_value) else np.nan
    return {"estimate": estimate, "se": se, "t": t_value, "p": p_value}


def run_model(frame):
    treatments = ["Rain_p99_365d", "Rain_p99_365d_lag1"]
    residualized, iterations = residualize(frame, ["claim_pressure"] + treatments, ["insurer_city_fe", "insurer_year_fe", "province_year_fe"])
    y, x = residualized[:, 0], residualized[:, 1:]
    beta = np.linalg.solve(x.T @ x, x.T @ y)
    residual = y - x @ beta
    city_cov, cities = cluster_covariance(x, residual, frame["city"])
    firm_cov, firms = cluster_covariance(x, residual, frame["insurer_code"])
    cell_cov, _ = cluster_covariance(x, residual, frame["insurer_city_fe"])
    two_way_cov = city_cov + firm_cov - cell_cov
    contrasts = {"current": np.array([1.0, 0.0]), "lag1": np.array([0.0, 1.0]), "joint_current_plus_lag1": np.array([1.0, 1.0])}
    return {
        "outcome": "当年赔款支出 / 上一年同公司同城市保费收入",
        "treatments": treatments,
        "beta": {name: float(value) for name, value in zip(treatments, beta)},
        "city_cluster": {name: inference(beta, city_cov, contrast, cities - 1) for name, contrast in contrasts.items()},
        "two_way_city_firm_cluster": {name: inference(beta, two_way_cov, contrast, min(cities, firms) - 1) for name, contrast in contrasts.items()},
        "observations": int(len(frame)), "cities": int(cities), "insurers": int(firms),
        "insurer_city_fe": int(frame.insurer_city_fe.nunique()), "insurer_year_fe": int(frame.insurer_year_fe.nunique()),
        "province_year_fe": int(frame.province_year_fe.nunique()), "residualization_iterations": iterations,
        "within_p99_sd": float(np.std(x[:, 0], ddof=1)), "within_p99_lag1_sd": float(np.std(x[:, 1], ddof=1)),
    }


def main():
    insurance = pd.read_stata(INSURANCE, convert_categoricals=False)
    rain = pd.read_csv(RAIN).rename(columns={"weather_city": "city", "panel_year": "year"})
    base = insurance.loc[(insurance.is_duplicate_key == 0) & insurance.year.between(2007, 2019)].copy()
    base = base.loc[base.premium_total_mn > 0].copy()
    base = base.sort_values(["insurer_code", "city", "year"])
    base["premium_lag1_mn"] = base.groupby(["insurer_code", "city"])["premium_total_mn"].shift(1)
    # A lag is valid only for consecutive calendar years, avoiding a false
    # denominator when a company's city record reappears after a gap.
    base["previous_year"] = base.groupby(["insurer_code", "city"])["year"].shift(1)
    base.loc[base.previous_year != base.year - 1, "premium_lag1_mn"] = np.nan
    base["claim_pressure"] = base.claims_total_mn / base.premium_lag1_mn
    rain["Rain_p99_365d_lag1"] = rain.sort_values(["city", "year"]).groupby("city")["Rain_p99_365d"].shift(1)
    merge = base.merge(rain[["city", "year", "Rain_p99_365d", "Rain_p99_365d_lag1", "Rain_p95_365d"]], on=["city", "year"], how="left", indicator=True, validate="many_to_one")
    final = merge.loc[(merge._merge == "both") & merge.claim_pressure.notna() & (merge.claims_total_mn >= 0)].copy()
    final["insurer_city_fe"] = final.insurer_code.astype(str) + "|" + final.city
    final["insurer_year_fe"] = final.insurer_code.astype(str) + "|" + final.year.astype(str)
    final["province_year_fe"] = final.province.astype(str) + "|" + final.year.astype(str)
    if final.duplicated(["insurer_code", "city", "year"]).any():
        raise ValueError("Non-unique analysis key")
    estimates = run_model(final)
    audit = {
        "created_at": datetime.now(timezone.utc).isoformat(),
        "status": "route_diagnostic_only_not_admissible_as_main_result",
        "inputs": {"insurance": str(INSURANCE), "insurance_sha256": sha256(INSURANCE), "rain": str(RAIN), "rain_sha256": sha256(RAIN)},
        "sample_construction": {
            "candidate_input_rows": int(len(insurance)), "after_duplicate_quarantine_and_2007_2019_window": int(len(base)),
            "after_valid_consecutive_lag_and_weather_merge_and_nonnegative_claims": int(len(final)),
            "rows_without_valid_lag_premium_or_weather_or_nonnegative_claims": int(len(base) - len(final)),
            "final_years": [int(final.year.min()), int(final.year.max())], "final_cities": int(final.city.nunique()),
            "final_insurers": int(final.insurer_code.nunique()), "unique_key": bool(not final.duplicated(["insurer_code", "city", "year"]).any()),
            "claim_pressure_p1_p99": float(final.claim_pressure.quantile(0.01)), "claim_pressure_p99": float(final.claim_pressure.quantile(0.99)),
        },
        "fixed_effects": ["保险公司×城市", "保险公司×年份", "省份×年份"],
        "estimation": estimates,
        "blocking_gaps": [
            "NASA POWER/MERRA-2 城市中心点降雨不是 ERA5-Land 城市面积加权基准。",
            "原始 INSD 保费与赔款尚未完成三年官方年鉴逐字段核验。",
            "重复键组被诊断性隔离，不构成正式清洗规则。",
            "赔款支出是支付流量而非精算已发生损失；系数只能表述为赔付压力变化。"
        ]
    }
    OUT_DATA.mkdir(parents=True, exist_ok=True)
    dta = OUT_DATA / "insurer_city_claim_pressure_rain_route_diagnostic_2008_2019_v1.dta"
    final.to_stata(dta, write_index=False, version=118)
    audit["output_dta"] = {"path": str(dta), "sha256": sha256(dta)}
    (OUT_DATA / "route_diagnostic_audit.json").write_text(json.dumps(audit, ensure_ascii=False, indent=2), encoding="utf-8")

    c = estimates["city_cluster"]
    tw = estimates["two_way_city_firm_cluster"]
    markdown = f"""# 公司—城市财险赔付压力：候选主回归路线诊断

## 研究对象与基准式

本候选主线直接检验极端降雨是否进入保险合同赔付现金流。观察单位为保险公司—城市—年，结果变量为当年赔款支出除以上一年同公司、同城市的保费收入；当期与一期滞后 p99 极端降雨日数同时进入。固定效应为保险公司×城市、保险公司×年份和省份×年份；识别来自同一公司同年、同一省份内不同城市的极端降雨差异。

## 路线诊断结果（非正式主结果）

| 系数 | 估计值 | 城市聚类 SE | p 值 | 城市×公司双向聚类 SE | 双向 p 值 |
| --- | ---: | ---: | ---: | ---: | ---: |
| 当期 p99 极端降雨 | {c['current']['estimate']:.6f} | {c['current']['se']:.6f} | {c['current']['p']:.4f} | {tw['current']['se']:.6f} | {tw['current']['p']:.4f} |
| 滞后一期 p99 极端降雨 | {c['lag1']['estimate']:.6f} | {c['lag1']['se']:.6f} | {c['lag1']['p']:.4f} | {tw['lag1']['se']:.6f} | {tw['lag1']['p']:.4f} |
| 当期＋滞后一期联合效应 | {c['joint_current_plus_lag1']['estimate']:.6f} | {c['joint_current_plus_lag1']['se']:.6f} | {c['joint_current_plus_lag1']['p']:.4f} | {tw['joint_current_plus_lag1']['se']:.6f} | {tw['joint_current_plus_lag1']['p']:.4f} |

样本为 {estimates['observations']:,} 条公司—城市—年记录、{estimates['cities']} 个城市、{estimates['insurers']} 家公司，年份为 {audit['sample_construction']['final_years'][0]}—{audit['sample_construction']['final_years'][1]}。结果变量的 1%—99% 分位为 {audit['sample_construction']['claim_pressure_p1_p99']:.3f}—{audit['sample_construction']['claim_pressure_p99']:.3f}。

## 解释边界

这是一份路线诊断：天气为 NASA POWER/MERRA-2 城市中心点版本，重复键被诊断性隔离，且 INSD 口径尚未与官方年鉴逐字段核验。它只能帮助比较候选主线，不得作为论文主表或因果结论。正式版本必须以 ERA5-Land 城市面积加权降雨重跑，并以 CMA 站点版本复核。
"""
    OUT_TABLE.write_text(markdown, encoding="utf-8")


if __name__ == "__main__":
    main()
