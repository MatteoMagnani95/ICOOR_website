import {publicClient} from '../../../lib/supabase.js';
import {publishedPage,healthResult,publicSections} from '../../../lib/public-data.mjs';
export const dynamic='force-dynamic';
// Reports only generic public availability, never credentials, URLs, or user information.
export async function GET(request){
  const sb=publicClient(),home=await publishedPage(sb,'/');
  const result=healthResult(home);
  if(result.ok&&new URL(request.url).searchParams.get('details')==='1'){
    const {diagnostics}=await publicSections(sb,{path:'/',kind:home.page.kind});
    result.sections=diagnostics;
    result.ok=!Object.values(diagnostics).some(r=>r.state==='error');
  }
  return Response.json(result,{status:result.ok?200:503,headers:{'Cache-Control':'no-store','X-Robots-Tag':'noindex'}});
}
