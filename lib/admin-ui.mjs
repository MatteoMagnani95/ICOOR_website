import {TYPES} from './structure.mjs';
export const PAGE_SIZE=24;
export function matchContent(rows,{query='',kind='all',status='all',sort='recent'}={}){
 const q=query.trim().toLocaleLowerCase('it');
 return rows.filter(r=>(kind==='all'||r.kind===kind)&&(status==='all'||r.status===status)&&(!q||[r.title,r.path,r.summary,r.project_meta?.acronym].filter(Boolean).join(' ').toLocaleLowerCase('it').includes(q))).sort((a,b)=>sort==='title'?String(a.title).localeCompare(String(b.title),'it'):String(b.updated_at||'').localeCompare(String(a.updated_at||'')));
}
export function mediaKind(m){const mime=String(m?.mime||'');if(mime.startsWith('image/'))return 'image';if(mime.startsWith('video/'))return 'video';return 'document';}
export const mediaKindLabel=m=>({image:'Immagine',video:'Video',document:'Documento'})[mediaKind(m)];
export function formatSize(bytes){const n=Number(bytes);if(!Number.isFinite(n)||n<0)return '—';return n>=1048576?(n/1048576).toFixed(1).replace('.',',')+' MB':Math.ceil(n/1024)+' KB';}
export function matchMedia(rows,{query='',kind='all',linked='all'}={},used=new Set()){
 const q=query.trim().toLocaleLowerCase('it');
 return rows.filter(m=>(kind==='all'||mediaKind(m)===kind)&&(linked==='all'||(linked==='linked')===used.has(m.id))&&(!q||[m.filename,m.alt].filter(Boolean).join(' ').toLocaleLowerCase('it').includes(q)));
}
export function slicePage(rows,page,size=PAGE_SIZE){const total=Math.max(1,Math.ceil(rows.length/size)),current=Math.max(1,Math.min(total,page));return {rows:rows.slice((current-1)*size,current*size),current,total,count:rows.length,start:rows.length?(current-1)*size+1:0,end:Math.min(current*size,rows.length)};}
export function typeLabel(kind){return TYPES[kind]||'Contenuto';}
export function formatDate(value){if(!value)return '—';const date=new Date(value);return Number.isNaN(date.getTime())?'—':new Intl.DateTimeFormat('it-IT',{dateStyle:'medium',timeZone:'Europe/Rome'}).format(date);}
