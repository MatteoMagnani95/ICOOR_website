import {publicClient} from '../lib/supabase.js';
export const dynamic='force-dynamic';
export default async function sitemap(){const client=publicClient(),base=(process.env.NEXT_PUBLIC_SITE_URL||'https://icoor-website.vercel.app').replace(/\/$/,'');if(!client)return [];const {data,error}=await client.from('icoor_content').select('path,updated_at').eq('status','published');if(error)throw new Error('Public sitemap unavailable');return data.map(p=>({url:base+p.path,lastModified:p.updated_at}));}
