import {createClient} from '@supabase/supabase-js';
const url=process.env.NEXT_PUBLIC_SUPABASE_URL;
const key=process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;
export const configured=Boolean(url&&key);
export function publicClient(){return configured?createClient(url,key,{auth:{persistSession:false,autoRefreshToken:false,detectSessionInUrl:false},global:{fetch:(input,init)=>fetch(input,{...init,cache:'no-store'})}}):null;}
let instance;
export function browserClient(){if(!configured)throw Error('Configura le variabili Supabase.');return instance??=createClient(url,key,{auth:{detectSessionInUrl:false}});}
export function unwrap(result){if(result.error)throw new Error(result.error.message);return result.data;}
export const BUCKET='icoor-media';
