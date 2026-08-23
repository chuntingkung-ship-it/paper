#!/usr/bin/env python3
"""Resumably acquire ERA5-Land 00 UTC daily accumulations from official CDS.

ERA5-Land's precipitation is accumulated since 00 UTC.  Per ECMWF's
conversion table, the value labelled D+1 00 UTC is the total precipitation for
UTC day D.  This downloader retrieves one 00 UTC value per calendar date,
which is sufficient for daily totals and avoids an unnecessary 24-fold hourly
download.  It stores immutable NetCDFs, request manifests and SHA-256 hashes.
"""
from __future__ import annotations

import argparse
import calendar
import hashlib
import json
import os
from datetime import datetime, timezone
from pathlib import Path

from cads_api_client import ApiClient
import xarray as xr


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = PROJECT / "02_data/raw/ERA5_Land_CDS_省域面积加权小时降水_v1"
AREA = [54.0, 73.0, 18.0, 135.0]  # north, west, south, east; includes all 31 panel provinces
DATASET = "reanalysis-era5-land"


def parse_years(text: str) -> list[int]:
    values: set[int] = set()
    for part in text.split(","):
        if "-" in part:
            start, end = (int(x) for x in part.split("-", 1))
            values.update(range(start, end + 1))
        else:
            values.add(int(part))
    if not values or min(values) < 1950 or max(values) > 2026:
        raise ValueError("Years must be within ERA5-Land coverage 1950-2026")
    return sorted(values)


def credentials() -> dict[str, str]:
    path = Path.home() / ".cdsapirc"
    parsed = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        key, sep, value = line.partition(":")
        if sep:
            parsed[key.strip()] = value.strip()
    if not parsed.get("url") or not parsed.get("key"):
        raise ValueError("A valid ~/.cdsapirc URL and key are required; no credential is written to project files")
    return parsed


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def validate(path: Path, year: int) -> dict:
    ds = xr.open_dataset(path, engine="h5netcdf")
    try:
        if "tp" not in ds or "valid_time" not in ds.coords:
            raise ValueError("Expected tp and valid_time in CDS NetCDF")
        count = int(ds.sizes.get("valid_time", 0))
        expected = 366 if calendar.isleap(year) else 365
        if count != expected:
            raise ValueError(f"Expected {expected} daily 00 UTC records, received {count}")
        if float(ds.latitude.max()) > AREA[0] + 1e-8 or float(ds.latitude.min()) < AREA[2] - 1e-8:
            raise ValueError("Downloaded latitude range is outside contracted China extraction area")
        if float(ds.longitude.min()) < AREA[1] - 1e-8 or float(ds.longitude.max()) > AREA[3] + 1e-8:
            raise ValueError("Downloaded longitude range is outside contracted China extraction area")
        return {"records": count, "latitude_count": int(ds.sizes["latitude"]),
                "longitude_count": int(ds.sizes["longitude"]),
                "latitude_min": float(ds.latitude.min()), "latitude_max": float(ds.latitude.max()),
                "longitude_min": float(ds.longitude.min()), "longitude_max": float(ds.longitude.max()),
                "tp_units": str(ds.tp.attrs.get("units")),
                "tp_step_type": str(ds.tp.attrs.get("GRIB_stepType"))}
    finally:
        ds.close()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--years", required=True, help="e.g. 1981-2010 or 1981,1982")
    args = parser.parse_args()
    cfg = credentials()
    RAW.mkdir(parents=True, exist_ok=True)
    client = ApiClient(url=cfg["url"], key=cfg["key"], progress=False, timeout=180,
                       retry_after=45, sleep_max=45, maximum_tries=500)
    days = [f"{d:02d}" for d in range(1, 32)]
    months = [f"{m:02d}" for m in range(1, 13)]
    for year in parse_years(args.years):
        target = RAW / f"era5_land_tp_00utc_{year}.nc"
        manifest = RAW / f"era5_land_tp_00utc_{year}.manifest.json"
        if target.exists() and manifest.exists():
            print(json.dumps({"year": year, "status": "already_verified"}), flush=True)
            continue
        if target.exists() or manifest.exists():
            raise FileExistsError(f"Incomplete immutable pair for {year}; inspect before any retry")
        partial = target.with_suffix(".nc.partial")
        if partial.exists():
            raise FileExistsError(f"Existing partial request for {year}; inspect or move it before retry")
        request = {"variable": ["total_precipitation"], "year": [str(year)], "month": months,
                   "day": days, "time": ["00:00"], "area": AREA,
                   "data_format": "netcdf", "download_format": "unarchived"}
        print(json.dumps({"year": year, "status": "submitting", "dataset": DATASET,
                          "area": AREA, "records_expected": 366 if calendar.isleap(year) else 365}), flush=True)
        client.retrieve(DATASET, target=str(partial), **request)
        audit = validate(partial, year)
        os.replace(partial, target)
        manifest.write_text(json.dumps({
            "acquired_at": datetime.now(timezone.utc).isoformat(), "source_class": "official_open",
            "provider": "Copernicus Climate Data Store / ECMWF", "dataset": DATASET,
            "dataset_doi": "10.24381/cds.e2161bac", "request": request,
            "temporal_interpretation": "ERA5-Land tp is accumulated from 00 UTC; the observation labelled D+1 00 UTC is precipitation for UTC day D. The downstream constructor shifts each timestamp back one day.",
            "conversion_documentation": "https://confluence.ecmwf.int/spaces/CKB/pages/197702790/Conversion+table+for+accumulated+variables+total+precipitation+fluxes",
            "raw_file": target.name, "sha256": sha256(target), "validation": audit,
            "credential_note": "Credentials were read only from ~/.cdsapirc and are not retained here.",
        }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(json.dumps({"year": year, "status": "verified", "bytes": target.stat().st_size,
                          "sha256": sha256(target), **audit}), flush=True)


if __name__ == "__main__":
    main()
