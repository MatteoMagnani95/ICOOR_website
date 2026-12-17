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
  return {ok:result.state==='ok',homepage:result.state,release:'3.0.0'};
}
