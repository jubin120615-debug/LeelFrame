# 갤러리 5장 (영어 먼저 · 한국어 아래) · 848x477
from playwright.sync_api import sync_playwright
from PIL import Image
S = [
 dict(pill="Leel Frame · 르엘 프레임", h="Good looks <em>and</em><br><em>smooth frames</em>", ko="화질과 프레임, 둘 다 잡아요",
      sub="Checks your PC and sets every graphics option in one click.", subko="내 컴퓨터를 진단해서 그래픽 설정을 한 번에 맞춰요.",
      li=[("Reads your <b>graphics card</b> and <b>resolution</b>","그래픽 카드 · 해상도를 읽어요"),("Picks <b>Low · Medium · Spare · High</b>","저사양 · 보통 · 여유 · 고사양 중 하나로"),("<b>Undo</b> puts your old settings back","되돌리기 한 번이면 원래대로")],
      shot='<div class="shot" style="left:860px;top:46px;width:640px"><img src="diag.png"></div><div class="shot" style="left:1250px;top:780px;width:390px"><img src="meter.png"></div>'),
 dict(pill="02 · Measure · 30초 측정", h="Measures <em>your</em><br><em>real frames</em>", ko="실제 프레임을 30초 재요",
      sub="Low lows? It steps the tier down for you.", subko="최저 프레임이 낮으면 한 단계 낮춰서 추천해요.",
      li=[("Tell it <b>where you lag</b>: raids, cities…","어디서 버벅이는지 고르면 반영해요"),("Shows <b>why</b> it picked the tier","왜 그 등급인지 이유를 보여 줘요"),("<b>Raid tab</b> one step lower, automatically","공격대 · 전장 탭은 한 단계 낮게")],
      shot='<div class="shot" style="left:860px;top:46px;width:640px"><img src="diag2.png"></div>'),
 dict(pill="03 · Checklist · 점검표", h="Now vs.<br><em>recommended</em>", ko="지금 값과 추천값을 나란히",
      sub="Normal and raid / battleground settings, line by line.", subko="평소 · 공격대 · 전장 설정을 한 줄씩 보여 줘요.",
      li=[("Fix <b>one line</b> or <b>all at once</b>","한 줄씩 또는 한 번에 맞추기"),("Values match the <b>game's own labels</b>","게임 설정 창과 같은 글자로"),("Never changes settings <b>in combat</b>","전투 중에는 안 바꿔요")],
      shot='<div class="shot" style="left:870px;top:40px;width:620px"><img src="list.png"></div>'),
 dict(pill="04 · Frames & brightness · 밝기", h="Cap frames,<br><em>brighten nights</em>", ko="프레임 고정 · 어두운 밤 밝게",
      sub="Steady FPS cap, 30 when alt-tabbed, contrast and gamma.", subko="프레임 고정 · 창 내리면 30 · 대비 · 감마 · 빛 번짐.",
      li=[("<b>FPS cap</b> from your own measurement","내 측정값으로 프레임 고정 추천"),("<b>Contrast · gamma · bloom</b> with ranges","대비 · 감마 · 빛 번짐 추천 범위"),("Crisp window, <b>pixel-perfect</b> on 4K too","4K에서도 또렷한 창")],
      shot='<div class="shot" style="left:860px;top:110px;width:680px"><img src="fps.png"></div>'),
]
CSS = '''*{box-sizing:border-box;margin:0;padding:0}body{background:#000;font-family:"Noto Sans CJK KR",sans-serif}
.s{width:1696px;height:954px;position:relative;overflow:hidden;background:radial-gradient(ellipse at 70% 40%,#2b2220 0%,#161211 60%,#0f0c0b 100%);color:#f6ece8;margin-bottom:10px}
.pill{position:absolute;left:84px;top:110px;padding:6px 20px;border-radius:99px;background:#f2b3c2;color:#3a1c24;font-weight:700;font-size:22px}
h1{position:absolute;left:84px;top:166px;font-size:56px;line-height:1.18;font-weight:800;letter-spacing:-.5px;width:680px}
h1 em{font-style:normal;color:#f2b3c2}
.ko{position:absolute;left:84px;top:310px;font-size:26px;font-weight:700;color:#d9b5bd}
.sub{position:absolute;left:84px;top:366px;font-size:23px;color:#e2d4d0;width:680px}.sub span{display:block;font-size:19px;color:#a99894;margin-top:4px}
ul{position:absolute;left:84px;top:480px;list-style:none;width:680px}
li{font-size:23px;margin-bottom:16px;color:#efe3df;padding-left:34px;position:relative}
li:before{content:"";position:absolute;left:0;top:9px;width:16px;height:16px;border-radius:50%;background:#f2b3c2;box-shadow:0 0 0 4px rgba(242,179,194,.25)}
li b{color:#fff}li span{display:block;font-size:19px;color:#a99894;margin-top:3px}
.foot{position:absolute;left:84px;bottom:42px;display:flex;align-items:center;gap:12px;font-size:22px;color:#f2b3c2;font-weight:700}.foot img{width:38px;height:38px}
.pg{position:absolute;right:60px;bottom:40px;font-size:26px;color:#d99aaa;font-style:italic;font-weight:700}
.shot{position:absolute;border:3px solid #e6a9b8;border-radius:18px;overflow:hidden;box-shadow:0 18px 50px rgba(0,0,0,.6)}.shot img{display:block;width:100%}
.mix{position:absolute;display:flex;align-items:center;gap:12px;font-size:22px;color:#f2b3c2;font-weight:800}
.tag{padding:8px 16px;border-radius:12px;font-weight:700;font-size:21px;white-space:nowrap}.tag i{font-style:normal;font-weight:500;font-size:16px;opacity:.8;margin-left:4px}
.ch{background:#3b2f22;color:#ffd36b;border:2px solid #a8894f}.bz{background:#1d2b44;color:#9cc4ff;border:2px solid #4f74a8}.one{background:#f2b3c2;color:#3a1c24}
.ring{position:absolute;border:3px solid #f2b3c2;border-radius:10px;box-shadow:0 0 14px rgba(242,179,194,.8)}
.rc{border-color:#ffd36b;box-shadow:0 0 14px rgba(255,211,107,.8)}.rb{border-color:#9cc4ff;box-shadow:0 0 14px rgba(156,196,255,.8)}'''
html = '<!DOCTYPE html><html><head><meta charset="utf-8"><style>' + CSS + '</style></head><body>'
for i, d in enumerate(S, 1):
    lis = ''.join(f'<li>{a}<span>{b}</span></li>' for a, b in d['li'])
    html += f'''<div class="s" id="s{i}"><div class="pill">{d["pill"]}</div><h1>{d["h"]}</h1><div class="ko">{d["ko"]}</div>
<div class="sub">{d["sub"]}<span>{d["subko"]}</span></div><ul>{lis}</ul>{d["shot"]}
<div class="foot"><img src="bunny.png">Leel Frame · 르엘 UI</div><div class="pg">{i} / 4</div></div>'''
html += '</body></html>'
open('slides.html', 'w', encoding='utf-8').write(html)
with sync_playwright() as p:
    b = p.chromium.launch(); pg = b.new_page(viewport={'width': 1696, 'height': 954})
    pg.goto('file:///home/claude/leelframe/tools/gallery/slides.html'); pg.wait_for_timeout(500)
    for i in range(1, 5): pg.locator(f'#s{i}').screenshot(path=f'/tmp/sl{i}.png')
    b.close()
ims = []
for i in range(1, 5):
    im = Image.open(f'/tmp/sl{i}.png').resize((848, 477), Image.LANCZOS); im.save(f'LeelFrame_{i}.png'); ims.append(im)
    im.convert('RGB').save(f'/mnt/user-data/outputs/LeelFrame_{i}.jpg', quality=90)
sh = Image.new('RGB', (848, 477 * 4)); [sh.paste(im, (0, 477 * k)) for k, im in enumerate(ims)]; sh.save('/tmp/all.png')
