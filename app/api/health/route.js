import {publicClient} from '../../../lib/supabase.js';
import {publishedPage,healthResult} from '../../../lib/public-data.mjs';
export const dynamic='force-dynamic';
// Reports only generic public availability, never credentials, URLs, or user information.
export async function GET(){
  const result=healthResult(await publishedPage(publicClient(),'/'));
  return Response.json(result,{status:result.ok?200:503,headers:{'Cache-Control':'no-store','X-Robots-Tag':'noindex'}});
}
