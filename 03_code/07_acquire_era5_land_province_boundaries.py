#!/usr/bin/env python3
"""Acquire one immutable public GeoJSON of China's provincial boundaries.

The weather outcome is a province-year panel, so this is deliberately a
province (not city-centroid) geography.  The source payload and hash stay in
``raw/``; all grid intersections are constructed in a separate processed
layer.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path
from urllib.request import Request, urlopen


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
OUT = PROJECT / "02_data/raw/Aliyun_DataV_中国省级行政边界_20260817"
URL = "https://geo.datav.aliyun.com/areas_v3/bound/100000_full.json"
MAINLAND_31 = {110000, 120000, 130000, 140000, 150000, 210000, 220000, 230000,
               310000, 320000, 330000, 340000, 350000, 360000, 370000, 410000,
               420000, 430000, 440000, 450000, 460000, 500000, 510000, 520000,
               530000, 540000, 610000, 620000, 630000, 640000, 650000}


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    target = OUT / "100000_full.json"
    manifest = OUT / "acquisition_manifest.json"
    if target.exists() or manifest.exists():
        raise FileExistsError("Refusing to replace an immutable raw boundary acquisition")
    request = Request(URL, headers={"User-Agent": "research-data-acquisition/1.0"})
    with urlopen(request, timeout=60) as response:
        payload = response.read()
    parsed = json.loads(payload)
    features = []
    for item in parsed.get("features", []):
        props = item.get("properties", {})
        try:
            adcode = int(props.get("adcode", -1))
        except (TypeError, ValueError):
            # The endpoint also contains a non-provincial South China Sea inset.
            continue
        if adcode in MAINLAND_31 and props.get("level") == "province":
            features.append(item)
    if len(features) != 31:
        raise ValueError(f"Expected 31 mainland provincial features, received {len(features)}")
    target.write_bytes(payload)
    manifest.write_text(json.dumps({
        "acquired_at": datetime.now(timezone.utc).isoformat(),
        "source": "Aliyun DataV public administrative-boundary endpoint",
        "url": URL,
        "raw_file": target.name,
        "sha256": hashlib.sha256(payload).hexdigest(),
        "spatial_level": "province",
        "included_adcodes": sorted(int(item["properties"]["adcode"]) for item in features),
        "exclusion": "Taiwan, Hong Kong, Macau and the South China Sea inset are outside the 31-province insurance panel.",
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
