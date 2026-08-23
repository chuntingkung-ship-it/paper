from docx import Document
from docx.shared import Pt
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

OUT = '/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/05_manuscript/font_probe_matrix.docx'
fonts = ['Arial Unicode MS', 'SimSong', 'Songti SC', 'STSong', 'LXGW WenKai', 'FZFangSong-Z02', 'Adobe Fangsong Std', 'Source Han Serif TC VF']
doc = Document()
for name in fonts:
    p = doc.add_paragraph()
    p.alignment = WD_ALIGN_PARAGRAPH.LEFT
    r = p.add_run(f'{name}：极端降雨与财险城市市场份额重配；保险、赔款、承保。')
    r.font.name = name
    r.font.size = Pt(14)
    rpr = r._element.get_or_add_rPr()
    rf = rpr.find(qn('w:rFonts'))
    if rf is None:
        rf = OxmlElement('w:rFonts'); rpr.insert(0, rf)
    for key in ('ascii','hAnsi','eastAsia','cs'):
        rf.set(qn('w:'+key), name)
    rf.set(qn('w:hint'), 'eastAsia')
doc.save(OUT)
print(OUT)
