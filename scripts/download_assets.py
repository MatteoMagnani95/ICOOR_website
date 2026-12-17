#!/usr/bin/env python3
"""Download identified public brand images with authorization. No credentials; no changes to original site."""
import argparse,json, pathlib, urllib.request, urllib.parse, hashlib, time
root=pathlib.Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--authorized',action='store_true');a=p.parse_args()
if not a.authorized:p.error('Conferma i diritti di riutilizzo con --authorized')
assets=json.loads((root/'scripts/content-sources.json').read_text(encoding='utf8'))['assets'];target=root/'public/assets';target.mkdir(parents=True,exist_ok=True)
formats={'image/jpeg':'.jpg','image/png':'.png','image/webp':'.webp','image/gif':'.gif'};mapping={};errors=[]
for name,url in assets.items():
 try:
  req=urllib.request.Request(url,headers={'User-Agent':'ICOOR migration/1.0','Accept':'image/*'})
  with urllib.request.urlopen(req,timeout=25) as r:
   if urllib.parse.urlsplit(r.url).scheme!='https':raise ValueError('Non-HTTPS redirect')
   ext=formats.get(r.headers.get_content_type());data=r.read(15*1024*1024+1)
   if not ext or not data or len(data)>15*1024*1024:raise ValueError('Unexpected format or size')
   if not (data.startswith(b'\xff\xd8\xff') if ext=='.jpg' else data.startswith(b'\x89PNG\r\n\x1a\n') if ext=='.png' else data.startswith((b'GIF87a',b'GIF89a')) if ext=='.gif' else data[:4]==b'RIFF' and data[8:12]==b'WEBP'):raise ValueError('Image signature mismatch')
  filename=('icoor-logo' if name=='logo' else name)+ext;(target/filename).write_bytes(data);mapping[url]='/assets/'+filename;print('OK',name,filename)
 except Exception as e:errors.append({'name':name,'url':url,'error':str(e)});print('UNAVAILABLE',name,str(e))
 time.sleep(.2)
manifest=root/'lib/local-assets.mjs'; previous=json.loads(manifest.read_text().split('=',1)[1].strip().rstrip(';')); previous.update(mapping); manifest.write_text('export const LOCAL_ASSETS = '+json.dumps(previous,indent=2)+';\n',encoding='utf8')
(root/'scripts/assets-report.json').write_text(json.dumps({'downloaded':len(mapping),'failures':errors},indent=2),encoding='utf8')
print(f'{len(mapping)}/{len(assets)} assets downloaded. Review assets-report.json. Commit public/assets and lib/local-assets.mjs together.')
