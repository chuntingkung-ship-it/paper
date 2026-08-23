#!/usr/bin/env python3
"""Construct the contracted ERA5-Land province-year extreme-rain panel.

This program reads only verified CDS NetCDFs and immutable area weights.  It
never changes a raw file.  Each provincial daily value is a land-support
renormalised, administrative-polygon area-weighted daily total.  ERA5-Land's
00 UTC accumulation is shifted back one calendar day before historical
thresholds are formed.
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
WEIGHTS = PROJECT / "02_data/processed/ERA5_Land_省域面积权重_v1/province_era5_land_grid_geographic_area_weights.csv.gz"
WEIGHT_MANIFEST = PROJECT / "02_data/processed/ERA5_Land_省域面积权重_v1/area_weight_manifest.json"
OUT = PROJECT / "02_data/processed/ERA5_Land_省域极端降雨_1981_2024_v1"
YEARS_RAW = range(1981, 2026)  # Jan 1, 2025 supplies the final UTC day of 2024


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def coordinates_to_index(coords: np.ndarray) -> dict[float, int]:
    return {round(float(value), 6): int(i) for i, value in enumerate(coords)}


def required_raw_files() -> list[Path]:
    paths = [RAW / f"era5_land_tp_00utc_{year}.nc" for year in YEARS_RAW]
    missing = [path.name for path in paths if not path.exists()]
    missing_manifest = [path.with_suffix(".manifest.json").name for path in paths if not path.with_suffix(".manifest.json").exists()]
    if missing or missing_manifest:
        raise FileNotFoundError(json.dumps({"missing_raw": missing, "missing_manifests": missing_manifest}, ensure_ascii=False))
    return paths


def province_indexers(weights: pd.DataFrame, latitude: np.ndarray, longitude: np.ndarray):
    lat_lookup = coordinates_to_index(latitude)
    lon_lookup = coordinates_to_index(longitude)
    result = {}
    for province, group in weights.groupby("province_name", sort=True):
        lat = group.latitude.round(6).map(lat_lookup)
        lon = group.longitude.round(6).map(lon_lookup)
        if lat.isna().any() or lon.isna().any():
            raise ValueError(f"Downloaded grid does not contain all contracted weight cells for {province}")
        result[province] = (lat.to_numpy(dtype=int), lon.to_numpy(dtype=int), group.geographic_area_weight.to_numpy(dtype=float))
    return result


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError("Refusing to overwrite a constructed weather panel")
    if not WEIGHTS.exists() or not WEIGHT_MANIFEST.exists():
        raise FileNotFoundError("The audited area weights and manifest are required")
    raw_paths = required_raw_files()
    weights = pd.read_csv(WEIGHTS)
    daily_rows: list[dict] = []
    static_support: dict[str, list[float]] = {name: [] for name in sorted(weights.province_name.unique())}
    reference_grid = None
    for raw_path in raw_paths:
        ds = xr.open_dataset(raw_path, engine="h5netcdf")
        try:
            if ds.tp.attrs.get("units") != "m" or ds.tp.attrs.get("GRIB_stepType") != "accum":
                raise ValueError(f"Unexpected ERA5-Land precipitation metadata in {raw_path.name}")
            grid = (tuple(np.round(ds.latitude.values, 6)), tuple(np.round(ds.longitude.values, 6)))
            if reference_grid is None:
                reference_grid = grid
                indexers = province_indexers(weights, ds.latitude.values, ds.longitude.values)
            elif grid != reference_grid:
                raise ValueError(f"Grid changed across raw files: {raw_path.name}")
            times = pd.to_datetime(ds.valid_time.values) - pd.Timedelta(days=1)
            for time_index, date in enumerate(times):
                if date.year < 1981 or date.year > 2024:
                    continue
                values_mm = np.asarray(ds.tp.isel(valid_time=time_index).values, dtype=float) * 1000.0
                for province, (lat_i, lon_i, base_weight) in indexers.items():
                    selected = values_mm[lat_i, lon_i]
                    valid = np.isfinite(selected)
                    support = float(base_weight[valid].sum())
                    if support <= 0:
                        raise ValueError(f"No ERA5-Land support for {province} on {date.date()}")
                    daily_rows.append({"province_name": province, "date": date.date().isoformat(),
                                       "year": int(date.year), "daily_precipitation_mm": float(np.dot(selected[valid], base_weight[valid]) / support),
                                       "geographic_weight_available": support})
                    static_support[province].append(support)
        finally:
            ds.close()
    daily = pd.DataFrame(daily_rows)
    if len(daily) != 31 * ((pd.Timestamp("2024-12-31") - pd.Timestamp("1981-01-01")).days + 1):
        raise ValueError("The expected balanced 31-province daily panel was not constructed")
    if daily.duplicated(["province_name", "date"]).any() or daily.daily_precipitation_mm.isna().any():
        raise ValueError("Duplicate or missing provincial daily precipitation")
    support_audit = (daily.groupby("province_name").geographic_weight_available.agg(["min", "max", "mean"])
                     .rename(columns={"min": "minimum_geographic_weight_available", "max": "maximum_geographic_weight_available", "mean": "mean_geographic_weight_available"}).reset_index())
    if (support_audit.minimum_geographic_weight_available < 0.90).any():
        raise ValueError("At least one province retains less than 90% geographic weight in ERA5-Land; inspect land support before proceeding")

    baseline = daily.loc[daily.year.between(1981, 2010) & (daily.daily_precipitation_mm > 0)].copy()
    thresholds = (baseline.groupby("province_name").daily_precipitation_mm.quantile([0.95, 0.99]).unstack()
                  .rename(columns={0.95: "wet_day_p95_mm", 0.99: "wet_day_p99_mm"}).reset_index())
    wet_counts = baseline.groupby("province_name").size().rename("wet_days_1981_2010").reset_index()
    thresholds = thresholds.merge(wet_counts, on="province_name", validate="one_to_one")
    daily = daily.merge(thresholds, on="province_name", validate="many_to_one")
    daily["p99_exceedance"] = (daily.daily_precipitation_mm > daily.wet_day_p99_mm).astype("int8")
    daily["p95_exceedance"] = (daily.daily_precipitation_mm > daily.wet_day_p95_mm).astype("int8")
    annual = (daily.groupby(["province_name", "year"], as_index=False)
              .agg(Rain_p99_365d=("p99_exceedance", "sum"), Rain_p95_365d=("p95_exceedance", "sum"),
                   annual_precipitation_mm=("daily_precipitation_mm", "sum"),
                   mean_geographic_weight_available=("geographic_weight_available", "mean")))
    if annual.duplicated(["province_name", "year"]).any() or len(annual) != 31 * 44:
        raise ValueError("Annual province-year key is not complete and unique")
    OUT.mkdir(parents=True)
    daily.to_csv(OUT / "era5_land_province_daily_precipitation_1981_2024.csv.gz", index=False, compression="gzip")
    thresholds.to_csv(OUT / "era5_land_province_wetday_thresholds_1981_2010.csv", index=False)
    annual.to_csv(OUT / "era5_land_province_year_extreme_rain_1981_2024.csv.gz", index=False, compression="gzip")
    support_audit.to_csv(OUT / "era5_land_province_land_support_audit.csv", index=False)
    manifest = {
        "created_at": datetime.now(timezone.utc).isoformat(), "status": "constructed_from_verified_official_raw_files",
        "source_dataset": "Copernicus/ECMWF ERA5-Land reanalysis-era5-land, total_precipitation",
        "source_doi": "10.24381/cds.e2161bac", "raw_files": [path.name for path in raw_paths],
        "raw_sha256": {path.name: sha256(path) for path in raw_paths},
        "area_weight_file": str(WEIGHTS), "area_weight_sha256": sha256(WEIGHTS),
        "area_weight_manifest": str(WEIGHT_MANIFEST), "area_weight_manifest_sha256": sha256(WEIGHT_MANIFEST),
        "observation_unit": "province x UTC day, aggregated to province x calendar year",
        "daily_timing": "The NetCDF observation labelled D+1 00 UTC is assigned to UTC calendar day D, consistent with ECMWF's ERA5-Land accumulated-variable conversion table.",
        "spatial_rule": "Administrative-boundary geographic area weights are renormalised over finite ERA5-Land cells separately for every province-day; the retained geographic share is reported.",
        "threshold_rule": "Province-specific 1981-2010 wet-day (daily precipitation > 0 mm) p95 and p99; annual exposures are counts strictly above the threshold.",
        "coverage": {"daily_start": "1981-01-01", "daily_end": "2024-12-31", "provinces": 31, "annual_rows": int(len(annual))},
        "outputs": ["era5_land_province_daily_precipitation_1981_2024.csv.gz", "era5_land_province_wetday_thresholds_1981_2010.csv", "era5_land_province_year_extreme_rain_1981_2024.csv.gz", "era5_land_province_land_support_audit.csv"],
    }
    (OUT / "rain_provenance_manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
