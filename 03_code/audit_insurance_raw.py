#!/usr/bin/env python3
"""Read-only structural audit for the delivered insurance raw-data bundle.

The script never writes to the source directory.  It records file hashes,
archive-to-directory checks, and the usable structure of every workbook so
that a later construction pipeline has a reproducible raw-data boundary.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import subprocess
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

from openpyxl import load_workbook


KEY_FILES = {
    "各财产保险分公司业务统计表（地方版）.xlsx": {
        "unit": "保险公司—省份—城市—年度",
        "keys": ["年份", "省份", "城市", "保险公司代码"],
        "metrics": ["1.保费收入合计", "3.赔款支出合计", "6.保险金额（亿元）"],
    },
    "各省、自治区、直辖市、计划单列市财产保险公司市场份额表.xlsx": {
        "unit": "保险公司—地区—年度",
        "keys": ["年份", "地区", "保险公司代码"],
        "metrics": ["保费（百万元）", "占比（%）"],
    },
    "各财产保险分公司业务统计表（公司版）.xlsx": {
        "unit": "保险公司—分公司—年度（地区名称需另行映射）",
        "keys": ["年份", "分公司", "保险公司代码"],
        "metrics": ["1.保费收入合计", "3.赔款支出合计", "6.保险金额(亿元)"],
    },
    "各财产保险公司业务统计表（全国版）.xlsx": {
        "unit": "保险公司—年度",
        "keys": ["年份", "保险公司代码"],
        "metrics": ["1.保费收入合计", "4.赔付支出", "7.保险金额（亿元）"],
    },
}


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def compact(value):
    if value is None:
        return None
    return str(value).replace("\ufeff", "").strip()


def is_detail_total(row: dict) -> bool:
    text = " ".join(compact(v) or "" for v in row.values())
    return any(term in text for term in ("小计", "合计", "总计", "汇总"))


def choose_header(rows):
    best_i, best_score = None, -1
    probes = {"年份", "保险公司代码", "保险公司名称", "省份", "城市", "地区"}
    for i, row in enumerate(rows[:8]):
        values = {compact(v) for v in row if compact(v)}
        score = len(probes & values)
        if score > best_score:
            best_i, best_score = i, score
    return best_i, best_score


def metric_index(header, candidates):
    normalized = {compact(v).replace("（", "(").replace("）", ")"): i for i, v in enumerate(header) if compact(v)}
    result = {}
    for candidate in candidates:
        target = candidate.replace("（", "(").replace("）", ")")
        if target in normalized:
            result[candidate] = normalized[target]
    return result


def audit_workbook(path: Path) -> dict:
    config = KEY_FILES.get(path.name)
    book = load_workbook(path, read_only=True, data_only=True)
    result = {
        "path": str(path),
        "bytes": path.stat().st_size,
        "sha256": sha256(path),
        "sheets": [],
        "key_file_role": config["unit"] if config else None,
    }
    for sheet in book.worksheets:
        first_rows = list(sheet.iter_rows(min_row=1, max_row=min(sheet.max_row, 8), values_only=True))
        header_row, header_score = choose_header(first_rows)
        header = [compact(v) for v in first_rows[header_row]] if header_row is not None else []
        summary = {
            "name": sheet.title,
            "declared_rows": sheet.max_row,
            "declared_columns": sheet.max_column,
            "header_excel_row": header_row + 1 if header_row is not None else None,
            "header_match_score": header_score,
            "header": header,
        }
        if config and header_score >= 2:
            indices = {name: header.index(name) for name in config["keys"] if name in header}
            found_metrics = metric_index(header, config["metrics"])
            metric_stats = {name: {"nonmissing": 0, "missing": 0, "zero": 0, "negative": 0} for name in found_metrics}
            metric_stats_by_year = {name: {} for name in found_metrics}
            years, firms, provinces, cities, regions = set(), set(), set(), set(), set()
            key_counts, year_counts, unit_counts, detail_rows, total_rows = Counter(), Counter(), Counter(), 0, 0
            for values in sheet.iter_rows(min_row=header_row + 2, values_only=True):
                row = {header[i]: values[i] if i < len(values) else None for i in range(len(header)) if header[i]}
                if not any(v is not None and compact(v) != "" for v in values):
                    continue
                if is_detail_total(row):
                    total_rows += 1
                    continue
                detail_rows += 1
                year_value = compact(values[indices["年份"]]) if "年份" in indices else None
                if year_value:
                    year_counts[year_value] += 1
                if "单位" in header:
                    unit_value = compact(values[header.index("单位")])
                    if unit_value:
                        unit_counts[unit_value] += 1
                for field, destination in (("年份", years), ("保险公司代码", firms), ("省份", provinces), ("城市", cities), ("地区", regions)):
                    if field in indices and values[indices[field]] is not None:
                        destination.add(compact(values[indices[field]]))
                if len(indices) == len(config["keys"]):
                    key = tuple(compact(values[indices[k]]) for k in config["keys"])
                    key_counts[key] += 1
                for metric, idx in found_metrics.items():
                    value = values[idx] if idx < len(values) else None
                    if value is None or compact(value) == "":
                        metric_stats[metric]["missing"] += 1
                        if year_value:
                            metric_stats_by_year[metric].setdefault(year_value, {"nonmissing": 0, "missing": 0, "zero": 0, "negative": 0})["missing"] += 1
                        continue
                    metric_stats[metric]["nonmissing"] += 1
                    if year_value:
                        metric_stats_by_year[metric].setdefault(year_value, {"nonmissing": 0, "missing": 0, "zero": 0, "negative": 0})["nonmissing"] += 1
                    try:
                        number = float(value)
                    except (TypeError, ValueError):
                        continue
                    if number == 0:
                        metric_stats[metric]["zero"] += 1
                        if year_value:
                            metric_stats_by_year[metric][year_value]["zero"] += 1
                    if number < 0:
                        metric_stats[metric]["negative"] += 1
                        if year_value:
                            metric_stats_by_year[metric][year_value]["negative"] += 1
            summary["detail_rows"] = detail_rows
            summary["subtotal_or_total_rows"] = total_rows
            summary["year_min"] = min(years) if years else None
            summary["year_max"] = max(years) if years else None
            summary["year_count"] = len(years)
            summary["detail_rows_by_year"] = dict(sorted(year_counts.items()))
            summary["unit_value_counts"] = dict(unit_counts.most_common())
            summary["firm_count"] = len(firms)
            summary["province_count"] = len(provinces)
            summary["city_count"] = len(cities)
            summary["region_count"] = len(regions)
            summary["duplicate_full_keys"] = sum(v - 1 for v in key_counts.values() if v > 1)
            summary["duplicate_key_groups"] = sum(1 for v in key_counts.values() if v > 1)
            summary["duplicate_key_examples"] = [
                {"key": list(key), "row_count": count}
                for key, count in key_counts.items() if count > 1
            ][:10]
            summary["metric_stats"] = metric_stats
            summary["metric_stats_by_year"] = {key: dict(sorted(value.items())) for key, value in metric_stats_by_year.items()}
            summary["missing_required_keys"] = [key for key in config["keys"] if key not in indices]
        result["sheets"].append(summary)
    book.close()
    return result


def archive_contents(path: Path):
    if path.suffix.lower() == ".zip":
        command = ["unzip", "-Z1", str(path)]
    else:
        command = ["/opt/anaconda3/bin/bsdtar", "-tf", str(path)]
    # ZIP filenames can use a legacy Chinese code page; preserve a listing even
    # when the platform cannot decode that code page as UTF-8.
    completed = subprocess.run(command, check=False, capture_output=True)
    stdout = completed.stdout.decode("utf-8", errors="replace")
    return {
        "path": str(path),
        "bytes": path.stat().st_size,
        "sha256": sha256(path),
        "reader_exit_code": completed.returncode,
        "contents": [line for line in stdout.splitlines() if line.strip()],
    }


def matched_extraction(archive_path: Path, archive: dict, directories: list[Path]) -> list[str]:
    archive_names = {Path(x).name for x in archive["contents"]}
    matches = []
    for folder in directories:
        files = {p.name for p in folder.iterdir() if p.is_file()}
        if archive_names and archive_names == files:
            matches.append(str(folder))
    # For legacy ZIP filenames the member names may be decoded with a wrong
    # code page.  The outer archive stem still identifies the delivered folder;
    # compare the member count and extension multiset rather than claiming a
    # false name mismatch.
    expected_folder = archive_path.parent / archive_path.stem
    if expected_folder.is_dir() and str(expected_folder) not in matches:
        directory_files = [p for p in expected_folder.iterdir() if p.is_file()]
        archive_extensions = sorted(Path(x).suffix.lower() for x in archive["contents"])
        directory_extensions = sorted(p.suffix.lower() for p in directory_files)
        if len(archive["contents"]) == len(directory_files) and archive_extensions == directory_extensions:
            matches.append(str(expected_folder))
    return matches


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--raw-root", type=Path, required=True)
    parser.add_argument("--output-json", type=Path, required=True)
    args = parser.parse_args()
    root = args.raw_root
    directories = [p for p in root.iterdir() if p.is_dir()]
    archives = [archive_contents(p) for p in sorted(root.iterdir()) if p.suffix.lower() in {".zip", ".7z"}]
    for archive in archives:
        archive_path = Path(archive["path"])
        archive["matching_extracted_directories"] = matched_extraction(archive_path, archive, directories)
    workbooks = [audit_workbook(p) for p in sorted(root.rglob("*.xlsx"))]
    output = {
        "audit_time": datetime.now(timezone.utc).isoformat(),
        "audit_scope": "read-only; source directory was not modified",
        "raw_root": str(root),
        "archives": archives,
        "workbooks": workbooks,
    }
    args.output_json.parent.mkdir(parents=True, exist_ok=True)
    args.output_json.write_text(json.dumps(output, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
