import {existsSync,readFileSync,readdirSync} from 'node:fs';
import {resolve,dirname,join} from 'node:path';
import {fileURLToPath} from 'node:url';
const root=fileURLToPath(new URL('../',import.meta.url));
const required=['components/ResearchAreas.jsx','components/ScienceHome.jsx','components/OptimizationGraph.jsx','components/Portfolio.jsx','components/ProjectDetail.jsx','components/ProjectFields.jsx','lib/portfolio.mjs','lib/shortest-path.mjs','lib/home-defaults.mjs','app/sitemap.js','app/robots.js','supabase/08_portfolio.sql','supabase/09_portfolio_check.sql','package.json','next.config.mjs','app/layout.jsx','app/globals.css','app/page.jsx','app/router/page.jsx','components/PublicPage.jsx','components/SiteImage.jsx','lib/content-format.mjs','lib/site-assets.mjs','lib/local-assets.mjs','supabase/06_site_content.sql','proxy.js','lib/routing.mjs','app/admin/page.jsx','app/admin/Admin.jsx','app/api/media/route.js','app/api/health/route.js','app/error.jsx','app/not-found.jsx','lib/supabase.js','lib/public-data.mjs','lib/structure.mjs','supabase/01_schema.sql','supabase/02_seed.sql','supabase/03_admin.sql','supabase/04_check.sql'];
const issues=required.filter(p=>!existsSync(join(root,p))).map(p=>'Missing file: '+p);
for(const legacy of ['app/[[...slug]]','app/[...slug]','app/_components','app/api/media/[id]'])if(existsSync(join(root,legacy)))issues.push('Delete obsolete folder: '+legacy);
function check(dir){if(!existsSync(dir))return;for(const e of readdirSync(dir,{withFileTypes:true})){const p=join(dir,e.name);if(e.isDirectory()){check(p);continue;}if(!/\.(m?js|jsx)$/.test(p))continue;const code=readFileSync(p,'utf8');for(const m of code.matchAll(/(?:\bfrom\s*|\bimport\s*)['"](\.[^'"]+)['"]/g)){const path=resolve(dirname(p),m[1]);if(![path,path+'.js',path+'.jsx',path+'.mjs',join(path,'index.js')].some(existsSync))issues.push('Unresolved import '+m[1]+' in '+p.replace(root,''));}}}
check(join(root,'app'));check(join(root,'lib'));check(join(root,'components'));
if(existsSync(join(root,'proxy.js'))){const proxy=readFileSync(join(root,'proxy.js'),'utf8');if(!proxy.includes('./lib/routing.mjs'))issues.push('Unexpected proxy import');}
if(issues.length){console.error('[ICOOR] Incomplete or conflicting upload:\n'+issues.join('\n'));process.exit(1);}
console.log('[ICOOR] Required files and relative imports OK.');
