import PublicPage,{pageMetadata} from '../components/PublicPage.jsx';
export const dynamic='force-dynamic';
export async function generateMetadata(){return pageMetadata('/');}
export default function Home(){return <PublicPage path="/"/>;}
