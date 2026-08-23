#!/usr/bin/env python3
"""Build auditable Stata layers from the immutable INSD property-insurance Excel files.

This is a conversion and QA step only. It never changes the raw bundle and it
does not merge weather, drop duplicate keys, or recode economic values.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
from datetime import datetime, timezone
from pathlib import Path

import pandas as pd


RAW_ROOT_DEFAULT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/保险数据")

COMMON_LOCAL = {
    "年份": "year", "省份": "province", "城市": "city",
    "保险公司代码": "insurer_code", "保险公司名称": "insurer_name", "单位": "unit",
    "1.保费收入合计": "premium_total_mn", "1.1企业财产保险": "premium_corp_property_mn",
    "1.2机动车辆保险": "premium_motor_mn", "1.3货物运输保险": "premium_cargo_mn",
    "1.4责任保险": "premium_liability_mn", "1.5工程保险": "premium_engineering_mn",
    "1.6信用保证保险": "premium_credit_guarantee_mn", "1.7农业保险": "premium_agriculture_mn",
    "1.8短期健康保险": "premium_short_health_mn", "1.9意外伤害保险": "premium_accident_mn",
    "1.10其他保险": "premium_other_mn", "2.储金": "deposit_mn",
    "3.赔款支出合计": "claims_total_mn", "3.1企业财产保险": "claims_corp_property_mn",
    "3.2机动车辆保险": "claims_motor_mn", "3.3货物运输保险": "claims_cargo_mn",
    "3.4责任保险": "claims_liability_mn", "3.5工程保险": "claims_engineering_mn",
    "3.6信用保证保险": "claims_credit_guarantee_mn", "3.7农业保险": "claims_agriculture_mn",
    "3.8短期健康保险": "claims_short_health_mn", "3.9意外伤害保险": "claims_accident_mn",
    "3.10其他财产保险": "claims_other_property_mn", "3.10其他保险": "claims_other_mn",
    "4.赔案件数（万件）": "claim_cases_10k", "5.未决赔款": "outstanding_claims_mn",
    "6.保险金额（亿元）": "insured_amount_100m", "6.保险金额(亿元)": "insured_amount_100m",
}

# The local and company editions use different labels for two otherwise
# comparable fields.  Keep their mappings explicit rather than accepting a
# missing column as an interchangeable synonym.
LOCAL_CITY_MAPPING = {
    key: value for key, value in COMMON_LOCAL.items()
    if key not in {"3.10其他保险", "6.保险金额(亿元)"}
}
BRANCH_MAPPING = {
    key: value for key, value in COMMON_LOCAL.items()
    if key not in {"省份", "城市", "3.10其他财产保险", "6.保险金额（亿元）"}
} | {"分公司": "branch_name"}

VARIABLE_LABELS = {
    "year": "年份", "province": "省份", "city": "城市", "region": "地区",
    "insurer_code": "保险公司代码（保留字符串）", "insurer_name": "保险公司名称",
    "branch_name": "分公司", "unit": "原始金额单位", "source_excel_row": "原始 Excel 行号",
    "is_subtotal_or_total": "原始行含小计、合计、总计或汇总", "duplicate_key_n": "分析键出现次数",
    "is_duplicate_key": "分析键是否重复（尚未去重）", "premium_total_mn": "保费收入合计（百万元）",
    "claims_total_mn": "赔款支出合计（百万元）", "insured_amount_100m": "保险金额（亿元）",
    "claim_cases_10k": "赔案件数（万件）", "outstanding_claims_mn": "未决赔款（百万元）",
    "market_share_pct": "市场份额（%）",
}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def text_value(value) -> str:
    if pd.isna(value):
        return ""
    return str(value).replace("\ufeff", "").strip()


def code_value(value):
    raw = text_value(value)
    if not raw:
        return pd.NA
    if re.fullmatch(r"\d+(?:\.0+)?", raw):
        return raw.split(".")[0].zfill(6)
    return raw


def subtotal_flag(frame: pd.DataFrame) -> pd.Series:
    fields = [name for name in ("insurer_name", "province", "city", "region", "branch_name") if name in frame.columns]
    contents = frame[fields].fillna("").astype(str).agg(" ".join, axis=1)
    return contents.str.contains(r"小计|合计|总计|汇总", regex=True, na=False).astype("int8")


def ensure_columns(frame: pd.DataFrame, expected: list[str], source: Path) -> None:
    missing = [name for name in expected if name not in frame.columns]
    if missing:
        raise ValueError(f"{source.name} 缺少预期字段：{missing}")


def stata_write(frame: pd.DataFrame, path: Path, labels: dict[str, str]) -> None:
    variable_labels = {key: value for key, value in labels.items() if key in frame.columns}
    frame.to_stata(path, write_index=False, version=118, variable_labels=variable_labels)


def build_one(config: dict, raw_root: Path, output_root: Path) -> list[dict]:
    source = raw_root / config["relative_path"]
    source_frame = pd.read_excel(source)
    ensure_columns(source_frame, list(config["mapping"]), source)
    frame = source_frame.rename(columns=config["mapping"])[list(dict.fromkeys(config["mapping"].values()))].copy()
    frame.insert(0, "source_excel_row", range(2, len(frame) + 2))
    for column in config.get("string_columns", []):
        frame[column] = frame[column].map(text_value).replace("", pd.NA).astype("string")
    if "insurer_code" in frame.columns:
        frame["insurer_code"] = frame["insurer_code"].map(code_value).astype("string")
    for column in config.get("numeric_columns", []):
        frame[column] = pd.to_numeric(frame[column], errors="coerce")
    frame["is_subtotal_or_total"] = subtotal_flag(frame)
    key_columns = config["key_columns"]
    detail_mask = frame["is_subtotal_or_total"].eq(0)
    frame["duplicate_key_n"] = 0
    frame.loc[detail_mask, "duplicate_key_n"] = frame.loc[detail_mask].groupby(key_columns, dropna=False)[key_columns[0]].transform("size")
    frame["duplicate_key_n"] = frame["duplicate_key_n"].astype("int32")
    frame["is_duplicate_key"] = ((frame["duplicate_key_n"] > 1) & detail_mask).astype("int8")
    for column in ("premium_total_mn", "claims_total_mn", "insured_amount_100m"):
        if column in frame.columns:
            frame[f"{column}_is_zero"] = frame[column].eq(0).astype("int8")
            frame[f"{column}_is_negative"] = frame[column].lt(0).astype("int8")
            VARIABLE_LABELS[f"{column}_is_zero"] = f"{VARIABLE_LABELS.get(column, column)}是否为零"
            VARIABLE_LABELS[f"{column}_is_negative"] = f"{VARIABLE_LABELS.get(column, column)}是否为负"

    output_root.mkdir(parents=True, exist_ok=True)
    staging = output_root / f"{config['slug']}_staging_v1.dta"
    candidate = output_root / f"{config['slug']}_analysis_candidate_v1.dta"
    stata_write(frame, staging, VARIABLE_LABELS)
    candidate_frame = frame.loc[detail_mask].copy()
    stata_write(candidate_frame, candidate, VARIABLE_LABELS)
    return [
        {
            "kind": "staging", "path": str(staging), "rows": int(len(frame)), "sha256": sha256(staging),
            "purpose": "保留小计/合计标记的逐表中间层；不得直接用于回归",
        },
        {
            "kind": "analysis_candidate", "path": str(candidate), "rows": int(len(candidate_frame)), "sha256": sha256(candidate),
            "purpose": "已排除小计/合计但保留重复、零值和负值标记；仍不得直接用于回归",
        },
    ], frame, candidate_frame, source


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("--raw-root", type=Path, default=RAW_ROOT_DEFAULT)
    parser.add_argument("--output-root", type=Path, required=True)
    args = parser.parse_args()

    configurations = [
        {
            "slug": "insd_property_city_2005_2024",
            "relative_path": "各财产保险分公司业务统计表（地方版）/各财产保险分公司业务统计表（地方版）.xlsx",
            "mapping": LOCAL_CITY_MAPPING,
            "key_columns": ["year", "province", "city", "insurer_code"],
            "string_columns": ["province", "city", "insurer_name", "unit"],
            "numeric_columns": [name for name in LOCAL_CITY_MAPPING.values() if name not in {"year", "province", "city", "insurer_code", "insurer_name", "unit"}],
        },
        {
            "slug": "insd_property_market_share_2005_2024",
            "relative_path": "各省、自治区、直辖市、计划单列市财产保险公司市场份额表/各省、自治区、直辖市、计划单列市财产保险公司市场份额表.xlsx",
            "mapping": {"年份": "year", "保险公司代码": "insurer_code", "保险公司名称": "insurer_name", "地区": "region", "保费（百万元）": "premium_total_mn", "占比（%）": "market_share_pct"},
            "key_columns": ["year", "region", "insurer_code"],
            "string_columns": ["insurer_name", "region"],
            "numeric_columns": ["premium_total_mn", "market_share_pct"],
        },
        {
            "slug": "insd_property_branch_2005_2024",
            "relative_path": "各财产保险分公司业务统计表（公司版）/各财产保险分公司业务统计表（公司版）.xlsx",
            "mapping": BRANCH_MAPPING,
            "key_columns": ["year", "branch_name", "insurer_code"],
            "string_columns": ["insurer_name", "branch_name", "unit"],
            "numeric_columns": [name for name in BRANCH_MAPPING.values() if name not in {"year", "province", "city", "insurer_code", "insurer_name", "unit", "branch_name"}],
        },
        {
            "slug": "insd_property_national_2008_2023",
            "relative_path": "各财产保险公司业务统计表（全国版）/各财产保险公司业务统计表（全国版）.xlsx",
            "mapping": {"年份": "year", "保险公司代码": "insurer_code", "保险公司名称": "insurer_name", "单位": "unit", "1.保费收入合计": "premium_total_mn", "4.赔付支出": "claims_total_mn", "5.赔案件数（万件）": "claim_cases_10k", "6.未决赔款": "outstanding_claims_mn", "7.保险金额（亿元）": "insured_amount_100m"},
            "key_columns": ["year", "insurer_code"],
            "string_columns": ["insurer_name", "unit"],
            "numeric_columns": ["premium_total_mn", "claims_total_mn", "claim_cases_10k", "outstanding_claims_mn", "insured_amount_100m"],
        },
    ]

    manifest = {
        "created_at": datetime.now(timezone.utc).isoformat(),
        "pipeline": "build_insd_property_stata_layers.py",
        "scope": "format conversion and row-level QA only; no weather merge, no duplicate removal, no sample selection beyond separately materialized subtotal-excluded candidate layers",
        "raw_root": str(args.raw_root),
        "outputs": [],
        "source_tables": [],
    }
    for config in configurations:
        outputs, full_frame, candidate_frame, source = build_one(config, args.raw_root, args.output_root)
        manifest["outputs"].extend(outputs)
        key_sizes = candidate_frame.groupby(config["key_columns"], dropna=False).size()
        duplicate_key_sizes = key_sizes[key_sizes > 1]
        manifest["source_tables"].append({
            "source_path": str(source), "source_sha256": sha256(source), "staging_rows": int(len(full_frame)),
            "analysis_candidate_rows": int(len(candidate_frame)), "key_columns": config["key_columns"],
            "subtotal_or_total_rows": int(full_frame["is_subtotal_or_total"].sum()),
            "duplicate_key_groups_candidate": int(len(duplicate_key_sizes)),
            "rows_in_duplicate_key_groups_candidate": int((candidate_frame["duplicate_key_n"] > 1).sum()),
            "duplicate_excess_rows_candidate": int((duplicate_key_sizes - 1).sum()),
        })
    manifest_path = args.output_root / "stata_layer_manifest_v1.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
