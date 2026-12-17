'use client';
import {useState} from 'react';
export default function SiteImage({src,alt,className,local}){
 const [current,setCurrent]=useState(local||src),[failed,setFailed]=useState(false);
 return failed?null:<img src={current} alt={alt} className={className} referrerPolicy="no-referrer" onError={()=>{if(current!==src)setCurrent(src);else setFailed(true);}}/>;
}
