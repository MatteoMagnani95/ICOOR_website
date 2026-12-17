#!/usr/bin/env python3
"""Generate reviewable SQL from publicly accessible WP REST pages/posts. No credentials. No writes to WP."""
import argparse, html, json, re, time
from html.parser import HTMLParser
from urllib.request import urlopen, Request
from urllib.parse import urlsplit, urlencode
from pathlib import Path
class Text(HTMLParser):
 def __init__(self): super().__init__(convert_charrefs=True); self.parts=[]; self.skip=0
 def handle_starttag(self,tag,attrs):
  if tag in ('script','style'): self.skip+=1
  if tag in ('p','div','br','li','h1','h2','h3','h4','tr'): self.parts.append('\n')
 def handle_endtag(self,tag):
  if tag in ('script','style'): self.skip=max(0,self.skip-1)
  if tag in ('p','div','li','tr'): self.parts.append('\n')
 def handle_data(self,d):
  if not self.skip:self.parts.append(d)
def plain(s):
 p=Text();p.feed(s);return re.sub(r'\n{3,}','\n\n',''.join(p.parts)).strip()
def sql(s): return "'"+s.replace('\x00','').replace("'","''")+"'"
def main():
 p=argparse.ArgumentParser();p.add_argument('--authorized',action='store_true');p.add_argument('--output',default='wordpress_review.sql');a=p.parse_args()
 if not a.authorized:p.error('Conferma di essere autorizzato con --authorized')
 rows=[];report=[]
 for endpoint in ['pages','posts']:
  page=1
  while True:
   url='https://www.icoor.it/wp-json/wp/v2/'+endpoint+'?'+urlencode({'per_page':50,'page':page,'_fields':'id,link,title,content,excerpt,date,slug'})
   with urlopen(Request(url,headers={'User-Agent':'ICOOR migration/1.0'}),timeout=30) as r:
    if urlsplit(r.url).hostname not in ('www.icoor.it','icoor.it'):raise ValueError('Redirect esterno non consentito')
    data=json.load(r);total=int(r.headers.get('X-WP-TotalPages','1'))
   for x in data:
    path=urlsplit(x['link']).path.rstrip('/') or '/'; path='/' if path=='/home' else path
    if not re.fullmatch(r'/(?:[a-z0-9][a-z0-9_-]*(?:/[a-z0-9][a-z0-9_-]*)*)?',path) or re.match(r'^/(admin|api|_next|mirror)(/|$)',path): report.append({'skipped':x['link']});continue
    title=plain(x['title']['rendered']) or x['slug'];body=plain(x['content']['rendered']);summary=plain(x.get('excerpt',{}).get('rendered',''))
    kind='news' if endpoint=='posts' else 'page';parent="'/news-events'" if kind=='news' else 'null'; date=sql(x['date'][:10]) if kind=='news' and x.get('date') else 'null'
    # Existing seed pages retain publication/menu status; new imports are drafts.
    rows.append(f"insert into public.icoor_content(path,kind,title,body,summary,parent_path,status,event_date) values({sql(path)},{sql(kind)},{sql(title)},{sql(body)},{sql(summary)},{parent},'draft',{date}) on conflict(path) do update set title=excluded.title,body=excluded.body,summary=excluded.summary where public.icoor_content.body='';")
    report.append({'path':path,'source':x['link'],'original_html':x['content']['rendered']})
   if page>=total:break
   page+=1;time.sleep(.4)
 out=Path(a.output);out.write_text('-- REVIEW BEFORE RUNNING. Execute after schema and seed. New pages are drafts. No media imported.\nbegin;\n'+'\n'.join(rows)+'\ncommit;\n',encoding='utf-8');out.with_suffix('.json').write_text(json.dumps(report,ensure_ascii=False,indent=2),encoding='utf-8');print(f'{len(rows)} statements generated; review {out} and JSON report.')
if __name__=='__main__':main()
