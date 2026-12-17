import {createClient} from '@supabase/supabase-js';
const url=process.env.NEXT_PUBLIC_SUPABASE_URL?.trim();
const key=process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY?.trim()||process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY?.trim();
function isConfigured(){
  if(!url||!key||key.startsWith('sb_secret_')||key.includes('REPLACE_ME'))return false;
  try{return ['http:','https:'].includes(new URL(url).protocol)&&!url.includes('YOUR_PROJECT_REF');}catch{return false;}
}
export const configured=isConfigured();
export function publicClient(){return configured?createClient(url,key,{auth:{persistSession:false,autoRefreshToken:false,detectSessionInUrl:false},global:{fetch:(input,init)=>fetch(input,{...init,cache:'no-store'})}}):null;}
let instance;
export function browserClient(){if(!configured)throw Error('Configura le variabili Supabase.');return instance??=createClient(url,key,{auth:{detectSessionInUrl:false}});}
export function unwrap(result){if(result.error)throw new Error(result.error.message);return result.data;}
export const BUCKET='icoor-media';
