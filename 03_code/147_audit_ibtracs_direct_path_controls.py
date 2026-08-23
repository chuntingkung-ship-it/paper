#!/usr/bin/env python3
"""Construct a no-outcome direct-path control diagnostic from frozen IBTrACS.

This script deliberately stops at city-year coverage and missingness. It does
not estimate an insurance outcome or approve the typhoon route as an IV.
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.spatial import cKDTree

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = PROJECT / "02_data/raw/IBTrACS_v04r01_since1980_20260821/ibtracs.since1980.list.v04r01.csv"
CITY_FILE = PROJECT / "02_data/processed/ERA5_Land_城市面积权重_v1/city_era5_land_grid_area_weights.csv.gz"
OUT = PROJECT / "04_outputs/causal_iv_route_diagnostic_20260821"


def numeric(s: pd.Series) -> pd.Series:
    return pd.to_numeric(s, errors="coerce")


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    cities = pd.read_csv(CITY_FILE, usecols=["city", "insurance_province", "latitude", "longitude", "area_weight"])
    cities = (cities.assign(wlat=cities.latitude * cities.area_weight,
                            wlon=cities.longitude * cities.area_weight)
              .groupby(["city", "insurance_province"], as_index=False)
              .agg(lat_sum=("wlat", "sum"), lon_sum=("wlon", "sum"), w=("area_weight", "sum")))
    cities["lat"] = cities.lat_sum / cities.w
    cities["lon"] = cities.lon_sum / cities.w
    lat0 = 25.0
    tree = cKDTree(np.c_[cities.lon.to_numpy() * np.cos(np.deg2rad(lat0)), cities.lat.to_numpy()])

    usecols = ["SID", "SEASON", "LAT", "LON", "USA_WIND", "CMA_WIND", "USA_PRES", "CMA_PRES",
               "STORM_SPEED", "STORM_DIR", "LANDFALL", "DIST2LAND"]
    parts: list[pd.DataFrame] = []
    raw_rows = 0
    for chunk in pd.read_csv(RAW, skiprows=[1], usecols=usecols, chunksize=100_000, low_memory=False):
        raw_rows += len(chunk)
        chunk["SEASON"] = numeric(chunk["SEASON"])
        chunk = chunk[chunk.SEASON.between(2005, 2024)]
        for col in usecols:
            if col not in {"SID", "LANDFALL"}:
                chunk[col] = numeric(chunk[col])
        chunk = chunk.dropna(subset=["LAT", "LON"])
        chunk = chunk[chunk.LAT.between(0, 55) & chunk.LON.between(90, 145)]
        if chunk.empty:
            continue
        xy = np.c_[chunk.LON.to_numpy() * np.cos(np.deg2rad(lat0)), chunk.LAT.to_numpy()]
        dist_deg, idx = tree.query(xy, k=1)
        chunk["city_idx"] = idx
        chunk["dist_km"] = dist_deg * 111.0
        near = chunk[chunk.dist_km <= 200].copy()
        if near.empty:
            continue
        near["wind_best"] = near[["USA_WIND", "CMA_WIND"]].max(axis=1, skipna=True)
        near["pres_best"] = near[["USA_PRES", "CMA_PRES"]].min(axis=1, skipna=True)
        near["city"] = near.city_idx.map(cities.city)
        near["province"] = near.city_idx.map(cities.insurance_province)
        parts.append(near[["SID", "SEASON", "city", "province", "dist_km", "wind_best", "pres_best",
                          "STORM_SPEED", "STORM_DIR", "LANDFALL", "DIST2LAND"]])

    if not parts:
        raise RuntimeError("No near-track rows after filtering; fail closed.")
    tr = pd.concat(parts, ignore_index=True)
    city_year = (tr.groupby(["province", "city", "SEASON"], as_index=False)
                   .agg(track_near200=("SID", "nunique"),
                        track_points=("SID", "size"),
                        max_wind_best=("wind_best", "max"),
                        min_pressure_best=("pres_best", "min"),
                        max_storm_speed=("STORM_SPEED", "max"),
                        min_track_distance_km=("dist_km", "min"),
                        landfall_records=("LANDFALL", lambda s: s.notna().sum()),
                        dist2land_min=("DIST2LAND", "min")))
    city_year["wind_observed"] = city_year.max_wind_best.notna().astype("int8")
    city_year["pressure_observed"] = city_year.min_pressure_best.notna().astype("int8")
    city_year.to_csv(OUT / "ibtracs_city_year_direct_path_controls_200km.csv", index=False, encoding="utf-8-sig")

    main = pd.read_stata(PROJECT / "04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta",
                         columns=["province", "city"])
    main_keys = set(zip(main.province.astype(str), main.city.astype(str)))
    observed_keys = set(zip(city_year.province.astype(str), city_year.city.astype(str)))
    report = {
        "status": "direct_path_control_route_diagnostic_only",
        "coefficient_estimation": False,
        "raw_file": str(RAW.relative_to(PROJECT)),
        "raw_sha256": hashlib.sha256(RAW.read_bytes()).hexdigest(),
        "raw_rows_scanned": int(raw_rows),
        "near_track_rows": int(len(tr)),
        "city_year_rows": int(len(city_year)),
        "main_panel_cities": int(len(main_keys)),
        "near_track_cities": int(len(observed_keys & main_keys)),
        "main_panel_city_coverage_200km": float(len(observed_keys & main_keys) / len(main_keys)),
        "control_nonmissing_rates_among_near_rows": {
            "wind_best": float(tr.wind_best.notna().mean()),
            "pressure_best": float(tr.pres_best.notna().mean()),
            "storm_speed": float(tr.STORM_SPEED.notna().mean()),
            "storm_direction": float(tr.STORM_DIR.notna().mean()),
            "landfall": float(tr.LANDFALL.notna().mean()),
            "distance_to_land": float(tr.DIST2LAND.notna().mean()),
        },
        "city_year_control_coverage": {
            "wind_observed": float(city_year.wind_observed.mean()),
            "pressure_observed": float(city_year.pressure_observed.mean()),
        },
        "decision": "do_not_add_ERA5_single_levels_until_IBTrACS_control_expansion_is_reviewed; national_IV_gate_failed",
    }
    (OUT / "ibtracs_direct_path_controls_diagnostic.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
