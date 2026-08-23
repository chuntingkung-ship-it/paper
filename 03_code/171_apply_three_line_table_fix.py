#!/usr/bin/env python3
"""Apply a narrowly scoped three-line-table OOXML fix to an existing DOCX.

The manuscript content, fonts, paragraph styles, formulas, and pagination are
left untouched.  Only table look flags and whitespace in table labels are
normalized.  The source and destination are explicit so the edit is
recoverable and auditable.
"""
from __future__ import annotations

from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile
from lxml import etree

W = "http://schemas.openxmlformats.org/wordprocessingml/2006/main"
NS = {"w": W}
qn = lambda local: f"{{{W}}}{local}"

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/deliverables_20260823_long_authority_rewrite/雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_长篇投稿稿.docx"
OUT = ROOT / "05_manuscript/deliverables_20260823_long_authority_rewrite/雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_长篇投稿稿_三线表修正版.docx"

def clean_text(text: str) -> str:
    # Only labels/notes in table cells are changed; body prose is not touched.
    text = text.replace("（ P99 ）", "（P99）").replace("（ P95 ）", "（P95）")
    text = text.replace("（ 50 mm ）", "（50 mm）")
    text = text.replace("（ P99）", "（P99）").replace("（P99 ）", "（P99）")
    text = text.replace("（ P95）", "（P95）").replace("（P95 ）", "（P95）")
    text = text.replace("（ 50 mm）", "（50 mm）").replace("（50 mm ）", "（50 mm）")
    return text

def patch_document(xml: bytes) -> bytes:
    root = etree.fromstring(xml)
    for tbl in root.xpath(".//w:tbl", namespaces=NS):
        pr = tbl.find("w:tblPr", NS)
        if pr is None:
            continue
        look = pr.find("w:tblLook", NS)
        if look is None:
            look = etree.Element(qn("tblLook"))
            pr.append(look)
        # Do not bind to TableNormal/TableGrid.  Disable conditional banding
        # while retaining the explicit top/header/bottom cell rules.
        look.set(qn("firstRow"), "0")
        look.set(qn("lastRow"), "0")
        look.set(qn("firstColumn"), "0")
        look.set(qn("lastColumn"), "0")
        look.set(qn("noHBand"), "1")
        look.set(qn("noVBand"), "1")
        look.set(qn("val"), "0000")
        # Explicitly nil table-level interior/vertical rules.  Cell-level
        # rules are preserved and remain the sole top/header/bottom lines.
        borders = pr.find("w:tblBorders", NS)
        if borders is None:
            borders = etree.SubElement(pr, qn("tblBorders"))
        for edge in ("top", "left", "bottom", "right", "insideH", "insideV"):
            node = borders.find(f"w:{edge}", NS)
            if node is None:
                node = etree.SubElement(borders, qn(edge))
            node.set(qn("val"), "nil")

        # Apply the actual three-line rule at cell level.  Word tables often
        # inherit a full grid from Table Grid; table-level nil borders alone
        # do not suppress those explicit tcBorders.  Keep only: top rule of
        # the first row, midrule under the header row, and bottom rule of the
        # last row.  All vertical and interior horizontal rules are nil.
        rows = tbl.xpath("./w:tr", namespaces=NS)
        nrows = len(rows)
        for ridx, row in enumerate(rows):
            cells = row.xpath("./w:tc", namespaces=NS)
            for cidx, cell in enumerate(cells):
                tcpr = cell.find("w:tcPr", NS)
                if tcpr is None:
                    tcpr = etree.Element(qn("tcPr"))
                    cell.insert(0, tcpr)
                tcb = tcpr.find("w:tcBorders", NS)
                if tcb is None:
                    tcb = etree.SubElement(tcpr, qn("tcBorders"))
                for edge in ("top", "bottom", "left", "right", "insideH", "insideV"):
                    node = tcb.find(f"w:{edge}", NS)
                    if node is None:
                        node = etree.SubElement(tcb, qn(edge))
                    node.set(qn("val"), "nil")
                    node.attrib.pop(qn("sz"), None)
                    node.attrib.pop(qn("space"), None)
                    node.attrib.pop(qn("color"), None)
                if ridx == 0:
                    tcb.find("w:top", NS).set(qn("val"), "single")
                    tcb.find("w:top", NS).set(qn("sz"), "12")
                if ridx == 0:  # header separator (midrule)
                    tcb.find("w:bottom", NS).set(qn("val"), "single")
                    tcb.find("w:bottom", NS).set(qn("sz"), "8")
                if ridx == nrows - 1:
                    tcb.find("w:bottom", NS).set(qn("val"), "single")
                    tcb.find("w:bottom", NS).set(qn("sz"), "12")
    # Normalize only runs within tables.  This fixes labels split by a CSV
    # export without changing the manuscript's narrative text.
    for tbl in root.xpath(".//w:tbl", namespaces=NS):
        for run_text in tbl.xpath(".//w:t", namespaces=NS):
            if run_text.text:
                run_text.text = clean_text(run_text.text)
    return etree.tostring(root, xml_declaration=True, encoding="UTF-8", standalone=True)

def main() -> None:
    OUT.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(SRC) as zin, ZipFile(OUT, "w", ZIP_DEFLATED) as zout:
        for item in zin.infolist():
            data = zin.read(item.filename)
            if item.filename == "word/document.xml":
                data = patch_document(data)
            zout.writestr(item, data)
    print(OUT)

if __name__ == "__main__":
    main()
