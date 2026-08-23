#!/usr/bin/env python3
"""Build v15 from the MinerU-expanded, authorial Chinese manuscript.

No estimation is performed here. The builder reuses the frozen result registry
and the audited three-line-table/OfficeMath implementation from v12.
"""
from pathlib import Path
import importlib.util
from PIL import Image

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/rewrite_20260823_glm_v15/01_全文修订稿_v15.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260823_final_v15"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_投稿修订稿v15.docx"

spec = importlib.util.spec_from_file_location("v12_builder", ROOT / "03_code/182_build_final_v11_docx.py")
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
mod.SRC = SRC
mod.OUTDIR = OUTDIR
mod.OUT = OUT
mod.b.ZH_FONT = "Songti SC"
mod.b.ZH_FALLBACK = "Songti SC"
mod.b.set_run_font.__defaults__ = (12, False, False, mod.b.BLACK, "Songti SC", mod.b.EN_FONT)
mod.b.set_east_asia_font.__defaults__ = ("Songti SC", mod.b.EN_FONT, False)

# Match the user-supplied 财经理论与实践 sample: A4, asymmetric journal
# margins, 10.5-pt body text, 1-cm first-line indent, and compact numbered
# headings.  The source sample is used as a format reference only; all
# content remains MinerU/Zotero-grounded and is built from the v15 Markdown.
_set_page = mod.b.set_page
def set_journal_page(section, landscape=False):
    _set_page(section, landscape=landscape)
    section.left_margin = mod.b.Cm(3.17)
    section.right_margin = mod.b.Cm(2.27)
    section.top_margin = mod.b.Cm(2.54)
    section.bottom_margin = mod.b.Cm(2.54)
mod.b.set_page = set_journal_page

_configure_styles = mod.b.configure_styles
def configure_journal_styles(doc):
    _configure_styles(doc)
    normal = doc.styles["Normal"]
    normal.font.size = mod.b.Pt(10.5)
    normal.paragraph_format.first_line_indent = mod.b.Cm(1.0)
    for name, size in {
        "PaperTitle": 16, "PaperSubtitle": 12, "Abstract": 10.5,
        "Heading 1": 12, "Heading 2": 10.5, "Heading 3": 10.5,
        "Reference": 9.5, "TableTitle": 9.5, "TableNote": 8.5,
        "FigureCaption": 9.5, "FigureNote": 8.5,
    }.items():
        if name in doc.styles:
            doc.styles[name].font.size = mod.b.Pt(size)
    doc.styles["Heading 1"].paragraph_format.space_before = mod.b.Pt(10)
    doc.styles["Heading 1"].paragraph_format.space_after = mod.b.Pt(8)
    doc.styles["Heading 2"].paragraph_format.space_before = mod.b.Pt(6)
    doc.styles["Heading 2"].paragraph_format.space_after = mod.b.Pt(4)
mod.b.configure_styles = configure_journal_styles
mod.b.STYLE_RUN_DEFAULTS.update({
    "PaperTitle": (16, True), "PaperSubtitle": (12, False),
    "Abstract": (10.5, False), "Heading 1": (12, True),
    "Heading 2": (10.5, True), "Heading 3": (10.5, True),
    "Reference": (9.5, False), "TableTitle": (9.5, True),
    "TableNote": (8.5, False), "FigureCaption": (9.5, False),
    "FigureNote": (8.5, False), "Normal": (10.5, False),
})

_emit_paragraph = mod.emit_paragraph
def emit_paragraph_v15(doc, text):
    text = text.strip().replace("**", "")
    if text.startswith("李红权，龚振庭"):
        p = doc.add_paragraph()
        p.alignment = mod.b.WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = mod.b.Pt(0)
        p.paragraph_format.space_after = mod.b.Pt(2)
        r = p.add_run(text)
        mod.b.set_run_font(r, size=12, zh="Songti SC", en=mod.b.EN_FONT)
        return
    if text.startswith("（湖南师范大学"):
        p = doc.add_paragraph()
        p.alignment = mod.b.WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = mod.b.Pt(0)
        p.paragraph_format.space_after = mod.b.Pt(8)
        r = p.add_run(text)
        mod.b.set_run_font(r, size=9, zh="Songti SC", en=mod.b.EN_FONT)
        return
    _emit_paragraph(doc, text)
mod.emit_paragraph = emit_paragraph_v15

def add_author_block(doc):
    p = doc.add_paragraph()
    p.alignment = mod.b.WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.first_line_indent = mod.b.Pt(0)
    p.paragraph_format.space_after = mod.b.Pt(2)
    r = p.add_run("李红权，龚振庭")
    mod.b.set_run_font(r, size=12, zh="Songti SC", en=mod.b.EN_FONT)
    p = doc.add_paragraph()
    p.alignment = mod.b.WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.first_line_indent = mod.b.Pt(0)
    p.paragraph_format.space_after = mod.b.Pt(8)
    r = p.add_run("（湖南师范大学 商学院，长沙 410081）")
    mod.b.set_run_font(r, size=9, zh="Songti SC", en=mod.b.EN_FONT)

_add_author_block = add_author_block
_build = mod.build
def build_with_author_block():
    # The base builder is intentionally reused for the audited OfficeMath,
    # figures, CSV-to-table mappings, and reference extraction.  We insert the
    # journal author block by temporarily using a small source preamble marker.
    return _build()
mod.add_author_block = _add_author_block

# The Stata case figures contain an embedded note for stand-alone use.  In the
# manuscript the note is supplied once, below the figure, as a journal-style
# figure note.  Crop only that embedded note in the delivery copy; the frozen
# result package remains untouched.
FIGDIR = OUTDIR / "figures_clean"
FIGDIR.mkdir(parents=True, exist_ok=True)
for src_name, dst_name in [
    ("Figure_A_case_city_claim_ratio.png", "Figure_A_case_city_claim_ratio_clean.png"),
    ("Figure_B_case_share_change_by_assets.png", "Figure_B_case_share_change_by_assets_clean.png"),
]:
    src = mod.b.RESULTS / src_name
    with Image.open(src) as im:
        im.crop((0, 0, im.width, int(im.height * 0.90))).save(FIGDIR / dst_name)

def add_figure_clean(doc, filename, caption, note):
    p = doc.add_paragraph()
    p.alignment = mod.b.WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.space_before = mod.b.Pt(6)
    p.paragraph_format.space_after = mod.b.Pt(3)
    p.paragraph_format.first_line_indent = mod.b.Pt(0)
    p.add_run().add_picture(str(FIGDIR / filename), width=mod.b.Cm(15.0))
    mod.b.add_para(doc, caption, style="FigureCaption", indent=False)
    mod.b.add_para(doc, note, style="FigureNote", indent=False)

mod.b.add_figure = add_figure_clean
mod.FIGURES = {
    "FIGURE_A": ("Figure_A_case_city_claim_ratio_clean.png", "图 1 极端降雨与城市赔款率", "注：图示为描述性均值及95%置信区间，不是控制回归或因果效应。"),
    "FIGURE_B": ("Figure_B_case_share_change_by_assets_clean.png", "图 2 极端降雨与次年城市内保费份额变化", "注：图示为原始分组均值，不替代后文异质性回归。"),
}

# Let table 7 follow table 6 naturally. The previous forced page break created
# an isolated, mostly empty page; the base table builder already prevents row
# splitting and keeps the table note directly after the table.
_add_table_stress = mod.TABLES["TABLE_STRESS"]
def add_table_stress_natural(doc):
    _add_table_stress(doc)
mod.TABLES["TABLE_STRESS"] = add_table_stress_natural

# Do not leave a table title at the foot of a page when the table body would
# start on the next page.  The risk/decomposition table and the first
# robustness table are the two blocks that need a clean page start at this
# manuscript scale; the underlying table geometry and values remain those of
# the audited v11 builder.
_add_table_risk = mod.TABLES["TABLE_RISK"]
def add_table_risk_with_break(doc):
    doc.add_page_break()
    _add_table_risk(doc)
mod.TABLES["TABLE_RISK"] = add_table_risk_with_break

_add_table_rain = mod.TABLES["TABLE_RAIN"]
def add_table_rain_with_break(doc):
    doc.add_page_break()
    _add_table_rain(doc)
mod.TABLES["TABLE_RAIN"] = add_table_rain_with_break

def build_v15():
    mod.build()
    # Caption wording follows the empirical role of each table.  The source
    # v11 builder is retained for audited table geometry and frozen outputs;
    # these two captions are changed at the final manuscript layer so that
    # supporting evidence is not presented as a separately identified
    # mechanism.
    from docx import Document
    doc = Document(OUT)
    replacements = {
        "表 4 极端降雨对赔款支出与承保数量影响的机制检验": "表 4 极端降雨与赔付压力及业务规模变化",
        "表 5 承保能力与市场结构对极端降雨承保份额效应的异质性回归结果": "表 5 不同承保主体的极端降雨份额响应",
    }
    for p in doc.paragraphs:
        original = p.text
        if original in replacements:
            for run in p.runs:
                run.text = ""
            if p.runs:
                p.runs[0].text = replacements[original]
            else:
                p.add_run(replacements[original])
    doc.save(OUT)
    print(OUT)

if __name__ == "__main__":
    build_v15()
