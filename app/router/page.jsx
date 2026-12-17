import {notFound} from 'next/navigation';
import PublicPage,{pageMetadata} from '../../components/PublicPage.jsx';
import {publicPathFromQuery} from '../../lib/routing.mjs';
export const dynamic='force-dynamic';
export async function generateMetadata({searchParams}){
  const path=publicPathFromQuery((await searchParams).icoorPath);
  return path?pageMetadata(path):{};
}
export default async function Page({searchParams}){
  const path=publicPathFromQuery((await searchParams).icoorPath);
  if(!path)notFound();
  return <PublicPage path={path}/>;
}
