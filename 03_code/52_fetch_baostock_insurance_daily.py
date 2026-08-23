#!/usr/bin/env python3
"""Fetch a small, auditable public-data pilot for Chinese insurer event returns."""

from __future__ import annotations

import hashlib
import json
import os
import sys
from datetime import datetime, timezone
from pathlib import Path

PROJ = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RUNTIME = PROJ / "00_admin/runtime/python_libs"
OUT = PROJ / "02_data/raw/BaoStock_上市保险公司日行情_2008_2019_v1"
sys.path.insert(0, str(RUNTIME))

import baostock as bs  # noqa: E402
import pandas as pd  # noqa: E402


SECURITIES = {
    "sh.601318": "中国平安",
    "sh.601601": "中国太保",
    "sh.601319": "中国人保",
    "sh.601628": "中国人寿_非财险对照",
    "sh.601336": "新华保险_非财险对照",
    "sh.000300": "沪深300",
    "sh.000001": "上证综指",
}
FIELDS = "date,code,close,preclose,tradestatus,pctChg"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    login = bs.login()
    if login.error_code != "0":
        raise RuntimeError(f"BaoStock login failed: {login.error_code} {login.error_msg}")

    records: list[dict[str, str]] = []
    query_audit: list[dict[str, object]] = []
    try:
        for code, name in SECURITIES.items():
            rs = bs.query_history_k_data_plus(
                code,
                FIELDS,
                start_date="2008-01-01",
                end_date="2019-12-31",
                frequency="d",
                adjustflag="2",
            )
            if rs.error_code != "0":
                raise RuntimeError(f"query failed for {code}: {rs.error_code} {rs.error_msg}")
            rows = []
            while rs.next():
                row = dict(zip(rs.fields, rs.get_row_data()))
                row["security_name"] = name
                rows.append(row)
            records.extend(rows)
            query_audit.append(
                {
                    "code": code,
                    "name": name,
                    "rows": len(rows),
                    "min_date": min((r["date"] for r in rows), default=None),
                    "max_date": max((r["date"] for r in rows), default=None),
                }
            )
    finally:
        bs.logout()

    data = pd.DataFrame.from_records(records)
    if data.empty:
        raise RuntimeError("BaoStock returned no rows")
    data["date"] = pd.to_datetime(data["date"], errors="raise")
    for column in ["close", "preclose", "pctChg"]:
        data[column] = pd.to_numeric(data[column], errors="coerce")
    data["tradestatus"] = pd.to_numeric(data["tradestatus"], errors="coerce")
    data = data.sort_values(["code", "date"], kind="stable")
    if data.duplicated(["code", "date"]).any():
        raise AssertionError("duplicate security-date keys")

    csv_path = OUT / "baostock_insurance_and_market_daily_2008_2019.csv.gz"
    data.to_csv(csv_path, index=False, compression="gzip")
    manifest = {
        "dataset": "BaoStock public daily prices for A-share insurer event-study pilot",
        "retrieved_at_utc": datetime.now(timezone.utc).isoformat(),
        "provider": "BaoStock",
        "provider_url": "https://www.baostock.com/",
        "package_version": getattr(bs, "__version__", "unknown"),
        "query": {
            "fields": FIELDS,
            "start_date": "2008-01-01",
            "end_date": "2019-12-31",
            "frequency": "d",
            "adjustflag": "2",
        },
        "securities": query_audit,
        "rows": int(len(data)),
        "unique_security_dates": int(data[["code", "date"]].drop_duplicates().shape[0]),
        "output": csv_path.name,
        "sha256": sha256(csv_path),
        "role": "route_diagnostic_only; formal paper data require licensed-source cross-check",
    }
    manifest_path = OUT / "data_manifest.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
