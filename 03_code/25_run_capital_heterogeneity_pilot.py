#!/usr/bin/env python3
"""Pilot capital-buffer heterogeneity with an explicit capital audit."""
from __future__ import annotations

import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd

PROJECT = Path(__file__).resolve().parents[1]
BASE = PROJECT / "04_outputs/公司监管地区业务配置_BOM平均效应pilot_v1"
PANEL = BASE / "pilot_sample_t_to_tplus1.dta"
NATIONAL = PROJECT / "02_data/processed/INSD_财险Stata中间层_v1/insd_property_national_2008_2023_analysis_candidate_v1.dta"
BALANCE = PROJECT.parent / "02_data/raw/保险数据/各保险公司资产负债表/各保险公司资产负债表.xlsx"
OUT = PROJECT / "04_outputs/公司监管地区业务配置_资本异质性pilot_v1"

sys.path.insert(0, str(PROJECT / "03_code"))
from importlib.util import module_from_spec, spec_from_file_location

spec = spec_from_file_location("pilot", PROJECT / "03_code/23_run_region_average_effect_pilot.py")
pilot = module_from_spec(spec)
spec.loader.exec_module(pilot)


def prepare_capital():
    nat = pd.read_stata(NATIONAL, convert_categoricals=False)
    nat["code"] = nat["insurer_code"].astype(str)
    natkeys = nat[["code", "year", "insurer_name"]].drop_duplicates()
    bal = pd.read_excel(BALANCE)
    bal = bal.rename(columns={"年份": "year", "保险公司代码": "code", "保险公司名称": "insurer_name", "资产总计": "assets", "所有者权益合计": "equity"})
    bal["code"] = bal["code"].astype(str)
    bal["assets"] = pd.to_numeric(bal["assets"], errors="coerce")
    bal["equity"] = pd.to_numeric(bal["equity"], errors="coerce")
    bal["cap_ratio"] = bal["equity"] / bal["assets"]
    exact = natkeys.merge(bal[["code", "year", "insurer_name", "assets", "equity", "cap_ratio"]], on=["code", "year", "insurer_name"], how="left", validate="one_to_one")
    exact = exact.rename(columns={"year": "capital_year"})
    return exact


def main():
    d = pd.read_stata(PANEL, convert_categoricals=False)
    d["insurer_code"] = d["insurer_code"].astype(str)
    cap = prepare_capital()
    d["capital_year"] = d["year"] - 1
    d = d.merge(cap[["code", "capital_year", "cap_ratio"]], left_on=["insurer_code", "capital_year"], right_on=["code", "capital_year"], how="left", validate="many_to_one")
    d = d.drop(columns=["code"])
    d["cap_missing"] = d["cap_ratio"].isna()
    d["cap_invalid_high"] = d["cap_ratio"] > 1
    d["cap_invalid_low"] = d["cap_ratio"] < -0.5
    # Explicitly exclude only accounting-support violations; do not silently repair them.
    valid = d.loc[d["cap_ratio"].notna() & ~d["cap_invalid_high"] & ~d["cap_invalid_low"]].copy()
    valid["cap_c"] = valid["cap_ratio"] - valid["cap_ratio"].mean()
    valid["rain_cap"] = valid["Rain_p99_365d"] * valid["cap_c"]
    valid["insurer_region"] = valid["insurer_code"] + "_" + valid["region"].astype(str)
    valid["insurer_year"] = valid["insurer_code"] + "_" + (valid["year"] + 1).astype(str)
    trends = [c for c in valid if c.startswith("trend__")]
    if not trends:
        valid["year_centered"] = valid["year"] - valid["year"].mean()
        for r in sorted(valid.region.unique()):
            valid[f"trend__{r}"] = valid.year_centered * (valid.region == r).astype(float)
        trends = [c for c in valid if c.startswith("trend__")]
    cols = ["y_next_asinh", "Rain_p99_365d", "rain_cap"] + trends + ["insurer_region", "insurer_year", "region", "insurer_code", "year", "cap_ratio"]
    x = valid[cols].dropna().reset_index(drop=True)
    res = pilot.fit(x, "y_next_asinh", ["Rain_p99_365d", "rain_cap"] + trends)
    rows = []
    for j, name in enumerate(["Rain_p99_365d", "rain_cap"]):
        rows.append({"term": name, "coef": float(res["beta"][j]), "se_region_cluster": float(res["se"][j]), "p_df_gminus1": float(res["p"][j])})
    audit = {
        "capital_source": str(BALANCE),
        "national_name_key_source": str(NATIONAL),
        "panel_rows": int(len(d)),
        "capital_matched_rows": int((~d.cap_missing).sum()),
        "capital_match_rate": float((~d.cap_missing).mean()),
        "valid_sample_rows": int(len(x)),
        "valid_regions": int(x.region.nunique()),
        "valid_insurers": int(x.insurer_code.nunique()),
        "invalid_high_rows_ratio_gt_1": int(d.cap_invalid_high.sum()),
        "invalid_low_rows_ratio_lt_minus_0_5": int(d.cap_invalid_low.sum()),
        "raw_ratio_summary": d.cap_ratio.describe().to_dict(),
        "valid_ratio_summary": valid.cap_ratio.describe().to_dict(),
        "terms": rows,
        "limitations": ["exact company-name key improves but does not complete capital contract", "coverage below full panel", "outlier rows excluded only by explicit accounting-support rule", "pilot not publication-ready"],
    }
    OUT.mkdir(parents=True, exist_ok=True)
    d.to_csv(OUT / "capital_merge_audit.csv.gz", index=False, compression="gzip")
    d.to_stata(OUT / "capital_merge_audit.dta", write_index=False, version=118)
    pd.DataFrame(rows).to_csv(OUT / "capital_heterogeneity_coefficients.csv", index=False)
    (OUT / "capital_heterogeneity_pilot.json").write_text(json.dumps(audit, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    (OUT / "资本异质性pilot结果.md").write_text("# 资本缓冲异质性 pilot\n\n" + json.dumps(audit, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(audit, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
