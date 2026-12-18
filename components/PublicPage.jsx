import {cache} from 'react';
import {notFound,redirect} from 'next/navigation';
import {publicClient,unwrap} from '../lib/supabase.js';
import {publishedPage} from '../lib/public-data.mjs';
import {meta} from '../lib/portfolio.mjs';
import {localized,mediaUrl} from '../lib/studio.mjs';
import StudioRender from './StudioRender.jsx';
const load=cache(async(path)=>{const sb=publicClient();const r=await publishedPage(sb,path);return r.state==='not_found'&&['/5gmeta','/5g-meta-2'].includes(path)?publishedPage(sb,path==='/5gmeta'?'/5g-meta-2':'/5gmeta'):r;});
export async function pageMetadata(path,lang){const result=await load(path);if(result.state!=='ok')return {};const page=localized(result.page,lang),home=(await load('/')).page,s=home?.presentation?.site||{},image=mediaUrl(page.presentation?.cover);return {title:page.presentation?.seoTitle||meta(page).seo_title||page.title,description:page.seo_description||page.summary||undefined,alternates:{canonical:path},icons:s.favicon?{icon:mediaUrl(s.favicon)}:undefined,openGraph:{title:page.presentation?.seoTitle||meta(page).seo_title||page.title,description:page.summary||undefined,url:path,type:'website',images:image?[image]:undefined}};}
export default async function PublicPage({path,lang='en'}){
 if(path==='/home')redirect('/');const result=await load(path);
 if(result.state==='not_found'&&path!=='/')notFound();if(result.state!=='ok')return <main className="setup"><h1>ICOOR</h1><p>{result.state==='not_configured'?'Configura Supabase.':'Il sito è temporaneamente indisponibile.'}</p><a href="/admin">Area riservata</a></main>;
 const sb=publicClient(),[a,b]=await Promise.all([sb.from('icoor_content').select('*').eq('status','published').order('nav_order'),sb.from('icoor_media').select('*')]);const items=unwrap(a),media=unwrap(b),settings=items.find(c=>c.path==='/')?.presentation?.site;
 return <StudioRender page={result.page} items={items} media={media} settings={settings} lang={typeof lang==='string'?lang:'en'}/>;
}
