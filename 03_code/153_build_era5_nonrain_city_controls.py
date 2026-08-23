#!/usr/bin/env python3
"""Build a nearest-0.25-degree city-year weather-control diagnostic.

The city's weighted centroid is inherited from the audited ERA5-Land polygon
weights; this is explicitly a route diagnostic, not a replacement for a
0.25-degree polygon-area aggregation contract.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

import numpy as np
import pandas as pd
import xarray as xr

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = PROJECT / "02_data/raw/ERA5_single_level_nonrain_controls_monthly_2008_2024"
WEIGHTS = PROJECT / "02_data/processed/ERA5_Land_城市面积权重_v1/city_era5_land_grid_area_weights.csv.gz"
CIRC = PROJECT / "02_data/processed/ERA5_环流IV_城市降雨_v1/era5_circulation_city_year_candidate_1981_2024.csv"
OUT = PROJECT / "02_data/processed/ERA5_非降雨天气控制_城市诊断_v1"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    paths = sorted(RAW.glob("era5_single_level_nonrain_*.nc"))
    if len(paths) < 2:
        raise FileNotFoundError("expected verified 2008 and 2009-2024 NetCDF inputs")
    datasets = [xr.open_dataset(p, engine="h5netcdf") for p in paths]
    try:
        ds = xr.concat(datasets, dim="valid_time").sortby("valid_time")
        ds = ds.sel(valid_time=ds.valid_time.dt.month.isin([5, 6, 7, 8, 9, 10]))
        grid_lat = ds.latitude.values.astype(float)
        grid_lon = ds.longitude.values.astype(float)
        w = pd.read_csv(WEIGHTS, usecols=["city", "insurance_province", "latitude", "longitude", "area_weight"])
        cent = (w.assign(wlat=w.latitude * w.area_weight, wlon=w.longitude * w.area_weight)
                .groupby(["city", "insurance_province"], as_index=False)
                .agg(lat_sum=("wlat", "sum"), lon_sum=("wlon", "sum"), weight=("area_weight", "sum")))
        cent["lat"] = cent.lat_sum / cent.weight
        cent["lon"] = cent.lon_sum / cent.weight
        cent["lat_idx"] = np.abs(grid_lat[None, :] - cent.lat.to_numpy()[:, None]).argmin(axis=1)
        cent["lon_idx"] = np.abs(grid_lon[None, :] - cent.lon.to_numpy()[:, None]).argmin(axis=1)
        years = pd.DatetimeIndex(ds.valid_time.values).year
        rows = []
        arrays = {v: ds[v].values for v in ["t2m", "u10", "v10", "msl", "d2m"]}
        for i, c in cent.iterrows():
            sel = (c.lat_idx, c.lon_idx)
            for year in sorted(set(years)):
                mask = years == year
                t2m = arrays["t2m"][mask, sel[0], sel[1]]
                u10 = arrays["u10"][mask, sel[0], sel[1]]
                v10 = arrays["v10"][mask, sel[0], sel[1]]
                msl = arrays["msl"][mask, sel[0], sel[1]]
                d2m = arrays["d2m"][mask, sel[0], sel[1]]
                rows.append({
                    "city": c.city, "province": c.insurance_province, "year": int(year),
                    "t2m_may_oct_k": float(np.nanmean(t2m)),
                    "wind10_may_oct_ms": float(np.nanmean(np.hypot(u10, v10))),
                    "msl_may_oct_pa": float(np.nanmean(msl)),
                    "d2m_may_oct_k": float(np.nanmean(d2m)),
                    "city_centroid_lat": float(c.lat), "city_centroid_lon": float(c.lon),
                })
        controls = pd.DataFrame(rows)
        circ = pd.read_csv(CIRC)
        circ = circ.rename(columns={"insurance_province": "province"}) if "insurance_province" in circ.columns else circ
        out = circ.merge(controls, on=["city", "province", "year"], how="left", validate="many_to_one")
        out.to_csv(OUT / "era5_circulation_candidate_with_nonrain_controls_2008_2024.csv", index=False, encoding="utf-8-sig")
        manifest = {
            "status": "route_diagnostic_city_centroid_not_polygon_area",
            "raw_files": [p.name for p in paths],
            "raw_sha256": {p.name: sha256(p) for p in paths},
            "months": [5, 6, 7, 8, 9, 10],
            "cities": int(len(cent)),
            "city_year_rows": int(len(controls)),
            "candidate_merge_rows": int(len(out)),
            "control_nonmissing_share": {c: float(out[c].notna().mean()) for c in ["t2m_may_oct_k", "wind10_may_oct_ms", "msl_may_oct_pa", "d2m_may_oct_k"]},
            "control_nonmissing_share_tool_period": {c: float(out.loc[out.year >= 2008, c].notna().mean()) for c in ["t2m_may_oct_k", "wind10_may_oct_ms", "msl_may_oct_pa", "d2m_may_oct_k"]},
            "area_weight_note": "Centroids use audited ERA5-Land polygon weights and nearest 0.25-degree ERA5 cell; not a polygon-area aggregation.",
            "next_gate": "run non-rain direct-path and FE-within diagnostics; if promoted, replace centroid with verified 0.25-degree polygon weights",
        }
        (OUT / "era5_nonrain_city_controls_diagnostic.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(json.dumps(manifest, ensure_ascii=False, indent=2))
    finally:
        for d in datasets:
            d.close()


if __name__ == "__main__":
    main()
