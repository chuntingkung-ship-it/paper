#!/usr/bin/env python3
"""Acquire immutable prefecture/city polygons from the public DataV endpoint.

Each response is parsed before it is committed to raw/.  A failed or partial
HTTP response is never presented as an administrative-boundary source file.
"""

from __future__ import annotations

import hashlib
import json
import time
from datetime import datetime, timezone
from pathlib import Path
from urllib.request import Request, urlopen


OUT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/raw/Aliyun_DataV_中国地级市边界_20260817")
BASE = "https://geo.datav.aliyun.com/areas_v3/bound/{code}_full.json"
PROVINCES = [
    110000, 120000, 130000, 140000, 150000, 210000, 220000, 230000, 310000, 320000,
    330000, 340000, 350000, 360000, 370000, 410000, 420000, 430000, 440000, 450000,
    460000, 500000, 510000, 520000, 530000, 540000, 610000, 620000, 630000, 640000, 650000,
]


def digest(payload: bytes) -> str:
    return hashlib.sha256(payload).hexdigest()


def fetch_json(url: str) -> tuple[bytes, dict]:
    error = None
    for attempt in range(1, 4):
        try:
            request = Request(url, headers={"User-Agent": "Mozilla/5.0 research-data-acquisition"})
            with urlopen(request, timeout=45) as response:
                payload = response.read()
            parsed = json.loads(payload)
            if parsed.get("type") != "FeatureCollection" or not parsed.get("features"):
                raise ValueError("response is not a non-empty GeoJSON FeatureCollection")
            return payload, parsed
        except Exception as exc:  # record only a short error, never payload/cookies
            error = f"attempt {attempt}: {type(exc).__name__}: {exc}"
            time.sleep(attempt)
    raise RuntimeError(f"Could not acquire {url}: {error}")


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    manifest_path = OUT / "acquisition_manifest.json"
    if manifest_path.exists():
        raise FileExistsError("Refusing to overwrite existing boundary acquisition manifest")
    files = []
    for code in PROVINCES:
        url = BASE.format(code=code)
        payload, parsed = fetch_json(url)
        target = OUT / f"{code}_full.json"
        if target.exists():
            raise FileExistsError(f"Refusing to overwrite raw file: {target}")
        target.write_bytes(payload)
        properties = [feature.get("properties", {}) for feature in parsed["features"]]
        files.append({
            "province_adcode": code, "url": url, "path": target.name, "sha256": digest(payload),
            "feature_count": len(parsed["features"]),
            "feature_levels": sorted({str(item.get("level", "")) for item in properties}),
            "feature_names": [str(item.get("name", "")) for item in properties],
        })
        print(json.dumps({"province": code, "features": len(parsed["features"])}, ensure_ascii=False), flush=True)
    manifest = {
        "acquired_at": datetime.now(timezone.utc).isoformat(),
        "source": "Aliyun DataV administrative boundary public endpoint",
        "source_pattern": BASE,
        "spatial_level": "province endpoint containing city-level polygon features",
        "license_note": "Public endpoint; downstream research use must retain source URL and access date.",
        "files": files,
    }
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
