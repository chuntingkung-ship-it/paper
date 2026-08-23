#!/usr/bin/env python3
"""Route diagnostic for city-level property-insurer business allocation.

The script intentionally uses the legacy NASA POWER/MERRA-2 city-point
exposure only as a diagnostic.  It does not modify raw inputs and it does not
claim an admissible causal estimate before ERA5-Land, official cross-checks,
and duplicate-key resolution are complete.
"""

from __future__ import annotations

import argparse
import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.stats import t as student_t


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
INSURANCE = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"
RAIN = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/NASA_POWER_城市极端降雨暴露_v1/city_year_rain_exposure.csv.gz")


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def absorb_fixed_effects(frame: pd.DataFrame, columns: list[str], fe_columns: list[str], tolerance=1e-10, max_iter=1000):
    work = frame[columns].to_numpy(dtype=float).copy()
    codes = [pd.factorize(frame[col], sort=False)[0] for col in fe_columns]
    for iteration in range(1, max_iter + 1):
        prior = work.copy()
        for code in codes:
            means = pd.DataFrame(work).groupby(code, sort=False).transform("mean").to_numpy()
            work -= means
        if np.max(np.abs(work - prior)) < tolerance:
            return work, iteration
    raise RuntimeError("Fixed-effect residualization did not converge")


def one_way_cluster_variance(x: np.ndarray, residual: np.ndarray, cluster: pd.Series) -> tuple[float, int]:
    code, groups = pd.factorize(cluster, sort=False)
    score = np.bincount(code, weights=x * residual)
    meat = float(np.dot(score, score))
    n_groups = len(groups)
    variance = meat / float(np.dot(x, x) ** 2)
    if n_groups > 1:
        variance *= n_groups / (n_groups - 1)
    return variance, n_groups


def estimate(frame: pd.DataFrame, treatment: str) -> dict:
    dependent = "ln_city_premium_share"
    fe_columns = ["insurer_city_fe", "insurer_year_fe", "province_year_fe"]
    residualized, iterations = absorb_fixed_effects(frame, [dependent, treatment], fe_columns)
    y, x = residualized[:, 0], residualized[:, 1]
    denominator = float(np.dot(x, x))
    beta = float(np.dot(x, y) / denominator)
    residual = y - beta * x
    variance_city, n_city = one_way_cluster_variance(x, residual, frame["city"])
    variance_firm, n_firm = one_way_cluster_variance(x, residual, frame["insurer_code"])
    variance_cell, _ = one_way_cluster_variance(x, residual, frame["insurer_city_fe"])
    variance_two_way = max(0.0, variance_city + variance_firm - variance_cell)
    def stat(variance, df):
        se = float(np.sqrt(variance))
        t_value = beta / se if se else np.nan
        p_value = float(2 * student_t.sf(abs(t_value), df)) if np.isfinite(t_value) else np.nan
        return se, t_value, p_value
    city_se, city_t, city_p = stat(variance_city, n_city - 1)
    two_se, two_t, two_p = stat(variance_two_way, min(n_city, n_firm) - 1)
    return {
        "outcome": "ln(公司在观测城市网络中分配给该城市的保费份额)",
        "treatment": treatment,
        "beta": beta,
        "city_cluster_se": city_se,
        "city_cluster_t": city_t,
        "city_cluster_p": city_p,
        "two_way_city_firm_cluster_se": two_se,
        "two_way_city_firm_cluster_t": two_t,
        "two_way_city_firm_cluster_p": two_p,
        "observations": int(len(frame)),
        "cities": int(n_city),
        "insurers": int(n_firm),
        "insurer_city_fixed_effects": int(frame["insurer_city_fe"].nunique()),
        "insurer_year_fixed_effects": int(frame["insurer_year_fe"].nunique()),
        "province_year_fixed_effects": int(frame["province_year_fe"].nunique()),
        "within_treatment_sd": float(np.std(x, ddof=1)),
        "residualization_iterations": iterations,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output-data", type=Path, default=PROJECT / "02_data/processed/公司城市财险业务配置_route_diagnostic_v1")
    parser.add_argument("--output-results", type=Path, default=PROJECT / "04_outputs")
    args = parser.parse_args()

    insurance = pd.read_stata(INSURANCE, convert_categoricals=False)
    rain = pd.read_csv(RAIN).rename(columns={"weather_city": "city", "panel_year": "year"})
    audit = {"created_at": datetime.now(timezone.utc).isoformat(), "status": "route_diagnostic_only_not_admissible_as_main_result"}
    audit["input"] = {"insurance": str(INSURANCE), "insurance_sha256": sha256(INSURANCE), "rain": str(RAIN), "rain_sha256": sha256(RAIN)}
    audit["insurance_input_rows"] = int(len(insurance))
    audit["duplicate_rows_in_groups"] = int(insurance["is_duplicate_key"].sum())

    # A merged panel must have unique insurer-city-year keys.  For this strictly
    # diagnostic route, quarantine *all* members of duplicate groups rather
    # than choosing a record or aggregating without a documented rule.
    data = insurance.loc[(insurance["is_duplicate_key"] == 0) & insurance["year"].between(2008, 2019)].copy()
    audit["after_quarantine_duplicate_groups_and_time_window"] = int(len(data))
    audit["quarantined_duplicate_group_rows"] = int(insurance["is_duplicate_key"].sum())
    audit["nonpositive_premium_rows_before_log"] = int((data["premium_total_mn"] <= 0).sum())
    data = data.loc[data["premium_total_mn"] > 0].copy()
    audit["after_positive_premium_restriction"] = int(len(data))

    # The denominator is calculated before weather matching so it remains the
    # insurer's observed national city-network allocation in each year.
    data["firm_year_observed_premium_mn"] = data.groupby(["insurer_code", "year"])["premium_total_mn"].transform("sum")
    data["city_premium_share"] = data["premium_total_mn"] / data["firm_year_observed_premium_mn"]
    data["ln_city_premium_share"] = np.log(data["city_premium_share"])
    merge = data.merge(rain[["city", "year", "Rain_p99_365d", "Rain_p95_365d", "rain_total_mm"]], on=["city", "year"], how="left", indicator=True, validate="many_to_one")
    audit["weather_merge"] = {
        "matched_rows": int((merge["_merge"] == "both").sum()),
        "unmatched_rows": int((merge["_merge"] != "both").sum()),
        "matched_share": float((merge["_merge"] == "both").mean()),
        "matched_cities": int(merge.loc[merge["_merge"] == "both", "city"].nunique()),
        "weather_years": [int(rain.year.min()), int(rain.year.max())],
    }
    merged = merge.loc[merge["_merge"] == "both"].copy()
    merged["insurer_city_fe"] = merged["insurer_code"].astype(str) + "|" + merged["city"]
    merged["insurer_year_fe"] = merged["insurer_code"].astype(str) + "|" + merged["year"].astype(str)
    merged["province_year_fe"] = merged["province"].astype(str) + "|" + merged["year"].astype(str)
    if merged.duplicated(["insurer_code", "city", "year"]).any():
        raise ValueError("Diagnostic panel remains non-unique after duplicate quarantine")
    if merged["Rain_p99_365d"].isna().any():
        raise ValueError("Weather merge marked matched observations with missing primary exposure")
    audit["final_diagnostic_sample"] = {
        "rows": int(len(merged)), "years": [int(merged.year.min()), int(merged.year.max())],
        "cities": int(merged.city.nunique()), "insurers": int(merged.insurer_code.nunique()),
        "unique_insurer_city_year": bool(not merged.duplicated(["insurer_code", "city", "year"]).any()),
    }
    results = [estimate(merged, "Rain_p99_365d"), estimate(merged, "Rain_p95_365d")]
    audit["fixed_effect_route"] = ["保险公司×城市", "保险公司×年份", "省份×年份"]
    audit["estimations"] = results
    audit["blocking_gaps"] = [
        "降雨是 NASA POWER/MERRA-2 城市中心点版本（2008—2019），不是 ERA5-Land 城市面积加权基准。",
        "保费与赔款尚未完成三年官方保险年鉴逐字段交叉核验。",
        "330 条处于重复键组的记录被诊断性隔离，尚未逐条解释；正式样本不能以隔离替代经济处理规则。",
        "保费配置同时受需求和价格影响；本回归不识别纯粹承保供给。"
    ]

    args.output_data.mkdir(parents=True, exist_ok=True)
    diagnostic_dta = args.output_data / "insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta"
    keep = ["year", "province", "city", "insurer_code", "insurer_name", "premium_total_mn", "claims_total_mn", "city_premium_share", "ln_city_premium_share", "Rain_p99_365d", "Rain_p95_365d", "rain_total_mm", "insurer_city_fe", "insurer_year_fe", "province_year_fe"]
    merged[keep].to_stata(diagnostic_dta, write_index=False, version=118)
    audit["output_dta"] = {"path": str(diagnostic_dta), "sha256": sha256(diagnostic_dta)}
    (args.output_data / "route_diagnostic_audit.json").write_text(json.dumps(audit, ensure_ascii=False, indent=2), encoding="utf-8")

    args.output_results.mkdir(parents=True, exist_ok=True)
    result_path = args.output_results / "候选主回归_公司城市财险业务配置_route_diagnostic_v1.md"
    lines = [
        "# 公司—城市财险业务配置：候选主回归路线诊断", "",
        "## 这不是正式主结果", "",
        "本表使用 NASA POWER/MERRA-2 的城市中心点降雨（2008—2019），仅用于检查当前公司—城市业务数据与一个同层级天气冲击相合并后，是否具有足够样本和固定效应内变异。ERA5-Land 城市面积加权天气、官方年鉴交叉核验、重复键的经济解释均未完成，故任何系数不得写入论文结论。", "",
        "基准式为：`ln(公司在观测城市网络中分配给该城市的保费份额) = β·ExtremeRain + 保险公司×城市 FE + 保险公司×年份 FE + 省份×年份 FE`。由于保险公司×年份固定效应已吸收公司当年整体保费规模，左侧与 `ln(公司—城市保费)` 在该规格中等价地检验其城市业务配置。", "",
        "| 降雨测度 | β | 城市聚类 SE | p 值 | 城市×公司双向聚类 SE | 双向 p 值 | 观测值 | 城市 | 公司 |", "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |"
    ]
    for row in results:
        lines.append(f"| {row['treatment']} | {row['beta']:.6f} | {row['city_cluster_se']:.6f} | {row['city_cluster_p']:.4f} | {row['two_way_city_firm_cluster_se']:.6f} | {row['two_way_city_firm_cluster_p']:.4f} | {row['observations']:,} | {row['cities']} | {row['insurers']} |")
    lines += ["", "## 必须保留的解释边界", "", "- p99 是预先指定的候选主测度；p95 仅改变极端阈值，属于测度稳健性。", "- 保费份额反映区域业务配置，不能单独解释为承保供给、风险定价或市场退出。", "- 本轮为了保证一对一合并，隔离了所有重复键组记录；正式清洗必须逐组确定经济处理规则，而不能沿用这一诊断性隔离。", "- 正式估计应将同一代码复跑于 ERA5-Land 城市面积加权降水，并以 CMA 站点数据复核。"]
    result_path.write_text("\n".join(lines) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
