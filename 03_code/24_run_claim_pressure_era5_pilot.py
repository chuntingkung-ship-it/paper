#!/usr/bin/env python3
"""Pilot the rainfall -> property-claim-pressure validation on province data."""
from __future__ import annotations

import json
from pathlib import Path

import numpy as np
import pandas as pd
from scipy import stats


PROJECT = Path(__file__).resolve().parents[1]
CLAIMS = PROJECT / "02_data/processed/省级财险赔付压力面板_route_diagnostic_v1/province_year_claim_pressure_analysis_sample_2008_2024.csv.gz"
RAIN = PROJECT / "02_data/processed/ERA5_Land_省域极端降雨_1981_2024_v1/era5_land_province_year_extreme_rain_1981_2024.csv.gz"
OUT = PROJECT / "04_outputs/省级财险赔付压力_BOM_ERA5_pilot_v1"


def absorb(values, groups, tol=1e-11, max_iter=100):
    out = values.astype(float, copy=True)
    codes = [pd.factorize(g, sort=True)[0] for g in groups]
    for _ in range(max_iter):
        old = out.copy()
        for code in codes:
            for j in range(out.shape[1]):
                out[:, j] -= pd.Series(out[:, j]).groupby(code, sort=False).transform("mean").to_numpy()
        if np.max(np.abs(out - old)) < tol:
            break
    return out


def fit(d, outcome, terms):
    trends = [c for c in d if c.startswith("trend__")]
    regs = terms + trends
    raw = d[[outcome] + regs].to_numpy(float)
    within = absorb(raw, [d["province"], d["year"]])
    y, x = within[:, 0], within[:, 1:]
    b = np.linalg.lstsq(x, y, rcond=None)[0]
    e = y - x @ b
    inv = np.linalg.pinv(x.T @ x)
    meat = np.zeros((len(regs), len(regs)))
    for _, idx in d.groupby("province", sort=False).groups.items():
        ix = np.asarray(idx); s = x[ix].T @ e[ix]; meat += np.outer(s, s)
    g = d.province.nunique(); n = len(y); k = len(regs)
    vcov = (g / (g - 1)) * ((n - 1) / max(n-k, 1)) * inv @ meat @ inv
    se = np.sqrt(np.maximum(np.diag(vcov), 0)); p = 2 * stats.t.sf(np.abs(b / se), df=g-1)
    return {"coef": b[:len(terms)], "se": se[:len(terms)], "p": p[:len(terms)], "n": n, "provinces": g, "r2_within": float(1 - (e @ e) / max(y @ y, np.finfo(float).eps))}


def main():
    c = pd.read_csv(CLAIMS)
    # The cached claims route contains the old NASA/MERRA weather columns;
    # discard those before merging the ERA5-Land replacement.
    c = c.drop(columns=["Rain_p99_365d", "Rain_p95_365d", "lag_rain_p99_365d"], errors="ignore")
    w = pd.read_csv(RAIN)
    d = c.merge(w[["province_name", "year", "Rain_p99_365d", "Rain_p95_365d", "annual_precipitation_mm"]], on=["province_name", "year"], how="left", validate="one_to_one")
    if d[["Rain_p99_365d", "Rain_p95_365d"]].isna().any().any():
        raise AssertionError("ERA5-Land weather did not match all province-year claim observations")
    d = d.rename(columns={"province_name": "province"}).sort_values(["province", "year"]).reset_index(drop=True)
    d["claim_pressure_asinh"] = np.arcsinh(d["claim_pressure_lag_premium"])
    d["Rain_p99_lag1"] = d.groupby("province")["Rain_p99_365d"].shift(1)
    d["Rain_p95_lag1"] = d.groupby("province")["Rain_p95_365d"].shift(1)
    d["Rain_p99_lead1"] = d.groupby("province")["Rain_p99_365d"].shift(-1)
    d["year_centered"] = d.year - d.year.mean()
    for r in sorted(d.province.unique()):
        d[f"trend__{r}"] = d.year_centered * (d.province == r).astype(float)
    specs = []
    for outcome, terms, name in [
        ("claim_pressure_lag_premium", ["Rain_p99_365d"], "p99_raw"),
        ("claim_pressure_asinh", ["Rain_p99_365d"], "p99_asinh"),
        ("claim_pressure_lag_premium", ["Rain_p99_365d", "Rain_p99_lag1"], "p99_current_lag"),
        ("claim_pressure_lag_premium", ["Rain_p95_365d"], "p95_raw"),
        ("claim_pressure_lag_premium", ["Rain_p99_lead1"], "p99_future_placebo"),
    ]:
        x = d[[outcome] + terms + [c for c in d if c.startswith("trend__")] + ["province", "year"]].dropna().copy().reset_index(drop=True)
        res = fit(x, outcome, terms)
        row = {"specification": name, "outcome": outcome, "n": res["n"], "provinces": res["provinces"], "r2_within": res["r2_within"]}
        for j,t in enumerate(terms):
            row[f"{t}_coef"] = float(res["coef"][j]); row[f"{t}_se_region_cluster"] = float(res["se"][j]); row[f"{t}_p_df_gminus1"] = float(res["p"][j])
        specs.append(row)
    OUT.mkdir(parents=True, exist_ok=True)
    pd.DataFrame(specs).to_csv(OUT / "claim_pressure_pilot_coefficients.csv", index=False)
    d.to_csv(OUT / "claim_pressure_pilot_era5_sample.csv.gz", index=False, compression="gzip")
    d.to_stata(OUT / "claim_pressure_pilot_era5_sample.dta", write_index=False, version=118)
    result = {"status":"pilot_with_boundary", "claims_input":str(CLAIMS), "weather_input":str(RAIN), "rows":int(len(d)), "provinces":int(d.province.nunique()), "weather_match":"one_to_one", "specifications":specs, "limitations":["official insurance cross-check pending", "claim paid is a payment-flow measure, not incurred loss", "31 province clusters; no causal claim"]}
    (OUT / "claim_pressure_pilot_results.json").write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
    (OUT / "赔付压力pilot结果.md").write_text("# 省级财险赔付压力：ERA5-Land pilot\n\n"+pd.DataFrame(specs).to_markdown(index=False)+"\n\n本结果使用 ERA5-Land 省域面积加权天气，但保险字段官方核验尚未完成；赔款支出是支付流量，不是综合赔付率或发生损失率。\n", encoding="utf-8")
    print(json.dumps(result, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
