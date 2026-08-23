#!/usr/bin/env python3
"""Build the Chinese manuscript DOCX from frozen Markdown and verified result artifacts.

This script intentionally rebuilds the manuscript rather than editing the broken
early export.  It uses only the frozen 2005--2024 result package and the
claim-level citation ledger.  Every generated artifact is placed in the dated
deliverables directory so the previous DOCX remains a rollback point.
"""

from __future__ import annotations

import csv
import re
import shutil
from pathlib import Path

from docx import Document
from docx.enum.section import WD_ORIENT
from docx.enum.style import WD_STYLE_TYPE
from docx.enum.table import WD_ALIGN_VERTICAL, WD_TABLE_ALIGNMENT
from docx.enum.text import WD_ALIGN_PARAGRAPH, WD_BREAK, WD_LINE_SPACING
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Inches, Pt, RGBColor


ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
MANUSCRIPT = ROOT / "05_manuscript" / "02_manuscript_authorial_rewrite_v2.md"
RESULTS = ROOT / "04_outputs" / "论文级实证包_极端降雨与财险城市市场份额重配_20260820"
OUTDIR = ROOT / "05_manuscript" / "deliverables_20260822_authorial_rewrite_v2"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_重写版.docx"

# Songti SC is installed and has passed the local LibreOffice CJK render test.
# Do not replace it with a display-only macOS font without another render gate.
# Use the PostScript family name that LibreOffice resolves from the installed
# CJK TTC.  The earlier ``Songti SC``/``FandolSong`` names produced tofu boxes
# in headless rendering even though the fonts were visible to fontconfig.
ZH_FONT = "Source Han Serif SC VF"
ZH_FALLBACK = "Songti SC"
EN_FONT = "Times New Roman"
BLACK = "000000"
GRAY = "555555"
RULE = "707070"
LIGHT_RULE = "BFBFBF"


def set_east_asia_font(obj, zh=ZH_FONT, en=EN_FONT, all_zh=False):
    """Set every OOXML font slot explicitly and remove theme-font overrides."""
    rpr = obj._element.get_or_add_rPr()
    rfonts = rpr.rFonts
    if rfonts is None:
        rfonts = OxmlElement("w:rFonts")
        rpr.insert(0, rfonts)
    # LibreOffice on this macOS host ignores eastAsia when a mixed-script run
    # declares Times New Roman for ascii/hAnsi.  CJK-containing runs therefore
    # receive Songti in every font slot; pure Latin runs retain Times New Roman.
    west = zh if all_zh else en
    rfonts.set(qn("w:ascii"), west)
    rfonts.set(qn("w:hAnsi"), west)
    rfonts.set(qn("w:cs"), west)
    rfonts.set(qn("w:eastAsia"), zh)
    rfonts.set(qn("w:hint"), "eastAsia")
    # Theme attributes can win over explicit rFonts in LibreOffice, which made
    # CJK body text disappear in prior render attempts.  A manuscript style
    # must therefore have no theme-font fallbacks at either style or run level.
    for attr in ("asciiTheme", "hAnsiTheme", "eastAsiaTheme", "cstheme"):
        rfonts.attrib.pop(qn(f"w:{attr}"), None)


def set_run_font(run, size=12, bold=False, italic=False, color=BLACK, zh=ZH_FONT, en=EN_FONT):
    is_cjk = bool(re.search(r"[\u3400-\u9fff]", run.text or ""))
    run.font.name = zh if is_cjk else en
    run.font.size = Pt(size)
    run.bold = bold
    run.italic = italic
    run.font.color.rgb = RGBColor.from_string(color)
    set_east_asia_font(run, zh=zh, en=en, all_zh=is_cjk)


def set_page(section, landscape=False):
    # Chinese journal manuscript format: A4, not the python-docx Letter default.
    section.page_width = Cm(21.0)
    section.page_height = Cm(29.7)
    if landscape:
        section.orientation = WD_ORIENT.LANDSCAPE
        section.page_width, section.page_height = section.page_height, section.page_width
    section.top_margin = Cm(2.54)
    section.bottom_margin = Cm(2.54)
    section.left_margin = Cm(2.8)
    section.right_margin = Cm(2.8)
    section.header_distance = Cm(1.3)
    section.footer_distance = Cm(1.4)


def set_cell_margins(cell, top=70, start=90, bottom=70, end=90):
    tc_pr = cell._tc.get_or_add_tcPr()
    tc_mar = tc_pr.first_child_found_in("w:tcMar")
    if tc_mar is None:
        tc_mar = OxmlElement("w:tcMar")
        tc_pr.append(tc_mar)
    for side, value in (("top", top), ("start", start), ("bottom", bottom), ("end", end)):
        node = tc_mar.find(qn(f"w:{side}"))
        if node is None:
            node = OxmlElement(f"w:{side}")
            tc_mar.append(node)
        node.set(qn("w:w"), str(value))
        node.set(qn("w:type"), "dxa")


def set_cell_border(cell, top=None, bottom=None, left=None, right=None):
    tc_pr = cell._tc.get_or_add_tcPr()
    borders = tc_pr.first_child_found_in("w:tcBorders")
    if borders is None:
        borders = OxmlElement("w:tcBorders")
        tc_pr.append(borders)
    for edge, spec in (("top", top), ("bottom", bottom), ("left", left), ("right", right)):
        tag = qn(f"w:{edge}")
        node = borders.find(tag)
        if node is None:
            node = OxmlElement(f"w:{edge}")
            borders.append(node)
        if spec is None:
            node.set(qn("w:val"), "nil")
            continue
        node.set(qn("w:val"), spec.get("val", "single"))
        node.set(qn("w:sz"), str(spec.get("sz", 4)))
        node.set(qn("w:space"), "0")
        node.set(qn("w:color"), spec.get("color", BLACK))


def clear_cell_border(cell):
    """Remove any inherited/direct cell border before applying three rules.

    Word table styles can carry a grid border even when tblBorders is nil.
    Clearing all four cell-edge nodes makes the three-line convention
    deterministic across Word and LibreOffice: only explicitly requested
    header/top and final-row/bottom rules remain.
    """
    tc_pr = cell._tc.get_or_add_tcPr()
    borders = tc_pr.first_child_found_in("w:tcBorders")
    if borders is None:
        borders = OxmlElement("w:tcBorders")
        tc_pr.append(borders)
    for edge in ("top", "bottom", "left", "right", "insideH", "insideV"):
        tag = qn(f"w:{edge}")
        node = borders.find(tag)
        if node is None:
            node = OxmlElement(f"w:{edge}")
            borders.append(node)
        node.set(qn("w:val"), "nil")


def set_table_geometry(table, widths_cm):
    table.autofit = False
    table.alignment = WD_TABLE_ALIGNMENT.CENTER
    tbl_pr = table._tbl.tblPr
    # Do not inherit Word's default ``Table Grid``/banded-row appearance.
    # In LibreOffice that inherited look can render faint horizontal rules
    # even when every body-cell border is explicitly set to nil.  A journal
    # three-line table must have only the top rule, header rule and bottom
    # rule, so bind the table to the borderless Normal Table style and disable
    # all conditional banding.  The explicit cell borders applied below then
    # remain the sole source of visible rules.
    tbl_style = tbl_pr.first_child_found_in("w:tblStyle")
    if tbl_style is None:
        tbl_style = OxmlElement("w:tblStyle")
        tbl_pr.insert(0, tbl_style)
    tbl_style.set(qn("w:val"), "TableNormal")
    tbl_look = tbl_pr.first_child_found_in("w:tblLook")
    if tbl_look is None:
        tbl_look = OxmlElement("w:tblLook")
        tbl_pr.append(tbl_look)
    tbl_look.set(qn("w:firstRow"), "0")
    tbl_look.set(qn("w:lastRow"), "0")
    tbl_look.set(qn("w:firstColumn"), "0")
    tbl_look.set(qn("w:lastColumn"), "0")
    tbl_look.set(qn("w:noHBand"), "1")
    tbl_look.set(qn("w:noVBand"), "1")
    tbl_w = tbl_pr.first_child_found_in("w:tblW")
    if tbl_w is None:
        tbl_w = OxmlElement("w:tblW")
        tbl_pr.append(tbl_w)
    total = int(sum(widths_cm) / 2.54 * 1440)
    tbl_w.set(qn("w:w"), str(total))
    tbl_w.set(qn("w:type"), "dxa")
    layout = tbl_pr.first_child_found_in("w:tblLayout")
    if layout is None:
        layout = OxmlElement("w:tblLayout")
        tbl_pr.append(layout)
    layout.set(qn("w:type"), "fixed")
    # Chinese economics journals use the three-line table: a top rule, a
    # header rule, and a bottom rule, without vertical borders or row grids.
    # Clear Word's inherited grid style before the header/body cell rules are
    # applied by the table-specific builders below.
    tbl_borders = tbl_pr.first_child_found_in("w:tblBorders")
    if tbl_borders is None:
        tbl_borders = OxmlElement("w:tblBorders")
        tbl_pr.append(tbl_borders)
    for edge in ("top", "left", "bottom", "right", "insideH", "insideV"):
        node = tbl_borders.find(qn(f"w:{edge}"))
        if node is None:
            node = OxmlElement(f"w:{edge}")
            tbl_borders.append(node)
        node.set(qn("w:val"), "nil")
    indent = tbl_pr.first_child_found_in("w:tblInd")
    if indent is None:
        indent = OxmlElement("w:tblInd")
        tbl_pr.append(indent)
    indent.set(qn("w:w"), "0")
    indent.set(qn("w:type"), "dxa")
    grid = table._tbl.tblGrid
    for i, cm in enumerate(widths_cm):
        dxa = int(cm / 2.54 * 1440)
        grid.gridCol_lst[i].set(qn("w:w"), str(dxa))
    for row in table.rows:
        for i, cell in enumerate(row.cells):
            clear_cell_border(cell)
            dxa = int(widths_cm[i] / 2.54 * 1440)
            tcw = cell._tc.tcPr.tcW
            tcw.set(qn("w:w"), str(dxa))
            tcw.set(qn("w:type"), "dxa")
            set_cell_margins(cell)


def table_row_cannot_split(row):
    tr_pr = row._tr.get_or_add_trPr()
    node = OxmlElement("w:cantSplit")
    tr_pr.append(node)


def enforce_three_line_table(table):
    """Apply exactly the three journal rules to every cell in a table."""
    for row in table.rows:
        for cell in row.cells:
            clear_cell_border(cell)
    for cell in table.rows[0].cells:
        set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
    for cell in table.rows[-1].cells:
        set_cell_border(cell, bottom={"sz": 10})


def set_paragraph_border(paragraph, bottom_color=RULE):
    p_pr = paragraph._p.get_or_add_pPr()
    borders = p_pr.find(qn("w:pBdr"))
    if borders is None:
        borders = OxmlElement("w:pBdr")
        p_pr.append(borders)
    bottom = OxmlElement("w:bottom")
    bottom.set(qn("w:val"), "single")
    bottom.set(qn("w:sz"), "6")
    bottom.set(qn("w:space"), "4")
    bottom.set(qn("w:color"), bottom_color)
    borders.append(bottom)


def set_repeat_table_header(row):
    tr_pr = row._tr.get_or_add_trPr()
    node = OxmlElement("w:tblHeader")
    node.set(qn("w:val"), "true")
    tr_pr.append(node)


def add_page_number(paragraph):
    paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
    run = paragraph.add_run()
    set_run_font(run, size=9, color=GRAY)
    fld_char1 = OxmlElement("w:fldChar")
    fld_char1.set(qn("w:fldCharType"), "begin")
    instr_text = OxmlElement("w:instrText")
    instr_text.set(qn("xml:space"), "preserve")
    instr_text.text = "PAGE"
    fld_char2 = OxmlElement("w:fldChar")
    fld_char2.set(qn("w:fldCharType"), "end")
    run._r.append(fld_char1)
    run._r.append(instr_text)
    run._r.append(fld_char2)


def configure_styles(doc):
    normal = doc.styles["Normal"]
    normal.font.name = ZH_FONT
    normal.font.size = Pt(12)
    set_east_asia_font(normal, zh=ZH_FONT, all_zh=True)
    normal.paragraph_format.line_spacing_rule = WD_LINE_SPACING.ONE_POINT_FIVE
    normal.paragraph_format.space_after = Pt(0)
    normal.paragraph_format.first_line_indent = Pt(24)
    normal.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY

    mapping = {
        "PaperTitle": (18, True, WD_ALIGN_PARAGRAPH.CENTER, 0, 14, False),
        "PaperSubtitle": (13, False, WD_ALIGN_PARAGRAPH.CENTER, 0, 18, False),
        "AbstractLabel": (12, True, WD_ALIGN_PARAGRAPH.LEFT, 0, 4, False),
        "Abstract": (12, False, WD_ALIGN_PARAGRAPH.JUSTIFY, 0, 6, False),
        "Heading 1": (15, True, WD_ALIGN_PARAGRAPH.CENTER, 18, 10, False),
        "Heading 2": (13, True, WD_ALIGN_PARAGRAPH.LEFT, 12, 6, False),
        "Heading 3": (12, True, WD_ALIGN_PARAGRAPH.LEFT, 8, 4, False),
        "FigureCaption": (10.5, False, WD_ALIGN_PARAGRAPH.CENTER, 5, 3, False),
        "FigureNote": (9.5, False, WD_ALIGN_PARAGRAPH.LEFT, 0, 8, False),
        "TableTitle": (11, True, WD_ALIGN_PARAGRAPH.CENTER, 10, 4, False),
        "TableNote": (9.5, False, WD_ALIGN_PARAGRAPH.LEFT, 3, 8, False),
        "Reference": (10.5, False, WD_ALIGN_PARAGRAPH.JUSTIFY, 0, 3, True),
    }
    for name, (size, bold, align, before, after, hanging) in mapping.items():
        if name in doc.styles:
            style = doc.styles[name]
        else:
            style = doc.styles.add_style(name, WD_STYLE_TYPE.PARAGRAPH)
        # LibreOffice resolves paragraph-level CJK font inheritance before a
        # mixed-script run's direct font.  Keep the style slots Songti; pure
        # Latin references and numeric table cells are set to Times per run.
        style.font.name = ZH_FONT
        style.font.size = Pt(size)
        style.font.bold = bold
        set_east_asia_font(style, zh=ZH_FONT, all_zh=True)
        pf = style.paragraph_format
        pf.alignment = align
        pf.space_before = Pt(before)
        pf.space_after = Pt(after)
        pf.line_spacing_rule = WD_LINE_SPACING.ONE_POINT_FIVE if name in {"Abstract", "Reference"} else WD_LINE_SPACING.SINGLE
        pf.first_line_indent = Pt(0)
        if hanging:
            pf.left_indent = Cm(0.74)
            pf.first_line_indent = Cm(-0.74)


STYLE_RUN_DEFAULTS = {
    "PaperTitle": (18, True), "PaperSubtitle": (13, False),
    "Abstract": (12, False), "Heading 1": (15, True),
    "Heading 2": (13, True), "Heading 3": (12, True),
    "FigureCaption": (10.5, False), "FigureNote": (9.5, False),
    "TableTitle": (11, True), "TableNote": (9.5, False),
    "Reference": (10.5, False), "Normal": (12, False),
}


def add_para(doc, text="", style="Normal", *, align=None, bold=False, italic=False, size=None, color=BLACK, indent=True):
    p = doc.add_paragraph(style=style)
    if align is not None:
        p.alignment = align
    if not indent:
        p.paragraph_format.first_line_indent = Pt(0)
    if text:
        default_size, default_bold = STYLE_RUN_DEFAULTS.get(style, (12, False))
        run = p.add_run(text)
        set_run_font(run, size=size or default_size, bold=(bold or default_bold), italic=italic, color=color)
    return p


def add_mixed_para(doc, pieces, style="Normal", indent=True):
    p = doc.add_paragraph(style=style)
    if not indent:
        p.paragraph_format.first_line_indent = Pt(0)
    default_size, default_bold = STYLE_RUN_DEFAULTS.get(style, (12, False))
    for text, opts in pieces:
        run = p.add_run(text)
        set_run_font(run, size=opts.get("size", default_size), bold=(opts.get("bold", False) or default_bold), italic=opts.get("italic", False), color=opts.get("color", BLACK))
    return p


def add_heading(doc, text, level):
    return add_para(doc, text, style=f"Heading {level}", indent=False)


def add_hypothesis(doc, label, content):
    return add_mixed_para(doc, [(label, {"bold": True}), (content, {})], indent=True)


def add_omml_equation(doc):
    """Insert a native OfficeMath equation, not an image or Unicode approximation."""
    p = doc.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.space_before = Pt(6)
    p.paragraph_format.space_after = Pt(6)
    p.paragraph_format.first_line_indent = Pt(0)
    def m_run(text, italic=False):
        r = OxmlElement("m:r")
        rpr = OxmlElement("m:rPr")
        if italic:
            sty = OxmlElement("m:sty")
            sty.set(qn("m:val"), "i")
            rpr.append(sty)
        r.append(rpr)
        t = OxmlElement("m:t")
        t.text = text
        r.append(t)
        return r

    def m_sub(base, sub):
        node = OxmlElement("m:sSub")
        e = OxmlElement("m:e")
        e.append(m_run(base, italic=True))
        s = OxmlElement("m:sub")
        s.append(m_run(sub, italic=True))
        node.extend([e, s])
        return node

    omath_para = OxmlElement("m:oMathPara")
    omath = OxmlElement("m:oMath")
    sequence = [
        m_run("ln "), m_sub("S", "ic,t+1"), m_run(" = β "),
        m_sub("Rain", "ct"), m_run(" + Γ "), m_sub("X", "ic,t−2"),
        m_run(" + "), m_sub("α", "ic"), m_run(" + "),
        m_sub("λ", "it"), m_run(" + "), m_sub("δ", "p(c)t"),
        m_run(" + "), m_sub("ε", "ict"),
    ]
    for element in sequence:
        omath.append(element)
    omath_para.append(omath)
    p._p.append(omath_para)
    return p


def clean_cell_text(value):
    value = str(value or "")
    value = value.replace('="', '').replace('"', '')
    # CSV exports occasionally carry padding around Chinese punctuation (for
    # example ``（ P99 ）``).  That padding is not part of a journal table's
    # label and makes an otherwise clean three-line table look like a raw
    # software dump.  Normalize only punctuation-adjacent whitespace; retain
    # spaces inside Latin phrases and between numeric tokens.
    value = re.sub(r"\s*([（）()，、；：？！])\s*", r"\1", value)
    # Keep Latin threshold labels compact in Chinese journal tables.  Stata
    # exports occasionally split ``(P99)`` or ``(50 mm)`` with spaces.
    value = re.sub(r"\(\s*(P(?:9[59]|99))\s*\)", r"（\1）", value)
    value = re.sub(r"\(\s*50\s+mm\s*\)", "（50 mm）", value)
    value = re.sub(r"\s+([*])", r"\1", value)
    return value


def csv_rows(path):
    with path.open(newline="", encoding="utf-8-sig") as f:
        return [[clean_cell_text(x) for x in row] for row in csv.reader(f)]


def add_regression_table(doc, title, csv_name, columns, note):
    add_para(doc, clean_cell_text(title), style="TableTitle", indent=False)
    rows = csv_rows(RESULTS / csv_name)
    # Input rows contain [stub, b,se,p,b,se,p,...]. Present every model as one compact column.
    table = doc.add_table(rows=1, cols=1 + len(columns))
    # A4 page width after the manuscript margins is 15.4 cm.  Regression
    # tables must stay inside that width; the earlier fixed 5.0 + 2.95 cm
    # rule pushed six-model tables beyond the page and clipped both edges.
    width_by_models = {
        2: [5.2, 4.8, 4.8],
        3: [4.6, 3.6, 3.6, 3.6],
        4: [4.0, 2.85, 2.85, 2.85, 2.85],
        5: [3.4, 2.4, 2.4, 2.4, 2.4, 2.4],
        6: [3.0, 2.05, 2.05, 2.05, 2.05, 2.05, 2.05],
    }
    widths = width_by_models.get(len(columns), [3.0] + [2.05] * len(columns))
    set_table_geometry(table, widths)
    hdr = table.rows[0].cells
    hdr[0].text = "变量"
    for idx, (col_index, label) in enumerate(columns, start=1):
        hdr[idx].text = label
    for cell in hdr:
        cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
        set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = Pt(0)
        for run in p.runs:
            set_run_font(run, size=9.5, bold=True)
    set_repeat_table_header(table.rows[0])
    table_row_cannot_split(table.rows[0])

    show_keys = {"L1_rain_p99", "rain_p99_365d", "L2_rain_p99", "F1_rain_p99", "L1_rain_p95", "L1_rain_gt50", "L1_rain_total", "1.high_assets#c.L1_rain_p99", "1.high_hhi#c.L1_rain_p99", "1.strong_relation#c.L1_rain_p99", "1.high_property_mix#c.L1_rain_p99", "1.high_motor_mix#c.L1_rain_p99", "L1_asinh_claims", "L1_ln_city_share", "L1_ln_premium", "Observations", "Adjusted R-squared"}
    for row in rows[3:]:
        if not row or not row[0] or row[0] not in show_keys:
            continue
        # The Stata export can contain a regressor used only by a column
        # that is not displayed in this manuscript table.  Do not leave a
        # label-only blank row in the published table; a three-line table
        # should contain only estimates belonging to its displayed columns.
        if row[0] not in {"Observations", "Adjusted R-squared"}:
            displayed_values = []
            for col_idx, _ in columns:
                start = 1 + (col_idx - 1) * 3
                displayed_values.append(row[start].strip() if start < len(row) else "")
            if not any(displayed_values):
                continue
        cells = table.add_row().cells
        label = {
            "L1_rain_p99": "上一年度极端降雨日数（P99）",
            "rain_p99_365d": "当年极端降雨日数（P99）",
            "L2_rain_p99": "前两年极端降雨日数（P99）",
            "F1_rain_p99": "下一年度极端降雨日数（P99）",
            "L1_rain_p95": "上一年度极端降雨日数（P95）",
            "L1_rain_gt50": "上一年度强降雨日数（50 mm）",
            "L1_rain_total": "上一年度总降雨量",
            "1.high_assets#c.L1_rain_p99": "高资产缓冲 × 上一年度极端降雨",
            "1.high_hhi#c.L1_rain_p99": "高市场集中度 × 上一年度极端降雨",
            "1.strong_relation#c.L1_rain_p99": "既有关系强 × 上一年度极端降雨",
            "1.high_property_mix#c.L1_rain_p99": "高企业财产险占比 × 上一年度极端降雨",
            "1.high_motor_mix#c.L1_rain_p99": "高机动车险占比 × 上一年度极端降雨",
            "L1_asinh_claims": "滞后一期赔款压力",
            "L1_ln_city_share": "滞后一期城市内份额",
            "L1_ln_premium": "滞后一期公司—城市保费",
            "L1_rain_p99": "上一年度极端降雨日数（P99）",
            "rain_p99_365d": "当年极端降雨日数（P99）",
            "L2_rain_p99": "前两年极端降雨日数（P99）",
            "F1_rain_p99": "下一年度极端降雨日数（P99）",
            "L1_rain_p95": "上一年度极端降雨日数（P95）",
            "L1_rain_gt50": "上一年度强降雨日数（50 mm）",
            "Observations": "观测值",
            "Adjusted R-squared": "调整后 R²",
        }[row[0]]
        cells[0].text = label
        for j, (col_idx, _) in enumerate(columns, start=1):
            start = 1 + (col_idx - 1) * 3
            b = row[start] if start < len(row) else ""
            se = row[start + 1] if start + 1 < len(row) else ""
            pval = row[start + 2] if start + 2 < len(row) else ""
            if row[0] in {"Observations", "Adjusted R-squared"}:
                # Results are exported as numeric strings by Stata.  N and
                # adjusted R-squared are presentation rows, not estimates:
                # render them in journal convention rather than exposing
                # machine-format trailing zeros.
                try:
                    number = float(b.replace(",", ""))
                    text = f"{number:,.0f}" if row[0] == "Observations" else f"{number:.3f}"
                except (ValueError, AttributeError):
                    text = b
            elif b:
                text = f"{b}\n{se}" if se else b
            else:
                text = ""
            cells[j].text = text
        for j, cell in enumerate(cells):
            cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]
            p.alignment = WD_ALIGN_PARAGRAPH.LEFT if j == 0 else WD_ALIGN_PARAGRAPH.CENTER
            p.paragraph_format.first_line_indent = Pt(0)
            p.paragraph_format.space_after = Pt(0)
            for run in p.runs:
                set_run_font(run, size=9.3, bold=(row[0] in {"Observations", "Adjusted R-squared"}))
        table_row_cannot_split(table.rows[-1])
    enforce_three_line_table(table)
    add_para(doc, clean_cell_text(note), style="TableNote", indent=False)


def add_cross_source_table(doc):
    """Render the residualized cross-source measurement-error check.

    This file has one estimate per row rather than the wide Stata export used
    by the other tables, so it receives a compact journal-style table of its
    own.  It is explicitly labelled a measurement check, not an external IV.
    """
    add_para(doc, "表9　跨来源降雨测量的敏感性检验", style="TableTitle", indent=False)
    rows = csv_rows(RESULTS / "Table_8_cross_source_iv.csv")
    table = doc.add_table(rows=1, cols=5)
    set_table_geometry(table, [4.7, 2.3, 2.3, 2.2, 2.2])
    for cell, text in zip(table.rows[0].cells, ["设定", "系数", "标准误", "p值", "观测值"]):
        cell.text = text
        cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
        set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]; p.alignment = WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.first_line_indent = Pt(0)
        for run in p.runs: set_run_font(run, size=9.5, bold=True)
    set_repeat_table_header(table.rows[0])
    labels = {"OLS_common": "共同样本 OLS", "IV_NASA_P99": "NASA P99 测量校正", "IV_NASA_P95": "NASA P95 测量校正"}
    for row in rows[1:]:
        if not row: continue
        cells = table.add_row().cells
        vals = [labels.get(row[0], row[0]), row[1].strip(), row[2].strip(), row[3].strip(), row[4].strip()]
        for i, (cell, value) in enumerate(zip(cells, vals)):
            cell.text = value; cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]; p.alignment = WD_ALIGN_PARAGRAPH.LEFT if i == 0 else WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.first_line_indent = Pt(0); p.paragraph_format.space_after = Pt(0)
            for run in p.runs: set_run_font(run, size=9.3)
        table_row_cannot_split(table.rows[-1])
    enforce_three_line_table(table)
    add_para(doc, "注：NASA/MERRA-2 与 ERA5-Land 均刻画同一物理降雨过程；跨来源估计用于测量敏感性，不将 NASA 指标视为与降雨无关的外部工具。", style="TableNote", indent=False)


def add_summary_table(doc):
    add_para(doc, "表1　主要变量描述性统计", style="TableTitle", indent=False)
    rows = csv_rows(RESULTS / "Table_0_summary_statistics.csv")
    table = doc.add_table(rows=1, cols=6)
    set_table_geometry(table, [4.9, 2.0, 2.0, 2.0, 2.0, 2.0])
    headers = ["变量", "观测值", "均值", "标准差", "中位数", "最小值—最大值"]
    for c, h in zip(table.rows[0].cells, headers):
        c.text = h
        c.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
        set_cell_border(c, top={"sz": 10}, bottom={"sz": 6})
        p = c.paragraphs[0]
        p.alignment = WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = Pt(0)
        for run in p.runs:
            set_run_font(run, size=9.5, bold=True)
    set_repeat_table_header(table.rows[0])
    labels = {
        "ln_city_share": "城市内保费份额（对数）",
        "ln_premium": "公司—城市保费（对数）",
        "ln_city_premium": "城市总保费（对数）",
        "L1_rain_p99": "上一年度极端降雨日数（P99）",
        "rain_p99_365d": "当年极端降雨日数（P99）",
        "asinh_claims": "赔款支出（反双曲正弦）",
        "city_hhi": "城市保险市场集中度（HHI）",
        "city_n_insurer": "城市保险公司数量",
    }
    for r in rows[1:]:
        cells = table.add_row().cells
        vals = [labels.get(r[0], r[0]), f"{float(r[1]):,.0f}", f"{float(r[2]):.3f}", f"{float(r[3]):.3f}", f"{float(r[5]):.3f}", f"{float(r[7]):.3f}—{float(r[8]):.3f}"]
        for i, (cell, value) in enumerate(zip(cells, vals)):
            cell.text = value
            cell.vertical_alignment = WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]
            p.alignment = WD_ALIGN_PARAGRAPH.LEFT if i == 0 else WD_ALIGN_PARAGRAPH.CENTER
            p.paragraph_format.first_line_indent = Pt(0)
            p.paragraph_format.space_after = Pt(0)
            for run in p.runs:
                set_run_font(run, size=9.2)
        table_row_cannot_split(table.rows[-1])
    enforce_three_line_table(table)
    add_para(doc, "注：样本为2005—2024年保险公司—城市—年份记录；极端降雨为城市P99阈值以上的年度降雨日数。", style="TableNote", indent=False)


def add_figure(doc, filename, caption, note):
    p = doc.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.space_before = Pt(6)
    p.paragraph_format.space_after = Pt(3)
    p.paragraph_format.first_line_indent = Pt(0)
    p.add_run().add_picture(str(RESULTS / filename), width=Cm(15.0))
    add_para(doc, caption, style="FigureCaption", indent=False)
    add_para(doc, note, style="FigureNote", indent=False)


def add_references(doc):
    add_heading(doc, "参考文献", 1)
    refs = [
        "Berry-Stölzle, T. R., Fritzsch, S., Scharner, P., & Weiß, G. (2024). Insurers' climate change risk management quality and natural disasters. Journal of Risk and Insurance, 91(2), 263–298. https://doi.org/10.1111/jori.12472.",
        "Born, P., & Viscusi, W. K. (2006). The catastrophic effects of natural disasters on insurance markets. Journal of Risk and Uncertainty, 33(1), 55–72. https://doi.org/10.1007/s11166-006-0171-z.",
        "Ding, H., & Deng, Y. (2024). Disaster experience and subsequent property-insurance purchase. Journal of Risk and Uncertainty, 68, 299–334. https://doi.org/10.1007/s11166-024-09428-4.",
        "Jung, H., Engle, R. F., Ge, S., & Zeng, X. (2023). Physical climate risk factors and an application to measuring insurers' climate risk exposure. Federal Reserve Bank of New York Staff Report No. 1066.",
        "Li, X. (2025). Physical climate change exposure and firms' adaptation strategy. Strategic Management Journal.",
        "Oh, S., Sen, R., & Tenekedjieva, V. (2026). Insurance regulation, risk sharing, and insurer adjustment. The Journal of Finance.",
        "Zhang, X., Li, Y., & Liu, Z. (2023). Disaster risk, spatial exposure, and portfolio average premiums. International Journal of Disaster Risk Science.",
        "史永东、邢伟泽、甄红线（2025）：《气候变化和金融稳定：一个理论分析框架》，《经济研究》，60（8）：237–260。",
        "陈国进、郭珺莹、赵向琴（2021）：《气候金融研究进展》，《经济学动态》，（8）：131–145。",
        "陈秉正、吴绍洪、梁荣（2019）：《保险在应对气候变化风险中的作用研究》，《环境保护》，47（24）：21–25。https://doi.org/10.14026/j.cnki.0253-9705.2019.24.005。",
        "杨斯童、李守伟（2023）：《气候风险对我国保险需求的影响研究》，《金融评论》，15（2）：91–117。",
        "潘敏、刘红艳、程子帅（2022）：《极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据》，《金融研究》，（10）：39–57。",
        "王遥、王文蔚（2021）：《环境灾害冲击对银行违约率的影响效应研究：理论与实证分析》，《金融研究》，（12）：38–56。",
        "宁博、汤旭东、梁师赫、纪翔阁（2025）：《气候物理冲击与企业金融资产配置：来自异常降水的证据》，《世界经济》，48（2）：196–229。https://doi.org/10.19985/j.cnki.cassjwe.2025.02.004。",
        "谭小芬、杜青青、李兴申（2026）：《气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据》，《财贸经济》。https://doi.org/10.19795/j.cnki.cn11-1166/f.20260512.002。",
        "李子晗、李红坤（2024）：《气候变化对保险业的风险冲击效应：理论分析与实证检验》，《保险研究》，（7）：18–35。",
        "罗浩、苏少军、汪倩（2026）：《气候变化下中国洪水经济损失评估及其保险风险量化》，《保险研究》，（4）：25–38。https://doi.org/10.13497/j.cnki.is.2026.04.003。",
        "李晓翾、曲轶众、段忠东（2026）：《气候变化下台风风险对财产保险业的量化影响分析——一种基于巨灾模型的方法》，《保险研究》，（6）：42–53。https://doi.org/10.13497/j.cnki.is.2026.06.004。",
        "陈华、陈茜、丁宇刚、郭祎凝（2026）：《极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析》，《计量经济学报》网络首发，DOI：10.12012/CJoE2025-0259。",
    ]
    for ref in refs:
        add_para(doc, ref, style="Reference", indent=False)


def build():
    OUTDIR.mkdir(parents=True, exist_ok=True)
    # Preserve the Markdown source in the deliverables package without editing it.
    shutil.copy2(MANUSCRIPT, OUTDIR / "02_manuscript_authorial_rewrite_source_snapshot.md")
    doc = Document()
    set_page(doc.sections[0])
    configure_styles(doc)
    footer = doc.sections[0].footer.paragraphs[0]
    add_page_number(footer)

    # First page: academic paper opening, deliberately without a business-style cover.
    add_para(doc, "雨灾之后，谁在承保？", style="PaperTitle", indent=False)
    add_para(doc, "——极端降雨与财险城市市场份额重配", style="PaperSubtitle", indent=False)
    add_mixed_para(doc, [("摘　要　", {"bold": True}),
        ("一场强降雨落在城市，带来的不只是当期赔款，更会考验保险公司继续承接当地风险的能力。本文考察极端降雨后城市财险业务在既有保险公司之间如何重新分配。基于2005—2024年保险公司—城市—年份业务记录和ERA5-Land城市降雨数据，本文以公司在城市内的保费份额为核心结果，在控制冲击前关系特征、市场结构、历史天气和险种结构后，纳入公司—城市、公司—年份与省份—年份固定效应。结果显示，上一年度极端降雨显著提高下一年度公司—城市保费份额，公司—城市保费随之增加，而城市总保费未出现同步扩张；当期降雨还显著推高赔款压力。资产规模较大的公司在雨灾后的份额反应更强。研究表明，极端降雨之后，城市财险市场的变化主要表现为既有保险公司之间的业务重配。", {})], style="Abstract", indent=False)
    add_mixed_para(doc, [("关键词　", {"bold": True}), ("气候风险；极端降雨；财产保险；城市市场；承保关系；市场份额重配", {})], style="Abstract", indent=False)

    # I Introduction
    add_heading(doc, "一、引言", 1)
    intro = [
        "极端降雨一旦演变为洪涝灾害，保险面对的并不是一个抽象的气候概念，而是一笔笔需要赔付、续保和重新定价的风险。对一座城市而言，灾后最值得追问的未必只是保费有没有增加，更是原有的风险最终由谁继续承接。这个问题直接关系到保险的损失补偿功能能否在灾后稳定发挥，也关系到风险会不会集中落在少数保险公司身上。",
        "已有研究已经揭示了气候风险进入金融体系的多条路径。气候金融研究强调物理风险、转型风险与不确定性冲击的区别（陈国进等，2021；史永东等，2025）；保险研究则讨论了灾害后保险需求、灾害损失和保险公司的风险管理（Born和Viscusi，2006；Ding和Deng，2024；Berry-Stölzle等，2024）。这些工作回答了“灾害会带来多大损失”“投保人会不会增加购买”以及“保险公司如何管理气候风险”等问题，却较少观察灾后城市保险业务在不同保险公司之间的去向。",
        "这一缺口很重要。城市保费上升，可能是市场整体扩容，也可能是原有客户和业务向少数公司集中；单个公司的保费增加，也可能只是城市内部相对份额发生变化。总量、公司业务规模和公司相对份额对应着三种不同的市场状态。只有把三者放在同一分析框架中，才能识别灾后保险市场的变化究竟发生在保障规模，还是发生在风险承接者之间。",
        "本文由此聚焦既有保险公司—城市业务关系，考察上一年度极端降雨是否改变下一年度公司在城市内的保费份额，并同步考察公司—城市保费和城市总保费。本文所要回答的核心问题是：雨灾之后，城市中的财险业务是否由更具承接能力的保险公司获得更多份额？",
    ]
    for p in intro:
        add_para(doc, p)
    add_figure(doc, "Figure_A_case_city_claim_ratio.png", "图1　当年极端降雨与城市赔款率", "注：按城市—年份去重；图示为描述性统计，报告均值及95%置信区间，不是控制回归或因果效应。")
    add_figure(doc, "Figure_B_case_share_change_by_assets.png", "图2　上一年度极端降雨与下一年度城市内保费份额变化", "注：按上一年度极端降雨日数分组；低/高资产缓冲按共同支持样本中位数划分；图示为原始分组均值，不替代后文异质性回归。")
    for p in [
        "图1表明，极端降雨更多的城市当期赔款率也更高，雨灾确实形成了可观察的损失压力。图2则显示，在高降雨组中，资产实力不同的公司呈现出不同的份额变化。这两组事实将问题进一步具体化：灾后业务并非机械地随城市总需求等比例扩张，而可能伴随承保主体之间的重新排序。",
        "本文的贡献有三点。第一，本文将灾害保险研究从需求、赔款和总量推进到“谁承接风险”的关系层面，揭示城市内部的业务重配。第二，本文采用滞后天气冲击、完整控制变量和多维固定效应构成基准回归，并以公司特征交互项检验承接能力差异。第三，本文将赔款、公司—城市保费和城市总保费分别用于识别损失实现、公司业务变化和市场总量变化，形成对灾后市场重配的完整经验刻画。",
        "下文首先回顾相关文献，继而说明灾后承保关系调整的理论逻辑和研究设计，最后报告基准结果、进一步检验与政策含义。",
    ]:
        add_para(doc, p)

    # II Literature
    add_heading(doc, "二、文献综述", 1)
    add_heading(doc, "（一）气候风险与保险的经济功能", 2)
    for p in [
        "气候风险并不只表现为某一天的暴雨。物理风险既包括极端降雨、洪水、热浪和台风等急性事件，也包括长期温度变化和海平面上升等慢性压力；转型风险则来自政策、技术和市场结构调整。危害性、暴露度、脆弱性和最终损失相互关联，却不是同一个概念（Li，2025；罗浩等，2026）。本文观察的是城市层面急性物理风险的实现：以P99阈值以上降雨日数捕捉异常降雨压力，而不以此替代广义气候风险。",
        "保险在气候风险治理中的作用，首先是把难以由单个家庭和企业承担的灾害损失转化为可分散、可定价和可赔付的风险。因而，灾后保险市场至少包含需求恢复、损失补偿、风险定价和承保能力四个相互联系的维度。灾害经历能够通过风险学习影响投保决策，Ding和Deng（2024）发现台风损失提高了企业后续的财产保险购买；杨斯童、李守伟（2023）也从需求侧讨论了气候风险的保险影响。需求变化说明风险保障的必要性上升，但灾后能否形成保障，还取决于保险公司是否愿意并且有能力承接。",
    ]:
        add_para(doc, p)
    add_heading(doc, "（二）保险人的风险承接与组合调整", 2)
    for p in [
        "对保险公司而言，灾害不是单纯的外部需求冲击。赔付上升会占用资本和流动性，续保安排还受到再保险、理赔服务能力和地区组合的共同约束。Jung等（2023）将灾害损失、直接保费、再保险和资本置于同一风险承接框架；Berry-Stölzle等（2024）也发现，自然灾害暴露会影响保险公司的气候风险管理。由此，面对同一场雨灾，不同保险公司并不会作出同样的续保与承保选择。",
        "风险冲击之后的组合调整并非保险业独有。异常降水会改变企业金融资产配置，气候风险转移也会影响企业的跨境投资安排（宁博等，2025；谭小芬等，2026）。这些证据共同指向一个更一般的经济逻辑：当风险实现并改变约束条件时，主体往往先调整资产或业务组合，而不是只沿单一数量边际反应。保险公司的地区业务配置正是这一逻辑在保险市场中的体现。",
    ]:
        add_para(doc, p)
    add_heading(doc, "（三）从市场总量到公司—城市承保关系", 2)
    for p in [
        "现有研究已经分别考察了保险需求、赔款和保险人风险管理，却很少将城市总量、公司绝对业务和公司相对份额并置。三者不能互相替代：聚合保费与保险金额之比只反映组合平均费率，不能直接代表单张保单报价（Zhang等，2023）；公司保费增加也不足以判断这部分增长来自新增市场还是来自竞争对手让出的业务。将市场总量与公司份额同时纳入观察，才能真正回答城市风险由谁承接。",
        "据此，本文从公司—城市关系切入灾害保险研究。本文不讨论公司是否退出某座城市，而是追踪既有业务关系在雨灾后的相对变化，并以公司—城市保费和城市总保费判断这是一种公司间重配还是市场整体扩张。这个视角把“灾后保险有没有增长”推进为“灾后保险由谁提供”，从而为理解保险的风险分担功能补上承保主体这一环。",
    ]:
        add_para(doc, p)

    # III institutional and facts
    add_heading(doc, "三、理论分析与研究假设", 1)
    add_heading(doc, "（一）雨灾如何改变承保关系", 2)
    for p in [
        "财险业务天然具有地域属性：城市既聚集投保需求和灾害暴露，也承载着展业、查勘、理赔与续保等经营活动。一场雨灾发生后，投保人会重新评估风险，保险公司则需要同时处理赔款、查勘服务、再保险安排和下一轮承保决策。由于同一城市通常存在多家保险公司，灾后变化未必体现为全城保费同幅度上升，更可能表现为业务在不同公司之间重新分配。",
        "这种重配存在两股方向相反的力量。一方面，灾害提高了风险感知和续保需求，拥有稳定服务网络的公司更容易维系或拓展客户关系；另一方面，赔付压力和资本占用会提高继续承保的成本，使风险承接能力较弱的公司更趋谨慎。两种力量共同作用的结果，不是简单的“需求效应”或“供给效应”，而是城市内承保业务的相对排序发生变化。",
    ]:
        add_para(doc, p)
    add_heading(doc, "（二）从损失压力到业务重配", 2)
    for p in [
        "本文以公司在城市内的保费份额刻画这种相对排序。设保险公司i在城市c、年份t的保费为Pict，城市样本保险公司的保费总额为Pct，则Sict=Pict/Pct。若极端降雨改变了续保和承保选择，上一年度降雨就会在下一年度的Sict中留下痕迹。与此同时，观察Pict和Pct可以判断份额变化是伴随公司业务增长，还是由城市市场总量扩张所驱动。",
        "因此，本文预期极端降雨之后既有公司—城市关系的保费份额将发生系统性变化。",
    ]:
        add_para(doc, p)
    add_hypothesis(doc, "假设1：", "在既有保险公司—城市业务关系中，上一年度极端降雨与下一年度公司在城市内的保费份额相关。")
    add_heading(doc, "（三）承接能力为何重要", 2)
    add_para(doc, "资产规模较大的保险公司通常拥有更强的资本缓冲、更广的渠道网络和更充分的风险分散空间。雨灾后的理赔服务和续保安排因而更容易成为这类公司的比较优势。资产规模当然还包含治理、地区布局和产品结构的信息，但它提供了一个直接的经验入口，用以检验承接能力差异是否与灾后业务重配相一致。")
    add_hypothesis(doc, "假设2：", "极端降雨与城市内保费份额的关系在事前资产规模较大的保险公司中更强。")

    # IV Research design
    add_heading(doc, "四、研究设计", 1)
    add_heading(doc, "（一）数据、变量与样本", 2)
    for p in [
        "本文使用2005—2024年保险公司—城市—年份业务记录，并与ERA5-Land城市面内面积加权降雨数据匹配。以1981—2010年湿日降雨分布的第99百分位为各城市阈值，统计每年超过该阈值的降雨日数。天气资料的历史窗口用于识别异常程度，保险业务样本保持2005—2024年。样本保留实际发生业务的公司—城市关系，不将未观察到的记录直接视为零业务。",
        "被解释变量为下一年度公司在城市内的保费份额。核心解释变量为上一年度极端降雨日数。控制变量均取冲击前两期，涵盖既有关系规模、组合平均费率、城市市场规模与结构、历史天气和险种结构。赔款反映冲击后的损失实现，不进入基准控制，而在后文作为风险实现的验证结果。",
    ]:
        add_para(doc, p)
    add_summary_table(doc)
    add_heading(doc, "（二）基准模型", 2)
    add_para(doc, "基准模型以滞后极端降雨的直接项解释下一年度城市内保费份额，吸收公司—城市固定效应、公司—年份固定效应和省份—年份固定效应，并在城市与保险公司两个层面聚类标准误。该设定首先识别平均关联，资产规模等公司特征仅在异质性分析中进入交互项。")
    add_omml_equation(doc)
    add_para(doc, "其中，Rainct为城市上一年度极端降雨日数，Xic,t−2为冲击前控制变量，αic为公司—城市固定效应，λit为公司—年份固定效应，δp(c)t为省份—年份固定效应。模型通过滞后天气冲击、既有关系固定效应和冲击前控制变量缓解常见的混淆因素，估计结果反映控制条件下的关联。")
    add_heading(doc, "（三）检验安排", 2)
    add_para(doc, "本文首先以公司—城市保费和城市总保费分别检验关系规模与市场边界；随后以当期赔款诊断降雨冲击是否伴随风险损失压力，并检验事前资产规模异质性。稳健性部分报告替代阈值、未来天气安慰剂、城市趋势、既有关系样本、首差和对数优势比结果。NASA/MERRA-2等独立天气来源仅用于测量敏感性，不作为工具变量。")

    # V Results
    add_heading(doc, "五、实证结果", 1)
    add_heading(doc, "（一）雨灾后，谁获得更多城市业务", 2)
    add_para(doc, "表2报告基准回归结果。第（2）列在纳入完整控制变量和固定效应后，上一年度极端降雨的系数为0.002759，在5%水平上显著。也就是说，在同一公司—城市关系内，经历更强极端降雨的城市，下一年度的公司城市份额更高。雨灾并没有只留下当期赔款，它还改变了下一年度的承保排序。第（1）列的无控制结果与此方向一致，说明完整控制并未改变这一基本事实。")
    add_regression_table(doc, "表2　极端降雨与公司—城市业务结果", "Table_1_main_results.csv", [(1, "（1）\n未控制份额"), (2, "（2）\n基准份额"), (3, "（3）\n公司—城市保费"), (4, "（4）\n当期赔款")], "注：表中报告系数及双向聚类标准误（括号内）。第（2）列为完整控制的基准模型，含公司—城市、公司—年份和省份—年份固定效应；控制变量均取冲击前两期。*、**分别表示10%、5%显著性水平。")
    add_heading(doc, "（二）份额变化来自哪里", 2)
    add_para(doc, "份额上升究竟意味着市场扩容，还是业务在公司之间重新分流？表3给出答案。以公司—城市保费为被解释变量时，上一年度极端降雨的系数为0.002969，显著为正；以城市总保费为被解释变量时，系数接近于零，p值为0.995669。可见，雨灾后变化并不是整个城市财险市场同步放大，而是主要发生在城市内部的公司业务之间。这一结果将基准回归从“份额发生变化”推进到“既有承保关系正在重新排序”。")
    add_regression_table(doc, "表3　市场边界与时序检验", "Table_2_discriminating_tests.csv", [(1, "（1）\n滞后两期"), (2, "（2）\n城市总保费"), (3, "（3）\nNASA P99"), (4, "（4）\nNASA P95"), (5, "（5）\n双指标同列")], "注：表中报告系数及双向聚类标准误（括号内）。城市总保费用于判断市场总量边界；NASA/MERRA-2结果仅用于跨来源测量敏感性。")
    add_heading(doc, "（三）风险压力与承接能力", 2)
    add_para(doc, "表4先验证雨灾是否真正形成了经营压力。当期极端降雨与赔款支出显著正相关，系数为0.002199（p=0.042544），与图1所呈现的描述性事实相互印证。雨灾后的业务重配因此发生在真实的损失压力之下，而非单纯由天气指标的统计波动引起。")
    add_para(doc, "进一步地，高资产公司与极端降雨的交互项为0.005074，在1%水平上显著。资产实力较强的公司在雨灾后获得了更明显的份额提升。这一差异与前文关于资本缓冲、服务网络和地区分散能力的分析一致：当灾害考验承保能力时，具备更强资源禀赋的公司更容易接住续保和新增业务。")
    add_regression_table(doc, "表4　风险实现诊断与资产缓冲异质性", "Table_3_channel_and_heterogeneity.csv", [(1, "（1）\n滞后赔款"), (2, "（2）\n雨量与滞后赔款"), (3, "（3）\n资产缓冲")], "注：表中报告系数及双向聚类标准误（括号内）。赔款承担风险实现诊断角色；资产交互项用于异质性比较，不构成基准模型的一部分。")

    # VI robustness
    add_heading(doc, "六、进一步检验", 1)
    add_heading(doc, "（一）测度、样本与模型形式", 2)
    add_para(doc, "表5使用P95阈值和50毫米阈值重新识别极端降雨，核心系数始终保持正向。表6进一步从共同样本、城市线性趋势、既有关系、一阶差分和对数优势比等维度检验结果。无论改变样本还是函数形式，雨灾后份额上升的方向均保持稳定，说明基准结论并不依赖于某一单独阈值或模型设定。")
    add_regression_table(doc, "表5　替代极端降雨定义", "Table_4_share_robustness.csv", [(1, "（1）\n无控制P99"), (2, "（2）\n完整控制P99"), (3, "（3）\nP95阈值"), (4, "（4）\n50 mm阈值")], "注：表中报告系数及双向聚类标准误（括号内）。完整控制P99为基准设定；替代阈值检验测量口径敏感性。")
    add_regression_table(doc, "表6　不同样本与函数形式下的稳健性检验", "Table_9_design_stress_tests.csv", [(1, "（1）\n共同样本"), (2, "（2）\n城市趋势"), (3, "（3）\n既有关系"), (4, "（4）\n一阶差分"), (5, "（5）\n总降雨量"), (6, "（6）\n对数优势比")], "注：表中报告系数及双向聚类标准误（括号内）。不同列用于检验样本、趋势与函数形式的敏感性。")
    add_heading(doc, "（二）时序检验", 2)
    add_para(doc, "未来一期降雨无法预测当前份额，排除了“未来天气先行驱动当前业务”的反常时序。独立天气来源下的结果也支持核心结论。结合固定效应、冲击前控制和时序检验，本文将基准结果理解为极端降雨与后续承保重配之间稳健的经验关联。")

    # VII conclusion
    add_heading(doc, "七、结论与政策含义", 1)
    for p in [
        "本文考察了极端降雨之后城市财险业务由谁承接。研究发现，上一年度极端降雨显著提高下一年度公司在城市内的保费份额；公司—城市保费随之增加，城市总保费却未同步扩张；当期赔款显著上升，资产实力较强的公司获得更明显的份额提升。由此可见，雨灾之后，城市财险市场的首要变化不是总量扩张，而是既有保险公司之间的承保业务重配。",
        "这一发现拓展了对保险风险分担功能的理解。灾后保障是否充分，不只取决于有没有更多保费进入城市，也取决于承担风险的公司是否具有持续的理赔、续保与分散能力。监管部门可以将灾害风险监测、保险公司地区组合和赔款压力联动起来，关注灾后业务向少数公司集中的潜在风险；保险公司则应将灾害暴露、资本缓冲和再保险安排纳入城市业务的动态管理。",
        "未来研究若能取得合同层面的费率、理赔和再保险数据，还可以进一步区分需求学习、风险定价与承保能力的相对作用。不过，现有证据已经表明：极端降雨不仅提高损失压力，也会改变城市内风险被承接的方式。",
    ]:
        add_para(doc, p)
    add_references(doc)

    doc.save(OUT)
    print(OUT)


if __name__ == "__main__":
    build()
