import PublicPage,{pageMetadata} from '../components/PublicPage.jsx';
export const dynamic='force-dynamic';
export async function generateMetadata({searchParams}){return pageMetadata('/',(await searchParams).lang);}
export default async function Home({searchParams}){return <PublicPage path="/" lang={(await searchParams).lang}/>;}
