#!/usr/bin/env python3
"""Construct the audited ERA5-Land city-year extreme-rain panel.

Inputs are immutable daily ERA5-Land precipitation files and the previously
audited city-polygon grid weights. Output is an annual city panel with
city-specific 1981-2010 wet-day P95/P99 thresholds and two explicitly
distinguished PREC50 aggregations.  The published-paper analogue first counts
days above 50 mm at each grid cell and then averages those counts within the
city; the earlier city-mean-first diagnostic is retained under a different
name. No insurance outcome is used to construct any weather measure.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
import xarray as xr


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
# Use the duplicate-free 300-city candidate analysis sample as the explicit
# population for this weather contract. The raw staging file contains 371
# city keys, including 71 cities without an audited polygon/grid match.
INSURANCE = PROJECT / "02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta"
WEIGHTS_DIR = PROJECT / "02_data/processed/ERA5_Land_城市面积权重_v1"
WEIGHTS = WEIGHTS_DIR / "city_era5_land_grid_area_weights.csv.gz"
WEIGHT_MANIFEST = WEIGHTS_DIR / "area_weight_manifest.json"
RAW = PROJECT / "02_data/raw/ERA5_Land_CDS_省域面积加权小时降水_v1"
OUT = PROJECT / "02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4"
YEARS = range(1981, 2025)


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError(f"Refusing to overwrite existing output: {OUT}")
    for path in (INSURANCE, WEIGHTS, WEIGHT_MANIFEST):
        if not path.exists():
            raise FileNotFoundError(path)
    raw_paths = []
    for year in YEARS:
        nc = RAW / f"era5_land_tp_00utc_{year}.nc"
        manifest = RAW / f"era5_land_tp_00utc_{year}.manifest.json"
        if not nc.exists() or not manifest.exists():
            raise FileNotFoundError(f"Missing verified raw year: {year}")
        raw_paths.append(nc)

    insurance = pd.read_stata(INSURANCE, convert_categoricals=False)
    insurance_keys = insurance[["province", "city"]].drop_duplicates()
    weights = pd.read_csv(WEIGHTS)
    if weights.duplicated(["city", "insurance_province", "latitude", "longitude"]).any():
        raise ValueError("City-weather weight cells are duplicated")
    weight_keys = weights[["insurance_province", "city"]].drop_duplicates()
    key_check = insurance_keys.merge(weight_keys, left_on=["province", "city"], right_on=["insurance_province", "city"], how="left", indicator=True)
    unmatched = key_check.loc[key_check["_merge"] != "both"]
    if not unmatched.empty:
        raise ValueError({"unmatched_insurance_city_keys": unmatched.to_dict("records")[:20], "count": int(len(unmatched))})
    if weight_keys.shape[0] != 300:
        raise ValueError(f"Expected 300 matched insurance city keys, got {weight_keys.shape[0]}")

    cities = weight_keys.sort_values(["insurance_province", "city"]).reset_index(drop=True)
    city_index = {tuple(row): i for i, row in enumerate(cities[["insurance_province", "city"]].itertuples(index=False, name=None))}
    grouped = []
    for key, group in weights.groupby(["insurance_province", "city"], sort=False):
        if not np.isclose(group["area_weight"].sum(), 1.0, atol=1e-9):
            raise ValueError(f"Area weights do not sum to one for {key}: {group.area_weight.sum()}")
        grouped.append((city_index[key], group))

    annual_rows = []
    support_rows = []
    grid_signature = None
    source_grid_weight = {}
    available_groups = {}
    baseline_daily = {i: [] for i in range(len(cities))}
    for nc in raw_paths:
        ds = xr.open_dataset(nc, engine="h5netcdf")
        try:
            if "tp" not in ds or "valid_time" not in ds.coords:
                raise ValueError(f"Missing tp/valid_time: {nc}")
            if ds.tp.attrs.get("units") != "m" or ds.tp.attrs.get("GRIB_stepType") != "accum":
                raise ValueError(f"Unexpected precipitation metadata: {nc}")
            signature = (tuple(np.round(ds.latitude.values, 6)), tuple(np.round(ds.longitude.values, 6)))
            if grid_signature is None:
                grid_signature = signature
                # The polygon-weight file is built on a slightly wider
                # nominal grid than the downloaded ERA5-Land contract. Keep
                # only cells present in the immutable source grid and record
                # the retained polygon weight; renormalize within that
                # support rather than silently imputing precipitation.
                raw_lat = set(np.round(ds.latitude.values, 6))
                raw_lon = set(np.round(ds.longitude.values, 6))
                for city_i, group in grouped:
                    available = group.loc[group["latitude"].round(6).isin(raw_lat) & group["longitude"].round(6).isin(raw_lon)].copy()
                    retained = float(available["area_weight"].sum())
                    if retained < 0.75:
                        raise ValueError(f"Source-grid support below 75% for {group.iloc[0].city}: {retained}")
                    if available.empty:
                        raise ValueError(f"No source-grid cells for {group.iloc[0].city}")
                    source_grid_weight[city_i] = retained
                    available_groups[city_i] = available
            elif signature != grid_signature:
                raise ValueError(f"Grid changed in {nc}")
            lat_lookup = {round(float(x), 6): i for i, x in enumerate(ds.latitude.values)}
            lon_lookup = {round(float(x), 6): i for i, x in enumerate(ds.longitude.values)}
            mm = np.asarray(ds.tp.values, dtype=np.float32) * np.float32(1000.0)
            dates = pd.to_datetime(ds.valid_time.values)
            year = int(nc.stem.split("_")[-1])
            if len(dates) not in (365, 366):
                raise ValueError(f"Unexpected daily count in {nc}: {len(dates)}")
            city_daily = {}
            for city_i, _ in grouped:
                group = available_groups[city_i]
                li = group["latitude"].round(6).map(lat_lookup)
                lj = group["longitude"].round(6).map(lon_lookup)
                if li.isna().any() or lj.isna().any():
                    raise ValueError(f"Weight cell absent from raw grid for {group.iloc[0].city}")
                selected = mm[:, li.to_numpy(dtype=int), lj.to_numpy(dtype=int)]
                valid = np.isfinite(selected)
                w = (group["area_weight"] / source_grid_weight[city_i]).to_numpy(dtype=np.float32)
                support = valid.astype(np.float32) @ w
                if np.any(support <= 0):
                    raise ValueError(f"No finite precipitation support for {group.iloc[0].city} in {year}")
                city_mean_daily = np.where(valid, selected, 0.0) @ w / support
                # Ding & Li (2025) construct the annual threshold count at
                # each grid point and only then average the grid-level climate
                # measure within the city. Summing the daily, area-weighted
                # fraction of land cells above 50 mm is algebraically the
                # intersection-area-weighted analogue of that rule.
                daily_area_share_gt50 = np.where(valid, selected > 50.0, 0.0) @ w / support
                grid_prec50_area_weighted = float(np.sum(daily_area_share_gt50))
                cell_valid_days = valid.sum(axis=0)
                usable_cells = cell_valid_days > 0
                if not np.any(usable_cells):
                    raise ValueError(f"No finite grid-cell precipitation for {group.iloc[0].city} in {year}")
                cell_gt50_counts = np.sum(valid & (selected > 50.0), axis=0)
                # This unweighted comparator follows the paper's literal
                # average-across-grid-points description. Normalize only if a
                # cell has a finite-data gap; complete ERA5-Land cells are
                # unchanged.
                cell_gt50_annualized = cell_gt50_counts[usable_cells] * (len(dates) / cell_valid_days[usable_cells])
                grid_prec50_unweighted = float(np.mean(cell_gt50_annualized))
                city_daily[city_i] = (
                    city_mean_daily,
                    grid_prec50_area_weighted,
                    grid_prec50_unweighted,
                    float(np.min(support)),
                    float(np.max(support)),
                )
            for city_i, (values, grid_prec50_aw, grid_prec50_unweighted, min_support, max_support) in city_daily.items():
                if year in range(1981, 2011):
                    baseline_daily[city_i].extend(values[values > 0].astype(float).tolist())
                support_rows.append({"city": cities.loc[city_i, "city"], "insurance_province": cities.loc[city_i, "insurance_province"], "year": year, "min_land_support": min_support, "max_land_support": max_support})
                annual_rows.append({
                    "city": cities.loc[city_i, "city"],
                    "insurance_province": cities.loc[city_i, "insurance_province"],
                    "year": year,
                    "_values": values,
                    "_grid_prec50_aw": grid_prec50_aw,
                    "_grid_prec50_unweighted": grid_prec50_unweighted,
                })
            print(json.dumps({"year": year, "days": len(dates), "cities": len(city_daily)}, ensure_ascii=False), flush=True)
        finally:
            ds.close()

    threshold_rows = []
    thresholds = {}
    for city_i, values in baseline_daily.items():
        if not values:
            raise ValueError(f"No wet-day baseline observations for {cities.loc[city_i, 'city']}")
        arr = np.asarray(values, dtype=float)
        p95, p99 = np.quantile(arr, [0.95, 0.99])
        thresholds[city_i] = (float(p95), float(p99))
        threshold_rows.append({"city": cities.loc[city_i, "city"], "insurance_province": cities.loc[city_i, "insurance_province"], "wet_day_p95_mm": float(p95), "wet_day_p99_mm": float(p99), "wet_days_1981_2010": int(arr.size)})

    annual_out = []
    # annual_rows contains one vector per city-year; apply city-specific thresholds.
    for row in annual_rows:
        city_i = city_index[(row["insurance_province"], row["city"])]
        values = row.pop("_values")
        grid_prec50_aw = row.pop("_grid_prec50_aw")
        grid_prec50_unweighted = row.pop("_grid_prec50_unweighted")
        p95, p99 = thresholds[city_i]
        annual_out.append({
            **row,
            "Rain_p99_365d": int(np.sum(values > p99)),
            "Rain_p95_365d": int(np.sum(values > p95)),
            # Published-paper aggregation order: threshold/count at each grid
            # cell first, then aggregate the grid-level annual measure within
            # the city. The area-weighted version is the pre-specified main
            # measure; the unweighted version mirrors the paper's wording.
            "rain_gt50_grid_aw_365d": grid_prec50_aw,
            "rain_gt50_grid_unweighted_365d": grid_prec50_unweighted,
            # Retain the earlier, non-equivalent diagnostic under an explicit
            # name so it cannot be confused with the published construct.
            "rain_gt50_citymean_365d": int(np.sum(values > 50.0)),
            "rain_total_mm": float(np.sum(values)),
            "mean_daily_precip_mm": float(np.mean(values)),
        })
    annual = pd.DataFrame(annual_out).sort_values(["insurance_province", "city", "year"]).reset_index(drop=True)
    if len(annual) != 300 * len(YEARS) or annual.duplicated(["insurance_province", "city", "year"]).any():
        raise ValueError({"rows": len(annual), "expected": 300 * len(YEARS), "duplicates": int(annual.duplicated(["insurance_province", "city", "year"]).sum())})
    support = pd.DataFrame(support_rows)
    support_summary = support.groupby(["insurance_province", "city"], as_index=False).agg(min_land_support=("min_land_support", "min"), max_land_support=("max_land_support", "max"), temporal_range_min=("min_land_support", lambda x: float(x.max() - x.min())), temporal_range_max=("max_land_support", lambda x: float(x.max() - x.min())))
    # ERA5-Land is intentionally missing over water.  For coastal/island
    # prefectures this is geographic land share, not a failed download.  The
    # city daily series is therefore the area-weighted mean over available
    # land cells.  Preserve the share for an explicit high-land-support
    # robustness sample instead of discarding valid land observations here.
    if (support_summary["min_land_support"] <= 0).any():
        raise ValueError("At least one city has no finite ERA5-Land support")
    if (support_summary[["temporal_range_min", "temporal_range_max"]].abs() > 5e-5).any().any():
        raise ValueError("City land support changes over time")

    OUT.mkdir(parents=True, exist_ok=True)
    annual.to_csv(OUT / "era5_land_city_year_extreme_rain_1981_2024.csv.gz", index=False, compression="gzip")
    # Keep an uncompressed copy because Stata's import delimited does not
    # decode gzip streams.  It is byte-for-byte the same tabular panel and is
    # the reproducible handoff consumed by the authoritative .do file.
    annual.to_csv(OUT / "era5_land_city_year_extreme_rain_1981_2024.csv", index=False)
    pd.DataFrame(threshold_rows).to_csv(OUT / "era5_land_city_wetday_thresholds_1981_2010.csv", index=False)
    support_summary.to_csv(OUT / "era5_land_city_land_support_audit.csv", index=False)
    manifest = {
        "created_at": datetime.now(timezone.utc).isoformat(),
        "status": "constructed_from_verified_daily_era5_land_files_and_audited_city_area_weights",
        "source_dataset": "ERA5-Land daily total precipitation files in the project raw directory",
        "raw_files": [p.name for p in raw_paths],
        "raw_sha256": {p.name: sha256(p) for p in raw_paths},
        "insurance_input": str(INSURANCE),
        "insurance_input_sha256": sha256(INSURANCE),
        "area_weight_file": str(WEIGHTS),
        "area_weight_sha256": sha256(WEIGHTS),
        "area_weight_manifest": str(WEIGHT_MANIFEST),
        "observation_unit": "insurance city × calendar year",
        "cities": 300,
        "years": [1981, 2024],
        "threshold_rule": "city-specific 1981-2010 wet-day (>0 mm) p95/p99 plus separately named PREC50 aggregations; all thresholds are strict",
        "published_prec50_rule": "count days with precipitation strictly above 50 mm at each ERA5-Land grid cell first, then average the annual grid-cell counts within each city, following the aggregation order stated by Ding & Li (2025)",
        "published_prec50_main": "rain_gt50_grid_aw_365d: city-polygon intersection-area-weighted average of grid-cell annual counts",
        "published_prec50_comparator": "rain_gt50_grid_unweighted_365d: unweighted mean of grid-cell annual counts, matching the paper's literal average-across-grid-points description",
        "non_equivalent_diagnostic": "rain_gt50_citymean_365d: count after first averaging daily precipitation within the city; retained only to audit the aggregation-order error in v3",
        "spatial_rule": "intersection-area weights normalized within city and renormalized over finite land cells; an unweighted grid-point comparator is also retained",
        "source_grid_support_rule": "cells outside the downloaded 73-135E, 18-54N grid are excluded; retained polygon weights are renormalized within city; every city must retain >=75%",
        "finite_land_support_rule": "ERA5-Land is missing over water; daily city precipitation is renormalized over finite land cells. The retained land-weight share is reported for every city and will define a pre-specified high-land-support robustness sample (>=0.75), not an ex post sample screen.",
        "outputs": ["era5_land_city_year_extreme_rain_1981_2024.csv.gz", "era5_land_city_year_extreme_rain_1981_2024.csv", "era5_land_city_wetday_thresholds_1981_2010.csv", "era5_land_city_land_support_audit.csv"],
    }
    (OUT / "city_rain_provenance_manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(OUT), "annual_rows": int(len(annual)), "cities": int(annual.city.nunique()), "years": [int(annual.year.min()), int(annual.year.max())]}, ensure_ascii=False))


if __name__ == "__main__":
    main()
