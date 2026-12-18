'use client';
import {useEffect} from 'react';
export default function LocaleNavigation({lang}){useEffect(()=>{if(!['it','fr','de','es'].includes(lang))return;const root=document.querySelector('.studio-site');if(!root)return;for(const link of root.querySelectorAll('a[href]')){const raw=link.getAttribute('href');if(!raw?.startsWith('/')||raw.startsWith('//')||/^\/(admin|api)(\/|$)/.test(raw))continue;const u=new URL(raw,location.origin);if(u.searchParams.has('lang'))continue;u.searchParams.set('lang',lang);link.setAttribute('href',u.pathname+u.search+u.hash)}},[lang]);return null;}
