#!/usr/bin/env python3
"""Generate a one-page CJK render probe for the manuscript build chain."""

from pathlib import Path

from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Cm, Pt


ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
OUT = ROOT / "05_manuscript" / "deliverables_20260822_authorial_rewrite_v1" / "font_render_probe.docx"
FONTS = ["Songti SC", "STSong", "SimSong", "FZKai-Z03", "PingFang SC", "Adobe Song Std"]


def set_font(run, font):
    run.font.name = font
    run.font.size = Pt(13)
    rpr = run._element.get_or_add_rPr()
    rfonts = rpr.rFonts
    if rfonts is None:
        rfonts = OxmlElement("w:rFonts")
        rpr.insert(0, rfonts)
    for key in ("ascii", "hAnsi", "eastAsia", "cs"):
        rfonts.set(qn(f"w:{key}"), font)
    rfonts.set(qn("w:hint"), "eastAsia")
    for key in ("asciiTheme", "hAnsiTheme", "eastAsiaTheme", "cstheme"):
        rfonts.attrib.pop(qn(f"w:{key}"), None)


doc = Document()
sec = doc.sections[0]
sec.top_margin = Cm(2.4)
sec.bottom_margin = Cm(2.4)
sec.left_margin = Cm(2.6)
sec.right_margin = Cm(2.6)
for font in FONTS:
    p = doc.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.LEFT
    run = p.add_run(f"[{font}] 极端降雨之后，城市财险业务由谁继续承接？")
    set_font(run, font)
    p.paragraph_format.space_after = Pt(10)
doc.save(OUT)
print(OUT)
