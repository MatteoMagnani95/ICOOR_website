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
  const aliases={'/5GMETA':'/5g-meta-2','/transparency-in-administration/bandi-di-gara-e-contratti-2':'/transparency-in-administration/bandi-di-gara-e-contratti','/transparency-in-administration/controlli-e-rilievi-sullamministrazione':'/transparency-in-administration/controlli-e-rilievi-sull-amministrazione','/transparency-in-administration/pagamenti-dellamministrazione':'/transparency-in-administration/pagamenti-dell-amministrazione'};
  path=aliases[path]||path;
  if(path==='/'||!validPath(path))return null;
  return {pathname:'/router',key:'icoorPath',value:path};
}
