'use client';
export default function ErrorPage({reset}){
  return <main className="setup"><h1>ICOOR</h1><p>Non è stato possibile caricare la pagina. Riprova tra poco.</p><button onClick={()=>reset()}>Riprova</button> <a href="/">Home</a></main>;
}
