import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
const read=p=>readFileSync(new URL('../'+p,import.meta.url),'utf8');
test('public section headings have no numerical prefix or count',()=>{
  const h=read('components/ScienceHome.jsx'),p=read('components/Portfolio.jsx');
  assert.doesNotMatch(h+p,/className="index-label(?: light-label)?">\d+\s*\//);
  assert.doesNotMatch(h,/area-number|<strong>\{n\}<\/strong>/);
  assert.doesNotMatch(p,/\{(?:ongoing|completed|filtered|rows)\.length\}\s*(?:<\/span>|of|projects)/);
  assert.match(p,/period\(p\)/); // preserve research facts
});
test('research icons respond to selection with reduced-motion support',()=>{
  const a=read('components/ResearchAreas.jsx'),css=read('app/globals.css');
  assert.match(a,/aria-pressed=\{active\}/);assert.match(a,/onClick=\{\(\)=>setSelected/);
  assert.match(a,/area\.title/);assert.match(a,/area\.description/);assert.match(a,/area-icon/);
  assert.match(css,/\.area-card\[aria-pressed=true\] \.area-edges/);
  assert.match(css,/prefers-reduced-motion:reduce\)\{\.area-card/);
});
