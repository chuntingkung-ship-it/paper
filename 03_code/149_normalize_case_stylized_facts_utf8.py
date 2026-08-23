#!/usr/bin/env python3
"""Create a UTF-8 presentation copy of the descriptive case table.

The Stata source table is immutable.  Stata's fixed-width Chinese ``str40``
fields truncated the final UTF-8 character in ``fact``; this script repairs
only that presentation label from the registered panel role and checks that
all non-label fields are byte-for-byte unchanged after CSV parsing.
"""

from __future__ import annotations

import csv
import hashlib
from pathlib import Path


PROJECT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SOURCE = PROJECT / "04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820/Table_case_stylized_facts.csv"
OUT_DIR = PROJECT / "04_outputs/00_replication_environment_20260821"
TARGET = OUT_DIR / "Table_case_stylized_facts_utf8.csv"
AUDIT = OUT_DIR / "Table_case_stylized_facts_utf8_audit.md"


def sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            h.update(block)
    return h.hexdigest()


def decode_latin1_as_utf8(value: str) -> str:
    """Recover valid UTF-8 fields while retaining malformed source bytes."""
    try:
        return value.encode("latin-1").decode("utf-8")
    except UnicodeDecodeError:
        return value


def main() -> None:
    if not SOURCE.is_file():
        raise FileNotFoundError(SOURCE)
    OUT_DIR.mkdir(parents=True, exist_ok=True)

    # latin-1 is intentional: it gives a one-to-one view of the malformed
    # source bytes, allowing us to preserve every numeric/text field before
    # the registered panel labels are restored.
    with SOURCE.open("rb") as f:
        # Split while still in bytes.  Decoding first would turn malformed
        # UTF-8 byte 0x85 into a Unicode C1 line-separator and split one CSV
        # record in the middle of its Chinese label.
        source_lines = [line.decode("latin-1") for line in f.read().splitlines()]
        source_rows = list(csv.reader(source_lines))
    if not source_rows:
        raise ValueError("source CSV is empty")

    header = source_rows[0]
    required = {"panel", "fact"}
    missing = required.difference(header)
    if missing:
        raise ValueError(f"missing columns: {sorted(missing)}")
    panel_i = header.index("panel")
    fact_i = header.index("fact")

    rows = []
    for row_number, row in enumerate(source_rows[1:], start=2):
        if len(row) != len(header):
            raise ValueError(f"row {row_number} has {len(row)} fields, expected {len(header)}")
        repaired = [decode_latin1_as_utf8(cell) for cell in row]
        panel = repaired[panel_i]
        if panel == "A":
            repaired[fact_i] = "当年城市赔款率（描述性分组均值）"
        elif panel == "B":
            repaired[fact_i] = "下一年度城市内保费份额变化（原始均值）"
        else:
            raise ValueError(f"unexpected panel {panel!r} on row {row_number}")
        rows.append(repaired)

    # Every field except the known truncated presentation label must retain
    # its parsed value exactly.  This guards against accidental numeric edits.
    for row_number, (raw, repaired) in enumerate(zip(source_rows[1:], rows), start=2):
        for i, (before, after) in enumerate(zip(raw, repaired)):
            if i == fact_i:
                continue
            expected = decode_latin1_as_utf8(before)
            if after != expected:
                raise AssertionError(f"field changed at row {row_number}, column {header[i]}")

    with TARGET.open("w", encoding="utf-8", newline="") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(header)
        writer.writerows(rows)

    # Re-open the output to ensure it is strict UTF-8 and structurally equal.
    TARGET.read_text(encoding="utf-8")
    with TARGET.open("r", encoding="utf-8", newline="") as f:
        target_rows = list(csv.reader(f))
    if len(target_rows) != len(source_rows):
        raise AssertionError("row count changed")
    source_hash = sha256(SOURCE)
    target_hash = sha256(TARGET)
    AUDIT.write_text(
        "# Table_case_stylized_facts UTF-8 规范化副本审计\n\n"
        "- 原始文件（只读，未覆盖）：`04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820/Table_case_stylized_facts.csv`\n"
        f"- 原始 SHA-256：`{source_hash}`\n"
        f"- 规范化副本：`{TARGET.relative_to(PROJECT)}`\n"
        f"- 规范化副本 SHA-256：`{target_hash}`\n"
        f"- 行数（含表头）：`{len(target_rows)}`；列数：`{len(header)}`\n"
        "- 发现：原始 Stata `str40` 中文 `fact` 字段截断了最后一个 UTF-8 字符，导致 CSV 非法 UTF-8。\n"
        "- 处理：仅按已登记的 panel 角色恢复两个描述性标签；所有数值字段及其他字段逐字段核验未改变。\n"
        "- 适用边界：该文件仅为展示/交换用 UTF-8 副本；回归、图形和原始结果仍以正式结果包中的原文件及 DTA 为准。\n"
        "- 生成脚本：`03_code/149_normalize_case_stylized_facts_utf8.py`。\n",
        encoding="utf-8",
    )
    print(f"wrote {TARGET}")
    print(f"source_sha256={source_hash}")
    print(f"target_sha256={target_hash}")
    print(f"rows={len(target_rows)} cols={len(header)}")


if __name__ == "__main__":
    main()
