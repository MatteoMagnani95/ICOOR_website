#!/usr/bin/env python3
"""Import publicly accessible ICOOR pages and assets, preserving layout. Run only with permission."""
import argparse, collections, hashlib, html, json, mimetypes, re, time
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urljoin, urlsplit, urlunsplit, unquote
from urllib.request import Request, urlopen
from urllib.robotparser import RobotFileParser
ROOT=Path(__file__).resolve().parents[1]; MIRROR=ROOT/'archive'/'mirror'; ORIGIN='https://www.icoor.it/'
SEEDS=['','home','who-we-are-giusto','research-pubblication','our-projects','european-projects','contributions','news-events','operation-research','contact','transparency-in-administration']
UA='ICOOR-Migration/1.0'; MAX_BYTES=80*1024*1024

def same(u): return urlsplit(u).hostname in ('icoor.it','www.icoor.it') and urlsplit(u).scheme in ('https','http')
def normalize(u):
 p=urlsplit(u); return urlunsplit(('https','www.icoor.it',p.path or '/',p.query,'')) if same(u) else u.split('#')[0]
def pagepath(u): return unquote(urlsplit(u).path).rstrip('/') or '/'
def assetpath(u):
 p=urlsplit(u); name=Path(unquote(p.path)).name or 'asset'; name=re.sub(r'[^a-zA-Z0-9._-]','_',name)[:100]; return 'assets/'+hashlib.sha256(u.encode()).hexdigest()[:20]+'-'+name

def is_page(u):
 p=urlsplit(u); path=p.path.lower(); return not p.query and not path.startswith(('/wp-admin','/wp-json','/wp-login','/wp-content/','/wp-includes/','/xmlrpc','/feed')) and not Path(path).suffix

def fetch(u):
 with urlopen(Request(u,headers={'User-Agent':UA,'Accept':'*/*'}),timeout=25) as r:
  if not same(r.url): raise ValueError('redirect outside permitted host')
  b=r.read(MAX_BYTES+1)
  if len(b)>MAX_BYTES: raise ValueError('file too large')
  return b,r.headers.get_content_type(),r.headers.get_content_charset() or 'utf-8'

class Rewriter(HTMLParser):
 def __init__(self, base, register_page, register_asset):
  super().__init__(convert_charrefs=False); self.base=base; self.page=register_page; self.asset=register_asset; self.out=[]; self.style=False; self.title=False; self.title_parts=[]
 def url(self,value,mode):
  if not value or value.startswith(('#','data:','mailto:','tel:','javascript:','blob:')): return value
  absolute=urljoin(self.base,value)
  if not same(absolute): return absolute
  u=normalize(absolute); frag=urlsplit(absolute).fragment
  if mode=='link' and is_page(u): self.page(u); return pagepath(u)+('#'+frag if frag else '')
  if mode=='link' and not urlsplit(u).path.lower().startswith(('/wp-content','/wp-includes')) and not Path(urlsplit(u).path).suffix: return absolute
  self.asset(u); return '/mirror/'+assetpath(u)+('#'+frag if frag else '')
 def css(self,s): return re.sub(r'url\(\s*([\'"]?)([^)\'"\s]+)\1\s*\)',lambda m:'url("'+self.url(m[2],'asset')+'")',s,flags=re.I)
 def tag(self,tag,attrs,closed=False):
  d=dict(attrs); new=[]
  if tag=='style': self.style=True
  if tag=='title': self.title=True
  for k,v in attrs:
   if v is not None:
    if k=='href':
     if tag=='a': v=self.url(v,'link')
     elif tag=='link' and any(x in (d.get('rel') or '') for x in ('stylesheet','icon','preload','prefetch','manifest')): v=self.url(v,'asset')
     elif tag=='link': v=urljoin(self.base,v)
    elif k in ('src','poster','data-src','data-lazy-src','data-background','data-bg'): v=self.url(v,'asset')
    elif k in ('srcset','data-srcset') and not v.startswith('data:'):
     v=', '.join(' '.join([self.url(x.split()[0],'asset')]+x.split()[1:]) for x in v.split(',') if x.strip())
    elif k=='style': v=self.css(v)
    elif k=='action': v=urljoin(self.base,v)
   new.append(' '+k+('="'+html.escape(v,quote=True)+'"' if v is not None else ''))
  self.out.append('<'+tag+''.join(new)+(' /' if closed else '')+'>')
 def handle_starttag(self,t,a): self.tag(t,a)
 def handle_startendtag(self,t,a): self.tag(t,a,True)
 def handle_endtag(self,t):
  self.out.append('</'+t+'>'); self.style=False if t=='style' else self.style; self.title=False if t=='title' else self.title
 def handle_data(self,d):
  self.out.append(self.css(d) if self.style else d)
  if self.title: self.title_parts.append(d)
 def handle_entityref(self,n): self.out.append('&'+n+';')
 def handle_charref(self,n): self.out.append('&#'+n+';')
 def handle_comment(self,d): self.out.append('<!--'+d+'-->')
 def handle_decl(self,d): self.out.append('<!'+d+'>')
 def handle_pi(self,d): self.out.append('<?'+d+'>')

def main():
 p=argparse.ArgumentParser(); p.add_argument('--authorized',action='store_true',help='Confirm you are allowed to copy the website'); p.add_argument('--max-pages',type=int,default=300); p.add_argument('--max-assets',type=int,default=3000); p.add_argument('--delay',type=float,default=.25); args=p.parse_args()
 if not args.authorized: p.error('Confirm authorization using --authorized')
 MIRROR.mkdir(parents=True,exist_ok=True); (MIRROR/'assets').mkdir(exist_ok=True); (MIRROR/'pages').mkdir(exist_ok=True)
 robots=RobotFileParser(); robots.set_url(urljoin(ORIGIN,'robots.txt'))
 try: robots.read()
 except Exception as e: print('Cannot check robots.txt:',e); return 1
 q=collections.deque(); aq=collections.deque(); seen=set(); assets=set(); pages={}; errors=[]
 def addpage(u):
  u=normalize(u)
  if u not in seen and len(seen)<args.max_pages and robots.can_fetch(UA,u): seen.add(u); q.append(u)
 def addasset(u):
  u=normalize(u)
  if u not in assets and len(assets)<args.max_assets and robots.can_fetch(UA,u): assets.add(u); aq.append(u)
 for s in SEEDS: addpage(urljoin(ORIGIN,s))
 while q:
  u=q.popleft(); print('PAGE',u,flush=True)
  try:
   data,kind,enc=fetch(u)
   if kind!='text/html': raise ValueError('not HTML: '+kind)
   parser=Rewriter(u,addpage,addasset); parser.feed(data.decode(enc,errors='replace')); path=pagepath(u); f=hashlib.sha256(path.encode()).hexdigest()[:24]+'.html'; (MIRROR/'pages'/f).write_text(''.join(parser.out),encoding='utf-8'); pages[path]={'file':f,'title':html.unescape(''.join(parser.title_parts)).strip() or path,'source':u}
  except Exception as e: errors.append({'url':u,'error':str(e)})
  time.sleep(args.delay)
 while aq:
  u=aq.popleft(); print('ASSET',u,flush=True)
  try:
   b,kind,enc=fetch(u)
   if kind=='text/css' or urlsplit(u).path.endswith('.css'):
    rw=Rewriter(u,addpage,addasset); css=rw.css(b.decode(enc,errors='replace')); css=re.sub(r'(@import\s+)([\'"])([^\'"]+)\2',lambda m:m[1]+'"'+rw.url(m[3],'asset')+'"',css,flags=re.I); b=css.encode()
   (MIRROR/assetpath(u)).write_bytes(b)
  except Exception as e: errors.append({'url':u,'error':str(e)})
  time.sleep(args.delay)
 if pages:
  (MIRROR/'manifest.json').write_text(json.dumps(pages,indent=2,ensure_ascii=False),encoding='utf-8')
 (MIRROR/'import-report.json').write_text(json.dumps({'pages':len(pages),'assets_discovered':len(assets),'errors':errors},indent=2,ensure_ascii=False),encoding='utf-8'); print(f'Imported {len(pages)} pages; {len(errors)} errors. Review import-report.json.'); return 0 if pages else 1
if __name__=='__main__': raise SystemExit(main())
