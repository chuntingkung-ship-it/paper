#!/usr/bin/env python3
"""Read-only audit of the user-supplied 1693 city storm panel.

The script never changes raw files, the frozen result package, or the
manuscript.  It only creates a route diagnostic for a possible measurement
measurement-definition check against the already constructed ERA5-Land city
panel.  The project treats the supplied files as a convenient copy of an
upstream Science Data Bank raster-to-city construction, not as evidence about
the data quality of the distributor.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

import numpy as np
import pandas as pd

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/new/1693 全国省市县暴雨数据集(2001-2019)")
OUT = PROJECT / "02_data/processed/PPData_城市暴雨_路线诊断_v1"
EVIDENCE = PROJECT / "05_evidence/数据路线审计_20260821"
ERA5 = PROJECT / "02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v2/era5_land_city_year_extreme_rain_1981_2024.csv"
BUSINESS = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"

FILES = {
    "storm_count_sum": RAW / "暴雨数据/市_暴雨次数/暴雨次数_SUM.xlsx",
    "storm_rain_sum": RAW / "暴雨数据/市_暴雨雨量/暴雨雨量_SUM.xlsx",
    "storm_peak_max": RAW / "暴雨数据/市_暴雨峰值雨量/暴雨峰值雨量_MAX.xlsx",
    "storm_duration_sum": RAW / "暴雨数据/市_暴雨持续时间/暴雨持续时间_SUM.xlsx",
}


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def clean_city(x: object) -> str:
    if pd.isna(x):
        return ""
    s = str(x).replace("\u3000", "").replace(" ", "").strip()
    return s


def read_storm(path: Path, name: str) -> pd.DataFrame:
    x = pd.read_excel(path, usecols=["name", "指标", "时间", "数值"])
    x = x.rename(columns={"name": "city_raw", "时间": "year", "数值": name})
    x["city"] = x["city_raw"].map(clean_city)
    x["year"] = pd.to_numeric(x["year"], errors="coerce").astype("Int64")
    x[name] = pd.to_numeric(x[name], errors="coerce")
    x = x.loc[x["city"].ne("") & x["year"].notna()].copy()
    return x[["city", "city_raw", "year", name]]


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    EVIDENCE.mkdir(parents=True, exist_ok=True)
    report: dict[str, object] = {
        "status": "route_diagnostic_only",
        "coefficient_estimation": False,
        "raw_files": {},
        "checks": [],
        "decision": "retain_as_transparent_city_storm_reconstruction_candidate",
        "upstream_construction": {
            "reported_upstream_source": "Science Data Bank: 2001-2019年中国暴雨数据集 (CSTR 31253.41.sciencedb.j00001.00290.005E952E)",
            "supplied_layer": "city-year aggregation of raster storm measures",
            "project_treatment": "The distributor label is not an admissibility criterion. The final research route must document the upstream raster, storm threshold, spatial aggregation and city-boundary version, then preserve a project-built reproducible derivative.",
            "literature_context": "The user-supplied UTD24-climate-data article is a topic and construction precedent, not a substitute for the upstream data dictionary.",
        },
    }

    for key, path in FILES.items():
        report["raw_files"][key] = {
            "path": str(path),
            "exists": path.exists(),
            "sha256": sha256(path) if path.exists() else None,
        }
    if not all(v["exists"] for v in report["raw_files"].values()):
        raise FileNotFoundError("one or more registered city storm files are missing")

    storm = None
    source_summary = []
    for key, path in FILES.items():
        one = read_storm(path, key)
        dup = int(one.duplicated(["city", "year"]).sum())
        source_summary.append(
            {
                "source": key,
                "rows": int(len(one)),
                "cities": int(one["city"].nunique()),
                "year_min": int(one["year"].min()),
                "year_max": int(one["year"].max()),
                "duplicate_city_year": dup,
                "missing_value": int(one[key].isna().sum()),
                "negative_value": int((one[key] < 0).sum()),
            }
        )
        storm = one if storm is None else storm.merge(one, on=["city", "city_raw", "year"], how="outer", validate="one_to_one")
    report["storm_source_summary"] = source_summary
    report["checks"].append(
        {
            "check": "source_city_year_integrity",
            "status": "pass" if all(s["duplicate_city_year"] == 0 for s in source_summary) else "fail",
            "reason": "Each registered city file is required to have one row per city-year.",
        }
    )

    era = pd.read_csv(ERA5, usecols=["insurance_province", "city", "year", "Rain_p99_365d", "Rain_p95_365d", "rain_total_mm"])
    era = era.rename(columns={"insurance_province": "province", "Rain_p99_365d": "era5_p99", "Rain_p95_365d": "era5_p95", "rain_total_mm": "era5_total"})
    era["city"] = era["city"].map(clean_city)
    era["year"] = pd.to_numeric(era["year"], errors="coerce").astype("Int64")
    era = era.loc[era["year"].between(2005, 2019)].copy()
    era_dup = int(era.duplicated(["province", "city", "year"]).sum())

    biz = pd.read_stata(BUSINESS, convert_categoricals=False, columns=["province", "city", "year", "insurer_code", "premium_total_mn", "is_subtotal_or_total"])
    biz["province"] = biz["province"].map(clean_city)
    biz["city"] = biz["city"].map(clean_city)
    biz["year"] = pd.to_numeric(biz["year"], errors="coerce").astype("Int64")
    biz = biz.loc[(biz["year"].between(2005, 2019)) & (biz["is_subtotal_or_total"] == 0)].copy()
    biz_keys = biz[["province", "city", "year"]].drop_duplicates()
    city_province = era[["province", "city"]].drop_duplicates()
    city_province_n = city_province.groupby("city")["province"].nunique()
    unambiguous = set(city_province_n[city_province_n == 1].index)
    matched = biz_keys.merge(storm[["city", "year"]].drop_duplicates(), on=["city", "year"], how="left", indicator=True)
    matched["storm_city_year_match"] = matched["_merge"].eq("both")
    matched = matched.drop(columns="_merge")
    matched = matched.merge(city_province.assign(era5_city_province_match=True), on=["province", "city"], how="left")
    matched["era5_city_province_match"] = matched["era5_city_province_match"].eq(True)
    matched["era5_unambiguous_city"] = matched["city"].isin(unambiguous)
    report["formal_panel_match"] = {
        "business_city_year_keys_2005_2019": int(len(biz_keys)),
        "business_cities_2005_2019": int(biz_keys["city"].nunique()),
        "storm_cities": int(storm["city"].nunique()),
        "storm_city_year_match_rate": float(matched["storm_city_year_match"].mean()),
        "storm_city_year_matched": int(matched["storm_city_year_match"].sum()),
        "era5_city_province_match_rate": float(matched["era5_city_province_match"].mean()),
        "era5_city_province_matched": int(matched["era5_city_province_match"].sum()),
        "era5_city_year_duplicate_key": era_dup,
    }
    frozen_panel = PROJECT / "04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
    if frozen_panel.exists():
        final = pd.read_stata(frozen_panel, convert_categoricals=False, columns=["province", "city", "year"])
        final["province"] = final["province"].map(clean_city)
        final["city"] = final["city"].map(clean_city)
        final["year"] = pd.to_numeric(final["year"], errors="coerce").astype("Int64")
        final_keys = final.loc[final["year"].between(2005, 2019), ["province", "city", "year"]].drop_duplicates()
        final_match = final_keys.merge(storm[["city", "year"]].drop_duplicates(), on=["city", "year"], how="left", indicator=True)
        report["frozen_analysis_panel_match"] = {
            "source": str(frozen_panel.relative_to(PROJECT)),
            "city_year_keys_2005_2019": int(len(final_keys)),
            "cities": int(final_keys[["province", "city"]].drop_duplicates().shape[0]),
            "city_year_match_rate": float(final_match["_merge"].eq("both").mean()),
            "city_year_matched": int(final_match["_merge"].eq("both").sum()),
            "unmatched_city_year": int(final_match["_merge"].ne("both").sum()),
        }
    report["checks"].append(
        {
            "check": "formal_panel_city_key",
            "status": "pass" if report.get("frozen_analysis_panel_match", {}).get("city_year_match_rate", 0) >= 0.95 and era_dup == 0 else "review",
            "reason": "The registered frozen analysis panel must match the source on city-year; broader raw-panel unmatched administrative labels remain documented rather than silently recoded.",
        }
    )

    aligned = era.merge(storm.drop(columns=["city_raw"]), on=["city", "year"], how="inner", validate="one_to_one")
    aligned = aligned.loc[aligned["city"].isin(unambiguous)].copy()
    aligned.to_csv(OUT / "aligned_city_year_2005_2019.csv", index=False, encoding="utf-8-sig")
    matched.to_csv(OUT / "formal_panel_city_key_audit.csv", index=False, encoding="utf-8-sig")
    storm.to_csv(OUT / "pipixia_city_storm_long.csv", index=False, encoding="utf-8-sig")
    report["aligned_city_year"] = {
        "rows": int(len(aligned)),
        "cities": int(aligned["city"].nunique()),
        "year_min": int(aligned["year"].min()) if len(aligned) else None,
        "year_max": int(aligned["year"].max()) if len(aligned) else None,
    }

    corr_vars = ["era5_p99", "era5_p95", "era5_total", "storm_count_sum", "storm_rain_sum", "storm_peak_max", "storm_duration_sum"]
    report["correlations"] = aligned[corr_vars].corr(method="pearson").round(6).to_dict()
    cross_source = {}
    for x in ["storm_count_sum", "storm_rain_sum", "storm_peak_max", "storm_duration_sum"]:
        a_year = aligned["era5_p99"] - aligned.groupby("year")["era5_p99"].transform("mean")
        b_year = aligned[x] - aligned.groupby("year")[x].transform("mean")
        a_city = aligned["era5_p99"] - aligned.groupby("city")["era5_p99"].transform("mean")
        b_city = aligned[x] - aligned.groupby("city")[x].transform("mean")
        cross_source[x] = {
            "level_correlation_with_era5_p99": float(aligned["era5_p99"].corr(aligned[x])),
            "year_demeaned_correlation_with_era5_p99": float(a_year.corr(b_year)),
            "city_demeaned_correlation_with_era5_p99": float(a_city.corr(b_city)),
        }
    report["cross_source_p99_alignment"] = cross_source
    report["measurement_interpretation"] = {
        "era5_primary": "city-area-weighted annual count of days above a city-specific 1981-2010 wet-day P99 threshold",
        "storm_candidate": "city aggregation of a raster-based absolute storm definition; SUM and MEAN refer to different spatial aggregations, while MAX captures city-wide peak intensity",
        "implication": "Low correlation with a location-relative P99 count is a construct difference to disclose and investigate, not a supplier-quality verdict. A final robustness test must preselect one documented absolute-storm measure and keep its restricted 2006-2019 lagged window fixed.",
    }
    q = {}
    for x in ["era5_p99", "storm_count_sum", "storm_rain_sum", "storm_peak_max", "storm_duration_sum"]:
        q[x] = {"p50": float(aligned[x].quantile(.50)), "p90": float(aligned[x].quantile(.90)), "p95": float(aligned[x].quantile(.95)), "max": float(aligned[x].max())}
    report["distribution_summary"] = q
    (OUT / "route_diagnostic.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    memo = f"""# 1693 城市暴雨数据路线审计（只读诊断）

审计日期：2026-08-21  
原始目录：`{RAW}`  
脚本：`03_code/156_audit_pipixia_city_storm_measurement_route.py`

## 审计边界

本次仅审计城市—年键、年份覆盖、与正式财险城市面板的城市名称匹配，以及与 ERA5-Land 城市极端降雨测度的同城同年相关性。不导入正式回归，不修改主变量、控制变量、样本窗口或冻结结果包。

## 初步判定

该数据对应于 Science Data Bank 的暴雨栅格—城市聚合路线。数据分发者不是本项目判断数据质量的依据；本项目关注的是能否把上游栅格、暴雨阈值、城市边界与空间聚合规则还原为自己的可复现构造。你提供的 UTD24 气候研究资料说明，沿“物理天气冲击—空间匹配—经济结果”的路径构造变量具有成熟的权威期刊先例；它不替代本项目对具体上游数据口径的记录。

ERA5 主变量是“城市自身历史湿日 P99 阈值以上的年天数”，而当前暴雨包包含绝对暴雨定义下的城市栅格聚合量。两者相关性较低，应解释为候选构念和阈值不同，而不是以分发渠道推断其质量。若将它纳入后续检验，应固定为一个有明确定义的绝对暴雨替代测度，在 2006—2019 年的共同样本内单独报告，而不替换 2005—2024 的 ERA5 主回归。

## 产物

- `02_data/processed/PPData_城市暴雨_路线诊断_v1/route_diagnostic.json`
- `02_data/processed/PPData_城市暴雨_路线诊断_v1/formal_panel_city_key_audit.csv`
- `02_data/processed/PPData_城市暴雨_路线诊断_v1/aligned_city_year_2005_2019.csv`
- `02_data/processed/PPData_城市暴雨_路线诊断_v1/pipixia_city_storm_long.csv`

所有文件均为诊断副本或审计表，原始 Excel 保持只读。

## 使用决定

当前决定为 `retain_as_transparent_city_storm_reconstruction_candidate`：不进入基准回归，不作为 IV，不进入基准控制块，也不以显著性筛选指标。下一步是把 Science Data Bank 上游栅格、暴雨阈值、城市边界和聚合规则登记为本项目的数据合同；随后使用固定的共同样本运行一次独立的替代测度检验。
"""
    (EVIDENCE / "1693_城市暴雨数据路线审计_20260821.md").write_text(memo, encoding="utf-8")
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
