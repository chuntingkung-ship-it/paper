#!/usr/bin/env python3
"""Build a pre-shock circulation-loading candidate, without insurance outcomes.

The loading is estimated city by city using 1981-2007 rainfall and fixed
May-October pressure-level means. It is a candidate diagnostic only; no 2SLS
or insurer outcome regression is run here.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

import numpy as np
import pandas as pd
import xarray as xr

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = PROJECT / "02_data/raw/ERA5_pressure_level_circulation_monthly_1981_2024_probe_20260821/era5_pressure_monthly_1981_2024_00.grib"
RAIN = PROJECT / "02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
WEIGHTS = PROJECT / "02_data/processed/ERA5_Land_城市面积权重_v1/city_era5_land_grid_area_weights.csv.gz"
OUT = PROJECT / "02_data/processed/ERA5_环流IV_城市降雨_v1"


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    ds = xr.open_dataset(RAW, engine="cfgrib", backend_kwargs={"indexpath": ""})
    ds = ds.sel(time=ds.time.dt.month.isin([5, 6, 7, 8, 9, 10]))
    # Collapse the fixed rainy-season window to city-month nearest grid values.
    features = ds[["u", "v", "q", "z"]]
    years = pd.DatetimeIndex(features.time.values).year
    months = pd.DatetimeIndex(features.time.values).month
    grid_lat = features.latitude.values
    grid_lon = features.longitude.values
    levels = features.isobaricInhPa.values
    level_idx = {"u": int(np.abs(levels - 850).argmin()), "v": int(np.abs(levels - 850).argmin()),
                 "q": int(np.abs(levels - 850).argmin()), "z": int(np.abs(levels - 500).argmin())}
    rain = pd.read_csv(RAIN)
    rain = rain.rename(columns={"insurance_province": "province", "Rain_p99_365d": "rain_p99"})
    rain = rain[rain.year.between(1981, 2024)].copy()
    weights = pd.read_csv(WEIGHTS, usecols=["city", "insurance_province", "latitude", "longitude", "area_weight"])
    weights = (weights.assign(wlat=weights.latitude * weights.area_weight, wlon=weights.longitude * weights.area_weight)
               .groupby(["city", "insurance_province"], as_index=False)
               .agg(lat_sum=("wlat", "sum"), lon_sum=("wlon", "sum"), w=("area_weight", "sum")))
    weights["lat"] = weights.lat_sum / weights.w
    weights["lon"] = weights.lon_sum / weights.w
    rain = rain.merge(weights[["city", "insurance_province", "lat", "lon"]],
                      left_on=["city", "province"], right_on=["city", "insurance_province"], how="inner", validate="many_to_one")
    lat_idx = np.abs(grid_lat[None, :] - rain.lat.to_numpy()[:, None]).argmin(axis=1)
    lon_idx = np.abs(grid_lon[None, :] - rain.lon.to_numpy()[:, None]).argmin(axis=1)
    city_keys = rain[["city", "province"]].drop_duplicates().reset_index(drop=True)
    city_keys["city_idx"] = np.arange(len(city_keys))
    rain = rain.merge(city_keys, on=["city", "province"], how="left", validate="many_to_one")
    # Extract monthly features for each city using nearest grid cell, then annual means.
    arr = {v: features[v].values for v in ["u", "v", "q", "z"]}
    rows = []
    for i, r in rain.iterrows():
        tmask = years == int(r.year)
        vals = {v: float(np.nanmean(arr[v][tmask, level_idx[v], lat_idx[i], lon_idx[i]])) for v in arr}
        rows.append({"city": r.city, "province": r.province, "year": int(r.year), **vals, "rain_p99": float(r.rain_p99)})
    panel = pd.DataFrame(rows)
    coefs = []
    pred = []
    for (city, province), g in panel.groupby(["city", "province"], sort=False):
        pre = g[g.year.between(1981, 2007)].dropna(subset=["rain_p99", "u", "v", "q", "z"])
        X = pre[["u", "v", "q", "z"]].to_numpy(float)
        y = pre.rain_p99.to_numpy(float)
        valid = len(pre) >= 10 and np.linalg.matrix_rank(np.column_stack([np.ones(len(X)), X])) >= 5
        if valid:
            beta, *_ = np.linalg.lstsq(np.column_stack([np.ones(len(X)), X]), y, rcond=None)
            resid = y - np.column_stack([np.ones(len(X)), X]) @ beta
            r2 = 1 - np.sum(resid**2) / np.sum((y - y.mean())**2) if np.sum((y - y.mean())**2) else np.nan
        else:
            beta = np.full(5, np.nan); r2 = np.nan
        coefs.append({"city": city, "province": province, "loading_n": len(pre), "loading_ok": int(valid), "loading_r2": r2,
                      "loading_intercept": beta[0], "loading_u850": beta[1], "loading_v850": beta[2], "loading_q850": beta[3], "loading_z500": beta[4]})
        for _, row in g.iterrows():
            zval = np.nan if not valid else float(beta[1:] @ row[["u", "v", "q", "z"]].to_numpy(float))
            pred.append({"city": city, "province": province, "year": int(row.year), "circ_z_candidate": zval,
                         "rain_p99": row.rain_p99, "u850": row.u, "v850": row.v, "q850": row.q, "z500": row.z})
    coef_df = pd.DataFrame(coefs)
    pred_df = pd.DataFrame(pred)
    coef_df.to_csv(OUT / "era5_circulation_city_loading_1981_2007.csv", index=False, encoding="utf-8-sig")
    pred_df.to_csv(OUT / "era5_circulation_city_year_candidate_1981_2024.csv", index=False, encoding="utf-8-sig")
    report = {
        "status": "candidate_loading_diagnostic_only",
        "coefficient_estimation": False,
        "raw_sha256": hashlib.sha256(RAW.read_bytes()).hexdigest(),
        "loading_window": "1981-2007",
        "rainy_season_months": [5, 6, 7, 8, 9, 10],
        "instrument_window": "2008-2024",
        "cities_total": int(len(coef_df)),
        "cities_loading_ok": int(coef_df.loading_ok.sum()),
        "loading_ok_share": float(coef_df.loading_ok.mean()),
        "median_loading_n": float(coef_df.loading_n.median()),
        "median_loading_r2": float(coef_df.loc[coef_df.loading_ok == 1, "loading_r2"].median()),
        "candidate_artifacts": ["era5_circulation_city_loading_1981_2007.csv", "era5_circulation_city_year_candidate_1981_2024.csv"],
        "next_gate": "audit city-year merge, fixed-effect variation, first stage, future-circulation placebo, and direct paths before any insurer outcome regression"
    }
    (OUT / "era5_circulation_loading_diagnostic.json").write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
