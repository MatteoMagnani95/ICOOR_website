export const runtime='nodejs';
const respond=(message,status)=>Response.json({message},{status,headers:{'Cache-Control':'no-store'}});
export async function POST(request){
 const {NEXT_PUBLIC_SITE_URL,TURNSTILE_SECRET_KEY,RESEND_API_KEY,ICOOR_CONTACT_FROM,ICOOR_CONTACT_TO,NEXT_PUBLIC_CONTACT_PRIVACY_URL}=process.env;
 if(!NEXT_PUBLIC_SITE_URL||!TURNSTILE_SECRET_KEY||!RESEND_API_KEY||!ICOOR_CONTACT_FROM||!ICOOR_CONTACT_TO||!NEXT_PUBLIC_CONTACT_PRIVACY_URL)return respond('Contact form not configured.',503);
 let site;try{site=new URL(NEXT_PUBLIC_SITE_URL)}catch{return respond('Contact form not configured.',503)}
 if(request.headers.get('origin')!==site.origin)return respond('Invalid request origin.',403);
 if(!request.headers.get('content-type')?.startsWith('application/json'))return respond('Invalid request.',415);
 try{
  // Stream and cap the bytes even if Content-Length is missing.
  if(!request.body)return respond('Invalid request.',400);
  const reader=request.body.getReader();let size=0;const chunks=[];while(true){const {done,value}=await reader.read();if(done)break;size+=value.byteLength;if(size>20000){await reader.cancel();return respond('Message too large.',413)}chunks.push(value)}
  let data;try{data=JSON.parse(Buffer.concat(chunks).toString('utf8'))}catch{return respond('Invalid request.',400)}
  const get=(k,max)=>typeof data?.[k]==='string'&&data[k].length<=max?data[k].trim():'';
  const name=get('name',150),email=get('email',254),subject=get('subject',180),message=get('message',5000),token=get('token',2048);
  if(data?.website)return respond('Thank you.',200);
  if(!name||!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)||!subject||/[\r\n]/.test(subject)||!message||!token)return respond('Complete all required fields.',400);
  const challenge=await fetch('https://challenges.cloudflare.com/turnstile/v0/siteverify',{method:'POST',body:new URLSearchParams({secret:TURNSTILE_SECRET_KEY,response:token}),signal:AbortSignal.timeout(10000)});
  const proof=await challenge.json();
  if(!challenge.ok||!proof.success||proof.hostname!==site.hostname||proof.action!=='icoor_contact')return respond('Verification failed. Please try again.',403);
  const sent=await fetch('https://api.resend.com/emails',{method:'POST',headers:{Authorization:'Bearer '+RESEND_API_KEY,'Content-Type':'application/json'},body:JSON.stringify({from:ICOOR_CONTACT_FROM,to:[ICOOR_CONTACT_TO],reply_to:email,subject:'ICOOR website: '+subject,text:'Name: '+name+'\nEmail: '+email+'\n\n'+message}),signal:AbortSignal.timeout(10000)});
  if(!sent.ok)return respond('Unable to send. Please email ICOOR directly.',502);
  return respond('Thank you. Your message has been sent.',200);
 }catch{return respond('Unable to send. Please try again or email ICOOR directly.',502)}
}
