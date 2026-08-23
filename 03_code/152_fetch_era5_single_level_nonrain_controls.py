#!/usr/bin/env python3
"""Acquire a bounded official ERA5 single-level monthly control block.

This is a route/coverage probe for the circulation candidate's exclusion audit.
It never stores CDS credentials in the project and never estimates an outcome.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from datetime import datetime, timezone
from pathlib import Path

from cads_api_client import ApiClient
import xarray as xr

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = PROJECT / "02_data/raw/ERA5_single_level_nonrain_controls_monthly_2008_2024"
AREA = [40.0, 100.0, 20.0, 130.0]  # north, west, south, east; bounded China/upstream domain
DATASET = "reanalysis-era5-single-levels-monthly-means"
VARIABLES = [
    "2m_temperature",
    "10m_u_component_of_wind",
    "10m_v_component_of_wind",
    "mean_sea_level_pressure",
    "2m_dewpoint_temperature",
]
DATA_VAR_MAP = {
    "2m_temperature": "t2m",
    "10m_u_component_of_wind": "u10",
    "10m_v_component_of_wind": "v10",
    "mean_sea_level_pressure": "msl",
    "2m_dewpoint_temperature": "d2m",
}


def read_credentials() -> dict[str, str]:
    cfg = {}
    for line in (Path.home() / ".cdsapirc").read_text(encoding="utf-8").splitlines():
        key, sep, value = line.partition(":")
        if sep:
            cfg[key.strip()] = value.strip()
    if not cfg.get("url") or not cfg.get("key"):
        raise RuntimeError("valid ~/.cdsapirc required; credentials are not copied into project files")
    return cfg


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def years(text: str) -> list[str]:
    out: list[int] = []
    for part in text.split(","):
        if "-" in part:
            a, b = map(int, part.split("-", 1))
            out.extend(range(a, b + 1))
        else:
            out.append(int(part))
    if not out or min(out) < 1940 or max(out) > 2026:
        raise ValueError("years must be within ERA5 coverage")
    return [str(x) for x in sorted(set(out))]


def inspect(path: Path, requested_years: list[str]) -> dict:
    ds = xr.open_dataset(path, engine="h5netcdf")
    try:
        time_name = "valid_time" if "valid_time" in ds.coords else "time"
        if time_name not in ds.coords:
            raise ValueError("no valid_time/time coordinate in downloaded file")
        missing = [v for v in VARIABLES if DATA_VAR_MAP[v] not in ds.data_vars]
        if missing:
            raise ValueError(f"missing requested variables: {missing}")
        times = ds[time_name].values
        if len(times) < 12 * len(requested_years):
            raise ValueError(f"expected at least {12 * len(requested_years)} monthly records, got {len(times)}")
        return {
            "time_coordinate": time_name,
            "records": int(len(times)),
            "variables": {v: {"data_var": DATA_VAR_MAP[v], "units": str(ds[DATA_VAR_MAP[v]].attrs.get("units")), "dims": list(ds[DATA_VAR_MAP[v]].dims)} for v in VARIABLES},
            "latitude_count": int(ds.sizes.get("latitude", 0)),
            "longitude_count": int(ds.sizes.get("longitude", 0)),
            "latitude_min": float(ds.latitude.min()),
            "latitude_max": float(ds.latitude.max()),
            "longitude_min": float(ds.longitude.min()),
            "longitude_max": float(ds.longitude.max()),
        }
    finally:
        ds.close()


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--years", required=True, help="e.g. 2008 or 2008-2009")
    args = ap.parse_args()
    requested_years = years(args.years)
    RAW.mkdir(parents=True, exist_ok=True)
    target = RAW / f"era5_single_level_nonrain_{requested_years[0]}_{requested_years[-1]}.nc"
    manifest = target.with_suffix(".manifest.json")
    if target.exists() or manifest.exists():
        raise FileExistsError(f"immutable output already exists: {target} or {manifest}")
    cfg = read_credentials()
    request = {
        "product_type": "monthly_averaged_reanalysis",
        "variable": VARIABLES,
        "year": requested_years,
        "month": [f"{m:02d}" for m in range(1, 13)],
        "time": ["00:00"],
        "area": AREA,
        "data_format": "netcdf",
        "download_format": "unarchived",
    }
    partial = target.with_suffix(".nc.partial")
    if partial.exists():
        audit = inspect(partial, requested_years)
        os.replace(partial, target)
        record = {
            "acquired_at": datetime.now(timezone.utc).isoformat(),
            "source_class": "official_open",
            "provider": "Copernicus Climate Data Store / ECMWF",
            "dataset": DATASET,
            "dataset_doi": "10.24381/cds.adbb2d47",
            "request": "resumed_from_verified_partial",
            "raw_file": target.name,
            "sha256": sha256(target),
            "validation": audit,
            "credential_note": "Credentials were read only from ~/.cdsapirc and are not retained here.",
            "admissible_role": "non_rain_weather_control_and_direct_path_diagnostic; not standalone IV",
        }
        manifest.write_text(json.dumps(record, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print(json.dumps({"status": "verified_resumed_partial", "file": str(target), "manifest": str(manifest), **audit}, ensure_ascii=False), flush=True)
        return
    client = ApiClient(url=cfg["url"], key=cfg["key"], progress=False, timeout=180, retry_after=45, sleep_max=45, maximum_tries=80)
    print(json.dumps({"status": "submitting", "dataset": DATASET, "request": request}, ensure_ascii=False), flush=True)
    client.retrieve(DATASET, target=str(partial), **request)
    audit = inspect(partial, requested_years)
    os.replace(partial, target)
    record = {
        "acquired_at": datetime.now(timezone.utc).isoformat(),
        "source_class": "official_open",
        "provider": "Copernicus Climate Data Store / ECMWF",
        "dataset": DATASET,
        "dataset_doi": "10.24381/cds.adbb2d47",
        "request": request,
        "raw_file": target.name,
        "sha256": sha256(target),
        "validation": audit,
        "credential_note": "Credentials read only from ~/.cdsapirc and not retained here.",
        "admissible_role": "non_rain_weather_control_and_direct_path_diagnostic; not standalone IV",
    }
    manifest.write_text(json.dumps(record, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"status": "verified", "file": str(target), "manifest": str(manifest), **audit}, ensure_ascii=False), flush=True)


if __name__ == "__main__":
    main()
