from PIL import Image, ImageDraw
import math
N,S=400,4
INK=(52,22,30,255); GAP=(253,246,248,255); PINK=(242,140,165,255)
def make(glyph):
    base=Image.open('/home/claude/leelroll/tools/logo.png').convert('RGBA').resize((N,N))
    img=Image.new('RGBA',(N*S,N*S),(0,0,0,0)); d=ImageDraw.Draw(img)
    cx,cy,r1,r2=310*S,310*S,80*S,68*S
    d.ellipse([cx-r1,cy-r1,cx+r1,cy+r1],fill=INK); d.ellipse([cx-r2,cy-r2,cx+r2,cy+r2],fill=GAP)
    k=S*6.2
    if glyph=='gauge':
        R=7.4*k; w=2.0*k; oy=cy+2.4*k
        d.arc([cx-R,oy-R,cx+R,oy+R],200,340,fill=INK,width=int(w))
        d.arc([cx-R,oy-R,cx+R,oy+R],300,340,fill=PINK,width=int(w))
        a=math.radians(-55); L=6.0*k
        x2,y2=cx+L*math.cos(a),oy+L*math.sin(a)
        d.line([cx,oy,x2,y2],fill=INK,width=int(1.3*k))
        d.ellipse([cx-1.6*k,oy-1.6*k,cx+1.6*k,oy+1.6*k],fill=INK)
    elif glyph=='bolt':
        pts=[(1.2,-7.6),(-4.6,0.8),(-0.6,0.8),(-1.6,7.6),(4.6,-1.2),(0.6,-1.2),(2.2,-7.6)]
        d.polygon([(cx+x*k,cy+y*k) for x,y in pts],fill=INK)
    elif glyph=='bars':
        l,t,r,b=cx-7.0*k,cy-6.0*k,cx+7.0*k,cy+3.6*k
        d.rounded_rectangle([l,t,r,b],radius=1.6*k,fill=INK)
        d.rectangle([cx-1.0*k,b,cx+1.0*k,b+2.0*k],fill=INK); d.rounded_rectangle([cx-3.6*k,b+1.8*k,cx+3.6*k,b+2.9*k],radius=0.5*k,fill=INK)
        for i,h in enumerate((2.6,4.6,6.6)):
            x=l+2.2*k+i*3.6*k
            d.rectangle([x,b-1.2*k-h*k*0.85,x+2.2*k,b-1.2*k],fill=PINK if i==2 else GAP)
    img=img.resize((N,N),Image.LANCZOS); base.alpha_composite(img); return base.convert('RGB')
ims=[make(g) for g in ('gauge','bolt','bars')]
for g,im in zip(('gauge','bolt','bars'),ims): im.save(f'logo_{g}.png')
