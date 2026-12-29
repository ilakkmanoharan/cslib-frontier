#!/usr/bin/env python3
"""Safe plain-text draft PDF renderer: no Markdown HTML/TeX execution or remote resources."""
from pathlib import Path
from hashlib import sha256
import argparse,json,os,tempfile
from xml.sax.saxutils import escape

def render(root):
    from reportlab.lib import colors
    from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
    from reportlab.lib.enums import TA_LEFT
    from reportlab.lib.pagesizes import letter
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont
    from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer
    font=Path(os.environ.get("LP_PDF_FONT","/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"))
    if not font.is_file():raise ValueError("set LP_PDF_FONT to a trusted Unicode TrueType font")
    pdfmetrics.registerFont(TTFont("LPUnicode",str(font)))
    body=ParagraphStyle("LP",fontName="LPUnicode",fontSize=10,leading=15,spaceAfter=6,textColor=colors.HexColor("#263748"),splitLongWords=True)
    head=ParagraphStyle("LPHeading",parent=body,fontSize=15,leading=20,spaceBefore=14,spaceAfter=8,textColor=colors.HexColor("#123650"),keepWithNext=True)
    result=[]
    for md in sorted(root.rglob("*.md")):
        if md.name not in {"theory.md","parent.md","companion.md"}:continue
        if md.stat().st_size>1_000_000:raise ValueError("draft too large")
        pdf=md.with_suffix(".pdf")
        if pdf.exists():continue
        fd,tmp=tempfile.mkstemp(dir=pdf.parent,suffix=".pdf");os.close(fd)
        try:
            story=[Paragraph("DRAFT · NOT VERIFIED · NOT PUBLISHED",head),Spacer(1,8)]
            for line in md.read_text(encoding="utf-8").splitlines():
                if not line.strip():story.append(Spacer(1,4));continue
                style=head if line.startswith("#") else body
                story.append(Paragraph(escape(line.lstrip("# ").replace("**","")),style))
            SimpleDocTemplate(tmp,pagesize=letter,leftMargin=45,rightMargin=45,topMargin=46,bottomMargin=46).build(story)
            os.replace(tmp,pdf)
            result.append({"source":str(md.relative_to(root)),"pdf":str(pdf.relative_to(root)),"source_sha256":sha256(md.read_bytes()).hexdigest(),"pdf_sha256":sha256(pdf.read_bytes()).hexdigest(),"status":"draft_rendered"})
        finally:
            if os.path.exists(tmp):os.unlink(tmp)
    return result
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__);p.add_argument("private_artifact_dir",type=Path);a=p.parse_args()
    print(json.dumps(render(a.private_artifact_dir.resolve()),indent=2))
