"""Gera o bloco único para o GreatPages a partir da LP rodando localmente.

Uso (dentro da pasta do projeto, com o servidor no ar):
  python build_greatpages.py --url http://localhost:3000/ --css public/css/style.css \
      --js public/js/app.js --cdn https://projeto.vercel.app/img/ --id vlp --out greatpages.html \
      [--test public/teste-greatpages.html]
"""
import argparse, io, re, urllib.request

ap = argparse.ArgumentParser()
ap.add_argument('--url', required=True)
ap.add_argument('--css', required=True)
ap.add_argument('--js', required=True)
ap.add_argument('--cdn', required=True, help='URL pública da pasta de imagens, terminando em /')
ap.add_argument('--id', default='lp')
ap.add_argument('--out', default='greatpages.html')
ap.add_argument('--test', default=None, help='gera também uma página com CSS hostil para conferir o isolamento')
a = ap.parse_args()
ROOT, CDN = a.id, a.cdn if a.cdn.endswith('/') else a.cdn + '/'

html = urllib.request.urlopen(a.url).read().decode('utf-8')
css = io.open(a.css, encoding='utf-8').read()
js = io.open(a.js, encoding='utf-8').read()

# ---------- CSS escopado ----------
css = re.sub(r'/\*.*?\*/', '', css, flags=re.S)
kf = set(re.findall(r'@keyframes\s+([\w-]+)', css))

def scope_sel(sel):
    sel = sel.strip()
    if sel in (':root', 'body'): return '#' + ROOT
    if sel == 'html': return 'html'
    if sel == '*': return '#' + ROOT + ' *'
    return '#' + ROOT + ' ' + sel

def scope_block(text):
    out, i = [], 0
    while i < len(text):
        j = text.find('{', i)
        if j < 0: break
        head = text[i:j].strip()
        depth, k = 1, j + 1
        while depth:
            depth += {'{': 1, '}': -1}.get(text[k], 0)
            k += 1
        inner = text[j + 1:k - 1]
        if head.startswith('@media') or head.startswith('@supports'):
            out.append(head + '{' + scope_block(inner) + '}')
        elif head.startswith('@keyframes'):
            out.append(head.replace('@keyframes ', '@keyframes ' + ROOT + '-') + '{' + inner + '}')
        elif head.startswith('@'):
            out.append(head + '{' + inner + '}')
        else:
            out.append(','.join(scope_sel(s) for s in head.split(',') if s.strip()) + '{' + inner.strip() + '}')
        i = k
    return '\n'.join(out)

css = scope_block(css)
for name in kf:
    css = re.sub(r'(animation(?:-name)?:\s*)' + re.escape(name) + r'\b', r'\1' + ROOT + '-' + name, css)
css = re.sub(r'url\((["\']?)/img/', lambda m: 'url(' + m.group(1) + CDN, css)
RESET = ('#{r}{{position:relative;overflow-x:hidden;text-align:left}}\n'
         '#{r} :is(h1,h2,h3,h4,p,a,ul,ol,li,figure,figcaption,blockquote,address,button,input,label,span,small,strong,b,summary,details,fieldset,legend)'
         '{{color:inherit;font-family:inherit;letter-spacing:inherit;text-transform:none;text-shadow:none;background-color:transparent;border:0;box-shadow:none;line-height:inherit;font-size:inherit;font-weight:inherit}}\n').format(r=ROOT)
css = RESET + css

# ---------- HTML ----------
body = html[html.index('<body'):]
body = body[body.index('>') + 1: body.index('</body>')]
body = re.sub(r'<!--[^>]*TAG V4 COMPANY.*?FIM TAG V4 COMPANY[^>]*-->', '', body, flags=re.S)
body = re.sub(r'<script[^>]*\bsrc="/[^"]*"[^>]*></script>', '', body)
body = re.sub(r'(src|href)="/img/', r'\1="' + CDN, body)
ld = re.search(r'<script type="application/ld\+json">.*?</script>', html, flags=re.S)
ld = ld.group(0) if ld else ''
fonts = '\n'.join(re.findall(r'<link[^>]+fonts\.(?:googleapis|gstatic)\.com[^>]*>', html))

out = f'''<!-- =====================================================================
LP — bloco para o GreatPages
Cole TUDO isto num elemento "HTML personalizado" em seção de largura total, sem margem.
===================================================================== -->
<!-- =====================================================================
ESPAÇO RESERVADO: TAG V4 COMPANY
Cole aqui o script do GTM/pixel da V4 (ou em Configurações > Scripts do GreatPages,
campo do <head>; o <noscript> do GTM vai no campo do início do <body>).
===================================================================== -->
<!-- ======================= FIM TAG V4 COMPANY ======================= -->
{fonts}
<style>
{css}
</style>
{ld}
<div id="{ROOT}">
{body.strip()}
</div>
<script>
{js}
</script>
'''
out = '\n'.join(l.strip() for l in out.splitlines() if l.strip()) + '\n'
io.open(a.out, 'w', encoding='utf-8').write(out)

problems = []
if re.search(r'(src|href)="/(?!/)', out): problems.append('ainda há caminho local (src/href="/...")')
if 'localhost' in out: problems.append('ainda há "localhost"')
if re.search(r'\{\{\w+\}\}', out): problems.append('marcador {{...}} sem substituir')
print(f'{a.out}: {len(out)} caracteres; imagens no CDN: {out.count(CDN)}')
print('OK' if not problems else 'ATENÇÃO: ' + '; '.join(problems))

if a.test:
    hostile = ('<!doctype html><html lang="pt-BR"><head><meta charset="utf-8">'
               '<meta name="viewport" content="width=device-width,initial-scale=1"><title>Teste GreatPages</title>'
               '<style>body{margin:8px;font-family:Times}h1,h2,h3{font-size:12px;color:red}p{margin:20px;color:green}'
               '.btn{background:pink}a{color:orange}</style></head><body>' + out + '</body></html>')
    io.open(a.test, 'w', encoding='utf-8').write(hostile)
    print('página de teste hostil:', a.test)
