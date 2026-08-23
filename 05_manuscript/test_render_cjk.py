from docx import Document
from docx.shared import Pt, Inches
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT, WD_CELL_VERTICAL_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn

OUT = '/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/05_manuscript/test_render_cjk.docx'

def set_run_font(run, name='Songti SC', size=11, bold=False):
    run.font.name = name
    run.font.size = Pt(size)
    run.bold = bold
    rpr = run._element.get_or_add_rPr()
    rfonts = rpr.find(qn('w:rFonts'))
    if rfonts is None:
        rfonts = OxmlElement('w:rFonts')
        rpr.insert(0, rfonts)
    for key in ('ascii', 'hAnsi', 'eastAsia', 'cs'):
        rfonts.set(qn('w:' + key), name)
    rfonts.set(qn('w:hint'), 'eastAsia')

def set_cell_shading(cell, fill='E8EEF5'):
    tcPr = cell._tc.get_or_add_tcPr()
    shd = tcPr.find(qn('w:shd'))
    if shd is None:
        shd = OxmlElement('w:shd')
        tcPr.append(shd)
    shd.set(qn('w:fill'), fill)

doc = Document()
sec = doc.sections[0]
sec.top_margin = Inches(0.8)
sec.bottom_margin = Inches(0.8)
sec.left_margin = Inches(0.9)
sec.right_margin = Inches(0.9)
styles = doc.styles
normal = styles['Normal']
normal.font.name = 'Songti SC'
normal.font.size = Pt(11)
normal._element.rPr.rFonts.set(qn('w:ascii'), 'Songti SC')
normal._element.rPr.rFonts.set(qn('w:hAnsi'), 'Songti SC')
normal._element.rPr.rFonts.set(qn('w:eastAsia'), 'Songti SC')
normal._element.rPr.rFonts.set(qn('w:cs'), 'Songti SC')

p = doc.add_paragraph()
p.alignment = WD_ALIGN_PARAGRAPH.CENTER
r = p.add_run('极端降雨与财险城市业务重配')
set_run_font(r, size=18, bold=True)
p.paragraph_format.space_after = Pt(8)
p = doc.add_paragraph()
r = p.add_run('中文字体、OfficeMath 与表格兼容性测试')
set_run_font(r, size=11)
p.paragraph_format.space_after = Pt(12)
p = doc.add_paragraph()
r = p.add_run('正文示例：上一年度极端降雨可能改变下一年度公司在城市内的保费份额。')
set_run_font(r)
p.paragraph_format.line_spacing = 1.15
p.paragraph_format.space_after = Pt(8)
p = doc.add_paragraph()
r = p.add_run('公式（纯文本回退）：Sᵢ꜀,ₜ₊₁ = β Rain꜀,ₜ + γXᵢ꜀,ₜ₋₂ + αᵢ꜀ + μᵢₜ + λₚₜ + εᵢ꜀ₜ')
set_run_font(r)
p.paragraph_format.space_after = Pt(8)
p = doc.add_paragraph()
r = p.add_run('表 1  简单结果示例')
set_run_font(r, size=11, bold=True)
table = doc.add_table(rows=1, cols=3)
table.alignment = WD_TABLE_ALIGNMENT.LEFT
table.autofit = False
widths = [Inches(2.3), Inches(1.8), Inches(1.8)]
for i, w in enumerate(widths):
    table.columns[i].width = w
hdr = table.rows[0].cells
for i, txt in enumerate(['变量', '系数', '标准误']):
    hdr[i].width = widths[i]
    hdr[i].vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
    set_cell_shading(hdr[i])
    para = hdr[i].paragraphs[0]
    para.alignment = WD_ALIGN_PARAGRAPH.CENTER
    rr = para.add_run(txt)
    set_run_font(rr, size=10, bold=True)
for vals in [('极端降雨（滞后一期）', '0.002759', '0.001071'), ('城市总保费', '−0.000006', '0.000012')]:
    cells = table.add_row().cells
    for i, txt in enumerate(vals):
        cells[i].width = widths[i]
        cells[i].vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER
        para = cells[i].paragraphs[0]
        para.alignment = WD_ALIGN_PARAGRAPH.CENTER if i else WD_ALIGN_PARAGRAPH.LEFT
        rr = para.add_run(txt)
        set_run_font(rr, size=10)
for row in table.rows:
    trPr = row._tr.get_or_add_trPr()
    cant = OxmlElement('w:cantSplit')
    trPr.append(cant)

doc.save(OUT)
print(OUT)
