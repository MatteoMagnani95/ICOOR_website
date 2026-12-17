import './globals.css';
export const metadata={metadataBase:new URL(process.env.NEXT_PUBLIC_SITE_URL||'https://icoor-website.vercel.app'),title:{default:'ICOOR – Operations Research',template:'%s | ICOOR'},description:'Interuniversity Consortium for Optimization and Operation Research'};
export default function Layout({children}){return <html lang="en"><body>{children}</body></html>}
