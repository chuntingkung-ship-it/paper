#!/usr/bin/env python3
"""Audit Table 5--9 structure, hashes, and result-registry role consistency.

Read-only QA: this script does not alter result files or upgrade
post-treatment diagnostics into causal evidence.
"""
from __future__ import annotations

import csv
import hashlib
import json
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[1]
PACKAGE = PROJECT / "04_outputs" / "论文级实证包_极端降雨与财险城市市场份额重配_20260820"
REGISTRY = PACKAGE / "final_result_registry.json"
OUT = PACKAGE / "table_qa_table5_9.json"

TABLES = {
    "Table_5_mechanism_decomposition.csv": {
        "roles": {"physical-risk validation", "scale decomposition", "quantity decomposition", "price decomposition", "market-boundary"},
        "boundary": "post-shock claims are timing diagnostics; aggregate rate is not a contract quote",
    },
    "Table_6_theory_heterogeneity.csv": {
        "roles": {"theory-led heterogeneity"},
        "boundary": "capacity-consistent heterogeneity is not proof of a capital mechanism",
    },
    "Table_7_reverse_causality.csv": {
        "roles": {"reverse-causality diagnostic", "timing placebo"},
        "boundary": "placebo and lagged outcome checks do not establish exogeneity",
    },
    "Table_8_cross_source_iv.csv": {
        "roles": {"cross-source measurement comparison"},
        "boundary": "NASA/MERRA-2 is measurement sensitivity only, not an admissible IV",
    },
    "Table_9_design_stress_tests.csv": {
        "roles": {"common-sample stress test", "city-trend stress test", "pre-shock relationship stress test", "first-difference stress test", "total-rain comparator", "log-odds stress test"},
        "boundary": "stress tests do not upgrade the estimand beyond conditional association",
    },
}


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def main() -> int:
    registry = json.loads(REGISTRY.read_text(encoding="utf-8"))
    result_rows = registry.get("results", [])
    audits = []
    overall = True
    for name, spec in TABLES.items():
        path = PACKAGE / name
        item = {
            "file": name,
            "exists": path.exists(),
            "sha256": None,
            "rows": 0,
            "columns": [],
            "registry_rows": 0,
            "registry_roles": [],
            "missing_roles": [],
            "status": "fail",
            "boundary": spec["boundary"],
        }
        if path.exists():
            item["sha256"] = sha256(path)
            with path.open(newline="", encoding="utf-8-sig") as handle:
                reader = csv.DictReader(handle)
                item["columns"] = reader.fieldnames or []
                table_rows = list(reader)
            item["rows"] = len(table_rows)
            matched = [row for row in result_rows if row.get("table") == name]
            item["registry_rows"] = len(matched)
            item["registry_roles"] = sorted({row.get("role") for row in matched if row.get("role")})
            item["missing_roles"] = sorted(spec["roles"] - set(item["registry_roles"]))
            item["status"] = "pass" if item["rows"] > 0 and item["registry_rows"] > 0 and not item["missing_roles"] else "fail"
        overall = overall and item["status"] == "pass"
        audits.append(item)
    output = {
        "generated_by": "03_code/143_audit_table5_9_qa.py",
        "package": str(PACKAGE),
        "status": "pass" if overall else "fail",
        "tables": audits,
        "scope_note": "Read-only structural and registry-role QA; no causal upgrade.",
    }
    OUT.write_text(json.dumps(output, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(output, ensure_ascii=False, indent=2))
    return 0 if overall else 1


if __name__ == "__main__":
    raise SystemExit(main())
