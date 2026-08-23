#!/usr/bin/env python3
"""Audit the final DOCX for the journal three-line-table convention."""
from pathlib import Path
import argparse
from zipfile import ZipFile
from lxml import etree

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
DEFAULT_DOCX = ROOT / "05_manuscript/deliverables_20260822_three_line_final/雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_三线表正式版.docx"
W = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"
NS = {"w": W}
qn = lambda x: f"{{{W}}}{x}"

def vals(row, edge):
    out = []
    for cell in row.xpath("./w:tc", namespaces=NS):
        tcpr = cell.find("w:tcPr", NS)
        borders = tcpr.find("w:tcBorders", NS) if tcpr is not None else None
        node = borders.find(f"w:{edge}", NS) if borders is not None else None
        out.append(node.get(qn("val")) if node is not None else "missing")
    return sorted(set(out))

def main():
    parser = argparse.ArgumentParser(description="Audit a DOCX against the Chinese three-line-table convention.")
    parser.add_argument("--input", type=Path, default=DEFAULT_DOCX, help="DOCX to audit")
    parser.add_argument("--output", type=Path, default=None, help="Markdown audit path (default: alongside input)")
    args = parser.parse_args()
    DOCX = args.input.expanduser().resolve()
    OUT = (args.output.expanduser().resolve() if args.output else DOCX.parent / "three_line_table_audit.md")
    with ZipFile(DOCX) as z:
        root = etree.fromstring(z.read("word/document.xml"))
    tables = root.xpath(".//w:tbl", namespaces=NS)
    lines = ["# 三线表审计", "", "审计对象：`%s`" % DOCX.name, "", "|表号|表头|行数|顶线|表头线|底线|竖线/内部线|结论|", "|---|---|---:|---|---|---|---|---|"]
    failures = []
    for i, tbl in enumerate(tables, 1):
        rows = tbl.xpath("./w:tr", namespaces=NS)
        header = "；".join("".join(tc.xpath(".//w:t/text()", namespaces=NS)) for tc in rows[0].xpath("./w:tc", namespaces=NS))
        top = vals(rows[0], "top")
        mid = vals(rows[0], "bottom")
        bottom = vals(rows[-1], "bottom")
        interior = []
        for row in rows:
            for edge in ("left", "right", "insideH", "insideV"):
                v = vals(row, edge)
                if any(x not in ("nil", "missing") for x in v):
                    interior.append(edge + "=" + ",".join(v))
        ok = top == ["single"] and mid == ["single"] and bottom == ["single"] and not interior
        if not ok:
            failures.append(i)
        lines.append("|表%d|%s|%d|%s|%s|%s|%s|%s|" % (i, header, len(rows), ",".join(top), ",".join(mid), ",".join(bottom), "无" if not interior else ";".join(interior), "通过" if ok else "失败"))
    lines += ["", "结论：" + (f"{len(tables)}张表均仅保留首行顶线、表头分隔线和末行底线；无左右边框、内部横线和内部竖线。" if not failures else "失败表号：" + ",".join(map(str, failures)))]
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(OUT)
    raise SystemExit(1 if failures else 0)

if __name__ == "__main__":
    main()
