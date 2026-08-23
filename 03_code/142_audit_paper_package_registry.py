#!/usr/bin/env python3
"""Audit the paper-package table inventory without changing model outputs."""
from __future__ import annotations

import csv
import hashlib
import json
from pathlib import Path


PROJECT = Path(__file__).resolve().parents[1]
PACKAGE = PROJECT / "04_outputs" / "论文级实证包_极端降雨与财险城市市场份额重配_20260820"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def csv_shape(path: Path) -> dict[str, int]:
    with path.open(newline="", encoding="utf-8-sig") as f:
        rows = list(csv.reader(f))
    return {"rows": len(rows), "columns_max": max((len(r) for r in rows), default=0)}


def main() -> None:
    required = [
        f"Table_{i}_{name}.csv"
        for i, name in [
            (0, "summary_statistics"),
            (1, "main_results"),
            (2, "discriminating_tests"),
            (3, "channel_and_heterogeneity"),
            (4, "share_robustness"),
            (5, "mechanism_decomposition"),
            (6, "theory_heterogeneity"),
            (7, "reverse_causality"),
            (8, "cross_source_iv"),
            (9, "design_stress_tests"),
        ]
    ]
    artifacts = []
    for name in required:
        path = PACKAGE / name
        item = {"file": name, "exists": path.exists()}
        if path.exists():
            item["sha256"] = sha256(path)
            item["shape"] = csv_shape(path)
        artifacts.append(item)

    qa = {
        "generated_by": "03_code/142_audit_paper_package_registry.py",
        "package": str(PACKAGE),
        "status": "pass" if all(x["exists"] for x in artifacts) else "fail_missing_artifact",
        "table_count": len(artifacts),
        "artifacts": artifacts,
        "scope_note": "Structural inventory and hashes only; does not upgrade exploratory or post-treatment diagnostics into causal evidence.",
    }
    out = PACKAGE / "paper_package_registry_audit_20260821.json"
    out.write_text(json.dumps(qa, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(qa, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
