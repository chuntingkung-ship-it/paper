#!/usr/bin/env python3
"""Run a quarantined 31-province route diagnostic for the regional allocation design.

The formal panel is 36 regulatory regions.  The present rain file is the old
NASA POWER/MERRA-2 province city-point proxy, so this script intentionally keeps
only the 31 province-level regions and labels every output as diagnostic.
"""
from __future__ import annotations

import hashlib
import json
import argparse
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
from scipy import stats


PROJECT = Path(__file__).resolve().parents[1]
PANEL = PROJECT / "02_data/processed/INSD_财险公司监管地区面板_v1/insd_property_regulatory_region_observed_2005_2024_v1.dta"
RAIN = PROJECT.parent / "02_data/processed/NASA_POWER_省级极端降雨暴露_1981_2025_v1/province_year_extreme_rain_exposure.csv.gz"
OUT = PROJECT / "04_outputs/公司监管地区业务配置_route_diagnostic_v1"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for b in iter(lambda: f.read(1024 * 1024), b""):
            h.update(b)
    return h.hexdigest()


def region_to_province(region: str) -> str | None:
    direct = {
        "北京": "北京市", "天津": "天津市", "上海": "上海市", "重庆": "重庆市",
        "内蒙古": "内蒙古自治区", "广西": "广西壮族自治区", "西藏": "西藏自治区",
        "宁夏": "宁夏回族自治区", "新疆": "新疆维吾尔自治区",
    }
    if region in direct:
        return direct[region]
    if region in {"深圳", "厦门", "宁波", "青岛", "大连"}:
        return None
    return f"{region}省"


def _absorb_two_way(values: np.ndarray, g1: pd.Series, g2: pd.Series) -> np.ndarray:
    """Iterative within transformation for two high-dimensional FE sets."""
    out = values.astype(float, copy=True)
    a = pd.factorize(g1, sort=True)[0]
    b = pd.factorize(g2, sort=True)[0]
    for _ in range(30):
        old = out.copy()
        for j in range(out.shape[1]):
            tmp = pd.Series(out[:, j]).groupby(a, sort=False).transform("mean").to_numpy()
            out[:, j] -= tmp
            tmp = pd.Series(out[:, j]).groupby(b, sort=False).transform("mean").to_numpy()
            out[:, j] -= tmp
        if np.max(np.abs(out - old)) < 1e-10:
            break
    return out


def fit(data: pd.DataFrame, outcome: str, terms: list[str]) -> dict:
    # Company-year FE absorbs annual national scale; region FE absorbs permanent
    # differences.  FWL absorption avoids materialising thousands of dummies.
    raw = data[[outcome] + terms].to_numpy(dtype=float)
    within = _absorb_two_way(raw, data["insurer_year"], data["region"])
    y = within[:, 0]
    x = within[:, 1:]
    beta = np.linalg.lstsq(x, y, rcond=None)[0]
    resid = y - x @ beta
    xtx_inv = np.linalg.pinv(x.T @ x)
    meat = np.zeros((len(terms), len(terms)))
    for _, idx in data.groupby("region", sort=False).groups.items():
        xg = x[np.asarray(idx)]
        ug = resid[np.asarray(idx)]
        score = xg.T @ ug
        meat += np.outer(score, score)
    # Small-sample cluster correction; p-values use G-1 cluster degrees of freedom.
    G = data["region"].nunique()
    n, k = len(y), len(terms)
    correction = (G / (G - 1)) * ((n - 1) / max(n - k, 1))
    vcov = correction * xtx_inv @ meat @ xtx_inv
    se = np.sqrt(np.maximum(np.diag(vcov), 0))
    tstat = beta / se
    pval = 2 * stats.t.sf(np.abs(tstat), df=max(G - 1, 1))
    r2 = 1 - float(resid @ resid) / max(float(y @ y), np.finfo(float).eps)
    return {"beta": beta, "se": se, "p": pval, "n": n, "r2": r2}


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--formal", action="store_true", help="use the completed 36-region ERA5-Land panel")
    parser.add_argument("--weather", type=Path, default=None)
    parser.add_argument("--output-dir", type=Path, default=None)
    args = parser.parse_args()
    global RAIN, OUT
    formal = args.formal
    if args.weather is not None:
        RAIN = args.weather
    if args.output_dir is not None:
        OUT = args.output_dir
    panel = pd.read_stata(PANEL, convert_categoricals=False)
    rain = pd.read_csv(RAIN)
    if formal:
        expected_rain = {"region", "year", "Rain_p99_365d", "Rain_p95_365d"}
        panel_regions = panel.copy()
        merge_keys = ["region", "year"]
        weather_group = "region"
    else:
        rain = rain.rename(columns={"province_name": "province"})
        expected_rain = {"province", "year", "Rain_p99_365d", "Rain_p95_365d"}
        panel["province"] = panel["region"].map(region_to_province)
        panel_regions = panel.loc[panel["province"].notna()].copy()
        merge_keys = ["province", "year"]
        weather_group = "province"
    if not expected_rain.issubset(rain.columns):
        raise AssertionError(f"rain schema missing {expected_rain.difference(rain.columns)}")
    if rain.duplicated(merge_keys).any():
        raise AssertionError("weather input is not unique at its contracted region-year level")
    # Construct lags on the unique weather panel before expanding to company
    # rows.  Shifting after the merge would create same-year cross-insurer
    # pseudo-lags whenever several companies report in one region-year.
    rain = rain.sort_values(merge_keys).reset_index(drop=True)
    rain["Rain_p99_365d_lag1"] = rain.groupby(weather_group)["Rain_p99_365d"].shift(1)
    rain["Rain_p95_365d_lag1"] = rain.groupby(weather_group)["Rain_p95_365d"].shift(1)
    weather_columns = merge_keys + ["Rain_p99_365d", "Rain_p95_365d", "Rain_p99_365d_lag1", "Rain_p95_365d_lag1"]
    merged = panel_regions.merge(rain[weather_columns], on=merge_keys, how="left", validate="many_to_one", indicator=True)
    if (merged["_merge"] == "both").sum() != len(merged):
        raise AssertionError("unmatched province-year weather rows")
    merged = merged.drop(columns="_merge")
    merged = merged.sort_values(["region", "year", "insurer_code"]).reset_index(drop=True)
    merged["insurer_year"] = merged["insurer_code"].astype(str) + "_" + merged["year"].astype(str)
    merged["ln_premium"] = np.log1p(merged["premium_total_mn"].clip(lower=0))
    # Negative vendor adjustments are retained. asinh is a scale-robust check
    # that avoids silently clipping those observations to zero.
    merged["asinh_premium"] = np.arcsinh(merged["premium_total_mn"])
    merged["ln_market_share"] = np.log1p(merged["market_share_pct"].clip(lower=0))

    specs = []
    samples = {}
    for name, outcome, terms, mask in [
        ("p99_current_ln_premium", "ln_premium", ["Rain_p99_365d"], merged["Rain_p99_365d"].notna()),
        ("p99_current_lag_ln_premium", "ln_premium", ["Rain_p99_365d", "Rain_p99_365d_lag1"], merged["Rain_p99_365d_lag1"].notna()),
        ("p99_current_lag_asinh_premium", "asinh_premium", ["Rain_p99_365d", "Rain_p99_365d_lag1"], merged["Rain_p99_365d_lag1"].notna()),
        ("p95_current_lag_ln_premium", "ln_premium", ["Rain_p95_365d", "Rain_p95_365d_lag1"], merged["Rain_p95_365d_lag1"].notna()),
        ("p99_current_lag_ln_market_share", "ln_market_share", ["Rain_p99_365d", "Rain_p99_365d_lag1"], merged["Rain_p99_365d_lag1"].notna()),
    ]:
        d = merged.loc[mask & merged[outcome].notna()].copy().reset_index(drop=True)
        if d["insurer_year"].nunique() < 100 or d["region"].nunique() < 30:
            raise AssertionError(f"identification sample unexpectedly small: {name}")
        model = fit(d, outcome, terms)
        row = {"specification": name, "outcome": outcome, "terms": ";".join(terms), "regions": int(d.region.nunique()), "insurers": int(d.insurer_code.nunique()), "observations": int(len(d)), "r2": float(model["r2"])}
        for j, t in enumerate(terms):
            row[f"{t}_coef"] = float(model["beta"][j])
            row[f"{t}_se_region_cluster"] = float(model["se"][j])
            row[f"{t}_p_region_cluster"] = float(model["p"][j])
        specs.append(row)
        samples[name] = d

    OUT.mkdir(parents=True, exist_ok=True)
    result = {
        "status": "formal_candidate" if formal else "route_diagnostic_only",
        "reason": "36-region ERA5-Land polygon-area-weighted weather" if formal else "weather is NASA POWER/MERRA-2 province city-point proxy, not formal ERA5-Land area-weighted weather; five plan-listed cities are excluded",
        "created_at_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "input_panel": str(PANEL), "input_panel_sha256": sha256(PANEL),
        "input_weather": str(RAIN), "input_weather_sha256": sha256(RAIN),
        "matched_rows": int(len(merged)), "matched_regions": int(merged.region.nunique()), "insurers": int(merged.insurer_code.nunique()),
        "excluded_regions": [] if formal else sorted(panel.loc[panel.province.isna(), "region"].unique().tolist()),
        "specifications": specs,
        "fixed_effects": ["insurer × year", "regulatory region"],
        "cluster": f"regulatory region ({merged.region.nunique()} clusters; p-values require small-cluster robustness)",
    }
    result_name = "formal_candidate_results.json" if formal else "route_diagnostic_results.json"
    coeff_name = "formal_candidate_coefficients.csv" if formal else "route_diagnostic_coefficients.csv"
    dta_name = "insurer_region_era5_land_candidate_2005_2024_v1.dta" if formal else "insurer_region_rain_route_diagnostic_2005_2024_v1.dta"
    memo_name = "ERA5_Land候选基准回归结果.md" if formal else "路线诊断基准回归结果.md"
    (OUT / result_name).write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    pd.DataFrame(specs).to_csv(OUT / coeff_name, index=False)
    merged.to_stata(OUT / dta_name, write_index=False, version=118)
    lines = [
        "# 公司—监管地区业务配置：" + ("ERA5-Land候选基准" if formal else "基准路线诊断"),
        "",
        "## 解释边界",
        "",
        ("本结果使用 36 个监管地区的 ERA5-Land 多边形面积加权降水，覆盖 31 省及 5 个计划单列市；这是正式天气口径的候选基准，仍需完成官方保险字段核验、少数地区聚类推断和识别审计后才能进入论文主表。" if formal else "本结果只用于检查已有保险面板与天气指标能否在统计上接通。天气是 NASA POWER/MERRA-2 城市点等权省级代理，不是正式 ERA5-Land 省域面积加权版本；31 省子样本排除了深圳、厦门、宁波、青岛和大连。因此，本文件不是论文基准表，不支持因果结论。"),
        "",
        "## 规格",
        "",
        "结果变量为 `ln(1+地区保费)`，补充结果为 `ln(1+市场份额)`；解释变量为当期或当期加滞后一期的极端降雨日数；固定效应为公司×年和监管地区；标准误按监管地区聚类。公司×年固定效应吸收公司当年全国规模，系数检验的是相对区域配置。",
        "",
        "## 诊断结果",
        "",
        "| 规格 | 样本 | 当期系数 | 当期 p 值 | 滞后系数 | 滞后 p 值 | R² |",
        "|---|---:|---:|---:|---:|---:|---:|",
    ]
    for r in specs:
        current = next((r[k] for k in r if k.startswith("Rain_p99_365d_coef") or k.startswith("Rain_p95_365d_coef")), np.nan)
        current_p = next((r[k] for k in r if k.startswith("Rain_p99_365d_p_region") or k.startswith("Rain_p95_365d_p_region")), np.nan)
        lag = next((r[k] for k in r if k.endswith("_lag1_coef")), np.nan)
        lag_p = next((r[k] for k in r if k.endswith("_lag1_p_region_cluster")), np.nan)
        fmt = lambda x, digits: "—" if pd.isna(x) else f"{x:.{digits}f}"
        lines.append(f"| {r['specification']} | {r['observations']:,} | {fmt(current, 6)} | {fmt(current_p, 4)} | {fmt(lag, 6)} | {fmt(lag_p, 4)} | {r['r2']:.4f} |")
    lines += [
        "",
        ("天气口径已升级为 ERA5-Land 36 地区面积加权版本；结果仍需结合三年官方保险字段核验和小聚类稳健推断，不能仅凭系数显著性决定论文结论。" if formal else "这些系数只能回答‘旧天气代理下，设计是否能运行’，不能回答正式研究问题。正式回归必须在 36 个监管地区的同层级 ERA5-Land 天气面板、三年官方字段核验和少数地区聚类推断完成后重跑。"),
    ]
    (OUT / memo_name).write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(OUT), "specifications": specs}, ensure_ascii=False))


if __name__ == "__main__":
    main()
