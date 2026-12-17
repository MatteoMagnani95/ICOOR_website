import {cache} from 'react';
import {notFound,redirect} from 'next/navigation';
import {publicClient,unwrap} from '../lib/supabase.js';
import {publishedPage} from '../lib/public-data.mjs';

const load=cache(async(path)=>publishedPage(publicClient(),path));
export async function pageMetadata(path){
  const result=await load(path);
  return result.state==='ok'?{title:result.page.title,description:result.page.seo_description||result.page.summary||undefined}:{};
}
function Unavailable({state}){
  const messages={not_configured:'Il collegamento a Supabase non è ancora configurato.',database_error:'Il sito è temporaneamente indisponibile. Riprova più tardi.',not_found:'La homepage non è attualmente pubblicata.'};
  return <main className="setup"><h1>ICOOR</h1><p>{messages[state]}</p><a href="/admin">Area riservata</a></main>;
}
async function Attachments({ids,sb}){
  if(!ids?.length)return null;
  const rows=unwrap(await sb.from('icoor_media').select('*').in('id',ids));
  const links=rows.map(m=>({...m,url:'/api/media/'+m.id}));
  return <div className="attachments">{links.map(m=><div key={m.id}>{m.mime.startsWith('image/')?<figure><img src={m.url} alt={m.alt||m.filename}/><figcaption>{m.alt}</figcaption></figure>:m.mime==='video/mp4'?<video controls preload="metadata" src={m.url}/>:<a href={m.url} target="_blank" rel="noreferrer">{m.filename} ↗</a>}</div>)}</div>;
}
export default async function PublicPage({path}){
  if(path==='/home')redirect('/');
  const result=await load(path);
  if(result.state==='not_found'&&path!=='/')notFound();
  if(result.state==='database_error')console.error('[ICOOR] Public content query failed:',result.code);
  if(result.state!=='ok')return <Unavailable state={result.state}/>;
  const page=result.page;
  const sb=publicClient();
  const [navResult,childrenResult]=await Promise.all([
    sb.from('icoor_content').select('path,title').eq('status','published').eq('show_in_nav',true).order('nav_order'),
    sb.from('icoor_content').select('*').eq('parent_path',path).eq('status','published').order('nav_order').order('created_at',{ascending:false})
  ]);
  const nav=unwrap(navResult),children=unwrap(childrenResult);
  return <><header className="site-header"><a className="logo" href="/">ICOOR<span>Operations Research</span></a><nav aria-label="Main navigation">{nav.map(n=><a key={n.path} href={n.path} aria-current={n.path===path?'page':undefined}>{n.path==='/'?'Home':n.title}</a>)}</nav></header><section className="hero"><div><div className="eyebrow">Interuniversity Consortium</div><h1>{page.title}</h1>{page.summary&&<p>{page.summary}</p>}</div></section><main className="site-main">{page.event_date&&<p className="eyebrow">{page.event_date}</p>}<div className="bodytext">{page.body}</div><Attachments ids={page.media_ids} sb={sb}/>{children.length>0&&<div className="tiles">{children.map(c=><article key={c.id}><small>{c.event_date||''}</small><h2><a href={c.path}>{c.title}</a></h2>{c.summary&&<p>{c.summary}</p>}<a href={c.path}>Read more</a></article>)}</div>}</main><footer><div><strong>ICOOR</strong><p>Interuniversity Consortium for Optimization and Operation Research</p><p>C.F. – 02875691202</p></div><div><strong>Contact info</strong><p>c/o DISMI, University of Modena and Reggio Emilia<br/>Via Amendola 2, pad. Morselli<br/>42122 Reggio Emilia – ITALY</p><a href="/transparency-in-administration">Transparency in Administration</a></div><div><a href="/admin">Area riservata</a><p>© {new Date().getFullYear()} ICOOR</p></div></footer></>;
}
