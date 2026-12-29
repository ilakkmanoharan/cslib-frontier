from pathlib import Path
from xml.sax.saxutils import escape
from reportlab.pdfgen import canvas
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Preformatted, KeepTogether
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.pagesizes import letter
from reportlab.lib import colors
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
import re,textwrap
p=Path(__file__).parent
fonts=Path('/usr/share/fonts/truetype/dejavu')
for n,f in [('Serif','DejaVuSerif.ttf'),('SerifBold','DejaVuSerif-Bold.ttf'),('Sans','DejaVuSans.ttf'),('SansBold','DejaVuSans-Bold.ttf'),('Mono','DejaVuSansMono.ttf')]:
 pdfmetrics.registerFont(TTFont(n,str(fonts/f)))
pdfmetrics.registerFontFamily('Serif',normal='Serif',bold='SerifBold',italic='Serif',boldItalic='SerifBold')
ink=colors.HexColor('#1b2735')
accent=colors.HexColor('#1f4f68')
styles={
'title':ParagraphStyle('Title',fontName='SerifBold',fontSize=21,leading=28,textColor=ink,spaceAfter=10),
'sub':ParagraphStyle('Subtitle',fontName='SansBold',fontSize=11,leading=15,textColor=accent,spaceAfter=12),
'author':ParagraphStyle('Author',fontName='Sans',fontSize=10,leading=15,textColor=ink,spaceAfter=10),
'h':ParagraphStyle('Heading',fontName='SansBold',fontSize=13,leading=17,textColor=accent,spaceBefore=14,spaceAfter=6,keepWithNext=True),
'body':ParagraphStyle('Body',fontName='Serif',fontSize=10,leading=15,textColor=ink,spaceAfter=8),
'mono':ParagraphStyle('Mono',fontName='Mono',fontSize=8.7,leading=13,textColor=ink,backColor=colors.HexColor('#f2f5f7'),borderPadding=6,spaceBefore=2,spaceAfter=9,leftIndent=5,rightIndent=5),
}
def markup(t):
 t=escape(t)
 t=re.sub(r'\*\*(.*?)\*\*',r'<b>\1</b>',t)
 t=t.replace('*opportunities*','<i>opportunities</i>')
 return t
def page(c,doc):
 w,h=letter
 c.setStrokeColor(colors.HexColor('#9db3c1'));c.line(55,h-38,w-55,h-38)
 c.setFillColor(accent);c.setFont('Sans',8);c.drawString(55,h-29,'LEMMAPILOT  /  FRACTAL DYNAMICS ATLAS')
 c.drawRightString(w-55,h-29,'GFG-10P-R7-S7-L-M-A-H-I')
 c.setStrokeColor(colors.HexColor('#9db3c1'));c.line(55,40,w-55,40)
 c.setFont('Sans',8);c.drawString(55,27,'AI-assisted working preprint · 25 December 2026 · Not peer reviewed')
 c.drawRightString(w-55,27,str(doc.page))
lines=(p/'GFG10PR7S7LMAHI.md').read_text().splitlines()
story=[Paragraph(markup(lines[0][2:]),styles['title']),Paragraph(markup(lines[1].strip('*')),styles['sub'])]
i=2
while i<len(lines):
 l=lines[i]
 if not l.strip(): i+=1;continue
 if l.startswith('## '):
  story.append(Paragraph(markup(l[3:]),styles['h']));i+=1;continue
 if l.startswith('- '):
  story.append(Paragraph('&#8226; '+markup(l[2:]),styles['body']));i+=1;continue
 if l.startswith('    '):
  block=[]
  while i<len(lines) and lines[i].startswith('    '):
   block.extend(textwrap.wrap(lines[i][4:],88,subsequent_indent='  ',break_long_words=False,break_on_hyphens=False) or [''])
   i+=1
  story.append(Preformatted('\n'.join(block),styles['mono']));continue
 block=[l];i+=1
 while i<len(lines) and lines[i].strip() and not lines[i].startswith(('## ','    ','- ')):
  block.append(lines[i]);i+=1
 story.append(Paragraph(markup(' '.join(t.strip() for t in block)),styles['body']))
doc=SimpleDocTemplate(str(p/'GFG10PR7S7LMAHI_Pressure_Height_Collision.pdf'),pagesize=letter,rightMargin=55,leftMargin=55,topMargin=55,bottomMargin=53,title=lines[0][2:],author='Ilakkuvaselvi Manoharan')
doc.build(story,onFirstPage=page,onLaterPages=page)
