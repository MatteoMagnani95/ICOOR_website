import {validPath,slugify} from './structure.mjs';
export const LEGACY_PROJECT_ROUTES={
 '/projects':'/european-projects','/projects/fenix':'/fenix','/projects/plan4res':'/plan4res-2','/projects/elviten':'/elviten','/projects/optitruck':'/optitruck','/projects/aeolix':'/aeolix','/projects/nemo':'/nemo','/projects/success':'/success','/projects/co-gistics':'/co-gistics','/projects/m2-c-e':'/m2ce','/projects/citylog':'/citylog','/projects/smartcem':'/smartcem','/projects/heero2':'/heero2','/projects/safe-raider':'/saferider','/projects/id4ev':'/id4ev','/projects/acdc':'/acdc','/projects/deserve':'/deserve','/projects/mmove':'/mmove','/projects/eurofot':'/eurofot','/projects/asset-road':'/asset','/projects/arrival':'/arrival','/projects/isi-padas':'/isi-padas','/projects/device':'/device','/projects/ameplm':'/ameplm','/projects/iuwmm':'/iuwmm','/projects/on-time':'/ontime','/projects/sail':'/sail'
};
export function legacyRedirect(path){return LEGACY_PROJECT_ROUTES[path.replace(/\/$/,'')]||null;}
export function navLabel(row){const s=row.presentation?.nav_label;return typeof s==='string'&&s.trim()?s.trim():row.title;}
export function navLocation(row){const x=row.presentation?.nav_location;return ['header','footer','both'].includes(x)?x:'header';}
export const isHeader=row=>row.path!=='/transparency-in-administration'&&['header','both'].includes(navLocation(row));
export const isFooter=row=>['footer','both'].includes(navLocation(row))||row.path==='/transparency-in-administration';
export function reorder(list,from,to){if(!Number.isInteger(from)||!Number.isInteger(to)||from<0||to<0||from>=list.length||to>=list.length)return list;const copy=list.slice();copy.splice(to,0,copy.splice(from,1)[0]);return copy;}
export function wouldCycle(items,path,parent){const seen=new Set([path]);let cur=parent;while(cur){if(seen.has(cur))return true;seen.add(cur);cur=items.find(r=>r.path===cur)?.parent_path;}return false;}
export function candidateForm(row,existing,initial){
 const kind=row.source_type==='project'?'project':row.source_type==='post'?'news':'page';
 const target=validPath(row.suggested_path)?row.suggested_path:('/'+(slugify(row.title)||'legacy-'+row.source_id));
 if(existing)return {...initial,...existing,parent_path:existing.parent_path||'',event_date:existing.event_date||''};
 const parent=kind==='project'?'/european-projects':kind==='news'?'/news-events':'';
 return {...initial,path:target,kind,title:row.title,body:row.body||'',summary:row.summary||'',parent_path:parent,status:'draft',show_in_nav:false,project_meta:kind==='project'?{...row.original_meta.project_meta}:{}};
}
export function attachImportedUrls(body,linked){let result=String(body||'');for(const m of linked){if(!m.imported_media_id||!m.original_url)continue;const url='/api/media/'+m.imported_media_id;const variants=[m.original_url,m.original_url.replace(/^https:/,'http:'),m.original_url.replace(/^http:/,'https:')];for(const v of variants)result=result.split('('+v+')').join('('+url+')');}return result;}
