#!/usr/bin/env python3
"""Stage official candidate graphics for manual review; install approved local logos.
Run --authorized --download, review files in logo-review, then --authorized --install.
For brand kits, manually extract the official logo to logo-review/<key>/logo.<ext>.
Only raster images accepted by this helper; review SVG separately before adding to repository.
"""
import argparse, json, pathlib, re, urllib.request, urllib.parse
root=pathlib.Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser(description=__doc__);p.add_argument('--authorized',action='store_true');m=p.add_mutually_exclusive_group(required=True);m.add_argument('--download',action='store_true');m.add_argument('--install',action='store_true');a=p.parse_args()
if not a.authorized:p.error('Confirm authorization for logo reuse first.')
rows=json.loads((root/'scripts/portfolio-sources.json').read_text());assets=json.loads((root/'scripts/content-sources.json').read_text())['assets'];review=root/'logo-review';review.mkdir(exist_ok=True)
formats={'image/png':'.png','image/jpeg':'.jpg','image/webp':'.webp','image/gif':'.gif'}
def valid(data,ext):
 return 0<len(data)<=15*1024*1024 and (data.startswith(b'\x89PNG\r\n\x1a\n') if ext=='.png' else data.startswith(b'\xff\xd8\xff') if ext=='.jpg' else data[:4]==b'RIFF' and data[8:12]==b'WEBP' if ext=='.webp' else data.startswith((b'GIF87a',b'GIF89a')) if ext=='.gif' else False)
def key(x):return re.sub(r'[^a-z0-9]+','-',x.lower()).strip('-')
items=[(key(x['meta']['acronym']),x['meta'].get('logo_source'),x['meta'].get('brand_kit')) for x in rows];items.append(('icoor-institution',assets['logo'],None))
manifest=root/'lib/local-assets.mjs';mapping=json.loads(manifest.read_text().split('=',1)[1].strip().rstrip(';'));report=[]
for k,url,kit in items:
 d=review/k;d.mkdir(exist_ok=True);status='manual review needed';dest=None
 if a.download and url:
  try:
   if urllib.parse.urlsplit(url).scheme!='https':raise ValueError('HTTPS required')
   with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'ICOOR migration/5.0','Accept':'image/*'}),timeout=10) as r:
    if urllib.parse.urlsplit(r.url).scheme!='https':raise ValueError('Non-HTTPS redirect')
    ext=formats.get(r.headers.get_content_type());data=r.read(15*1024*1024+1)
    if not valid(data,ext):raise ValueError('unsupported file or image signature; use manual review')
   (d/('candidate'+ext)).write_bytes(data);status='candidate downloaded; review and rename to logo'+ext
  except Exception as e:status='download failed: '+str(e)
 elif a.install:
  candidates=[f for f in d.glob('logo.*') if f.suffix.lower() in formats.values()]
  if len(candidates)==1:
   f=candidates[0];data=f.read_bytes();ext=f.suffix.lower()
   if valid(data,ext):
    dest=('/assets/icoor-logo'+ext) if k=='icoor-institution' else ('/projects/'+k+'/logo'+ext)
    out=root/'public'/dest.lstrip('/');out.parent.mkdir(parents=True,exist_ok=True);out.write_bytes(data);mapping[assets['logo'] if k=='icoor-institution' else 'project:'+k]=dest;status='installed from user-approved logo'
   else:status='invalid approved image'
  elif len(candidates)>1:status='multiple approved files; retain one'
 report.append(dict(key=k,source=url,brand_kit=kit,status=status,local=dest));print(k,status)
if a.install:manifest.write_text('export const LOCAL_ASSETS = '+json.dumps(mapping,indent=2)+';\n')
(root/'scripts/project-logo-report.json').write_text(json.dumps(report,indent=2))
