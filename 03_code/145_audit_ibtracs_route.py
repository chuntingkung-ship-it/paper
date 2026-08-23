#!/usr/bin/env python3
"""Audit the IBTrACS route without estimating a coefficient.

The script is intentionally a route diagnostic. It fails closed when the
official raw release is absent, and never treats a preview or metadata page as
an acquired weather instrument.
"""
from __future__ import annotations

import json
import argparse
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.spatial import cKDTree

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
TRIAGE = PROJECT / "02_data/acquisition/IBTrACS_台风路径因果IV_20260821/metadata_triage.json"
OUT = PROJECT / "04_outputs/causal_iv_route_diagnostic_20260821"
RAW = PROJECT / "02_data/raw"


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--raw-file", default=None, help="Specific immutable IBTrACS CSV to audit")
    args = parser.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    triage = json.loads(TRIAGE.read_text(encoding="utf-8"))
    releases = sorted(RAW.glob("IBTrACS_*/"))
    report = {
        "status": "route_diagnostic",
        "triage_status": triage["status"],
        "raw_release_candidates": [p.name for p in releases],
        "coefficient_estimation": False,
        "checks": [],
    }
    if not releases:
        report["checks"].append({
            "check": "official_raw_release_present",
            "status": "not_ready",
            "reason": "No immutable IBTrACS release is present; metadata-only triage cannot support coverage or first-stage claims.",
        })
        (OUT / "ibtracs_route_diagnostic.json").write_text(
            json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
        )
        print(json.dumps(report, ensure_ascii=False, indent=2))
        return

    files = [Path(args.raw_file)] if args.raw_file else [f for r in releases for f in r.rglob("*") if f.suffix.lower() == ".csv"]
    files = [f for f in files if f.exists()]
    report["raw_csv_candidates"] = [str(f.relative_to(PROJECT)) for f in files]
    if not files:
        report["checks"].append({
            "check": "csv_candidate_present",
            "status": "not_ready",
            "reason": "Release folder exists but no CSV candidate was found; inspect NetCDF/Shapefile with a registered parser.",
        })
    else:
        required = {"SID", "ISO_TIME", "LAT", "LON"}
        fields = set(pd.read_csv(files[0], nrows=0).columns)
        # IBTrACS has a second units row and uses source-specific intensity
        # fields. WMO fields are preferred, with USA/CMA fallbacks recorded.
        intensity_ok = bool({"WMO_WIND", "USA_WIND", "CMA_WIND"} & fields)
        pressure_ok = bool({"WMO_PRES", "USA_PRES", "CMA_PRES"} & fields)
        report["checks"].append({
            "check": "required_fields",
            "status": "pass" if required.issubset(fields) and intensity_ok and pressure_ok else "fail",
            "missing": sorted(required - fields),
            "intensity_field_present": intensity_ok,
            "pressure_field_present": pressure_ok,
            "source_file": str(files[0].relative_to(PROJECT)),
        })
        if required.issubset(fields):
            # Route diagnostic only: derive nearest-city track exposure for
            # 2005--2024, without estimating the insurance outcome.
            city_file = PROJECT / "02_data/processed/ERA5_Land_城市面积权重_v1/city_era5_land_grid_area_weights.csv.gz"
            cities = pd.read_csv(city_file, usecols=["city", "insurance_province", "latitude", "longitude", "area_weight"])
            cities = (cities.assign(wlat=cities.latitude*cities.area_weight, wlon=cities.longitude*cities.area_weight)
                      .groupby(["city", "insurance_province"], as_index=False)
                      .agg(lat_sum=("wlat", "sum"), lon_sum=("wlon", "sum"), w=("area_weight", "sum")))
            cities["lat"] = cities.lat_sum / cities.w
            cities["lon"] = cities.lon_sum / cities.w
            # Equirectangular projection is sufficient for a 200-km coverage
            # screen; final exposure construction must use the registered city
            # polygon/buffer rule.
            lat0 = 25.0
            city_xy = np.c_[cities.lon.to_numpy()*np.cos(np.deg2rad(lat0)), cities.lat.to_numpy()]
            tree = cKDTree(city_xy)
            parts = []
            usecols = ["SID", "SEASON", "ISO_TIME", "LAT", "LON", "WMO_WIND", "WMO_PRES"]
            for chunk in pd.read_csv(files[0], skiprows=[1], usecols=usecols, chunksize=100_000, low_memory=False):
                chunk = chunk[(chunk.SEASON >= 2005) & (chunk.SEASON <= 2024)]
                chunk["LAT"] = pd.to_numeric(chunk.LAT, errors="coerce")
                chunk["LON"] = pd.to_numeric(chunk.LON, errors="coerce")
                chunk = chunk.dropna(subset=["LAT", "LON"])
                chunk = chunk[(chunk.LAT >= 0) & (chunk.LAT <= 55) & (chunk.LON >= 90) & (chunk.LON <= 145)]
                if chunk.empty:
                    continue
                xy = np.c_[chunk.LON.to_numpy()*np.cos(np.deg2rad(lat0)), chunk.LAT.to_numpy()]
                dist, idx = tree.query(xy, k=1)
                chunk["city_idx"] = idx
                chunk["dist_deg"] = dist
                parts.append(chunk[["SID", "SEASON", "city_idx", "dist_deg"]])
            if parts:
                tr = pd.concat(parts, ignore_index=True)
                tr["city"] = tr.city_idx.map(cities.city)
                tr["province"] = tr.city_idx.map(cities.insurance_province)
                coverage_by_buffer = {}
                city_year = None
                for buffer_km in (200, 300, 400):
                    near = tr[tr.dist_deg <= buffer_km / 111.0]
                    cy = near.groupby(["province", "city", "SEASON"], as_index=False).agg(
                        storms=("SID", "nunique"), min_distance_deg=("dist_deg", "min"), track_points=("SID", "size")
                    )
                    coverage_by_buffer[str(buffer_km)] = {
                        "city_years": int(len(cy)), "cities": int(cy.city.nunique()),
                        "storms": int(near.SID.nunique()), "track_rows": int(len(near))
                    }
                    if buffer_km == 200:
                        city_year = cy
                report["coverage_preview"] = {
                    "coverage_by_buffer_km": coverage_by_buffer,
                    "city_year_file": str(city_file.relative_to(PROJECT)),
                    "buffer_rule": "nearest weighted-centroid preview at 200/300/400 km; not final polygon exposure",
                }
                main_file = PROJECT / "04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
                if main_file.exists():
                    main_cities = pd.read_stata(main_file, convert_categoricals=False, columns=["province", "city"])
                    main_keys = set(zip(main_cities.province.astype(str), main_cities.city.astype(str)))
                    for k in coverage_by_buffer:
                        near = tr[tr.dist_deg <= float(k) / 111.0]
                        observed = set(zip(near.province.astype(str), near.city.astype(str)))
                        coverage_by_buffer[k]["main_panel_city_coverage"] = len(observed & main_keys) / len(main_keys)
                    report["coverage_preview"]["main_panel_city_count"] = len(main_keys)
                if city_year is not None:
                    city_year.to_csv(OUT / "ibtracs_city_year_track_preview_200km.csv", index=False, encoding="utf-8-sig")
    (OUT / "ibtracs_route_diagnostic.json").write_text(
        json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8"
    )
    print(json.dumps(report, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
