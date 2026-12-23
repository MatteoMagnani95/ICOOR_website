#!/usr/bin/env python3
"""Import from an authorized LOCAL wp-content/uploads copy. No service-role key.
A dry-run is the default. No data are published automatically.
"""
import argparse, csv, getpass, json, os, sys, uuid
from pathlib import Path
from urllib.request import Request, urlopen
from urllib.parse import urlencode, quote, urlsplit
from urllib.error import HTTPError

MIME={'pdf':'application/pdf','png':'image/png','jpg':'image/jpeg','jpeg':'image/jpeg','webp':'image/webp','gif':'image/gif','docx':'application/vnd.openxmlformats-officedocument.wordprocessingml.document','xlsx':'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet','pptx':'application/vnd.openxmlformats-officedocument.presentationml.presentation','txt':'text/plain','mp4':'video/mp4'}
LIMIT=25*1024*1024

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--uploads',required=True,type=Path,help='Local wp-content/uploads directory')
    parser.add_argument('--apply',action='store_true',help='Actually upload and associate')
    parser.add_argument('--report',default='icoor-media-report.csv')
    args=parser.parse_args()
    root=args.uploads.resolve(strict=True)
    if not root.is_dir():raise SystemExit('uploads must be a directory')
    base=os.environ.get('ICOOR_SUPABASE_URL','').rstrip('/')
    key=os.environ.get('ICOOR_SUPABASE_KEY','')
    target=urlsplit(base)
    if target.scheme!='https' or not target.hostname or not target.hostname.endswith('.supabase.co') or target.path or target.username or target.password or not key or key.startswith('sb_secret_'):
        raise SystemExit('Set ICOOR_SUPABASE_URL and ICOOR_SUPABASE_KEY (publishable or anon; never service_role).')
    if key.count('.')==2: # legacy JWT key: refuse service_role or unknown role
        import base64
        try:
            part=key.split('.')[1]; claims=json.loads(base64.urlsafe_b64decode(part+'='*(-len(part)%4)))
            if claims.get('role')!='anon':raise ValueError()
        except Exception:raise SystemExit('Only anon or publishable keys supported.')
    elif not key.startswith('sb_publishable_'):raise SystemExit('Use publishable or legacy anon key.')
    def request(method,path,data=None,token=None,mime='application/json',prefer=None):
        headers={'apikey':key,'Content-Type':mime}
        if token:headers['Authorization']='Bearer '+token
        if prefer:headers['Prefer']=prefer
        if method=='POST' and path.startswith('/storage/'):headers['x-upsert']='false'
        if data is not None and not isinstance(data,bytes):data=json.dumps(data).encode()
        with urlopen(Request(base+path,data=data,headers=headers,method=method),timeout=90) as r:
            raw=r.read()
            return json.loads(raw) if raw else None
    auth=request('POST','/auth/v1/token?grant_type=password',{'email':input('CMS staff email: ').strip(),'password':getpass.getpass('CMS staff password: ')})
    token=auth['access_token']; user=auth['user']['id']
    def api(method,path,data=None,**kw):return request(method,path,data,token=token,**kw)
    staff=api('GET','/rest/v1/icoor_staff?'+urlencode({'select':'role','user_id':'eq.'+user}))
    if not staff:raise SystemExit('User is not authorized by ICOOR CMS.')
    rows=[]
    for offset in range(0,10000000,500):
        result=api('GET','/rest/v1/icoor_legacy_media?'+urlencode({'select':'*','order':'wp_id.asc','limit':500,'offset':offset}))
        rows.extend(result)
        if len(result)<500:break
    print(f'{len(rows)} media records. Mode: {"UPLOAD" if args.apply else "DRY RUN"}')
    if args.apply and input('Upload to '+target.hostname+'? Type IMPORTA: ')!='IMPORTA':raise SystemExit('Cancelled.')
    report=[]
    for row in rows:
        rel=row['relative_file']
        status='missing';detail=''
        try:
            path=(root/rel).resolve()
            if not rel or not path.is_relative_to(root):status='invalid_path'
            elif row.get('imported_media_id'):status='already_linked'
            elif not path.is_file():status='missing'
            elif path.suffix.lower().lstrip('.') not in MIME or not 1<=path.stat().st_size<=LIMIT:status='unsupported'
            else:
                status='ready'
                if args.apply:
                    ext=path.suffix.lower().lstrip('.');mid=str(uuid.uuid5(uuid.NAMESPACE_URL,'icoor-cms-legacy-media:'+row['wp_id']));object_path=mid+'.'+ext
                    existing=api('GET','/rest/v1/icoor_media?'+urlencode({'select':'id,object_path','id':'eq.'+mid}))
                    storage='/storage/v1/object/icoor-media/'+quote(object_path,safe='')
                    if not existing:
                        try:
                            api('POST',storage,path.read_bytes(),mime=MIME[ext])
                        except HTTPError as exc:
                            # Never overwrite and never delete any prior object. An orphan from a
                            # previous interrupted run must be reviewed manually.
                            if exc.code in (400,409):raise RuntimeError('Storage conflict or rejected upload: inspect manually')
                            raise
                        try:
                            api('POST','/rest/v1/icoor_media',{'id':mid,'object_path':object_path,'filename':path.name,'mime':MIME[ext],'bytes':path.stat().st_size,'alt':row['title']},prefer='return=minimal')
                        except Exception:
                            # An ambiguous HTTP failure may have inserted metadata;
                            # the existing storage policy blocks removal in that case.
                            try:api('DELETE',storage)
                            except Exception:pass
                            raise
                    elif existing[0]['object_path']!=object_path:
                        raise RuntimeError('Existing metadata conflict')
                    api('PATCH','/rest/v1/icoor_legacy_media?'+urlencode({'wp_id':'eq.'+row['wp_id']}),{'imported_media_id':mid},prefer='return=minimal')
                    status='imported'
        except Exception as exc:
            status='error';detail=(f'HTTP {exc.code}' if isinstance(exc,HTTPError) else str(exc))[:300]
        report.append({'wp_id':row['wp_id'],'relative_file':rel,'status':status,'detail':detail})
    with open(args.report,'w',encoding='utf-8-sig',newline='') as f:
        writer=csv.DictWriter(f,fieldnames=['wp_id','relative_file','status','detail']);writer.writeheader();writer.writerows(report)
    from collections import Counter
    print(dict(Counter(r['status'] for r in report)))
    print('Report:',args.report,'(private; do not commit)')
    return int(any(r['status']=='error' for r in report))
if __name__=='__main__':sys.exit(main())
