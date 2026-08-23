from docx import Document
from docx.shared import Pt
doc=Document(); p=doc.add_paragraph(); r=p.add_run('默认字体：极端降雨与财险城市市场份额重配；保险、赔款、承保。'); r.font.size=Pt(14)
doc.save('/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/05_manuscript/font_probe_default.docx')
