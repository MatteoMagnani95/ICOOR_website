/* Local browser smoke: mocked Supabase HTTP responses; never use production. 
   Start: NEXT_PUBLIC_SUPABASE_URL=http://127.0.0.1:54399 NEXT_PUBLIC_SUPABASE_ANON_KEY=local-test-key npm run dev -- --port 3101
   Run: CHROMIUM_PATH=/usr/bin/chromium node scripts/studio-browser-test.mjs */
import {chromium} from 'playwright-core';
import assert from 'node:assert/strict';
const admin='aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa',homeId='11111111-1111-1111-1111-111111111111',imageId='22222222-2222-2222-2222-222222222222';
const user={id:admin,email:'studio@example.test',aud:'authenticated',role:'authenticated',app_metadata:{},user_metadata:{},created_at:'2026-01-01T00:00:00Z'};
const home={id:homeId,kind:'page',title:'ICOOR',path:'/',parent_path:null,body:'Welcome to ICOOR',summary:'Research',status:'published',media_ids:[],show_in_nav:true,nav_order:1,seo_description:'',event_date:null,project_meta:{},presentation:{},updated_at:'2026-01-01T00:00:00Z',created_at:'2026-01-01T00:00:00Z'};
const files=[{id:imageId,object_path:imageId+'.png',filename:'test.png',mime:'image/png',bytes:100,alt:'Sample'}];let drafts=[],published=[home],history=[];
const browser=await chromium.launch({executablePath:process.env.CHROMIUM_PATH||'/usr/bin/chromium',headless:true,args:['--no-sandbox']});
const page=await browser.newPage({viewport:{width:1600,height:1000}});const errors=[];page.on('pageerror',e=>errors.push(e.message));
const headers={'access-control-allow-origin':'*','access-control-allow-headers':'*','access-control-allow-methods':'*','content-type':'application/json'};
await page.route('http://127.0.0.1:54399/**',async route=>{
 const req=route.request(),u=new URL(req.url()),p=u.pathname;let data=[];
 if(req.method()==='OPTIONS')return route.fulfill({status:204,headers});
 if(p.includes('/auth/v1/token'))data={access_token:'local-token',refresh_token:'local-refresh',token_type:'bearer',expires_in:3600,user};
 else if(p.includes('/auth/v1/user'))data=user;
 else if(p.endsWith('/icoor_staff'))data={role:'admin'};
 else if(p.endsWith('/icoor_content'))data=published;
 else if(p.endsWith('/icoor_media'))data=files;
 else if(p.endsWith('/icoor_studio_drafts'))data=drafts;
 else if(p.endsWith('/icoor_studio_history'))data=history;
 else if(p.endsWith('/icoor_studio_staff'))data=[{user_id:admin,email:user.email,role:'admin'}];
 else if(p==='/storage/v1/object/sign/icoor-media')data=files.map(m=>({path:m.object_path,signedURL:'/object/sign/icoor-media/'+m.object_path+'?token=mock'}));
 else if(p.includes('/object/sign/'))return route.fulfill({status:200,contentType:'image/png',body:Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVQIHWP4z8DwHwAFgAI/ScLttAAAAABJRU5ErkJggg==','base64')});
 else if(p.endsWith('/icoor_studio_save')){const b=req.postDataJSON();data={content_id:b.p_id,snapshot:b.p_snapshot,updated_at:new Date().toISOString(),base_updated_at:b.p_base};drafts=[data];}
 else if(p.endsWith('/icoor_studio_publish')){const d=drafts[0];published=[{...d.snapshot,status:'published'}];history=[{id:1,content_id:homeId,snapshot:published[0],action:'published',created_at:new Date().toISOString()}];drafts=[];data=null;}
 return route.fulfill({headers,status:200,body:JSON.stringify(data)});
});
try {
 await page.goto('http://127.0.0.1:3101/admin');await page.getByLabel('Email',{exact:true}).fill(user.email);await page.getByLabel('Password',{exact:true}).fill('test-password');await page.getByRole('button',{name:'Accedi',exact:true}).click();
 await page.getByRole('heading',{name:'Panoramica'}).waitFor();console.log('PASS login');await page.getByRole('button',{name:'Modifica homepage'}).click();
 const canvas=page.frameLocator('iframe[title="Anteprima responsive"]');await canvas.getByRole('heading',{name:/Optimizing Complexity/}).waitFor();await page.getByLabel('headline',{exact:true}).fill('Studio test headline');await canvas.getByRole('heading',{name:'Studio test headline'}).waitFor();console.log('PASS visual headline');
 await page.getByRole('button',{name:'Mobile',exact:true}).click();assert.equal(await page.locator('iframe').evaluate(x=>x.contentWindow.innerWidth),390);
 await page.getByLabel('Immagine',{exact:true}).selectOption(imageId);await page.getByRole('button',{name:'Ruota 90°'}).click();await page.locator('input[type=range]').first().fill('1.5');
 console.log('PASS mobile + crop');await page.getByRole('button',{name:'Research & Expertise',exact:true}).click();await page.getByRole('button',{name:'+ Card',exact:true}).click();await page.getByLabel('Titolo',{exact:true}).fill('New test card');await canvas.getByText('New test card',{exact:true}).waitFor();
 console.log('PASS card');const rows=page.locator('.studio-tree .studio-sort-row');
 await rows.first().dragTo(rows.nth(1));
 await page.locator('.studio-tree').getByRole('button',{name:'Sposta giù'}).first().click();
 await page.getByRole('button',{name:'Salva bozza',exact:true}).click();await page.getByRole('status').filter({hasText:'Bozza salvata'}).waitFor();assert.equal(published[0].title,'ICOOR');assert.equal(drafts[0].snapshot.presentation.headline,'Studio test headline');assert.equal(drafts[0].snapshot.presentation.coverFrame.rotation,90);assert.equal(drafts[0].snapshot.presentation.coverFrame.zoom,1.5);
 await page.getByRole('button',{name:'Pubblica',exact:true}).click();await page.getByRole('status').filter({hasText:'Pubblicazione completata'}).waitFor();assert.equal(published[0].presentation.headline,'Studio test headline');assert.equal(drafts.length,0);
 await page.getByRole('button',{name:'Header e menu',exact:true}).click();
 await page.getByLabel('Nome',{exact:true}).fill('ICOOR QA');
 await canvas.getByText('ICOOR QA',{exact:false}).first().waitFor();
 await page.locator('.studio-tree').getByRole('button',{name:'Footer',exact:true}).click();
 await page.getByLabel('Denominazione',{exact:true}).fill('QA footer');await canvas.getByText('QA footer',{exact:true}).waitFor();
 await page.locator('.studio-tree').getByRole('button',{name:'Design globale',exact:true}).click();
 await page.getByLabel('Font',{exact:true}).selectOption('Georgia');
 await page.getByRole('button',{name:'Salva bozza',exact:true}).click();await page.getByRole('status').filter({hasText:'Bozza salvata'}).waitFor();
 assert.equal(drafts[0].snapshot.presentation.site.brand,'ICOOR QA');assert.equal(drafts[0].snapshot.presentation.site.footerName,'QA footer');assert.equal(drafts[0].snapshot.presentation.site.font,'Georgia');
 await page.getByRole('button',{name:'Desktop',exact:true}).click();await page.screenshot({path:'/tmp/icoor-studio-browser.png'});
 console.log('PASS header + footer + global design');
 await page.getByRole('button',{name:'Cronologia',exact:true}).click();await page.getByRole('button',{name:'Ripristina come bozza'}).waitFor();assert.deepEqual(errors,[]);
 console.log('PASS: login, workspace, iframe, live edit, mobile width, photo crop, cards, reorder, draft, publish, history; mocked API.'); 
}finally{await browser.close();}
