#!/usr/bin/env python3
"""Build a complete NASA POWER city-point comparison panel for 1981-2025.

This is a measurement cross-check only.  It preserves the raw JSON inputs,
uses the published 1981-2010 positive-rainfall percentile rule, and records
the city-code/province mapping so the panel cannot be mistaken for ERA5-Land
city-polygon exposure.
"""
from __future__ import annotations
import json
from pathlib import Path
import pandas as pd

PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出")
OLD = PROJECT / "02_data/raw/NASA_POWER_城市日降水_1981-2020_20260814"
NEW = PROJECT / "02_data/raw/NASA_POWER_城市日降水_2021-2025_20260814"
OUT = PROJECT / "极端降雨与财险城市市场份额重配/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2"

PROVINCE = {
"11":"北京市","12":"天津市","13":"河北省","14":"山西省","15":"内蒙古自治区","21":"辽宁省","22":"吉林省","23":"黑龙江省","31":"上海市","32":"江苏省","33":"浙江省","34":"安徽省","35":"福建省","36":"江西省","37":"山东省","41":"河南省","42":"湖北省","43":"湖南省","44":"广东省","45":"广西壮族自治区","46":"海南省","50":"重庆市","51":"四川省","52":"贵州省","53":"云南省","54":"西藏自治区","61":"陕西省","62":"甘肃省","63":"青海省","64":"宁夏回族自治区","65":"新疆维吾尔自治区"}

def read_json(path: Path, start: str, end: str, n: int) -> pd.Series:
    obj = json.loads(path.read_text())
    vals = obj["properties"]["parameter"]["PRECTOTCORR"]
    if len(vals) != n or min(vals) != start or max(vals) != end:
        raise ValueError(f"bad coverage: {path.name}, n={len(vals)}")
    s = pd.Series(vals, dtype="float64")
    s.index = pd.to_datetime(s.index, format="%Y%m%d")
    if (s < 0).any():
        raise ValueError(f"negative/missing precipitation: {path.name}")
    return s

def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    old = {p.name.split("_",1)[0]: p for p in OLD.glob("*_PRECTOTCORR_1981-2020.json")}
    new = {p.name.split("_",1)[0]: p for p in NEW.glob("*_PRECTOTCORR_2021-2025.json")}
    if set(old) != set(new):
        raise ValueError("old/new city sets differ")
    rows = []
    audit = []
    for code in sorted(old):
        city = old[code].name.split("_",1)[1].rsplit("_PRECTOTCORR",1)[0]
        series = pd.concat([read_json(old[code], "19810101", "20201231", 14610), read_json(new[code], "20210101", "20251231", 1826)])
        base = series.loc["1981-01-01":"2010-12-31"]
        wet = base[base > 0]
        p99, p95 = wet.quantile([.99, .95]).tolist()
        for year in range(1981, 2026):
            annual = series.loc[f"{year}-01-01":f"{year}-12-31"]
            expected = 366 if pd.Timestamp(f"{year}-12-31").is_leap_year else 365
            if len(annual) != expected:
                raise ValueError(f"bad annual coverage {code} {year}: {len(annual)}")
            rows.append({"province": PROVINCE[code[:2]], "city": city, "year": year,
                         "nasa_p99": int((annual > p99).sum()), "nasa_p95": int((annual > p95).sum()),
                         "nasa_total_mm": float(annual.sum()), "p99_mm_day": float(p99), "p95_mm_day": float(p95),
                         "adcode": code})
        audit.append({"adcode": code, "province": PROVINCE[code[:2]], "city": city,
                      "baseline_days": len(base), "wet_baseline_days": len(wet), "p99_mm_day": float(p99), "p95_mm_day": float(p95)})
    panel = pd.DataFrame(rows).sort_values(["province","city","year"])
    if panel.duplicated(["province","city","year"]).any() or len(panel) != len(old)*45:
        raise ValueError("key/coverage check failed")
    panel.to_csv(OUT / "nasa_city_year_extreme_rain_1981_2025.csv", index=False)
    pd.DataFrame(audit).to_csv(OUT / "nasa_city_source_audit.csv", index=False)
    (OUT / "provenance_manifest.json").write_text(json.dumps({
        "source": "NASA POWER Daily API; PRECTOTCORR; native MERRA-2",
        "spatial_rule": "city-centre point",
        "threshold_rule": "positive daily precipitation in 1981-2010; city-specific p99/p95",
        "coverage": f"1981-2025; {len(old)} cities; {len(panel)} city-years",
        "main_status": "measurement_crosscheck_only; not ERA5-Land and not a replacement for the primary exposure",
        "raw_inputs": [str(OLD), str(NEW)],
        "outputs": ["nasa_city_year_extreme_rain_1981_2025.csv", "nasa_city_source_audit.csv"]
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({"cities": len(old), "rows": len(panel), "years": [1981, 2025]}, ensure_ascii=False))

if __name__ == "__main__":
    main()
