#!/usr/bin/env python3
"""Construct city-polygon ERA5-Land 0.1-degree grid-cell area weights.

The city polygons are immutable public raw files.  This script creates only
processed weights and a coverage audit; it does not retrieve precipitation.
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
from shapely.ops import unary_union


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
INSURANCE = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"
RAW = PROJECT / "02_data/raw/Aliyun_DataV_中国地级市边界_20260817"
OUT = PROJECT / "02_data/processed/ERA5_Land_城市面积权重_v1"
MUNICIPALITIES = {110000: "北京市", 120000: "天津市", 310000: "上海市", 500000: "重庆市"}


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def city_polygons():
    records = []
    for file in sorted(RAW.glob("*_full.json")):
        province = int(file.stem.split("_")[0])
        payload = json.loads(file.read_text(encoding="utf-8"))
        features = payload["features"]
        repaired = []
        for item in features:
            geometry = shape(item["geometry"])
            repaired.append(make_valid(geometry) if not geometry.is_valid else geometry)
        if province in MUNICIPALITIES:
            geom = unary_union(repaired)
            records.append({"city": MUNICIPALITIES[province], "province_adcode": province, "geometry": geom, "source_feature_count": len(features), "aggregation": "municipality_union_of_districts"})
        else:
            for item, geometry in zip(features, repaired):
                properties = item["properties"]
                if properties.get("level") != "city":
                    continue
                records.append({"city": str(properties["name"]), "province_adcode": province, "geometry": geometry, "source_feature_count": 1, "aggregation": "source_city_feature_make_valid" if not shape(item["geometry"]).is_valid else "source_city_feature"})
    return records


def candidate_indices(centres: np.ndarray, low: float, high: float) -> np.ndarray:
    # A cell centred at c spans c±0.05°.  Include only cells with positive-area
    # possible intersection with the polygon's bounding rectangle.
    return np.flatnonzero((centres + 0.05 > low) & (centres - 0.05 < high))


def main():
    if not (RAW / "acquisition_manifest.json").exists():
        raise FileNotFoundError("Boundary acquisition manifest is required")
    cities = pd.read_stata(INSURANCE, convert_categoricals=False)[["province", "city"]].drop_duplicates()
    polygons = city_polygons()
    lookup = {item["city"]: item for item in polygons}
    match_rows = []
    for record in cities.itertuples(index=False):
        item = lookup.get(record.city)
        match_rows.append({"insurance_province": record.province, "city": record.city, "boundary_found": item is not None, "boundary_province_adcode": item["province_adcode"] if item else None, "boundary_aggregation": item["aggregation"] if item else None})
    match = pd.DataFrame(match_rows)
    if match.duplicated(["insurance_province", "city"]).any():
        raise ValueError("Insurance city lookup must be unique")

    latitudes = np.round(np.linspace(-90.0, 90.0, 1801), 10)
    longitudes = np.round(-179.9 + np.arange(3600) * 0.1, 10)
    weight_rows = []
    for matched in match.loc[match.boundary_found].itertuples(index=False):
        geometry = lookup[matched.city]["geometry"]
        minx, miny, maxx, maxy = geometry.bounds
        lat_idx = candidate_indices(latitudes, miny, maxy)
        lon_idx = candidate_indices(longitudes, minx, maxx)
        city_rows = []
        for i in lat_idx:
            for j in lon_idx:
                overlap = geometry.intersection(box(longitudes[j] - 0.05, latitudes[i] - 0.05, longitudes[j] + 0.05, latitudes[i] + 0.05))
                if overlap.is_empty or overlap.area <= 0:
                    continue
                # In an equal-angle grid, intersection degree² is converted to
                # an area-proportional weight by cos(latitude); all cities lie
                # far from the poles, so a centroid approximation is adequate.
                raw_weight = overlap.area * np.cos(np.deg2rad(overlap.centroid.y))
                if raw_weight > 0:
                    city_rows.append({"city": matched.city, "insurance_province": matched.insurance_province, "latitude_index": int(i), "longitude_index": int(j), "latitude": float(latitudes[i]), "longitude": float(longitudes[j]), "raw_area_weight": float(raw_weight)})
        if not city_rows:
            match.loc[(match.insurance_province == matched.insurance_province) & (match.city == matched.city), "boundary_found"] = False
            match.loc[(match.insurance_province == matched.insurance_province) & (match.city == matched.city), "boundary_aggregation"] = "no_positive_area_grid_overlap"
            continue
        raw_total = sum(row["raw_area_weight"] for row in city_rows)
        for row in city_rows:
            row["area_weight"] = row.pop("raw_area_weight") / raw_total
            weight_rows.append(row)
    weights = pd.DataFrame(weight_rows)
    if not weights.empty:
        totals = weights.groupby("city").area_weight.sum()
        if not np.allclose(totals.to_numpy(), 1.0, atol=1e-10):
            raise ValueError("City area weights do not sum to one")
    OUT.mkdir(parents=True, exist_ok=True)
    weights.to_csv(OUT / "city_era5_land_grid_area_weights.csv.gz", index=False, compression="gzip")
    match.to_csv(OUT / "insurance_city_boundary_match_audit.csv", index=False)
    manifest = {
        "created_at": datetime.now(timezone.utc).isoformat(),
        "source": "Aliyun DataV public city polygons; raw acquisition manifest referenced below",
        "source_manifest": str((RAW / "acquisition_manifest.json")),
        "source_manifest_sha256": sha256(RAW / "acquisition_manifest.json"),
        "era5_land_grid": "0.1° latitude/longitude grid matching the official ARCO coordinate schema",
        "weight_rule": "intersection area of each 0.1° grid cell with city polygon, multiplied by cos(intersection centroid latitude), normalized to one within city",
        "city_records_input": int(len(cities)), "city_boundaries_matched": int(match.boundary_found.sum()),
        "city_boundaries_unmatched": int((~match.boundary_found).sum()), "grid_cell_rows": int(len(weights)),
        "municipality_rule": "Beijing, Tianjin, Shanghai and Chongqing are formed by union of all district polygons in their province endpoint.",
    }
    (OUT / "area_weight_manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
