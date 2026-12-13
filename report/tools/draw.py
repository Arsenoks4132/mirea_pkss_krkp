"""Общий чертёж в пунктах. Один набор координат для SVG и страниц diagrams.net."""
from pathlib import Path
from math import atan2, cos, sin
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'artifacts'
OUT.mkdir(exist_ok=True)
BOOK = ET.Element('mxfile', host='app.diagrams.net')
ink, edge, accent = '#172831', '#253d49', '#11526b'
paper, blue, mint, sand, grey, violet = '#ffffff','#e7f2f7','#e4f2ee','#fcf3dc','#f3f5f6','#efecf7'
def el(p,tag,**kw):
    return ET.SubElement(p,tag,{k:str(v) for k,v in kw.items()})

class Sheet:
    def __init__(self,key,title,h,w=464):
        self.key=key
        self.svg=ET.Element('svg',xmlns='http://www.w3.org/2000/svg',width=f'{w}pt',height=f'{h}pt',viewBox=f'0 0 {w} {h}')
        sheet=el(BOOK,'diagram',name=title,id=key)
        model=el(sheet,'mxGraphModel',grid='0',page='0',pageWidth=w,pageHeight=h)
        self.root=el(model,'root')
        el(self.root,'mxCell',id='0')
        el(self.root,'mxCell',id='1',parent='0')
    def save(self):
        tree=ET.ElementTree(self.svg)
        ET.indent(tree)
        tree.write(OUT/(self.key+'.svg'),encoding='utf-8',xml_declaration=True)
    def cell(self,style,x,y,w,h,t=''):
        c=el(self.root,'mxCell',id=len(self.root),value=t,style=style,vertex=1,parent=1)
        el(c,'mxGeometry',x=x,y=y,width=w,height=h,**{'as':'geometry'})
    def rect(self,x,y,w,h,fill=paper,r=0,sw=1,col=edge,dash=False,kind='rect'):
        shape={'rect':'shape=rectangle;','ellipse':'ellipse;','diamond':'rhombus;'}[kind]
        if r:shape+=f'rounded=1;absoluteArcSize=1;arcSize={2*r};'
        self.cell(shape+f'fillColor={fill};strokeColor={col};strokeWidth={sw};dashed={int(dash)};',x,y,w,h)
        attrs={'stroke':col,'stroke-width':sw,'fill':fill}
        if dash:attrs['stroke-dasharray']='5 3'
        if kind=='rect':el(self.svg,'rect',x=x,y=y,width=w,height=h,rx=r,**attrs)
        if kind=='ellipse':el(self.svg,'ellipse',cx=x+w/2,cy=y+h/2,rx=w/2,ry=h/2,**attrs)
        if kind=='diamond':el(self.svg,'polygon',points=f'{x} {y+h/2} {x+w/2} {y} {x+w} {y+h/2} {x+w/2} {y+h}',**attrs)
    def circ(self,x,y,r=8,**kw):
        self.rect(x-r,y-r,2*r,2*r,kind='ellipse',**kw)
    def text(self,x,y,t,s=12,b=False,a='middle',col=ink):
        lines=t.split('\n')
        line=s*1.14
        w=max(map(len,lines))*s*.58+4
        align={'middle':'center','start':'left','end':'right'}[a]
        left={'middle':x-w/2,'start':x,'end':x-w}[a]
        self.cell(f'text;html=0;align={align};verticalAlign=middle;whiteSpace=nowrap;spacing=0;fontFamily=Times New Roman;fontSize={s};fontStyle={int(b)};fontColor={col};strokeColor=none;fillColor=none;',left,y-len(lines)*line/2,w,len(lines)*line,t)
        for i,ln in enumerate(lines):
            baseline=y+(i-(len(lines)-1)/2)*line+.325*s
            el(self.svg,'text',x=x,y=round(baseline,2),fill=col,**{'font-family':'Times New Roman','font-size':s,'text-anchor':a,'font-weight':'bold' if b else 'normal'}).text=ln
    def box(self,x,y,w,h,t,fill=paper,s=12,b=False,**kw):
        self.rect(x,y,w,h,fill,**kw)
        self.text(x+w/2,y+h/2,t,s,b)
    def line(self,*ps,end='',sw=1.05,col=edge,dash=False):
        style=f'edgeStyle=none;rounded=0;html=0;strokeColor={col};strokeWidth={sw};dashed={int(dash)};startArrow=none;endArrow='+{'':'none','arr':'block','open':'open','tri':'block','diamond':'diamondThin'}[end]+f';endFill={int(end in ("arr","diamond"))};endSize=6;'
        c=el(self.root,'mxCell',id=len(self.root),style=style,edge=1,parent=1)
        g=el(c,'mxGeometry',relative=1,**{'as':'geometry'})
        for (x,y),pos in zip([ps[0],ps[-1]],['sourcePoint','targetPoint']):
            el(g,'mxPoint',x=x,y=y,**{'as':pos})
        if len(ps)>2:
            arr=el(g,'Array',**{'as':'points'})
            for x,y in ps[1:-1]:el(arr,'mxPoint',x=x,y=y)
        attrs={'stroke':col,'stroke-width':sw,'fill':'none','stroke-linejoin':'round'}
        if dash:attrs['stroke-dasharray']='5 3'
        points=' '.join(f'{x},{y}' for x,y in ps)
        el(self.svg,'polyline',points=points,**attrs)
        if not end:return
        x,y=ps[-1]
        a=atan2(y-ps[-2][1],x-ps[-2][0])
        def offset(u,v):
            return f'{x-u*cos(a)+v*sin(a):.2f},{y-u*sin(a)-v*cos(a):.2f}'
        u,v=(9,4.5) if end=='tri' else (6,3)
        tip=f'{offset(u,v)} {x},{y} {offset(u,-v)}'
        if end=='diamond':tip+=' '+offset(12,0)
        el(self.svg,'polyline' if end=='open' else 'polygon',points=tip,stroke=col,fill={'tri':paper,'open':'none'}.get(end,col),**{'stroke-width':1,'stroke-linejoin':'round'})
    def arrow(self,*ps,**kw):
        self.line(*ps,end='arr',**kw)

def save_book():
    file=ROOT/'diagrams'/'models.drawio'
    file.parent.mkdir(exist_ok=True)
    ET.indent(BOOK)
    ET.ElementTree(BOOK).write(file,encoding='utf-8',xml_declaration=True)
