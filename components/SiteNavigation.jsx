'use client';
import {useEffect,useId,useRef,useState} from 'react';
import {navLabel} from '../lib/legacy.mjs';

const names={'/who-we-are-giusto':'About ICOOR','/what-we-do':'Research & Expertise','/european-projects':'European Projects','/news-events':'News & Events','/contact':'Contacts'};
function title(row){return typeof row.presentation?.nav_label==='string'&&row.presentation.nav_label.trim()?navLabel(row):row.path==='/'?'Home':names[row.path]||row.title;}
function Nested({rows,path,onNavigate}){return <>{rows.map(n=><div key={n.path}><a href={n.path} onClick={onNavigate} aria-current={n.path===path?'page':undefined}>{navLabel(n)}</a>{n.children.length>0&&<div className="nav-nested"><Nested rows={n.children} path={path} onNavigate={onNavigate}/></div>}</div>)}</>;}

export default function SiteNavigation({groups,path}){
 const ref=useRef(null),mobileButton=useRef(null),activeTrigger=useRef(null),id=useId();
 const [mobile,setMobile]=useState(false),[active,setActive]=useState(null);
 const close=()=>{setActive(null);setMobile(false);};
 useEffect(()=>{
  if(!mobile&&!active)return;
  function outside(e){if(!ref.current?.contains(e.target)){setMobile(false);setActive(null);}}
  function keyboard(e){if(e.key!=='Escape')return;if(active){setActive(null);activeTrigger.current?.focus();}else if(mobile){setMobile(false);mobileButton.current?.focus();}}
  document.addEventListener('pointerdown',outside,true);document.addEventListener('focusin',outside);document.addEventListener('keydown',keyboard);
  return()=>{document.removeEventListener('pointerdown',outside,true);document.removeEventListener('focusin',outside);document.removeEventListener('keydown',keyboard);};
 },[mobile,active]);
 useEffect(()=>{const mq=window.matchMedia('(max-width: 1050px)');const reset=()=>{setActive(null);setMobile(false)};mq.addEventListener('change',reset);return()=>mq.removeEventListener('change',reset);},[]);
 function groupList(mode){return groups.map((n,i)=>{
  const key=mode+':'+n.path,open=active===key,panelId=id+'-'+mode+'-'+i;
  return <div className="nav-group" key={key} onPointerLeave={e=>{if(mode==='desktop'&&e.pointerType==='mouse'&&open)setActive(null);}} onBlur={e=>{if(open&&!e.currentTarget.contains(e.relatedTarget))setActive(old=>old===key?null:old);}}>
   <a href={n.path} onClick={close} aria-current={n.path===path?'page':undefined}>{title(n)}</a>
   {n.children.length>0&&<div className="nav-dropdown controlled-dropdown"><button className="nav-toggle" type="button" aria-label={'Submenu '+title(n)} aria-expanded={open} aria-controls={panelId} onClick={e=>{activeTrigger.current=e.currentTarget;setActive(old=>old===key?null:key);}}> <span aria-hidden="true">▾</span> </button>
    <div id={panelId} hidden={!open} className="nav-panel"><Nested rows={n.children} path={path} onNavigate={close}/></div>
   </div>}
  </div>;
 });}
 return <div className="navigation-control" ref={ref}>
  <nav className="desktop-nav" aria-label="Main navigation">{groupList('desktop')}</nav>
  <div className="mobile-nav controlled-mobile"><button ref={mobileButton} className="mobile-menu-toggle" type="button" aria-expanded={mobile} aria-controls={id+'-mobile'} onClick={()=>{setMobile(v=>!v);setActive(null);}}>Menu <span aria-hidden="true">{mobile?'×':'▾'}</span></button>
   <nav id={id+'-mobile'} aria-label="Mobile navigation" hidden={!mobile}>{groupList('mobile')}</nav>
  </div>
 </div>;
}
