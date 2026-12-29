from pathlib import Path
import re, hashlib
from xml.sax.saxutils import escape
from PIL import Image as PILImage
from matplotlib.mathtext import math_to_image
from matplotlib.font_manager import FontProperties
from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Image
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.pagesizes import letter
from reportlab.lib import colors
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
p=Path(__file__).parent; tmp=p/'math_images';tmp.mkdir(exist_ok=True)
for n,f in [('Serif','DejaVuSerif.ttf'),('SerifBold','DejaVuSerif-Bold.ttf'),('SerifItalic','DejaVuSerif-Italic.ttf'),('Sans','DejaVuSans.ttf'),('SansBold','DejaVuSans-Bold.ttf')]:
 pdfmetrics.registerFont(TTFont(n,'/usr/share/fonts/truetype/dejavu/'+f))
pdfmetrics.registerFontFamily('Serif',normal='Serif',bold='SerifBold',italic='SerifItalic',boldItalic='SerifBold')
ink=colors.HexColor('#132434'); accent=colors.HexColor('#225a70')
styles={
 'title':ParagraphStyle('title',fontName='SerifBold',fontSize=22,leading=27,textColor=ink,spaceAfter=10),
 'sub':ParagraphStyle('sub',fontName='SansBold',fontSize=12,leading=16,textColor=accent,spaceAfter=9),
 'author':ParagraphStyle('author',fontName='Sans',fontSize=10,leading=14,textColor=ink,spaceAfter=12),
 'h':ParagraphStyle('h',fontName='SansBold',fontSize=12.5,leading=16,textColor=accent,spaceBefore=12,spaceAfter=6,keepWithNext=True),
 'body':ParagraphStyle('body',fontName='Serif',fontSize=10.5,leading=15.4,textColor=ink,spaceAfter=6,splitLongWords=True,allowWidows=0,allowOrphans=0),
}
def formula(tex,block=False):
 tex=tex.replace(r'\ge ',r'\geq ').replace(r'\le ',r'\leq ').replace(r'\ne ',r'\neq ')
 tex=re.sub(r'\\(ge|le|ne)(?=[^a-zA-Z]|$)',lambda m:'\\'+{'ge':'geq','le':'leq','ne':'neq'}[m[1]],tex)
 tex=tex.replace(r'\bmod',r'\mathrm{mod}').replace(r'\liminf',r'\mathrm{lim\,inf}').replace(r'\gcd',r'\mathrm{gcd}')
 tex=re.sub(r'\\pmod\s*\{([^}]+)\}',lambda m:r'\; (\mathrm{mod}\;'+m[1]+')',tex).replace(r'\pmod H',r'\; (\mathrm{mod}\;H)').replace(r'\mathbb N',r'\mathbb{N}').replace(r'\mathbb Q',r'\mathbb{Q}').replace(r'\mathbb R',r'\mathbb{R}').replace('\n',' ')
 name=hashlib.sha256((str(block)+tex).encode()).hexdigest()[:18]+'.png'; fn=tmp/name
 size=12.5 if block else 10.8
 try:
  if not fn.exists():math_to_image('$'+tex+'$',str(fn),prop=FontProperties(size=size),dpi=240,color='#132434')
  w,h=PILImage.open(fn).size; w*=72/240;h*=72/240
  if w>470: h*=470/w;w=470
  if block:
   obj=Image(str(fn),width=w,height=h);obj.hAlign='CENTER';return obj
  return f'<img src="{fn}" width="{w:.2f}" height="{h:.2f}" valign="middle"/>'
 except Exception as e:
  print('formula fallback:',tex,str(e).splitlines()[-1])
  plain=escape(tex.replace('\\',''))
  return Paragraph(plain,styles['body']) if block else plain
def markup(x):
 pieces=re.split(r'(\$[^$]+\$)',x)
 result=[]
 for part in pieces:
  if part.startswith('$') and part.endswith('$'): result.append(formula(part[1:-1]))
  else:
   part=escape(part);part=re.sub(r'\*\*(.*?)\*\*',r'<b>\1</b>',part);part=re.sub(r'\*(.*?)\*',r'<i>\1</i>',part);result.append(part)
 return ''.join(result)
def page(c,d):
 w,h=letter;c.setStrokeColor(colors.HexColor('#9db3c1'));c.line(58,h-38,w-58,h-38);c.setFont('Sans',8);c.setFillColor(accent)
 c.drawString(58,h-28,'LEMMAPILOT  /  FRACTAL DYNAMICS ATLAS');c.drawRightString(w-58,h-28,'GFG-10P-R7-S7-L-M-A-H-I-J-K-L')
 c.line(58,40,w-58,40);c.drawString(58,27,'AI-assisted working preprint  |  25 December 2026  |  Not peer reviewed');c.drawRightString(w-58,27,str(d.page))
s=(p/'GFG10PR7S7LMAHIJKL.md').read_text(); body=s.split('---',2)[2].strip()
story=[Paragraph('Productive Record-Cell Graphs, Joint Congruence Obstructions, and Ten-Expansion Cycle Exclusion',styles['title']),Paragraph('GFG-10P-R7-S7-L-M-A-H-I-J-K-L',styles['sub']),Paragraph('Ilakkuvaselvi Manoharan (research project owner) | 25 December 2026',styles['author'])]
for seg in re.split(r'(\$\$[\s\S]*?\$\$)',body):
 if seg.startswith('$$'):
  story.extend([Spacer(1,4),formula(seg[2:-2],True),Spacer(1,7)])
 else:
  for line in re.split(r'\n\s*\n',seg.strip()):
   if not line.strip():continue
   if line.startswith('## '):story.append(Paragraph(markup(line[3:].strip()),styles['h']))
   else:story.append(Paragraph(markup(' '.join(line.splitlines())),styles['body']))
doc=SimpleDocTemplate(str(p/'GFG10PR7S7LMAHIJKL_Productive_Record_Cells.pdf'),pagesize=letter,rightMargin=58,leftMargin=58,topMargin=52,bottomMargin=52,title='Productive Record-Cell Graphs, Joint Congruence Obstructions, and Ten-Expansion Cycle Exclusion',author='Ilakkuvaselvi Manoharan')
doc.build(story,onFirstPage=page,onLaterPages=page)
