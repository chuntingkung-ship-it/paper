#!/usr/bin/env python3
"""Build an auditable observed-business insurer--regulatory-region panel.

This script never changes vendor raw files or the existing candidate layer.  It
does not infer that an empty vendor template means zero premium, entry, or exit.
"""
from __future__ import annotations

import hashlib
import json
from datetime import datetime, timezone
from pathlib import Path

import pandas as pd


PROJECT = Path(__file__).resolve().parents[1]
SOURCE = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_market_share_2005_2024_analysis_candidate_v1.dta"
OUTDIR = PROJECT / "02_data/processed/INSD_财险公司监管地区面板_v1"
OUTPUT = OUTDIR / "insd_property_regulatory_region_observed_2005_2024_v1.dta"
MANIFEST = OUTDIR / "panel_manifest_v1.json"
README = OUTDIR / "README_观察到的业务记录面板.md"


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def main() -> None:
    source = pd.read_stata(SOURCE, convert_categoricals=False)
    required = {
        "source_excel_row", "year", "insurer_code", "insurer_name", "region",
        "premium_total_mn", "market_share_pct", "is_subtotal_or_total",
        "duplicate_key_n", "is_duplicate_key", "premium_total_mn_is_zero",
        "premium_total_mn_is_negative",
    }
    missing = required.difference(source.columns)
    if missing:
        raise AssertionError(f"source schema changed; missing {sorted(missing)}")
    if source["year"].min() != 2005 or source["year"].max() != 2024:
        raise AssertionError("unexpected year coverage")

    key = ["year", "region", "insurer_code"]
    observed = source.loc[
        source["premium_total_mn"].notna() & source["market_share_pct"].notna()
    ].copy()
    excluded = source.loc[~source.index.isin(observed.index)].copy()
    if observed.duplicated(key).any():
        raise AssertionError("observed business records do not have a unique company-region-year key")
    if len(observed) != 17474:
        raise AssertionError(f"unexpected observed record count: {len(observed)}")

    observed["observed_business_record"] = 1
    observed["template_or_missing_record"] = 0
    observed = observed.sort_values(key).reset_index(drop=True)
    OUTDIR.mkdir(parents=True, exist_ok=True)
    observed.to_stata(OUTPUT, write_index=False, version=118)

    yearly = (
        observed.groupby("year")
        .agg(
            records=("year", "size"),
            insurers=("insurer_code", "nunique"),
            regions=("region", "nunique"),
            zero_premium=("premium_total_mn_is_zero", "sum"),
        )
        .reset_index()
        .to_dict(orient="records")
    )
    manifest = {
        "schema_version": 1,
        "created_at_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "purpose": "company-regulatory-region-year observed business panel; not an entry/exit panel",
        "source": str(SOURCE),
        "source_sha256": sha256(SOURCE),
        "source_rows": int(len(source)),
        "selection_rule": "premium_total_mn and market_share_pct are both non-missing",
        "excluded_rows": int(len(excluded)),
        "excluded_interpretation": "blank vendor template or missing value; never recoded as zero, entry, or exit",
        "output": str(OUTPUT),
        "output_sha256": sha256(OUTPUT),
        "output_rows": int(len(observed)),
        "unit": "insurer code × regulatory region × year",
        "key": key,
        "key_is_unique": True,
        "years": [int(observed.year.min()), int(observed.year.max())],
        "insurers": int(observed.insurer_code.nunique()),
        "regions": int(observed.region.nunique()),
        "zero_premium_records": int((observed.premium_total_mn == 0).sum()),
        "negative_premium_records": int((observed.premium_total_mn < 0).sum()),
        "yearly_coverage": yearly,
        "status": "analysis_input_pending_weather_boundary_and_official_field_validation",
    }
    MANIFEST.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    README.write_text(
        "# 财险公司—监管地区观察到的业务记录面板（v1）\n\n"
        "该文件从既有 INSD 市场份额候选层只读构建。观察单位是公司代码—监管地区—年度，"
        "期间为 2005–2024。只有保费与市场份额同时有数值的记录进入本文件；"
        "未进入的空白模板/缺失记录被登记在 manifest 中，不能解释为零业务、进入或退出。\n\n"
        f"- 有效记录：{len(observed):,} 条；公司：{observed.insurer_code.nunique()} 家；监管地区：{observed.region.nunique()} 个。\n"
        "- 唯一键：`year region insurer_code`。\n"
        "- 保费单位为百万元，市场份额单位为百分比。零值和负值标志保留，不作静默处理。\n"
        "- 此面板尚未匹配天气，不能用于回归。5 个计划单列市须拥有独立天气边界，不能并入所属省份。\n",
        encoding="utf-8",
    )
    print(json.dumps({"output": str(OUTPUT), "manifest": str(MANIFEST), "rows": len(observed)}, ensure_ascii=False))


if __name__ == "__main__":
    main()
