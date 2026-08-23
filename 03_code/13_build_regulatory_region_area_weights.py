#!/usr/bin/env python3
"""Build 31-province + 5-plan-city ERA5-Land grid weights.

The market-share data use 36 regulatory regions.  The five plan-listed cities
are kept as independent polygons rather than silently assigning them to their
parent provinces.  Only processed weights are written; public boundary JSONs
remain immutable.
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
PANEL = PROJECT / "02_data/processed/INSD_财险公司监管地区面板_v1/insd_property_regulatory_region_observed_2005_2024_v1.dta"
PROV_RAW = PROJECT / "02_data/raw/Aliyun_DataV_中国省级行政边界_20260817/100000_full.json"
CITY_RAW = PROJECT / "02_data/raw/Aliyun_DataV_中国地级市边界_20260817"
OUT = PROJECT / "02_data/processed/ERA5_Land_监管地区面积权重_v2"
PLAN_CITIES = {"深圳": (440300, "深圳市"), "厦门": (350200, "厦门市"), "宁波": (330200, "宁波市"), "青岛": (370200, "青岛市"), "大连": (210200, "大连市")}
PLAN_CITY_PARENT_PROVINCE = {"深圳": "广东省", "厦门": "福建省", "宁波": "浙江省", "青岛": "山东省", "大连": "辽宁省"}
SPECIAL_PROVINCES = {"北京": "北京市", "天津": "天津市", "上海": "上海市", "重庆": "重庆市", "内蒙古": "内蒙古自治区", "广西": "广西壮族自治区", "西藏": "西藏自治区", "宁夏": "宁夏回族自治区", "新疆": "新疆维吾尔自治区"}


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def candidate_indices(centres: np.ndarray, low: float, high: float) -> np.ndarray:
    return np.flatnonzero((centres + 0.05 > low) & (centres - 0.05 < high))


def valid_geometry(geo):
    return make_valid(geo) if not geo.is_valid else geo


def main() -> None:
    if OUT.exists() and any(OUT.iterdir()):
        raise FileExistsError(f"Refusing to overwrite existing processed weights: {OUT}")
    panel_regions = sorted(pd.read_stata(PANEL, convert_categoricals=False).region.dropna().unique().tolist())
    expected = set(panel_regions)
    if not set(PLAN_CITIES).issubset(expected):
        raise ValueError({"panel_regions": panel_regions, "missing_plan_city_regions": sorted(set(PLAN_CITIES) - expected)})
    prov_payload = json.loads(PROV_RAW.read_text(encoding="utf-8"))
    prov_lookup = {}
    for feature in prov_payload["features"]:
        prop = feature.get("properties", {})
        name = prop.get("name")
        if prop.get("level") == "province" and name:
            prov_lookup[name] = valid_geometry(shape(feature["geometry"]))
    city_lookup = {}
    city_sources = {}
    for path in sorted(CITY_RAW.glob("*_full.json")):
        payload = json.loads(path.read_text(encoding="utf-8"))
        for feature in payload.get("features", []):
            prop = feature.get("properties", {})
            adcode = prop.get("adcode")
            if prop.get("level") == "city" and adcode in {x[0] for x in PLAN_CITIES.values()}:
                city_lookup[int(adcode)] = valid_geometry(shape(feature["geometry"]))
                city_sources[int(adcode)] = path.name
    if set(city_lookup) != {x[0] for x in PLAN_CITIES.values()}:
        raise ValueError({"missing_plan_city_adcodes": sorted({x[0] for x in PLAN_CITIES.values()} - set(city_lookup))})

    # INSD lists the five plan cities separately from their parent provincial
    # market.  To preserve that reporting geography, remove each plan-city
    # polygon from its parent provincial exposure rather than double-counting
    # its rainfall in both units.
    excluded_from_parent = {}
    for region, parent in PLAN_CITY_PARENT_PROVINCE.items():
        adcode, _ = PLAN_CITIES[region]
        excluded_from_parent.setdefault(parent, []).append(city_lookup[adcode])
    for parent, city_geometries in excluded_from_parent.items():
        if parent not in prov_lookup:
            raise ValueError(f"missing parent province boundary: {parent}")
        prov_lookup[parent] = valid_geometry(prov_lookup[parent].difference(unary_union(city_geometries)))

    regions = []
    for region in sorted(expected):
        if region in PLAN_CITIES:
            adcode, city_name = PLAN_CITIES[region]
            regions.append((region, city_lookup[adcode], f"city:{city_name}", city_sources[adcode]))
        else:
            pname = SPECIAL_PROVINCES.get(region, f"{region}省")
            if pname not in prov_lookup:
                raise ValueError(f"missing provincial boundary: {pname}")
            suffix = "_excluding_plan_listed_city" if pname in excluded_from_parent else ""
            regions.append((region, prov_lookup[pname], f"province:{pname}{suffix}", PROV_RAW.name))

    latitudes = np.round(np.arange(18.0, 54.0 + 0.00001, 0.1), 10)
    longitudes = np.round(np.arange(73.0, 135.0 + 0.00001, 0.1), 10)
    rows = []
    for region, geometry, source_rule, source_file in regions:
        minx, miny, maxx, maxy = geometry.bounds
        local = []
        for i in candidate_indices(latitudes, miny, maxy):
            for j in candidate_indices(longitudes, minx, maxx):
                overlap = geometry.intersection(box(longitudes[j] - 0.05, latitudes[i] - 0.05, longitudes[j] + 0.05, latitudes[i] + 0.05))
                if overlap.is_empty or overlap.area <= 0:
                    continue
                weight = overlap.area * np.cos(np.deg2rad(overlap.centroid.y))
                if weight > 0:
                    local.append((int(i), int(j), float(weight)))
        total = sum(x[2] for x in local)
        if total <= 0:
            raise ValueError(f"No intersecting ERA5-Land cells for {region}")
        rows.extend({"region": region, "latitude_index": i, "longitude_index": j, "latitude": float(latitudes[i]), "longitude": float(longitudes[j]), "geographic_area_weight": weight / total, "boundary_rule": source_rule, "boundary_source_file": source_file} for i, j, weight in local)
    weights = pd.DataFrame(rows)
    totals = weights.groupby("region").geographic_area_weight.sum()
    if not np.allclose(totals.to_numpy(), 1.0, atol=1e-10):
        raise ValueError("weights do not sum to one")
    OUT.mkdir(parents=True)
    weights.to_csv(OUT / "regulatory_region_era5_land_grid_geographic_weights.csv.gz", index=False, compression="gzip")
    audit = weights.groupby("region").agg(intersecting_grid_cells=("region", "size"), weight_sum=("geographic_area_weight", "sum")).reset_index()
    audit.to_csv(OUT / "regulatory_region_area_weight_audit.csv", index=False)
    (OUT / "area_weight_manifest.json").write_text(json.dumps({
        "created_at": datetime.now(timezone.utc).isoformat(), "status": "weights_ready_raw_weather_not_yet_aggregated",
        "panel": str(PANEL), "panel_sha256": sha256(PANEL), "regions": 36, "provinces": 31, "plan_cities": sorted(PLAN_CITIES),
        "grid": "ERA5-Land 0.1-degree cells, 18-54N and 73-135E",
        "rule": "polygon-grid intersection area multiplied by cos(intersection centroid latitude), normalized within each regulatory region; parent provinces exclude separately reported plan-listed cities",
        "provincial_boundary": str(PROV_RAW), "provincial_boundary_sha256": sha256(PROV_RAW),
        "city_boundary_directory": str(CITY_RAW), "city_boundary_files": sorted(set(city_sources.values())),
        "parent_city_exclusion": PLAN_CITY_PARENT_PROVINCE, "weight_rows": int(len(weights)), "weight_cell_sums_verified": True,
        "next_action": "aggregate verified ERA5-Land raw years 1981-2025; do not merge until all 36 region-year rows exist",
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"output": str(OUT), "regions": int(weights.region.nunique()), "rows": len(weights)}, ensure_ascii=False))


if __name__ == "__main__":
    main()
