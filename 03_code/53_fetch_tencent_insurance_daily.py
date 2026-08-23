#!/usr/bin/env python3
"""Acquire auditable public daily prices for the locked insurance-stock pilot.

The script uses Tencent's public unadjusted kline endpoint. Raw JSON is retained for every
symbol/chunk; the combined CSV is a convenience layer, not the raw source.
"""

from __future__ import annotations

import csv
import hashlib
import json
import time
import urllib.error
import urllib.request
from datetime import date
from pathlib import Path


ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
RUN = ROOT / "00_admin/acquisition/20260819-201102-insurance-event-returns-pilot-csmar"
RAW = RUN / "raw/public_tencent_daily"
OUT = ROOT / "02_data/processed/保险股日行情_腾讯公开接口_2007_2019_v1"

SYMBOLS = {
    "hk02328": ("PICC_P&C_H", "p_and_c", "HK"),
    "hk02318": ("Ping_An_H", "multiline", "HK"),
    "hk02601": ("CPIC_H", "multiline", "HK"),
    "hk01339": ("PICC_Group_H", "multiline", "HK"),
    "hk02628": ("China_Life_H", "life_placebo", "HK"),
    "hk01336": ("New_China_Life_H", "life_placebo", "HK"),
    "sh601318": ("Ping_An_A", "multiline", "CN"),
    "sh601601": ("CPIC_A", "multiline", "CN"),
    "sh601628": ("China_Life_A", "life_placebo", "CN"),
    "sh601336": ("New_China_Life_A", "life_placebo", "CN"),
    "hkHSI": ("Hang_Seng_Index", "market", "HK"),
    "sh000300": ("CSI_300", "market", "CN"),
}

CHUNKS = [
    ("2007-01-01", "2008-12-31"),
    ("2009-01-01", "2010-12-31"),
    ("2011-01-01", "2012-12-31"),
    ("2013-01-01", "2014-12-31"),
    ("2015-01-01", "2016-12-31"),
    ("2017-01-01", "2018-12-31"),
    ("2019-01-01", "2019-12-31"),
]


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for block in iter(lambda: fh.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def fetch(symbol: str, start: str, end: str) -> bytes:
    # The qfq endpoint can generate negative historical price levels after large
    # cumulative cash-dividend adjustments. Unadjusted closes remain positive
    # and are therefore the valid public-data pilot input for daily returns.
    url = (
        "https://web.ifzq.gtimg.cn/appstock/app/kline/kline"
        f"?param={symbol},day,{start},{end},640"
    )
    req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
    last_error: Exception | None = None
    for attempt in range(4):
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                body = resp.read()
            payload = json.loads(body)
            if payload.get("code") != 0:
                raise RuntimeError(f"vendor code={payload.get('code')}: {payload.get('msg')}")
            return body
        except (urllib.error.URLError, TimeoutError, RuntimeError, json.JSONDecodeError) as exc:
            last_error = exc
            time.sleep(1.0 + attempt)
    raise RuntimeError(f"failed {symbol} {start} {end}: {last_error}")


def extract_rows(symbol: str, payload: dict) -> list[dict]:
    block = payload.get("data", {}).get(symbol) or {}
    series = block.get("day") or []
    rows = []
    name, role, market = SYMBOLS[symbol]
    for obs in series:
        if len(obs) < 6:
            continue
        rows.append(
            {
                "symbol": symbol,
                "security_name": name,
                "role": role,
                "market": market,
                "date": obs[0],
                "open": obs[1],
                "close": obs[2],
                "high": obs[3],
                "low": obs[4],
                "volume": obs[5],
                "corporate_action": int(len(obs) > 6 and isinstance(obs[6], dict)),
            }
        )
    return rows


def main() -> None:
    RAW.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)
    all_rows: list[dict] = []
    raw_files = []

    for symbol in SYMBOLS:
        for start, end in CHUNKS:
            body = fetch(symbol, start, end)
            raw_path = RAW / f"{symbol}_{start}_{end}.json"
            raw_path.write_bytes(body)
            payload = json.loads(body)
            rows = extract_rows(symbol, payload)
            all_rows.extend(rows)
            raw_files.append(
                {
                    "path": str(raw_path),
                    "sha256": sha256(raw_path),
                    "bytes": raw_path.stat().st_size,
                    "rows_extracted": len(rows),
                }
            )
            time.sleep(0.15)

    dedup = {}
    for row in all_rows:
        dedup[(row["symbol"], row["date"])] = row
    rows = sorted(dedup.values(), key=lambda x: (x["symbol"], x["date"]))

    csv_path = OUT / "insurance_and_market_daily_prices_2007_2019.csv"
    fields = [
        "symbol", "security_name", "role", "market", "date", "open", "close",
        "high", "low", "volume", "corporate_action",
    ]
    with csv_path.open("w", encoding="utf-8-sig", newline="") as fh:
        writer = csv.DictWriter(fh, fieldnames=fields)
        writer.writeheader()
        writer.writerows(rows)

    by_symbol = {}
    for symbol in SYMBOLS:
        dates = [r["date"] for r in rows if r["symbol"] == symbol]
        by_symbol[symbol] = {
            "rows": len(dates),
            "first_date": min(dates) if dates else None,
            "last_date": max(dates) if dates else None,
        }

    manifest = {
        "created": date.today().isoformat(),
        "source": "Tencent public unadjusted kline endpoint",
        "price_adjustment_requested": "none; public-data pilot",
        "sample_contract": "2007-01-01 to 2019-12-31; no pre-listing zero fill",
        "combined_csv": str(csv_path),
        "combined_csv_sha256": sha256(csv_path),
        "duplicate_symbol_date_after_dedup": 0,
        "series": by_symbol,
        "raw_files": raw_files,
    }
    (OUT / "price_acquisition_manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    print(json.dumps({"rows": len(rows), "series": by_symbol}, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
