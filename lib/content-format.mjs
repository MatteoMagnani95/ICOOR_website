import {isHeader} from './legacy.mjs';
// A deliberately small text format: React escapes all content; never render raw HTML.
export function safeLink(value){
  if(typeof value!=='string'||/[\u0000-\u0020\u007f\\]/.test(value))return null;
  if(/^\/(?!\/)/.test(value))return value;
  try {const u=new URL(value);return ['https:','http:','mailto:'].includes(u.protocol)&&!u.username&&!u.password?value:null;}catch{return null;}
}
export function inlineParts(line){
  const parts=[];let last=0;
  for(const m of line.matchAll(/\[([^\]\n]+)\]\(([^)\n]+)\)/g)){
    if(m.index>last)parts.push({text:line.slice(last,m.index)});
    const href=safeLink(m[2]);parts.push(href?{text:m[1],href}:{text:m[0]});last=m.index+m[0].length;
  }
  if(last<line.length)parts.push({text:line.slice(last)});
  return parts;
}
export function bodyBlocks(body){
  const blocks=[];for(const raw of String(body||'').split(/\r?\n/)){
    const line=raw.trim();if(!line)continue;
    const image=line.match(/^!\[([^\]]*)\]\(([^)]+)\)$/);
    if(image){const src=safeLink(image[2]);if(src&&(src.startsWith('https://')||src.startsWith('/')))blocks.push({type:'image',alt:image[1],src});else blocks.push({type:'paragraph',text:line});continue;}
    if(line.startsWith('## ')){blocks.push({type:'heading',text:line.slice(3)});continue;}
    if(line.startsWith('- ')){const last=blocks.at(-1);if(last?.type==='list')last.items.push(line.slice(2));else blocks.push({type:'list',items:[line.slice(2)]});continue;}
    blocks.push({type:'paragraph',text:line});
  }return blocks;
}
export function groupNavigation(rows){
  const all=rows.filter(isHeader);
  const roots=all.filter(r=>!r.parent_path||!all.some(p=>p.path===r.parent_path));
  const walk=(r,seen=new Set())=>({...r,children:all.filter(c=>c.parent_path===r.path&&!seen.has(c.path)&&c.path!==r.path).map(c=>walk(c,new Set([...seen,r.path])))});return roots.map(r=>walk(r));
}
