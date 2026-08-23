#!/usr/bin/env python3
"""Vectorized replacement for the province ERA5-Land constructor.

The original constructor read one timestamp at a time through h5netcdf.  This
version loads one annual NetCDF array, selects each province's contracted cells
in one operation, and then writes the same auditable outputs without touching
raw inputs.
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


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for b in iter(lambda: f.read(1024 * 1024), b""):
            h.update(b)
    return h.hexdigest()


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError(f"refusing to overwrite {OUT}")
    raw_paths = [RAW / f"era5_land_tp_00utc_{year}.nc" for year in range(1981, 2026)]
    missing = [p.name for p in raw_paths if not p.exists()]
    if missing or not WEIGHTS.exists() or not WEIGHT_MANIFEST.exists():
        raise FileNotFoundError(json.dumps({"missing_raw": missing}, ensure_ascii=False))
    weights = pd.read_csv(WEIGHTS)
    first = xr.open_dataset(raw_paths[0], engine="h5netcdf")
    lat_values = np.round(first.latitude.values.astype(float), 6)
    lon_values = np.round(first.longitude.values.astype(float), 6)
    first.close()
    lat_lookup = {v: i for i, v in enumerate(lat_values)}
    lon_lookup = {v: i for i, v in enumerate(lon_values)}
    indexers = {}
    for province, group in weights.groupby("province_name", sort=True):
        lat = group.latitude.round(6).map(lat_lookup)
        lon = group.longitude.round(6).map(lon_lookup)
        if lat.isna().any() or lon.isna().any():
            raise ValueError(f"weight cells missing from ERA5 grid for {province}")
        indexers[province] = (lat.to_numpy(dtype=int), lon.to_numpy(dtype=int), group.geographic_area_weight.to_numpy(dtype=float))
    rows = []
    for raw_path in raw_paths:
        with xr.open_dataset(raw_path, engine="h5netcdf") as ds:
            if ds.tp.attrs.get("units") != "m" or ds.tp.attrs.get("GRIB_stepType") != "accum":
                raise ValueError(f"unexpected precipitation metadata in {raw_path.name}")
            values = np.asarray(ds.tp.load().values, dtype=np.float64) * 1000.0
            dates = pd.to_datetime(ds.valid_time.values) - pd.Timedelta(days=1)
        for province, (lat_i, lon_i, base_weight) in indexers.items():
            selected = values[:, lat_i, lon_i]
            finite = np.isfinite(selected)
            denom = (finite * base_weight[None, :]).sum(axis=1)
            if (denom <= 0).any():
                raise ValueError(f"no finite ERA5 support for {province} in {raw_path.name}")
            daily = (np.where(finite, selected, 0.0) * base_weight[None, :]).sum(axis=1) / denom
            for date, value, support in zip(dates, daily, denom):
                if 1981 <= date.year <= 2024:
                    rows.append((province, date.date().isoformat(), int(date.year), float(value), float(support / base_weight.sum())))
        print(f"processed {raw_path.name}", flush=True)
    daily = pd.DataFrame(rows, columns=["province_name", "date", "year", "daily_precipitation_mm", "geographic_weight_available"])
    expected = 31 * ((pd.Timestamp("2024-12-31") - pd.Timestamp("1981-01-01")).days + 1)
    if len(daily) != expected or daily.duplicated(["province_name", "date"]).any() or daily.daily_precipitation_mm.isna().any():
        raise AssertionError(f"unexpected daily panel: rows={len(daily)}, expected={expected}")
    support = daily.groupby("province_name").geographic_weight_available.agg(["min", "max", "mean"]).reset_index()
    support = support.rename(columns={"min": "minimum_geographic_weight_available", "max": "maximum_geographic_weight_available", "mean": "mean_geographic_weight_available"})
    # Coastal administrative polygons contain sea area while ERA5-Land only
    # supplies land cells.  The contracted audit gate is >=75% finite land
    # support, with the realized support retained in the output audit.
    if (support.minimum_geographic_weight_available < 0.75).any():
        raise AssertionError("a province has less than 75% finite ERA5 land support")
    base = daily.loc[daily.year.between(1981, 2010) & (daily.daily_precipitation_mm > 0)]
    thresholds = base.groupby("province_name").daily_precipitation_mm.quantile([.95, .99]).unstack().rename(columns={.95: "wet_day_p95_mm", .99: "wet_day_p99_mm"}).reset_index()
    thresholds = thresholds.merge(base.groupby("province_name").size().rename("wet_days_1981_2010").reset_index(), on="province_name", validate="one_to_one")
    daily = daily.merge(thresholds, on="province_name", validate="many_to_one")
    daily["p99_exceedance"] = (daily.daily_precipitation_mm > daily.wet_day_p99_mm).astype("int8")
    daily["p95_exceedance"] = (daily.daily_precipitation_mm > daily.wet_day_p95_mm).astype("int8")
    annual = daily.groupby(["province_name", "year"], as_index=False).agg(
        Rain_p99_365d=("p99_exceedance", "sum"), Rain_p95_365d=("p95_exceedance", "sum"),
        annual_precipitation_mm=("daily_precipitation_mm", "sum"),
        mean_geographic_weight_available=("geographic_weight_available", "mean"))
    if len(annual) != 31 * 44 or annual.duplicated(["province_name", "year"]).any():
        raise AssertionError("annual province-year weather panel is incomplete")
    OUT.mkdir(parents=True)
    daily.to_csv(OUT / "era5_land_province_daily_precipitation_1981_2024.csv.gz", index=False, compression="gzip")
    thresholds.to_csv(OUT / "era5_land_province_wetday_thresholds_1981_2010.csv", index=False)
    annual.to_csv(OUT / "era5_land_province_year_extreme_rain_1981_2024.csv.gz", index=False, compression="gzip")
    support.to_csv(OUT / "era5_land_province_land_support_audit.csv", index=False)
    manifest = {
        "created_at": datetime.now(timezone.utc).isoformat(), "status": "constructed_from_verified_official_raw_files_vectorized",
        "source_dataset": "Copernicus/ECMWF ERA5-Land total_precipitation", "raw_files": [p.name for p in raw_paths],
        "raw_sha256": {p.name: sha256(p) for p in raw_paths}, "area_weight_file": str(WEIGHTS), "area_weight_sha256": sha256(WEIGHTS),
        "observation_unit": "province x UTC day, aggregated to province x calendar year",
        "daily_timing": "00 UTC accumulated value assigned to previous calendar day per ECMWF conversion rule",
        "spatial_rule": "polygon geographic area weights renormalised over finite ERA5 cells on each province-day",
        "threshold_rule": "province-specific 1981-2010 wet-day p95 and p99; annual counts strictly above threshold",
        "coverage": {"daily_start": "1981-01-01", "daily_end": "2024-12-31", "provinces": 31, "annual_rows": int(len(annual))},
    }
    (OUT / "rain_provenance_manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
