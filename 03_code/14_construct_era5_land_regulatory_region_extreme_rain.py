#!/usr/bin/env python3
"""Construct the 36-regulatory-region ERA5-Land extreme-rain panel.

This is deliberately separate from the 31-province constructor. It consumes
only verified immutable annual NetCDFs and the 36-region polygon weights.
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
RAW = PROJECT / "02_data/raw/ERA5_Land_CDS_省域面积加权小时降水_v1"
WEIGHTS = PROJECT / "02_data/processed/ERA5_Land_监管地区面积权重_v2/regulatory_region_era5_land_grid_geographic_weights.csv.gz"
WEIGHT_MANIFEST = PROJECT / "02_data/processed/ERA5_Land_监管地区面积权重_v2/area_weight_manifest.json"
OUT = PROJECT / "02_data/processed/ERA5_Land_监管地区极端降雨_1981_2024_v2"
YEARS_RAW = range(1981, 2026)


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def lookup(coords: np.ndarray) -> dict[float, int]:
    return {round(float(x), 6): i for i, x in enumerate(coords)}


def raw_paths() -> list[Path]:
    paths = [RAW / f"era5_land_tp_00utc_{y}.nc" for y in YEARS_RAW]
    missing = [p.name for p in paths if not p.exists() or not p.with_suffix(".manifest.json").exists()]
    if missing:
        raise FileNotFoundError(json.dumps({"missing_verified_years": missing}, ensure_ascii=False))
    return paths


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError(f"Refusing to overwrite constructed weather panel: {OUT}")
    if not WEIGHTS.exists() or not WEIGHT_MANIFEST.exists():
        raise FileNotFoundError("36-region area weights and manifest are required")
    paths = raw_paths()
    weights = pd.read_csv(WEIGHTS)
    if weights.region.nunique() != 36:
        raise ValueError("weight file does not contain exactly 36 regulatory regions")
    rows: list[dict] = []
    grid = None
    for path in paths:
        ds = xr.open_dataset(path, engine="h5netcdf")
        try:
            if "tp" not in ds or "valid_time" not in ds.coords:
                raise ValueError(f"missing tp/valid_time in {path.name}")
            if ds.tp.attrs.get("units") != "m" or ds.tp.attrs.get("GRIB_stepType") != "accum":
                raise ValueError(f"unexpected precipitation metadata in {path.name}")
            current_grid = (tuple(np.round(ds.latitude.values, 6)), tuple(np.round(ds.longitude.values, 6)))
            if grid is None:
                grid = current_grid
                lat_lookup, lon_lookup = lookup(ds.latitude.values), lookup(ds.longitude.values)
                indexers = {}
                for region, group in weights.groupby("region", sort=True):
                    li = group.latitude.round(6).map(lat_lookup)
                    lj = group.longitude.round(6).map(lon_lookup)
                    if li.isna().any() or lj.isna().any():
                        raise ValueError(f"downloaded grid lacks weight cells for {region}")
                    indexers[region] = (li.to_numpy(dtype=int), lj.to_numpy(dtype=int), group.geographic_area_weight.to_numpy(dtype=float))
            elif current_grid != grid:
                raise ValueError(f"grid changed in {path.name}")
            times_all = pd.to_datetime(ds.valid_time.values) - pd.Timedelta(days=1)
            keep = np.array([(1981 <= date.year <= 2024) for date in times_all], dtype=bool)
            times = times_all[keep]
            # Load one annual cube once. Repeated per-day h5netcdf reads are
            # correct but extremely slow because every lazy slice re-enters
            # the compressed HDF5 dataset. Annual loading remains bounded at
            # roughly 0.35 GB and permits vectorized region aggregation.
            mm_all = np.asarray(ds.tp.values[keep], dtype=np.float32) * np.float32(1000.0)
            for region, (li, lj, base_weight) in indexers.items():
                selected = mm_all[:, li, lj]
                valid = np.isfinite(selected)
                w = base_weight.astype(np.float32, copy=False)
                support = valid.astype(np.float32) @ w
                if np.any(support <= 0):
                    bad = times[np.flatnonzero(support <= 0)[0]]
                    raise ValueError(f"no weather support for {region} on {bad.date()}")
                weighted_sum = np.where(valid, selected, 0.0) @ w
                precipitation = weighted_sum / support
                rows.extend({"region": region, "date": date.date().isoformat(), "year": int(date.year), "daily_precipitation_mm": float(value), "geographic_weight_available": float(available)} for date, value, available in zip(times, precipitation, support))
            print(json.dumps({"raw_file": path.name, "dates_used": int(len(times)), "cumulative_rows": int(len(rows))}, ensure_ascii=False), flush=True)
        finally:
            ds.close()
    daily = pd.DataFrame(rows)
    expected_daily = 36 * ((pd.Timestamp("2024-12-31") - pd.Timestamp("1981-01-01")).days + 1)
    if len(daily) != expected_daily or daily.duplicated(["region", "date"]).any() or daily.daily_precipitation_mm.isna().any():
        raise ValueError({"rows": len(daily), "expected": expected_daily, "duplicates": int(daily.duplicated(["region", "date"]).sum())})
    support = daily.groupby("region").geographic_weight_available.agg(minimum="min", maximum="max", mean="mean").reset_index()
    support["temporal_range"] = support.maximum - support.minimum
    # ERA5-Land deliberately has no ocean values. Coastal administrative
    # polygons (notably Shanghai and the plan-listed cities) therefore retain
    # less than 90% of polygon-area weight, but the retained footprint is
    # constant across every date. Treat this as a documented land-support
    # definition, not time-varying missing data, and renormalize over land.
    if (support.minimum < 0.75).any():
        raise ValueError("a region retains less than 75% land support; boundary/grid construction requires review")
    if (support.temporal_range.abs() > 5e-5).any():
        failing = support.loc[support.temporal_range.abs() > 5e-5].sort_values("temporal_range", ascending=False)
        raise ValueError("ERA5-Land support varies over time; inspect before treating it as a static land mask: " + failing.to_json(orient="records", force_ascii=False))
    baseline = daily.loc[daily.year.between(1981, 2010) & (daily.daily_precipitation_mm > 0)].copy()
    thresholds = baseline.groupby("region").daily_precipitation_mm.quantile([0.95, 0.99]).unstack().rename(columns={0.95: "wet_day_p95_mm", 0.99: "wet_day_p99_mm"}).reset_index()
    thresholds = thresholds.merge(baseline.groupby("region").size().rename("wet_days_1981_2010").reset_index(), on="region", validate="one_to_one")
    daily = daily.merge(thresholds, on="region", validate="many_to_one")
    daily["p99_exceedance"] = (daily.daily_precipitation_mm > daily.wet_day_p99_mm).astype("int8")
    daily["p95_exceedance"] = (daily.daily_precipitation_mm > daily.wet_day_p95_mm).astype("int8")
    annual = daily.groupby(["region", "year"], as_index=False).agg(Rain_p99_365d=("p99_exceedance", "sum"), Rain_p95_365d=("p95_exceedance", "sum"), annual_precipitation_mm=("daily_precipitation_mm", "sum"), mean_geographic_weight_available=("geographic_weight_available", "mean"))
    if len(annual) != 36 * 44 or annual.duplicated(["region", "year"]).any():
        raise ValueError("annual 36-region panel is not complete and unique")
    OUT.mkdir(parents=True)
    daily.to_csv(OUT / "era5_land_regulatory_region_daily_precipitation_1981_2024.csv.gz", index=False, compression="gzip")
    thresholds.to_csv(OUT / "era5_land_regulatory_region_wetday_thresholds_1981_2010.csv", index=False)
    annual.to_csv(OUT / "era5_land_regulatory_region_year_extreme_rain_1981_2024.csv.gz", index=False, compression="gzip")
    support.to_csv(OUT / "era5_land_regulatory_region_land_support_audit.csv", index=False)
    (OUT / "rain_provenance_manifest.json").write_text(json.dumps({
        "created_at": datetime.now(timezone.utc).isoformat(), "status": "constructed_from_verified_official_raw_files",
        "source_dataset": "Copernicus/ECMWF ERA5-Land reanalysis-era5-land total_precipitation", "source_doi": "10.24381/cds.e2161bac",
        "raw_files": [p.name for p in paths], "raw_sha256": {p.name: sha256(p) for p in paths},
        "area_weight_file": str(WEIGHTS), "area_weight_sha256": sha256(WEIGHTS), "area_weight_manifest": str(WEIGHT_MANIFEST),
        "observation_unit": "regulatory region × UTC day aggregated to regulatory region × calendar year", "regions": 36,
        "daily_timing": "The observation labelled D+1 00 UTC is assigned to UTC calendar day D per ECMWF accumulated-precipitation conversion.",
        "spatial_support_rule": "polygon-area weights are renormalized over ERA5-Land finite land cells; all regions retain at least 75% polygon weight and each region's maximum-minus-minimum support is no more than 5e-5; the realized range is retained in the support audit",
        "threshold_rule": "region-specific 1981-2010 wet-day (>0 mm) p95/p99; annual exposure counts strictly above threshold",
        "coverage": {"daily_start": "1981-01-01", "daily_end": "2024-12-31", "annual_rows": int(len(annual))},
        "outputs": ["era5_land_regulatory_region_daily_precipitation_1981_2024.csv.gz", "era5_land_regulatory_region_wetday_thresholds_1981_2010.csv", "era5_land_regulatory_region_year_extreme_rain_1981_2024.csv.gz", "era5_land_regulatory_region_land_support_audit.csv"],
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(OUT), "daily_rows": len(daily), "annual_rows": len(annual), "regions": int(annual.region.nunique())}, ensure_ascii=False))


if __name__ == "__main__":
    main()
