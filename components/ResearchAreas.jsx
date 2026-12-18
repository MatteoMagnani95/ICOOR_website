'use client';
import {StudioImage} from './StudioImage.jsx';
import {useState} from 'react';

// Illustrative scientific motifs; the selected card animates, not an asserted computation.
const motifs=[
 ['M10 55L36 18L68 42L104 12M10 55L68 42L104 12M36 18L104 12',[[10,55],[36,18],[68,42],[104,12]]],
 ['M12 14L52 34L12 54M52 34L100 10M52 34L100 34M52 34L100 58M12 14L100 34M12 54L100 34',[[12,14],[12,54],[52,34],[100,10],[100,34],[100,58]]],
 ['M8 52H38V18H78V48H108M8 52L78 48M38 18L108 48',[[8,52],[38,18],[78,48],[108,48]]],
 ['M8 44Q30 8 56 34T106 18M8 58Q30 22 56 48T106 32',[[8,44],[56,34],[106,18]]],
 ['M10 50L26 30L42 48L60 10L78 38L106 18M10 60H106',[[10,50],[26,30],[42,48],[60,10],[78,38],[106,18]]],
 ['M12 18H42V48H12ZM72 18H102V48H72ZM42 33H72M27 8V18M87 48V58',[[27,8],[57,33],[87,58]]],
 ['M8 55H108M12 55V8M12 48Q40 52 54 28T106 12M12 48L45 40L68 44L106 24',[[12,48],[54,28],[106,12]]],
 ['M56 8L96 24L88 58L24 58L16 24ZM56 8L56 36L96 24M56 36L88 58M56 36L24 58M56 36L16 24',[[56,8],[96,24],[88,58],[24,58],[16,24],[56,36]]]
];
export default function ResearchAreas({areas,urls}) {
  const [selected,setSelected]=useState(null);
  return <div className="area-grid" role="group" aria-label="Research areas">
    {areas.map((area,i)=>{
      const [path,nodes]=motifs[i%motifs.length];
      const active=selected===i;
      return <button type="button" className="area-card" key={i} aria-pressed={active} onClick={()=>setSelected(previous=>previous===i?null:i)}>
        {area.mediaId?<StudioImage id={area.mediaId} urls={urls} crop={area.crop} alt={area.title}/>:area.icon?<span className="area-icon">{area.icon}</span>:<svg className="area-icon" viewBox="0 0 116 68" aria-hidden="true" focusable="false">
          <path className="area-edges" d={path} fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round"/>
          {nodes.map(([x,y],j)=><circle className="area-node" key={j} cx={x} cy={y} r="3" fill="currentColor" style={{'--node-delay':`${j*85}ms`}}/>)}
        </svg>}
        <span className="area-title">{area.title}</span>
        <span className="area-description">{area.description}</span>
      </button>;
    })}
  </div>;
}
