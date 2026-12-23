import {NextResponse} from 'next/server';
import {legacyRedirect} from './lib/legacy.mjs';
import {rewriteTarget} from './lib/routing.mjs';
export function proxy(request){
  const legacy=legacyRedirect(request.nextUrl.pathname);
  if(legacy){const url=request.nextUrl.clone();url.pathname=legacy;return NextResponse.redirect(url,308);}
  const target=rewriteTarget(request.nextUrl.pathname);
  if(!target)return NextResponse.next();
  const url=request.nextUrl.clone();
  url.pathname=target.pathname;
  url.searchParams.set(target.key,target.value);
  return NextResponse.rewrite(url);
}
export const config={matcher:['/((?!_next/static|_next/image).*)']};
