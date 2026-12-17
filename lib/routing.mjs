import {validPath} from './structure.mjs';
export const isMediaId=id=>typeof id==='string' && /^[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}$/i.test(id);
export function publicPathFromQuery(path){return typeof path==='string' && path!=='/' && validPath(path)?path:null;}
// Compute internal destination without changing the address visible in the browser.
export function rewriteTarget(pathname){
  let path;
  try {path=decodeURIComponent(pathname);} catch {return null;}
  if(path.length>1)path=path.replace(/\/$/,'');
  const media=path.match(/^\/api\/media\/([^/]+)$/);
  if(media&&isMediaId(media[1]))return {pathname:'/api/media',key:'id',value:media[1]};
  if(path==='/'||!validPath(path))return null;
  return {pathname:'/router',key:'icoorPath',value:path};
}
