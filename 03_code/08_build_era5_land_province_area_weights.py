#!/usr/bin/env python3
"""Build province-by-ERA5-Land-grid area weights from immutable GeoJSON.

Weights begin as geographic polygon-intersection weights.  When hourly
ERA5-Land files are aggregated, cells with no ERA5-Land value (normally sea)
are explicitly removed and the remaining weights are renormalised.  This
separates administrative geometry from the dataset's actual land support.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

import numpy as np
import pandas as pd
from shapely import make_valid
from shapely.geometry import box, shape


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RAW = PROJECT / "02_data/raw/Aliyun_DataV_中国省级行政边界_20260817"
OUT = PROJECT / "02_data/processed/ERA5_Land_省域面积权重_v1"
INSURANCE = PROJECT.parent / "02_data/raw/f25.省级保险收入和支出/省级保险收入和支出.dta"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def candidates(centres: np.ndarray, low: float, high: float) -> np.ndarray:
    return np.flatnonzero((centres + 0.05 > low) & (centres - 0.05 < high))


def main() -> None:
    source = RAW / "100000_full.json"
    source_manifest = RAW / "acquisition_manifest.json"
    if not source.exists() or not source_manifest.exists():
        raise FileNotFoundError("The immutable provincial-boundary raw source and manifest are required")
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError("Refusing to overwrite existing processed area weights")
    insurance_provinces = set(pd.read_stata(INSURANCE, convert_categoricals=False)["省份"].dropna().unique())
    payload = json.loads(source.read_text(encoding="utf-8"))
    provinces = []
    for feature in payload["features"]:
        props = feature.get("properties", {})
        if props.get("level") != "province" or props.get("name") not in insurance_provinces:
            continue
        geometry = shape(feature["geometry"])
        provinces.append((str(props["name"]), int(props["adcode"]), make_valid(geometry) if not geometry.is_valid else geometry))
    if {name for name, _, _ in provinces} != insurance_provinces or len(provinces) != 31:
        raise ValueError("Boundary and insurance province names must have an exact 31-province match")

    # Native ERA5-Land coordinate centres.  This is intentionally generated
    # from the official 0.1-degree grid schema, then verified against each
    # downloaded NetCDF before aggregation.
    latitudes = np.round(np.arange(18.0, 54.0 + 0.00001, 0.1), 10)
    longitudes = np.round(np.arange(73.0, 135.0 + 0.00001, 0.1), 10)
    rows = []
    for name, adcode, geometry in provinces:
        minx, miny, maxx, maxy = geometry.bounds
        local = []
        for i in candidates(latitudes, miny, maxy):
            for j in candidates(longitudes, minx, maxx):
                overlap = geometry.intersection(box(longitudes[j] - 0.05, latitudes[i] - 0.05,
                                                     longitudes[j] + 0.05, latitudes[i] + 0.05))
                if overlap.is_empty or overlap.area <= 0:
                    continue
                weight = overlap.area * np.cos(np.deg2rad(overlap.centroid.y))
                if weight > 0:
                    local.append((i, j, float(weight)))
        total = sum(item[2] for item in local)
        if total <= 0:
            raise ValueError(f"No intersecting ERA5-Land cells for {name}")
        rows.extend({"province_name": name, "province_adcode": adcode,
                     "latitude_index": i, "longitude_index": j,
                     "latitude": float(latitudes[i]), "longitude": float(longitudes[j]),
                     "geographic_area_weight": weight / total}
                    for i, j, weight in local)
    weights = pd.DataFrame(rows)
    checks = weights.groupby("province_name").geographic_area_weight.sum()
    if not np.allclose(checks.to_numpy(), 1.0, atol=1e-10):
        raise ValueError("Province area weights do not sum to one")
    OUT.mkdir(parents=True)
    weights.to_csv(OUT / "province_era5_land_grid_geographic_area_weights.csv.gz", index=False, compression="gzip")
    pd.DataFrame({"province_name": checks.index, "geographic_weight_sum": checks.to_numpy(),
                  "intersecting_grid_cells": weights.groupby("province_name").size().reindex(checks.index).to_numpy()}).to_csv(
        OUT / "province_area_weight_audit.csv", index=False)
    (OUT / "area_weight_manifest.json").write_text(json.dumps({
        "created_at": datetime.now(timezone.utc).isoformat(),
        "source_geojson": str(source), "source_geojson_sha256": sha256(source),
        "source_manifest": str(source_manifest), "source_manifest_sha256": sha256(source_manifest),
        "grid": "ERA5-Land 0.1-degree latitude-longitude cells, 18-54N and 73-135E",
        "geographic_weight_rule": "province-polygon/grid-cell intersection area multiplied by cos(intersection-centroid latitude), normalized within province",
        "land_support_rule": "During precipitation aggregation, missing ERA5-Land cells are excluded and retained weights are renormalized; daily retained-weight coverage is reported.",
        "provinces": 31, "grid_intersections": int(len(weights)),
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
