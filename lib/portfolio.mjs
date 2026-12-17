import {safeLink} from './content-format.mjs';
export const meta=p=>p?.project_meta&&typeof p.project_meta==='object'&&!Array.isArray(p.project_meta)?p.project_meta:{};
export const strings=v=>Array.isArray(v)?v.filter(x=>typeof x==='string'&&x.trim()):[];
export function projectStatus(p,today=new Date().toISOString().slice(0,10)){
 const m=meta(p);if(['Completed','Ongoing','Planned','Unverified'].includes(m.status_override))return m.status_override;
 if(/^\d{4}-\d{2}-\d{2}$/.test(m.start_date||'')&&m.start_date>today)return 'Planned';
 if(/^\d{4}-\d{2}-\d{2}$/.test(m.end_date||''))return m.end_date<today?'Completed':m.start_date&&m.start_date<=today?'Ongoing':'Unverified';
 return ['Completed','Ongoing','Planned'].includes(m.project_status)?m.project_status:'Unverified';
}
export function period(p){const m=meta(p);return [m.start_date,m.end_date].filter(Boolean).join(' – ')||m.period_label||'';}
export const projectYear=p=>String(meta(p).start_date||meta(p).project_year||'').slice(0,4);
export function filterProjects(rows,f={},today){const q=(f.query||'').toLocaleLowerCase().trim();const selected=rows.filter(p=>{const m=meta(p);return (!q||[p.title,p.summary,p.body,m.acronym,m.full_title,m.grant_agreement,...strings(m.research_categories)].join(' ').toLowerCase().includes(q))&&(!f.status||projectStatus(p,today)===f.status)&&(!f.programme||(f.programme==='Other Programmes'?!['Horizon Europe','Horizon 2020','Connecting Europe Facility','COST'].includes(m.funding_programme)&&!!m.funding_programme:m.funding_programme===f.programme))&&(!f.area||strings(m.research_categories).includes(f.area))&&(!f.year||projectYear(p)===f.year)&&(!f.member||strings(m.members).includes(f.member))&&(!f.role||m.coordination_role===f.role);});return selected.sort((a,b)=>f.order==='name'?a.title.localeCompare(b.title):f.order==='oldest'?(meta(a).start_date||projectYear(a)||'9999').localeCompare(meta(b).start_date||projectYear(b)||'9999'):(meta(b).start_date||projectYear(b)||'').localeCompare(meta(a).start_date||projectYear(a)||'')||a.title.localeCompare(b.title));}
export function projectLogo(p,local={}){const m=meta(p);if(typeof m.logo_media_id==='string'&&/^[a-f0-9-]{36}$/i.test(m.logo_media_id)&&p.media_ids?.includes(m.logo_media_id))return '/api/media/'+m.logo_media_id;const key=String(m.acronym||p.title||'').toLowerCase().replace(/[^a-z0-9]+/g,'-').replace(/^-|-$/g,'');const url=local['project:'+key]||local[m.logo_source];return typeof url==='string'&&url.startsWith('/projects/')?url:null;}
export const externalUrl=v=>{const s=safeLink(v);return s&&/^https?:\/\//.test(s)?s:null;};
