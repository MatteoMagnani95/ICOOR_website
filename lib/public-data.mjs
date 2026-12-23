// Anonymous-only data access. Database errors are deliberately distinct from missing pages.
export async function publishedPage(client, path) {
  if (!client) return {state:'not_configured',page:null};
  try {
    const {data,error}=await client.from('icoor_content').select('*').eq('path',path).eq('status','published').maybeSingle();
    if(error) return {state:'database_error',page:null,code:error.code||'unknown'};
    return data ? {state:'ok',page:data} : {state:'not_found',page:null};
  } catch {
    return {state:'database_error',page:null,code:'connection_failed'};
  }
}
export function routePath(slugs) {
  return '/'+(Array.isArray(slugs)?slugs:[]).join('/');
}
export function healthResult(result) {
  return {ok:result.state==='ok',homepage:result.state,release:'6.1.0'};
}

// Secondary public reads must never take down the published page. Only the
// primary page remains mandatory. All queries retain the published filter.
// Error codes are safe diagnostic metadata; no query contents or credentials.
function publicCode(error){return typeof error?.code==='string'&&/^[A-Z0-9_]{1,30}$/i.test(error.code)?error.code:'query_failed';}
async function publicRows(label,query){
  try{
    const {data,error}=await query();
    if(error){const code=publicCode(error);console.error('[ICOOR] Public section failed:',label,code);return {rows:[],state:'error',code};}
    if(!Array.isArray(data)){console.error('[ICOOR] Unexpected public section:',label);return {rows:[],state:'error',code:'invalid_response'};}
    return {rows:data.filter(x=>x&&typeof x==='object'),state:'ok'};
  }catch{console.error('[ICOOR] Public section failed:',label,'connection_failed');return {rows:[],state:'error',code:'connection_failed'};}
}
export async function publicNavigation(client){
  const read=fields=>client.from('icoor_content').select(fields).eq('status','published').eq('show_in_nav',true).order('nav_order');
  const current=await publicRows('navigation',()=>read('path,title,parent_path,nav_order,presentation'));
  if(current.state==='ok')return current;
  // Older database schemas may not yet have the presentation column.
  const baseline=await publicRows('navigation_baseline',()=>read('path,title,parent_path,nav_order'));
  return baseline.state==='ok'?{...baseline,state:'compatible',code:current.code}:baseline;
}
export async function publicSections(client,{path,kind}){
  const home=path==='/',portfolio=['/european-projects','/our-projects'].includes(path);
  const skipped={rows:[],state:'skipped'};
  const [navigation,children,news,projects,network]=await Promise.all([
    publicNavigation(client),
    publicRows('children',()=>client.from('icoor_content').select('*').eq('parent_path',path).eq('status','published').order('nav_order').order('created_at',{ascending:false})),
    home||kind==='project'?publicRows('news',()=>client.from('icoor_content').select('*').in('kind',home?['news']:['news','document']).eq('status','published').order('event_date',{ascending:false,nullsFirst:false}).order('created_at',{ascending:false}).limit(home?3:100)):skipped,
    home||portfolio?publicRows('projects',()=>client.from('icoor_content').select('*').eq('kind','project').eq('status','published').order('nav_order')):skipped,
    home?publicRows('network',()=>client.from('icoor_content').select('*').in('path',['/members-2','/networks-partners']).eq('status','published')):skipped
  ]);
  const sections={navigation,children,news,projects,network};
  return {nav:navigation.rows,children:children.rows,news:news.rows,projects:projects.rows,network:network.rows,
    diagnostics:Object.fromEntries(Object.entries(sections).map(([name,value])=>[name,{state:value.state,...(value.code?{code:value.code}:{})}]))};
}
export function publicAttachments(client,ids){
  return publicRows('attachments',()=>client.from('icoor_media').select('*').in('id',ids));
}
